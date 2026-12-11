param(
    [string]$ApkPath = "C:\FindyApp\findy-release.apk",
    [string]$ReleaseNotes = "Updated Findy release with same/different WhatsApp numbers, persistent listing drafts, upright EXIF photo normalization, accurate filters, and auto-update alerts.",
    [switch]$NoPush
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $ApkPath)) {
    throw "APK not found at $ApkPath"
}

$repoRoot = Split-Path -Parent $ApkPath
$siteMirrors = @(
    "C:\D Drive\findy\Findy",
    "C:\D Drive\findy\firebase\hosting\public",
    "C:\D Drive\VPSCLOUD\FindyApp"
)

# Wait briefly if the file is still being copied
for ($i = 0; $i -lt 10; $i++) {
    try {
        $stream = [System.IO.File]::Open($ApkPath, 'Open', 'Read', 'Read')
        $stream.Close()
        break
    } catch {
        Start-Sleep -Milliseconds 500
    }
}

$fileInfo = Get-Item $ApkPath
$sizeBytes = [long]$fileInfo.Length
$sizeMb = [Math]::Round($sizeBytes / 1048576.0, 1).ToString("0.0", [System.Globalization.CultureInfo]::InvariantCulture)
$sizeBytesFormatted = $sizeBytes.ToString("N0", [System.Globalization.CultureInfo]::InvariantCulture)
$sha256 = (Get-FileHash -Path $ApkPath -Algorithm SHA256).Hash.ToUpperInvariant()

$versionCode = 6
$versionName = "1.0.5"

$buildToolsBase = Join-Path $env:LOCALAPPDATA "Android\Sdk\build-tools"
if (Test-Path $buildToolsBase) {
    $aapt2 = Get-ChildItem -Path $buildToolsBase -Filter "aapt2.exe" -Recurse -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending |
        Select-Object -First 1 -ExpandProperty FullName
    if ($aapt2) {
        $badging = & $aapt2 dump badging $ApkPath 2>$null | Select-Object -First 1
        if ($badging -match "versionCode='(\d+)'") {
            $versionCode = [int]$Matches[1]
        }
        if ($badging -match "versionName='([^']+)'") {
            $versionName = $Matches[1]
        }
    }
}

$epochMs = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()

$manifest = [ordered]@{
    versionCode = $versionCode
    versionName = $versionName
    apkUrl = "https://findy.202krishnapatil.workers.dev/findy-release.apk?v=$versionName&b=$versionCode"
    updatePageUrl = "https://findy.202krishnapatil.workers.dev/"
    sha256 = $sha256
    sizeBytes = $sizeBytes
    updatedAtEpochMs = $epochMs
    releaseNotes = $ReleaseNotes
}

$jsonText = $manifest | ConvertTo-Json -Depth 3
$versionJsonPath = Join-Path $repoRoot "version.json"
[System.IO.File]::WriteAllText($versionJsonPath, $jsonText + "`n", [System.Text.UTF8Encoding]::new($false))

function Update-IndexHtmlFile {
    param([string]$Path)
    if (-not (Test-Path $Path)) { return }
    $html = [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
    $html = [regex]::Replace($html, 'href="findy-release\.apk[^"]*"\s+download="[^"]*"', "href=`"findy-release.apk?v=$versionName&b=$versionCode`" download=`"findy-v$versionName.apk`"")
    $html = [regex]::Replace($html, 'Download Findy APK \(v[^)]+\)', "Download Findy APK (v$versionName)")
    $html = [regex]::Replace($html, 'Download APK \(v[^)]+\)', "Download APK (v$versionName)")
    $html = [regex]::Replace($html, '(<span class="brand-badge">)v[^<]+(</span>)', "`${1}v$versionName`${2}")
    $html = [regex]::Replace($html, 'Android 8\.0\+ • \d+(?:\.\d+)? MB • 100% Free', "Android 8.0+ • $sizeMb MB • 100% Free")
    $html = [regex]::Replace($html, '\d+(?:\.\d+)? MB Universal APK', "$sizeMb MB Universal APK")
    $html = [regex]::Replace($html, '<td>v[^<]+ Release</td>', "<td>v$versionName Release</td>")
    $html = [regex]::Replace($html, '<td>\d+(\.\d+)? MB \([0-9,]+ bytes\)</td>', "<td>$sizeMb MB ($sizeBytesFormatted bytes)</td>")
    $html = [regex]::Replace($html, '(<td[^>]*>)[A-Fa-f0-9]{64}(</td>)', "`${1}$sha256`${2}")
    [System.IO.File]::WriteAllText($Path, $html, [System.Text.UTF8Encoding]::new($false))
}

$mainIndexPath = Join-Path $repoRoot "index.html"
Update-IndexHtmlFile -Path $mainIndexPath

foreach ($mirror in $siteMirrors) {
    if (Test-Path $mirror) {
        Copy-Item -Path $ApkPath -Destination (Join-Path $mirror "findy-release.apk") -Force
        Copy-Item -Path $versionJsonPath -Destination (Join-Path $mirror "version.json") -Force
        $mirrorIndex = Join-Path $mirror "index.html"
        Update-IndexHtmlFile -Path $mirrorIndex
    }
}

Write-Host "Prepared Findy v$versionName (versionCode $versionCode), $sizeMb MB ($sizeBytesFormatted bytes), SHA-256: $sha256"

if (-not $NoPush) {
    Push-Location $repoRoot
    try {
        git add findy-release.apk version.json index.html
        $pending = git status --porcelain findy-release.apk version.json index.html
        if ($pending) {
            git commit -m "Release v$versionName (build $versionCode)"
            if ($LASTEXITCODE -ne 0) { throw "git commit failed" }
            $branch = (git rev-parse --abbrev-ref HEAD).Trim()
            if (-not $branch) { $branch = "main" }
            git push origin $branch
            if ($LASTEXITCODE -ne 0) { throw "git push to origin/$branch failed" }
            Write-Host "Pushed updated release to origin/$branch (https://findy.202krishnapatil.workers.dev/)."
        } else {
            Write-Host "No git changes to push in $repoRoot."
        }
    } finally {
        Pop-Location
    }
}

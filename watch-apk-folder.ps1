param(
    [string]$WatchFolder = "C:\FindyApp",
    [string]$Filter = "findy-release.apk"
)

$ErrorActionPreference = "Stop"
$publishScript = Join-Path $WatchFolder "publish-apk-update.ps1"

if (-not (Test-Path $publishScript)) {
    throw "Missing publish script: $publishScript"
}

Write-Host "Watching $WatchFolder\$Filter for APK replacements... Press Ctrl+C to stop."

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $WatchFolder
$watcher.Filter = $Filter
$watcher.NotifyFilter = [System.IO.NotifyFilters]'LastWrite, Size, FileName'
$watcher.EnableRaisingEvents = $true

$script:lastTrigger = [DateTime]::MinValue

$action = {
    $now = Get-Date
    if (($now - $script:lastTrigger).TotalSeconds -lt 4) {
        return
    }
    $script:lastTrigger = $now
    Start-Sleep -Seconds 2
    Write-Host "[$(Get-Date -Format 'HH:mm:ss')] Detected updated $Filter — publishing to https://findy.202krishnapatil.workers.dev/ ..."
    try {
        & $using:publishScript
    } catch {
        Write-Warning "Auto-publish failed: $($_.Exception.Message)"
    }
}

$createdSub = Register-ObjectEvent -InputObject $watcher -EventName "Created" -Action $action
$changedSub = Register-ObjectEvent -InputObject $watcher -EventName "Changed" -Action $action

try {
    while ($true) {
        Wait-Event -Timeout 5 | Out-Null
    }
} finally {
    Unregister-Event -SubscriptionId $createdSub.Id -ErrorAction SilentlyContinue
    Unregister-Event -SubscriptionId $changedSub.Id -ErrorAction SilentlyContinue
    $watcher.Dispose()
}

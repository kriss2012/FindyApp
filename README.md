
<div align="center">

# 🏡 FINDY

### Find Your Space. Find Your Place.

<p>
  <img src="https://img.shields.io/badge/Findy-Student_Housing-blueviolet?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Platform-Web_App-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Status-Development-orange?style=for-the-badge" />
</p>

<img src="https://capsule-render.vercel.app/api?type=venom&height=250&color=0:141E30,100:243B55&text=FINDY&fontColor=FFFFFF&fontSize=85&animation=fadeIn&stroke=00D4FF&strokeWidth=2&desc=Your%20Smart%20Housing%20Discovery%20Platform&descAlignY=70&descSize=18" width="100%" />

<br/>

**Discover PGs, rooms and rental homes. Connect students with homeowners.**

[Explore Repository](https://github.com/kriss2012/FindyApp) •
[Report Bug](https://github.com/kriss2012/FindyApp/issues)

</div>

---

## 🌐 About Findy

**Findy** is a smart accommodation discovery platform designed to simplify the process of finding student-friendly housing and connecting homeowners with potential tenants.

Whether you're a student searching for a PG, a tenant looking for a rental room, or a homeowner wanting to list your property, Findy brings everything together in one platform.

<div align="center">

| 🎓 Students | 🏠 Homeowners |
|:---:|:---:|
| Discover available PGs and rooms | List rental properties |
| Explore accommodation details | Manage property listings |
| Find suitable housing | Connect with potential tenants |


</div>

## ✨ Features

<table>
<tr>
<td width="50%">

### 🎓 Student Experience

- Browse PG and rental listings.
- Explore property details.
- Search by city and location.
- View accommodation images.
- Discover suitable housing options.

</td>
<td width="50%">

### 🏠 Owner Experience

- Add new properties.
- Upload property images.
- Manage existing listings.
- Share rental information.
- Connect with students.

</td>
</tr>
<tr>
<td width="50%">

### 🔐 Authentication

- User registration.
- Secure login.
- Role-based access.
- Student and owner accounts.

</td>
<td width="50%">

### 📍 Discovery

- Location-based browsing.
- City selection.
- Property information.
- Accommodation discovery.

</td>
</tr>
</table>

## 🛠️ Technology Stack

<div align="center">

| Technology | Purpose |
|---|---|
| Next.js | Frontend and application framework |
| React.js | User interface |
| JavaScript | Application logic |
| Firebase | Backend services and authentication |
| Prisma | Database ORM |
| Database | Persistent application data |
| CSS | Styling and responsive UI |

</div>

## 🏗️ Project Architecture

```mermaid
flowchart TD
    A[Findy Platform] --> B[Student Dashboard]
    A --> C[Owner Dashboard]
    A --> D[Authentication]

    B --> E[Browse Properties]
    B --> F[View Details]

    C --> G[Add Property]
    C --> H[Manage Listings]
    C --> I[Upload Images]

    D --> J[Firebase Authentication]

    E --> K[Backend Services]
    G --> K
    H --> K
    I --> K

    K --> L[Prisma ORM]
    L --> M[(Database)]
```

## 📂 Project Structure

```text
FindyApp/
│
├── public/
│   ├── images/
│   └── assets/
│
├── prisma/
│   └── schema.prisma
│
├── src/
│   ├── app/
│   ├── components/
│   ├── lib/
│   └── styles/
│
├── package.json
├── next.config.js
├── .env
└── README.md
```

*Note: Adjust this structure to match the actual repository.*

## 🚀 Getting Started

### 1. Clone Repository

```bash
git clone https://github.com/kriss2012/FindyApp.git

cd FindyApp
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Configure Environment Variables

Create a `.env` file in the project root.

```env
DATABASE_URL="your_database_connection_string"

NEXT_PUBLIC_FIREBASE_API_KEY="your_api_key"
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN="your_auth_domain"
NEXT_PUBLIC_FIREBASE_PROJECT_ID="your_project_id"
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET="your_storage_bucket"
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID="your_sender_id"
NEXT_PUBLIC_FIREBASE_APP_ID="your_app_id"
```

Use the actual environment variable names required by your application.

### 4. Configure Prisma

```bash
npx prisma generate
npx prisma db push
```

### 5. Run Development Server

```bash
npm run dev
```

Open:

```text
http://localhost:3000
```

## 🔄 Application Workflow

```mermaid
flowchart TD
    A[Open Findy] --> B[Login / Register]
    B --> C{Select User Role}

    C -->|Student| D[Student Dashboard]
    C -->|Homeowner| E[Owner Dashboard]

    D --> F[Browse Properties]
    F --> G[View Accommodation]

    E --> H[Add Property]
    H --> I[Upload Images]
    I --> J[Publish Listing]
    J --> F
```

## 📸 Screenshots

<div align="center">

### Application Preview

<!-- Add your actual screenshots here -->

| Home Page | Student Dashboard |
|---|---|
| Add screenshot here | Add screenshot here |

| Owner Dashboard | Property Details |
|---|---|
| Add screenshot here | Add screenshot here |

</div>

## 🗺️ Future Roadmap

- [ ] Advanced property search and filters.
- [ ] Google Maps integration.
- [ ] Improved image upload system.
- [ ] Property availability status.
- [ ] Student-owner messaging.
- [ ] Reviews and ratings.
- [ ] Saved properties and favourites.
- [ ] Mobile application.
- [ ] Improved security and verification.

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository.
2. Create a feature branch.
3. Make your changes.
4. Commit your changes.
5. Submit a pull request.

## 👨‍💻 Developer

<div align="center">

### Krishna Patil

**Full Stack Developer | Project Creator**

<a href="https://github.com/kriss2012">
  <img src="https://img.shields.io/badge/GitHub-kriss2012-181717?style=for-the-badge&logo=github" />
</a>

</div>

---

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:141E30,100:243B55&height=120&section=footer" width="100%" />

### 🏡 FINDY

**Find Your Space. Find Your Place.**

*Built to make finding a home easier.*

</div>

# StyleVault – AI-Powered Digital Wardrobe & Virtual Styling Platform

A full-stack web application that lets users digitize their personal wardrobe, create and save outfits, receive intelligent style recommendations, and preview outfits with AI-assisted virtual try-on.

Built as a final-year BCA semester project with a focus on clean architecture, modern UI/UX, and realistic AI features that are achievable for a solo developer.

---

## ✨ Core Features

### Must-Have (MVP)
- User authentication (Register / Login / Logout) with JWT
- Personal profile with style preferences
- Digital wardrobe – upload clothing images and organize by category, color, season, and occasion
- Outfit builder – combine items into complete looks and save them
- Personalized outfit recommendations based on wardrobe items, preferences, occasion, colors, and season
- Favorites and basic wear history
- Responsive, modern UI built with Tailwind CSS

### Planned / Stretch
- Weather-aware suggestions
- AI-assisted virtual outfit preview (simplified realistic implementation using free/open tools)
- Advanced recommendation scoring
- Outfit calendar / wear log

---

## 🛠️ Tech Stack

| Layer              | Technology                          |
|--------------------|-------------------------------------|
| Frontend           | React 18 + Vite + Tailwind CSS     |
| Backend            | Node.js + Express.js               |
| Database           | MongoDB + Mongoose                 |
| Authentication     | JWT + bcrypt                       |
| Image Storage      | Cloudinary (free tier)             |
| AI / Try-On        | Rule-based engine + Hugging Face Spaces / free-tier APIs (final choice TBD) |
| Tools              | Git, GitHub, Postman, ESLint, Docker |

---

## 📁 Project Structure (Planned)

```
stylevault/
├── client/                 # React + Vite frontend
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── context/
│   │   ├── services/
│   │   ├── hooks/
│   │   └── utils/
│   └── ...
├── server/                 # Node + Express backend
│   ├── controllers/
│   ├── models/
│   ├── routes/
│   ├── middleware/
│   ├── utils/
│   └── config/
├── Dockerfile              # Multi-stage Docker build
├── docker-compose.yml      # Orchestrates frontend, backend & MongoDB
├── .env.example
├── .gitignore
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites
- Node.js 18+
- MongoDB (local or Atlas free cluster)
- Git
- Cloudinary account (free tier) for image uploads
- Docker & Docker Compose (optional, recommended for easy setup)

### Installation (Manual)

1. Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/stylevault.git
cd stylevault
```

2. Setup Backend
```bash
cd server
npm install
cp .env.example .env
# Edit .env with your values
npm run dev
```

3. Setup Frontend
```bash
cd ../client
npm install
npm run dev
```

4. Open the app  
Frontend: `http://localhost:5173`  
Backend: `http://localhost:5000`

### Installation with Docker (Recommended)

A `Dockerfile` and `docker-compose.yml` are included for easy local development and deployment.

```bash
# Build and start all services
docker-compose up --build

# Run in detached mode
docker-compose up -d --build
```

This will start:
- Frontend (React + Vite)
- Backend (Node + Express)
- MongoDB

After the containers are running:
- Frontend → `http://localhost:5173`
- Backend  → `http://localhost:5000`

---

## 🔐 Environment Variables

Create a `.env` file inside the `server/` folder:

```env
PORT=5000
MONGODB_URI=your_mongodb_connection_string
JWT_SECRET=your_strong_secret_key
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
NODE_ENV=development
```

---

## 📅 Development Roadmap (2 Months)

| Week | Focus                                      |
|------|--------------------------------------------|
| 1-2  | Project setup, Auth, Database schema, UI foundation |
| 3-4  | Wardrobe module (upload, categorize, filter) |
| 5-6  | Outfit builder + Recommendation engine     |
| 7    | UI polish, testing, virtual preview exploration |
| 8    | Deployment, documentation, PPT & viva prep |

---

## 🎯 Project Goals

- Deliver a polished, usable product (not a basic CRUD app)
- Demonstrate solid full-stack skills
- Include meaningful AI assistance that is realistic and free/low-cost
- Keep scope manageable for one developer in ~8 weeks
- Produce clean code, good documentation, and a strong viva presentation

---

## 📝 License

This project is developed for academic purposes as a final-year BCA semester project.

---

## 👤 Author

**Final-year BCA Student**  
Working solo on this semester project (150 marks).

---

> **Note**: This repository is under active development. Features and structure will evolve according to the planned roadmap. The virtual try-on feature will use free/open tools only (Hugging Face Spaces or equivalent free tiers) to keep the project accessible and realistic.

# Event Management Platform 🎉

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Node.js](https://img.shields.io/badge/node-18+-green.svg)](https://nodejs.org)
[![React](https://img.shields.io/badge/react-18+-blue.svg)](https://react.dev)
[![Docker](https://img.shields.io/badge/docker-supported-2496ED.svg)](https://www.docker.com)

A **production-ready, full-stack event management platform** built with modern technologies. Create, manage, and track events with ease.

## ✨ Key Features

### 📅 Event Management
- Create, edit, and delete events
- Multiple event types (Conference, Meetup, Festival, Workshop)
- Real-time event status tracking
- Advanced search and filtering

### 👥 Attendee Management
- Register attendees for events
- Attendance tracking and check-ins
- Attendee analytics
- Export attendee lists

### 📊 Analytics & Reporting
- Real-time event metrics
- Attendance statistics
- Engagement tracking
- Performance reports

### 🔐 Security Features
- JWT authentication
- Password hashing (bcrypt)
- CORS protection
- Rate limiting
- Input validation

### 📱 User Experience
- Responsive design (mobile-first)
- Clean, intuitive UI
- Fast performance
- Accessibility compliant

## 🚀 Quick Start

### Option 1: Docker (Recommended)

```bash
# Clone repository
git clone https://github.com/yourusername/event-management-platform.git
cd event-management-platform

# Start all services
docker-compose up -d

# Open browser
# Frontend:  http://localhost:3000
# Backend:   http://localhost:5000
```

### Option 2: Manual Setup

```bash
# Install dependencies
npm run install

# Setup environment files
cp frontend/.env.example frontend/.env.local
cp backend/.env.example backend/.env

# Start frontend
cd frontend && npm start

# Start backend (new terminal)
cd backend && npm run dev
```

### Option 3: Using Make

```bash
# Quick start
make dev

# Or individual services
make dev-frontend
make dev-backend
make dev-db
```

## 📂 Project Structure

```
event-management-platform/
├── frontend/                  # React Frontend (Port 3000)
│   ├── public/               # Static files
│   ├── src/
│   │   ├── components/       # Reusable components
│   │   ├── pages/            # Page components
│   │   ├── services/         # API integration
│   │   ├── hooks/            # Custom hooks
│   │   ├── context/          # State management
│   │   ├── styles/           # CSS files
│   │   ├── utils/            # Helper functions
│   │   └── assets/           # Images, fonts
│   ├── package.json
│   └── Dockerfile
│
├── backend/                   # Express Backend (Port 5000)
│   ├── src/
│   │   ├── routes/           # API routes
│   │   ├── controllers/      # Request handlers
│   │   ├── models/           # Data models
│   │   ├── middleware/       # Custom middleware
│   │   ├── services/         # Business logic
│   │   └── server.js         # App entry point
│   ├── tests/                # Test files
│   ├── package.json
│   └── Dockerfile
│
├── database/                  # Database
│   ├── schemas/              # SQL schemas
│   ├── migrations/           # SQL migrations
│   └── init.sql              # Initial setup
│
├── docker-compose.yml        # Container orchestration
├── Makefile                  # Make commands
└── README.md                 # This file
```

## 🛠️ Technology Stack

### Frontend
- **React** 18+ - UI library
- **Tailwind CSS** - Styling
- **Axios** - HTTP client
- **React Router** - Navigation
- **Lucide React** - Icons
- **date-fns** - Date utilities

### Backend
- **Node.js** 18+ - Runtime
- **Express.js** - Web framework
- **PostgreSQL** - Database
- **JWT** - Authentication
- **bcryptjs** - Password hashing
- **CORS** - Cross-origin protection

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Orchestration
- **GitHub Actions** - CI/CD (ready)

## 📚 API Endpoints

### Authentication
```
POST   /api/auth/register     - Register new user
POST   /api/auth/login        - Login user
POST   /api/auth/logout       - Logout user
```

### Events
```
GET    /api/events            - List all events
GET    /api/events/:id        - Get event details
POST   /api/events            - Create event
PUT    /api/events/:id        - Update event
DELETE /api/events/:id        - Delete event
GET    /api/events/search?q=  - Search events
```

### Attendees
```
GET    /api/events/:id/attendees     - List attendees
POST   /api/events/:id/attendees     - Register attendee
DELETE /api/events/:id/attendees/:id - Remove attendee
```

## 📋 Environment Variables

### Frontend (.env.local)
```env
REACT_APP_API_URL=http://localhost:5000
REACT_APP_ENVIRONMENT=development
REACT_APP_LOG_LEVEL=debug
```

### Backend (.env)
```env
NODE_ENV=development
PORT=5000
DATABASE_URL=postgresql://eventhub_user:eventhub_password@localhost:5432/eventhub_dev
JWT_SECRET=your_secret_key_here
CORS_ORIGIN=http://localhost:3000
```

## 🧪 Testing

```bash
# Run all tests
npm run test

# Frontend tests
npm run test:frontend

# Backend tests
npm run test:backend

# Coverage report
npm run test:coverage
```

## 📦 Available Commands

```bash
# Development
make dev                 # Start all services
make dev-frontend       # Start frontend only
make dev-backend        # Start backend only
make dev-db             # Start database only

# Building
make build              # Build for production
make docker-build       # Build Docker images

# Testing
make test               # Run all tests
make test-coverage      # Coverage report

# Database
make db-init            # Initialize database
make db-seed            # Seed sample data
make db-migrate         # Run migrations
make db-reset           # Reset database

# Docker
make docker-up          # Start containers
make docker-down        # Stop containers
make docker-logs        # View logs

# Maintenance
make install            # Install dependencies
make lint               # Lint code
make format             # Format code
make clean              # Clean build artifacts

# Info
make help               # Show all commands
```

## 🔧 Configuration

### Database Setup
Database automatically initializes with Docker Compose. For manual setup:

```bash
createdb eventhub_dev
psql eventhub_dev < database/init.sql
```

### First Run

1. Clone repository
2. Run `npm run install`
3. Create `.env` files from examples
4. Run `make dev` or `docker-compose up -d`
5. Access application at `http://localhost:3000`

## 🚀 Deployment

### Production Build

```bash
npm run build
```

### Deploy to Docker

```bash
docker-compose -f docker-compose.prod.yml up -d
```

### Environment Variables for Production
```env
NODE_ENV=production
JWT_SECRET=your_production_secret_key
DATABASE_URL=your_production_db_url
CORS_ORIGIN=https://yourdomain.com
```

## 📖 Documentation

- [API Documentation](docs/API.md)
- [Setup Guide](docs/SETUP.md)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find process on port
lsof -i :3000

# Kill process
kill -9 <PID>
```

### Database Connection Error
```bash
# Check database is running
docker-compose ps

# View database logs
docker-compose logs db

# Restart database
docker-compose restart db
```

### Frontend Can't Connect to Backend
```bash
# Check backend is running
curl http://localhost:5000/health

# Verify REACT_APP_API_URL in frontend/.env.local
cat frontend/.env.local
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'feat: add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

## 📄 License

This project is licensed under the MIT License. See [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2024 Event Management Platform

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software")...
```

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/yourusername/event-management-platform/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/event-management-platform/discussions)
- **Email**: hello@eventhub.com

## 🙏 Acknowledgments

- React community for excellent libraries
- Express.js for solid web framework
- PostgreSQL for reliable database
- Docker for containerization

## 📊 Project Stats

- 📝 **Files**: 50+
- 💻 **Languages**: JavaScript, JSX, SQL
- 📦 **Dependencies**: 100+
- ✅ **Test Coverage**: Ready for implementation
- 🚀 **Production Ready**: Yes

## 🗺️ Roadmap

### v1.0.0 (Current)
- ✅ Core event management
- ✅ User authentication
- ✅ Attendee tracking
- ✅ Basic analytics
- ✅ Responsive design
- ✅ Docker support

### v1.1.0 (Planned)
- 🔄 Payment integration (Stripe)
- 🔄 Email notifications
- 🔄 SMS reminders
- 🔄 Advanced analytics
- 🔄 Calendar view

### v2.0.0 (Future)
- 📅 Mobile app (React Native)
- 🎫 Ticketing system
- 💬 Live chat support
- 🤖 AI recommendations
- 📊 Advanced reporting

## ⭐ Show Your Support

If this project helps you, please give it a star! It means a lot to us.

## 🎉 Get Started Now!

```bash
git clone https://github.com/yourusername/event-management-platform.git
cd event-management-platform
docker-compose up -d
```

Open http://localhost:3000 and start managing events!

---

Made with ❤️ for event organizers and developers everywhere.

**[⬆ Back to Top](#event-management-platform-)**

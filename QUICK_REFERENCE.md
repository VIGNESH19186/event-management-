# Event Management Platform - Quick Reference Guide

## 🚀 Quick Start (5 Minutes)

### Option 1: Using Docker (Recommended)
```bash
# Clone and setup
git clone https://github.com/yourusername/event-management-platform.git
cd event-management-platform

# Start everything
docker-compose up -d

# Open in browser
Frontend: http://localhost:3000
Backend: http://localhost:5000
Database: localhost:5432
```

### Option 2: Manual Setup
```bash
# Frontend
cd frontend
npm install
npm start

# Backend (new terminal)
cd backend
npm install
npm run dev

# Database (new terminal)
docker-compose up -d db
```

### Option 3: Using Make
```bash
# Complete setup
make setup
make install
make env
make dev
```

---

## 📁 Project Structure at a Glance

```
event-management-platform/
├── frontend/          ← React UI (port 3000)
│   ├── src/
│   │   ├── components/    ← Reusable UI components
│   │   ├── pages/         ← Full page components
│   │   ├── services/      ← API calls
│   │   └── utils/         ← Helper functions
│   └── package.json
│
├── backend/           ← Node.js API (port 5000)
│   ├── src/
│   │   ├── routes/        ← API endpoints
│   │   ├── controllers/   ← Business logic
│   │   ├── models/        ← Database models
│   │   └── services/      ← Reusable logic
│   └── package.json
│
├── database/          ← PostgreSQL schemas
│   ├── schemas/       ← Table definitions
│   └── migrations/    ← Schema changes
│
└── docker-compose.yml ← Container orchestration
```

---

## 🎯 Common Tasks & Commands

### Development

| Task | Command |
|------|---------|
| Start everything | `make dev` or `docker-compose up -d` |
| Stop everything | `make docker-down` or `docker-compose down` |
| Start frontend only | `make dev-frontend` or `cd frontend && npm start` |
| Start backend only | `make dev-backend` or `cd backend && npm run dev` |
| View logs | `make logs` or `docker-compose logs -f` |
| Backend shell | `make shell-backend` or `docker-compose exec backend sh` |

### Testing

| Task | Command |
|------|---------|
| Run all tests | `make test` or `npm test` |
| Frontend tests | `make test-frontend` or `cd frontend && npm test` |
| Backend tests | `make test-backend` or `cd backend && npm test` |
| Coverage report | `make test-coverage` |
| Watch mode | `make test-watch` |

### Database

| Task | Command |
|------|---------|
| Initialize | `make db-init` |
| Reset (⚠️ deletes data) | `make db-reset` |
| Seed with data | `make db-seed` |
| Run migrations | `make db-migrate` |
| Connect to DB | `make shell-db` |

### Building & Deployment

| Task | Command |
|------|---------|
| Build for production | `make build` |
| Build Docker images | `make docker-build` |
| Deploy to dev | `make deploy-dev` |
| Deploy to prod | `make deploy-prod` |
| Check health | `make check-health` |

### Maintenance

| Task | Command |
|------|---------|
| Lint code | `make lint` |
| Format code | `make format` |
| Clean build artifacts | `make clean` |
| Remove node_modules | `make clean-dependencies` |
| Full clean | `make distclean` |

---

## 🔧 Environment Variables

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
DATABASE_URL=postgresql://user:password@localhost:5432/eventhub_dev
JWT_SECRET=your_secret_key
CORS_ORIGIN=http://localhost:3000
```

**Quick setup:** `make env`

---

## 📂 Adding Files

### New React Component
```bash
# Create folder structure
mkdir -p frontend/src/components/MyFeature

# Create component files
touch frontend/src/components/MyFeature/MyComponent.jsx
touch frontend/src/components/MyFeature/MyComponent.module.css
touch frontend/src/components/MyFeature/index.js
```

### New API Endpoint
```bash
# 1. Create route
touch backend/src/routes/myfeature.routes.js

# 2. Create controller
touch backend/src/controllers/myfeatureController.js

# 3. Create service
touch backend/src/services/myfeatureService.js

# 4. Update src/server.js to include route
```

### New Database Table
```bash
# 1. Create migration
touch backend/src/migrations/XXX_create_table.js

# 2. Run migration
npm run migrate
```

---

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find process using port
lsof -i :3000        # Frontend
lsof -i :5000        # Backend
lsof -i :5432        # Database

# Kill process
kill -9 <PID>
```

### Database Connection Error
```bash
# Check if database is running
make shell-db

# Or
docker-compose ps

# Restart database
docker-compose restart db
```

### Frontend can't reach Backend
```bash
# Check REACT_APP_API_URL in .env.local
cat frontend/.env.local

# Check backend is running
curl http://localhost:5000/health

# Check CORS settings in backend
# File: backend/src/server.js
```

### Docker Out of Memory
```bash
# Clean up
docker system prune -a

# Increase Docker memory in settings
# (Docker Desktop → Preferences → Resources)
```

---

## 📊 Directory Size & Performance

| Directory | Typical Size | Notes |
|-----------|--------------|-------|
| frontend/node_modules | 500MB | Large, add to .gitignore |
| backend/node_modules | 300MB | Large, add to .gitignore |
| frontend/build | 50-100MB | Production build |
| database | 1-10GB | Depends on data volume |

---

## 🔐 Security Checklist

- [ ] Change JWT_SECRET in .env
- [ ] Don't commit .env files (use .gitignore)
- [ ] Use HTTPS in production
- [ ] Validate all user inputs
- [ ] Update dependencies: `npm audit fix`
- [ ] Use strong database password
- [ ] Enable CORS only for trusted origins
- [ ] Hash passwords with bcrypt
- [ ] Use environment variables for secrets

---

## 📈 Performance Optimization

### Frontend
```bash
# Analyze bundle size
npm run build -- --analyze

# Optimize images
# Use WebP format
# Lazy load components with React.lazy()
```

### Backend
```bash
# Add database indexes
# Use query pagination
# Implement caching with Redis
# Use connection pooling
```

### Database
```bash
# Add indexes on frequently queried columns
# Analyze query performance
# Regular backups
# Monitor disk space
```

---

## 🚢 Deployment Checklist

### Before Deployment
- [ ] All tests passing: `make test`
- [ ] Code linted: `make lint`
- [ ] Build successful: `make build`
- [ ] Environment variables configured
- [ ] Database migrations run
- [ ] SSL certificates ready
- [ ] Backup of production database

### Deployment Steps
```bash
# 1. Build Docker images
make docker-build

# 2. Deploy
make deploy-prod

# 3. Verify health
make check-health

# 4. Monitor logs
docker logs <container-id>
```

---

## 📚 Learning Path

1. **Understand Structure** → Read PROJECT_STRUCTURE.md
2. **Setup Environment** → Run `make setup`
3. **Start Development** → Run `make dev`
4. **Explore Code** → Browse frontend/src and backend/src
5. **Make Changes** → Edit files and test
6. **Test & Deploy** → Run tests and push to production

---

## 🔗 Useful Links

| Resource | Link |
|----------|------|
| React Docs | https://react.dev |
| Express Guide | https://expressjs.com |
| PostgreSQL | https://www.postgresql.org |
| Docker | https://www.docker.com |
| Tailwind CSS | https://tailwindcss.com |
| Lucide Icons | https://lucide.dev |

---

## 💡 Pro Tips

### Development
```bash
# Use nodemon for auto-restart
npm run dev

# Use hot reload for React
# Automatic with npm start

# Debug with browser DevTools
# Application → Storage → LocalStorage

# Debug backend
# Add console.log() and check logs
docker-compose logs -f backend
```

### Testing
```bash
# Run tests in watch mode
npm test -- --watch

# Run specific test file
npm test EventCard.test.jsx

# Update snapshots
npm test -- -u
```

### Git Workflow
```bash
# Feature branch
git checkout -b feature/event-management

# Make changes and test
git add .
git commit -m "feat: add event management"

# Push and create PR
git push origin feature/event-management
```

---

## 📞 Getting Help

If you encounter issues:

1. **Check logs:** `make logs`
2. **Review docs:** Read error messages carefully
3. **Search docs:** Look in /docs folder
4. **Check GitHub Issues:** Similar problems solved
5. **Ask for help:** Create an issue with:
   - Steps to reproduce
   - Expected behavior
   - Actual behavior
   - Environment info (OS, Node version, etc.)

---

## 🎉 Congratulations!

You now have a production-ready event management platform. Start building amazing things! 

**Questions?** Check the docs folder or open an issue on GitHub.

**Want to contribute?** See CONTRIBUTING.md

**Have suggestions?** Open a feature request!

# Event Management Website - Complete Project Structure

## 📁 Full Project Organization

```
event-management-platform/
│
├── 📂 frontend/                          # React Frontend Application
│   ├── public/
│   │   ├── index.html                   # Main HTML file
│   │   ├── favicon.ico
│   │   ├── robots.txt
│   │   └── manifest.json
│   │
│   ├── src/
│   │   ├── 📂 components/               # Reusable React Components
│   │   │   ├── Navigation/
│   │   │   │   ├── Header.jsx
│   │   │   │   ├── Sidebar.jsx
│   │   │   │   ├── Navigation.module.css
│   │   │   │   └── index.js
│   │   │   │
│   │   │   ├── Events/
│   │   │   │   ├── EventCard.jsx        # Individual event card
│   │   │   │   ├── EventForm.jsx        # Create/Edit form
│   │   │   │   ├── EventList.jsx        # List of events
│   │   │   │   ├── EventDetail.jsx      # Single event view
│   │   │   │   ├── Events.module.css
│   │   │   │   └── index.js
│   │   │   │
│   │   │   ├── Attendees/
│   │   │   │   ├── AttendeeList.jsx
│   │   │   │   ├── AttendeeCard.jsx
│   │   │   │   ├── CheckIn.jsx
│   │   │   │   ├── Attendees.module.css
│   │   │   │   └── index.js
│   │   │   │
│   │   │   ├── Analytics/
│   │   │   │   ├── Dashboard.jsx        # Analytics dashboard
│   │   │   │   ├── StatCard.jsx         # Stat card component
│   │   │   │   ├── Chart.jsx            # Chart component
│   │   │   │   ├── Analytics.module.css
│   │   │   │   └── index.js
│   │   │   │
│   │   │   ├── Common/
│   │   │   │   ├── Button.jsx           # Reusable button
│   │   │   │   ├── Modal.jsx            # Modal/Dialog
│   │   │   │   ├── SearchBar.jsx        # Search component
│   │   │   │   ├── Filter.jsx           # Filter component
│   │   │   │   ├── Loader.jsx           # Loading spinner
│   │   │   │   ├── Common.module.css
│   │   │   │   └── index.js
│   │   │   │
│   │   │   └── Layout/
│   │   │       ├── MainLayout.jsx
│   │   │       ├── Layout.module.css
│   │   │       └── index.js
│   │   │
│   │   ├── 📂 pages/                    # Page Components
│   │   │   ├── Dashboard.jsx            # Main dashboard
│   │   │   ├── Events.jsx               # Events page
│   │   │   ├── CreateEvent.jsx          # Create event page
│   │   │   ├── EditEvent.jsx            # Edit event page
│   │   │   ├── EventDetails.jsx         # Event details page
│   │   │   ├── Analytics.jsx            # Analytics page
│   │   │   ├── Attendees.jsx            # Attendees page
│   │   │   ├── Calendar.jsx             # Calendar view
│   │   │   ├── Login.jsx                # Login page
│   │   │   ├── Register.jsx             # Registration page
│   │   │   ├── Profile.jsx              # User profile
│   │   │   ├── Settings.jsx             # Settings page
│   │   │   ├── NotFound.jsx             # 404 page
│   │   │   └── Pages.module.css
│   │   │
│   │   ├── 📂 services/                 # API & Business Logic
│   │   │   ├── api.js                   # API client instance
│   │   │   ├── eventService.js          # Event CRUD operations
│   │   │   ├── attendeeService.js       # Attendee operations
│   │   │   ├── authService.js           # Authentication
│   │   │   ├── analyticsService.js      # Analytics data
│   │   │   ├── storageService.js        # Local storage
│   │   │   └── notificationService.js   # Notifications
│   │   │
│   │   ├── 📂 hooks/                    # Custom React Hooks
│   │   │   ├── useAuth.js               # Auth hook
│   │   │   ├── useEvents.js             # Events hook
│   │   │   ├── useFetch.js              # Fetch hook
│   │   │   ├── useForm.js               # Form hook
│   │   │   └── useLocalStorage.js       # LocalStorage hook
│   │   │
│   │   ├── 📂 context/                  # React Context
│   │   │   ├── AuthContext.js           # Auth state
│   │   │   ├── EventContext.js          # Events state
│   │   │   ├── NotificationContext.js   # Notifications state
│   │   │   └── index.js
│   │   │
│   │   ├── 📂 styles/                   # Global Styles
│   │   │   ├── index.css                # Global styles
│   │   │   ├── variables.css            # CSS variables
│   │   │   ├── typography.css
│   │   │   ├── forms.css
│   │   │   ├── animations.css
│   │   │   └── responsive.css
│   │   │
│   │   ├── 📂 utils/                    # Utility Functions
│   │   │   ├── constants.js             # App constants
│   │   │   ├── helpers.js               # Helper functions
│   │   │   ├── validators.js            # Form validators
│   │   │   ├── formatters.js            # Data formatters
│   │   │   ├── dates.js                 # Date utilities
│   │   │   └── storage.js               # Storage utilities
│   │   │
│   │   ├── 📂 assets/                   # Static Assets
│   │   │   ├── images/
│   │   │   │   ├── logo.svg
│   │   │   │   ├── hero.png
│   │   │   │   └── placeholders/
│   │   │   │
│   │   │   ├── icons/
│   │   │   │   ├── calendar.svg
│   │   │   │   ├── users.svg
│   │   │   │   └── ...
│   │   │   │
│   │   │   └── fonts/
│   │   │       ├── poppins.woff2
│   │   │       └── ...
│   │   │
│   │   ├── App.jsx                      # Main App component
│   │   ├── App.test.jsx                 # App tests
│   │   ├── index.jsx                    # Entry point
│   │   └── index.css
│   │
│   ├── 📂 __tests__/                    # Test Files
│   │   ├── components/
│   │   │   ├── EventCard.test.jsx
│   │   │   ├── EventForm.test.jsx
│   │   │   └── ...
│   │   │
│   │   ├── services/
│   │   │   ├── eventService.test.js
│   │   │   ├── authService.test.js
│   │   │   └── ...
│   │   │
│   │   └── utils/
│   │       ├── helpers.test.js
│   │       └── validators.test.js
│   │
│   ├── .env.example                     # Environment template
│   ├── .env.local                       # Local environment (git ignored)
│   ├── .env.production                  # Production config
│   ├── .gitignore
│   ├── package.json                     # Dependencies
│   ├── package-lock.json
│   ├── tailwind.config.js               # Tailwind CSS config
│   ├── postcss.config.js                # PostCSS config
│   ├── jsconfig.json                    # JS path aliases
│   └── README.md
│
├── 📂 backend/                          # Node.js/Express Backend
│   ├── 📂 src/
│   │   ├── 📂 routes/                   # API Routes
│   │   │   ├── auth.routes.js           # Authentication endpoints
│   │   │   ├── events.routes.js         # Event endpoints
│   │   │   ├── attendees.routes.js      # Attendee endpoints
│   │   │   ├── analytics.routes.js      # Analytics endpoints
│   │   │   ├── users.routes.js          # User endpoints
│   │   │   └── index.js                 # Route aggregator
│   │   │
│   │   ├── 📂 controllers/              # Business Logic
│   │   │   ├── authController.js        # Auth logic
│   │   │   ├── eventController.js       # Event logic
│   │   │   ├── attendeeController.js    # Attendee logic
│   │   │   ├── analyticsController.js   # Analytics logic
│   │   │   ├── userController.js        # User logic
│   │   │   └── uploadController.js      # File upload
│   │   │
│   │   ├── 📂 models/                   # Database Models
│   │   │   ├── User.js
│   │   │   ├── Event.js
│   │   │   ├── Attendee.js
│   │   │   ├── Transaction.js
│   │   │   ├── Notification.js
│   │   │   └── index.js
│   │   │
│   │   ├── 📂 middleware/               # Express Middleware
│   │   │   ├── auth.middleware.js       # Authentication
│   │   │   ├── authorization.middleware.js  # Authorization
│   │   │   ├── errorHandler.middleware.js   # Error handling
│   │   │   ├── validation.middleware.js     # Input validation
│   │   │   ├── rateLimit.middleware.js      # Rate limiting
│   │   │   ├── logger.middleware.js         # Logging
│   │   │   ├── cors.middleware.js           # CORS
│   │   │   └── index.js
│   │   │
│   │   ├── 📂 services/                 # Business Services
│   │   │   ├── eventService.js          # Event operations
│   │   │   ├── attendeeService.js       # Attendee operations
│   │   │   ├── emailService.js          # Email sending
│   │   │   ├── paymentService.js        # Payment processing
│   │   │   ├── smsService.js            # SMS sending
│   │   │   ├── notificationService.js   # Notifications
│   │   │   ├── authService.js           # Auth service
│   │   │   ├── uploadService.js         # File uploads
│   │   │   └── analyticsService.js      # Analytics
│   │   │
│   │   ├── 📂 utils/                    # Utilities
│   │   │   ├── constants.js             # App constants
│   │   │   ├── helpers.js               # Helper functions
│   │   │   ├── validators.js            # Validation functions
│   │   │   ├── formatters.js            # Data formatters
│   │   │   ├── encryption.js            # Encryption utils
│   │   │   └── logger.js                # Logging
│   │   │
│   │   ├── 📂 config/                   # Configuration
│   │   │   ├── database.js              # DB connection
│   │   │   ├── mailer.js                # Email config
│   │   │   ├── payment.js               # Payment config
│   │   │   ├── storage.js               # Storage config
│   │   │   └── constants.js             # App constants
│   │   │
│   │   ├── 📂 migrations/               # Database Migrations
│   │   │   ├── 001_create_users_table.js
│   │   │   ├── 002_create_events_table.js
│   │   │   ├── 003_create_attendees_table.js
│   │   │   ├── 004_create_transactions_table.js
│   │   │   └── 005_create_notifications_table.js
│   │   │
│   │   ├── 📂 seeds/                    # Database Seeds
│   │   │   ├── userSeeder.js
│   │   │   ├── eventSeeder.js
│   │   │   └── attendeeSeeder.js
│   │   │
│   │   └── server.js                    # Express app entry point
│   │
│   ├── 📂 tests/                        # Test Files
│   │   ├── unit/
│   │   │   ├── controllers/
│   │   │   ├── services/
│   │   │   └── utils/
│   │   │
│   │   ├── integration/
│   │   │   ├── events.test.js
│   │   │   ├── attendees.test.js
│   │   │   └── auth.test.js
│   │   │
│   │   ├── api/
│   │   │   └── api.test.js
│   │   │
│   │   └── setup.js
│   │
│   ├── .env.example                     # Environment template
│   ├── .env.local                       # Local env (git ignored)
│   ├── .env.production                  # Production env (git ignored)
│   ├── .gitignore
│   ├── package.json
│   ├── package-lock.json
│   ├── jest.config.js                   # Testing config
│   ├── .eslintrc.json                   # Linting config
│   ├── .prettierrc                      # Code formatting
│   └── README.md
│
├── 📂 database/                         # Database
│   ├── schemas/
│   │   ├── users.sql
│   │   ├── events.sql
│   │   ├── attendees.sql
│   │   ├── transactions.sql
│   │   ├── notifications.sql
│   │   └── indexes.sql
│   │
│   ├── procedures/                      # Stored Procedures
│   │   ├── getEventStats.sql
│   │   ├── getAttendanceReport.sql
│   │   └── updateEventStatus.sql
│   │
│   ├── init.sql                         # Database init script
│   └── dump.sql                         # Database dump
│
├── 📂 docker/                           # Docker Configuration
│   ├── Dockerfile.frontend              # Frontend Docker image
│   ├── Dockerfile.backend               # Backend Docker image
│   ├── Dockerfile.db                    # Database Docker image
│   ├── docker-compose.yml               # Docker compose config
│   ├── docker-compose.prod.yml          # Production compose
│   ├── nginx.conf                       # Nginx config
│   └── .dockerignore
│
├── 📂 kubernetes/                       # K8s Configuration
│   ├── namespace.yaml
│   ├── frontend-deployment.yaml
│   ├── backend-deployment.yaml
│   ├── database-statefulset.yaml
│   ├── service.yaml
│   ├── ingress.yaml
│   └── configmap.yaml
│
├── 📂 ci-cd/                            # CI/CD Configuration
│   ├── .github/
│   │   └── workflows/
│   │       ├── frontend.yml             # Frontend CI/CD
│   │       ├── backend.yml              # Backend CI/CD
│   │       ├── deploy.yml               # Deployment workflow
│   │       └── tests.yml                # Testing workflow
│   │
│   ├── .gitlab-ci.yml                   # GitLab CI
│   ├── Jenkinsfile                      # Jenkins pipeline
│   └── .travis.yml                      # Travis CI
│
├── 📂 docs/                             # Documentation
│   ├── API.md                           # API documentation
│   ├── SETUP.md                         # Setup guide
│   ├── DEPLOYMENT.md                    # Deployment guide
│   ├── ARCHITECTURE.md                  # Architecture overview
│   ├── DATABASE.md                      # Database docs
│   ├── CONTRIBUTING.md                  # Contributing guide
│   └── TROUBLESHOOTING.md              # Troubleshooting
│
├── 📂 scripts/                          # Utility Scripts
│   ├── setup.sh                         # Setup script
│   ├── dev.sh                           # Development script
│   ├── build.sh                         # Build script
│   ├── deploy.sh                        # Deploy script
│   ├── migrate.sh                       # Migration script
│   ├── seed.sh                          # Seeding script
│   └── test.sh                          # Testing script
│
├── 📂 config/                           # Configuration Files
│   ├── development.js
│   ├── production.js
│   ├── testing.js
│   └── index.js
│
├── .env.example                         # Root environment template
├── .gitignore                           # Git ignore rules
├── .editorconfig                        # Editor config
├── docker-compose.yml                   # Root docker compose
├── Makefile                             # Make targets
├── package.json                         # Monorepo package.json
├── README.md                            # Project README
├── LICENSE                              # License
├── CHANGELOG.md                         # Version history
├── ROADMAP.md                           # Future plans
└── .github/                             # GitHub config
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.md
    │   └── feature_request.md
    └── pull_request_template.md
```

---

## 📝 File Descriptions

### Frontend Key Files

| File | Purpose |
|------|---------|
| `App.jsx` | Main React component, routing setup |
| `index.jsx` | React DOM render entry point |
| `eventService.js` | API calls for events |
| `authService.js` | Authentication logic |
| `useAuth.js` | Custom hook for auth state |
| `AuthContext.js` | Global auth state |
| `constants.js` | App-wide constants |

### Backend Key Files

| File | Purpose |
|------|---------|
| `server.js` | Express app setup |
| `eventController.js` | Event request handlers |
| `eventService.js` | Event business logic |
| `Event.js` | Event database model |
| `events.routes.js` | Event API routes |
| `auth.middleware.js` | JWT verification |
| `database.js` | DB connection setup |

### Configuration Files

| File | Purpose |
|------|---------|
| `.env.example` | Template for env variables |
| `package.json` | Dependencies & scripts |
| `docker-compose.yml` | Container orchestration |
| `tailwind.config.js` | Tailwind CSS settings |
| `jest.config.js` | Testing configuration |

---

## 🗂️ Directory Organization Principles

### 1. **Feature-Based Organization** (Recommended)
```
components/
├── Events/
│   ├── EventCard.jsx
│   ├── EventForm.jsx
│   └── Events.module.css
└── Attendees/
    ├── AttendeeList.jsx
    └── Attendees.module.css
```

**Pros:** Easy to locate feature code, scales well
**Cons:** Harder to find utility functions

### 2. **Layer-Based Organization**
```
components/     # All components
services/       # All services
utils/          # All utilities
pages/          # All pages
```

**Pros:** Clear separation of concerns
**Cons:** Hard to find specific features

### 3. **Hybrid Approach** (Used in structure above)
Combines both: features have their own components, but shared utilities are centralized.

---

## 🔄 File Dependencies Flow

```
User Browser
     ↓
Frontend (React)
├── Pages (Dashboard, Events, etc.)
├── Components (Cards, Forms, Lists)
├── Services (API calls)
├── Hooks (State management)
└── Utils (Helpers, formatters)
     ↓
Backend (Express API)
├── Routes (URL endpoints)
├── Controllers (Request handlers)
├── Services (Business logic)
├── Models (DB schema)
└── Middleware (Auth, validation)
     ↓
Database (PostgreSQL)
├── Users table
├── Events table
├── Attendees table
└── Transactions table
```

---

## 📦 Frontend Environment Setup

### `.env.local` (Frontend)
```env
REACT_APP_API_URL=http://localhost:5000
REACT_APP_API_TIMEOUT=30000
REACT_APP_MAX_FILE_SIZE=5242880
REACT_APP_ENVIRONMENT=development
REACT_APP_LOG_LEVEL=debug
REACT_APP_SENTRY_DSN=
```

### `.env.production` (Frontend)
```env
REACT_APP_API_URL=https://api.eventhub.com
REACT_APP_API_TIMEOUT=30000
REACT_APP_MAX_FILE_SIZE=5242880
REACT_APP_ENVIRONMENT=production
REACT_APP_LOG_LEVEL=error
REACT_APP_SENTRY_DSN=https://...@sentry.io/...
```

---

## 🔧 Backend Environment Setup

### `.env.local` (Backend)
```env
NODE_ENV=development
PORT=5000
DATABASE_URL=postgresql://user:password@localhost:5432/eventhub_dev
JWT_SECRET=your_secret_key_here
JWT_EXPIRE=24h
REFRESH_TOKEN_EXPIRE=7d
CORS_ORIGIN=http://localhost:3000
LOG_LEVEL=debug
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USER=your_email@gmail.com
MAIL_PASS=your_app_password
STRIPE_SECRET_KEY=sk_test_...
STRIPE_PUBLIC_KEY=pk_test_...
AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
AWS_S3_BUCKET=
```

### `.env.production` (Backend)
```env
NODE_ENV=production
PORT=5000
DATABASE_URL=postgresql://user:password@prod-db.example.com:5432/eventhub
JWT_SECRET=your_production_secret_key
JWT_EXPIRE=24h
REFRESH_TOKEN_EXPIRE=7d
CORS_ORIGIN=https://eventhub.com
LOG_LEVEL=error
MAIL_HOST=smtp.sendgrid.net
MAIL_PORT=587
MAIL_USER=apikey
MAIL_PASS=your_sendgrid_key
STRIPE_SECRET_KEY=sk_live_...
STRIPE_PUBLIC_KEY=pk_live_...
AWS_ACCESS_KEY_ID=production_key
AWS_SECRET_ACCESS_KEY=production_secret
AWS_S3_BUCKET=eventhub-prod
```

---

## 🚀 Setup Commands

### Initial Setup
```bash
# Clone repository
git clone https://github.com/yourusername/event-management.git
cd event-management

# Install root dependencies
npm install

# Install frontend dependencies
cd frontend
npm install
cd ..

# Install backend dependencies
cd backend
npm install
cd ..
```

### Development Mode
```bash
# Run all services
npm run dev

# Or run individually
npm run dev:frontend    # Terminal 1
npm run dev:backend     # Terminal 2
npm run dev:db          # Terminal 3 (if using Docker)
```

### Docker Setup
```bash
# Build images
docker-compose build

# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

---

## 📊 Database Schema Relationships

```
users (1) ────── (many) events
  │
  ├── id (PK)
  ├── email
  ├── password_hash
  └── profile

events (1) ────── (many) attendees
  │
  ├── id (PK)
  ├── organizer_id (FK → users)
  ├── title
  ├── date
  └── location

events (1) ────── (many) transactions
  │
  └── event_id (FK)

attendees (Many-to-Many)
  ├── event_id (FK → events)
  ├── user_id (FK → users)
  └── status

transactions
  ├── id (PK)
  ├── event_id (FK)
  ├── user_id (FK)
  └── amount
```

---

## 🔐 Security Directories

```
🔒 Files to Keep Private:
├── .env files (local & production)
├── Database credentials
├── API keys & secrets
├── JWT secrets
├── AWS/Cloud credentials
└── SSL certificates
```

---

## 📂 Adding New Features

### To Add a New Event Type:

1. **Frontend Component:**
   ```
   frontend/src/components/Events/EventTypes/
   ├── ConferenceEventType.jsx
   ├── MeetupEventType.jsx
   └── NewEventType.jsx
   ```

2. **Backend Controller:**
   ```
   backend/src/controllers/eventTypeController.js
   ```

3. **Database:**
   ```
   database/migrations/xxx_add_new_event_type.sql
   ```

4. **Tests:**
   ```
   frontend/__tests__/components/Events/NewEventType.test.jsx
   backend/tests/integration/eventType.test.js
   ```

---

## 📈 Scaling Directory Structure

### As Project Grows:

```
├── 📂 monorepo-root/
│   ├── apps/
│   │   ├── web-app/          # Frontend
│   │   ├── admin-panel/      # Admin dashboard
│   │   ├── mobile-app/       # React Native
│   │   └── api/              # Backend
│   │
│   ├── packages/
│   │   ├── ui-library/       # Shared components
│   │   ├── utils/            # Shared utilities
│   │   └── types/            # TypeScript types
│   │
│   └── infrastructure/
│       ├── terraform/        # IaC
│       ├── helm/             # Kubernetes
│       └── ansible/          # Configuration
```

---

## ✅ Project Structure Checklist

- [ ] Frontend directory created with proper component structure
- [ ] Backend directory with routes, controllers, services
- [ ] Database schemas defined in SQL files
- [ ] Docker configuration files created
- [ ] CI/CD workflows configured
- [ ] Documentation files created
- [ ] Environment templates (.env.example) created
- [ ] Tests directory structure set up
- [ ] Configuration files organized
- [ ] Scripts for automation created
- [ ] .gitignore properly configured
- [ ] README with file descriptions created

---

## 📚 File Size Guidelines

| Directory | Expected Size |
|-----------|---------------|
| `frontend/node_modules/` | 500MB+ |
| `backend/node_modules/` | 300MB+ |
| `frontend/build/` | 50-100MB |
| `frontend/src/` | 5-15MB |
| `backend/src/` | 2-5MB |

---

## 🔗 Navigation Tips

**To find a specific feature:**
1. Check `components/` for UI components
2. Check `pages/` for full-page features
3. Check `services/` for API logic
4. Check `backend/src/controllers/` for backend logic
5. Check `database/` for data structure

**To add a new endpoint:**
1. Create route in `backend/src/routes/`
2. Create controller in `backend/src/controllers/`
3. Create service in `backend/src/services/`
4. Update model if needed in `backend/src/models/`
5. Write tests in `backend/tests/`

---

This project structure follows industry best practices and scales as your application grows. Start with this structure and adjust based on your team's preferences and project needs.

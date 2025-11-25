# GeoSense Project File Structure

```
geosense-project/
│
├── backend/                               # PYTHON + FLASK BACKEND
│   ├── app.py                             # Main Flask app / entry point
│   ├── config.py                          # Loads environment variables
│   ├── requirements.txt                   # Flask + ML dependencies
│   ├── wsgi.py                            # For production servers (Gunicorn)
│   ├── alembic.ini                        # Database migration config
│   ├── .flaskenv                          # Flask environment variables
│   ├── Dockerfile                         # Docker configuration
│   ├── .dockerignore                      # Docker ignore patterns
│   ├── .env.example                       # Environment variables template
│   │
│   ├── routes/                            # API Endpoints
│   │   ├── __init__.py
│   │   ├── insights.py                    # Traffic insights API
│   │   ├── reports.py                     # PDF/CSV report generation
│   │   ├── routing.py                     # Fastest / Cheapest / Eco route
│   │   ├── auth.py                        # Authentication endpoints
│   │   └── health.py                      # Health check endpoints
│   │
│   ├── services/                          # Business logic
│   │   ├── __init__.py
│   │   ├── data_processor.py              # Aggregation + analytics
│   │   ├── traffic_api.py                 # External traffic API (ex: TomTom)
│   │   ├── routing_engine.py              # Routing logic
│   │   ├── ml_predictor.py                # ML models for prediction
│   │   ├── report_generator.py            # Report generation service
│   │   ├── poi_service.py                 # Points of Interest service
│   │   ├── analytics_service.py           # Analytics and insights
│   │   ├── notification_service.py        # Notification service
│   │   └── cache_service.py               # Cache service (Redis)
│   │
│   ├── models/                            # Database + ORM
│   │   ├── __init__.py
│   │   └── models.py                      # SQLAlchemy tables
│   │
│   ├── database/                          # Database configuration
│   │   ├── __init__.py
│   │   ├── db.py                          # SQLAlchemy init
│   │   └── migrations/                    # Alembic migration files
│   │       └── .gitkeep
│   │
│   ├── middleware/                        # Middleware
│   │   ├── __init__.py
│   │   ├── auth.py                        # Authentication middleware
│   │   └── error_handler.py               # Error handling middleware
│   │
│   ├── utils/                             # Utilities
│   │   ├── __init__.py
│   │   ├── helpers.py                     # Common helper utilities
│   │   ├── validators.py                  # Input validation
│   │   ├── cache.py                       # Caching utilities
│   │   ├── logger.py                      # Logging configuration
│   │   ├── rate_limiter.py                # Rate limiting
│   │   └── security.py                    # Security utilities
│   │
│   └── tests/                             # Backend unit tests
│       ├── __init__.py
│       ├── conftest.py                    # Pytest configuration
│       ├── test_insights.py
│       ├── test_routes.py
│       ├── test_ml.py
│       └── test_report_generation.py
│
├── ml_models/                             # ML Models & Training
│   ├── notebooks/                         # Jupyter notebooks
│   │   └── traffic_prediction.ipynb
│   ├── saved_models/                      # .pkl / .joblib models
│   │   └── .gitkeep
│   ├── preprocessing/                     # Data cleaning scripts
│   │   └── preprocess.py
│   └── training/                          # Training pipeline
│       └── train_model.py
│
├── data/                                  # Raw / processed datasets
│   ├── raw/
│   │   └── .gitkeep
│   └── processed/
│       └── .gitkeep
│
├── scripts/                               # Automation + cron jobs
│   ├── collect_traffic_data.py            # Data scraper / API collector
│   ├── seed_data.py                       # Database seeding
│   ├── backup_db.sh                       # Database backup
│   ├── update_models.py                   # ML model updates
│   ├── setup.sh                           # Setup script (Linux/Mac)
│   └── setup.bat                          # Setup script (Windows)
│
├── frontend/                              # REACT FRONTEND
│   ├── public/
│   │   └── index.html
│   ├── package.json
│   ├── vite.config.js
│   ├── tailwind.config.js
│   ├── postcss.config.js
│   ├── .eslintrc.cjs
│   ├── .gitignore
│   ├── Dockerfile
│   ├── nginx.conf
│   ├── index.css
│   │
│   └── src/
│       ├── App.jsx
│       ├── main.jsx
│       ├── index.css
│       │
│       ├── components/                    # React Components
│       │   ├── MapComponent.jsx           # Interactive map
│       │   ├── HeatmapLayer.jsx           # Heatmap layer
│       │   ├── BusiestHoursChart.jsx      # Busiest hours chart
│       │   ├── RouteComparisonCard.jsx   # Route comparison
│       │   ├── RouteCard.jsx              # Individual route card
│       │   ├── Navbar.jsx                 # Navigation bar
│       │   ├── LoadingSpinner.jsx         # Loading spinner
│       │   ├── ErrorBoundary.jsx          # Error boundary
│       │   ├── TrafficHeatmap.jsx         # Traffic heatmap
│       │   ├── TimeSeriesChart.jsx        # Time series chart
│       │   ├── ReportGenerator.jsx        # Report generator UI
│       │   ├── FilterPanel.jsx            # Filter panel
│       │   ├── StatsCard.jsx              # Statistics card
│       │   ├── DateRangePicker.jsx        # Date range picker
│       │   └── ExportButton.jsx           # Export button
│       │
│       ├── pages/                         # Page Components
│       │   ├── Dashboard.jsx              # Main dashboard
│       │   ├── InsightsPage.jsx           # Insights page
│       │   ├── RoutesPage.jsx             # Routes page
│       │   └── ReportsPage.jsx            # Reports page
│       │
│       ├── layouts/                       # Layout Components
│       │   ├── MainLayout.jsx             # Main layout
│       │   └── DashboardLayout.jsx       # Dashboard layout
│       │
│       ├── context/                       # React Context
│       │   └── GeoContext.jsx             # Geospatial data context
│       │
│       ├── hooks/                         # Custom Hooks
│       │   ├── useTrafficData.js          # Traffic data hook
│       │   ├── useMap.js                  # Map interactions hook
│       │   └── useRoutes.js               # Routes hook
│       │
│       ├── services/                      # API Services
│       │   ├── reportService.js           # Report API calls
│       │   ├── routeService.js            # Route API calls
│       │   └── insightService.js          # Insight API calls
│       │
│       ├── utils/                         # Utilities
│       │   ├── api.js                     # API utility functions
│       │   ├── formatters.js              # Data formatting
│       │   └── constants.js               # Application constants
│       │
│       └── styles/                        # Styles
│           ├── animations.css             # Custom animations
│           └── globals.css                # Global styles
│
├── docs/                                  # Documentation
│   ├── api_documentation.md               # API documentation
│   ├── deployment_steps.md                # Deployment guide
│   ├── requirements_specification.md      # Requirements spec
│   ├── architecture.md                    # System architecture
│   ├── system_design.md                   # System design doc
│   ├── CHANGELOG.md                       # Changelog
│   └── CONTRIBUTING.md                    # Contributing guide
│
├── nginx/                                 # Nginx configuration
│   └── nginx.conf                         # Production nginx config
│
├── reports/                               # Generated reports
│   └── .gitkeep
│
├── .github/                               # GitHub workflows
│   └── workflows/
│       └── ci.yml                         # CI/CD pipeline
│
├── docker-compose.yml                     # Docker Compose config
├── .dockerignore                         # Docker ignore patterns
├── .gitignore                            # Git ignore patterns
├── README.md                              # Main project documentation
├── LICENSE                                # MIT License
└── FILE_STRUCTURE.md                      # This file
```

## Key Features

### Backend
- Flask REST API with modular route structure
- SQLAlchemy ORM with Alembic migrations
- ML model integration for predictions
- Report generation (PDF/CSV)
- Authentication and authorization
- Rate limiting and caching
- Comprehensive error handling

### Frontend
- React with Vite for fast development
- Tailwind CSS for styling
- Framer Motion for animations
- Chart.js/Recharts for data visualization
- Leaflet/Mapbox for interactive maps
- Responsive design
- Modern UI/UX

### ML Models
- Traffic prediction models
- Route optimization algorithms
- Data preprocessing pipelines
- Model training notebooks

### DevOps
- Docker containerization
- Docker Compose for orchestration
- Nginx reverse proxy
- CI/CD with GitHub Actions
- Database migrations
- Automated backups

### Documentation
- API documentation
- Deployment guides
- Architecture diagrams
- Contributing guidelines


# Quick Start Guide

## Prerequisites
- Python 3.11+
- Node.js 18+
- PostgreSQL 15+
- Docker & Docker Compose (optional, for containerized deployment)

## Local Development Setup

### 1. Backend Setup

```bash
cd backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Copy environment file
cp .env.example .env

# Edit .env with your configuration
# - Add database URL
# - Add API keys (TomTom, Google Maps)
# - Set secret keys

# Initialize database
flask db init
flask db migrate -m "Initial migration"
flask db upgrade

# Run the server
python app.py
# Or with Flask CLI:
flask run
```

Backend will run on `http://localhost:5000`

### 2. Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Edit .env with your configuration
# - Add API base URL
# - Add Mapbox token

# Run development server
npm run dev
```

Frontend will run on `http://localhost:5173`

### 3. Docker Setup (Production-like)

```bash
# From project root
docker-compose up -d

# This will start:
# - PostgreSQL database
# - Backend API
# - Frontend
# - Nginx reverse proxy
```

## Project Structure Overview

```
geosense-project/
├── backend/          # Flask API server
├── frontend/         # React application
├── ml_models/        # ML training and models
├── data/             # Data storage
├── scripts/          # Utility scripts
└── docs/             # Documentation
```

## Key Features Implementation Order

### Phase 1: Core Backend
1. Database models (`models/models.py`)
2. Basic routes (`routes/insights.py`, `routes/routing.py`)
3. Routing engine (`services/routing_engine.py`)
4. Traffic API integration (`services/traffic_api.py`)

### Phase 2: Core Frontend
1. App setup (`App.jsx`, `main.jsx`)
2. Map component (`components/MapComponent.jsx`)
3. Dashboard (`pages/Dashboard.jsx`)
4. Route comparison UI (`components/RouteComparisonCard.jsx`)

### Phase 3: Advanced Features
1. ML predictions (`services/ml_predictor.py`)
2. Report generation (`services/report_generator.py`)
3. Charts and visualizations (`components/BusiestHoursChart.jsx`)
4. Animations and UI polish

### Phase 4: Production
1. Docker configuration
2. Nginx setup
3. CI/CD pipeline
4. Testing and optimization

## Testing

### Backend Tests
```bash
cd backend
pytest
```

### Frontend Tests
```bash
cd frontend
npm test
```

## Building for Production

### Backend
```bash
cd backend
gunicorn -w 4 -b 0.0.0.0:5000 wsgi:app
```

### Frontend
```bash
cd frontend
npm run build
# Output in dist/ directory
```

## Common Commands

### Database Migrations
```bash
# Create migration
flask db migrate -m "Description"

# Apply migration
flask db upgrade

# Rollback
flask db downgrade
```

### ML Model Training
```bash
cd ml_models/training
python train_model.py
```

### Data Collection
```bash
cd scripts
python collect_traffic_data.py
```

## Troubleshooting

### Backend Issues
- Check database connection in `.env`
- Verify all API keys are set
- Check Flask logs for errors

### Frontend Issues
- Clear `node_modules` and reinstall
- Check API base URL in `.env`
- Verify CORS settings in backend

### Docker Issues
- Check container logs: `docker-compose logs`
- Verify ports are not in use
- Check Docker daemon is running

## Next Steps

1. Review `FILE_STRUCTURE.md` for complete file structure
2. Read `PROJECT_SUMMARY.md` for feature overview
3. Check `docs/` for detailed documentation
4. Start implementing files in order of priority

## Support

- Check `docs/` directory for detailed documentation
- Review API documentation in `docs/api_documentation.md`
- See deployment guide in `docs/deployment_steps.md`


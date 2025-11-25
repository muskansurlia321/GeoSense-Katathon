# GeoSense: Area Insights from Movement and Traffic Data

A comprehensive platform for analyzing location-based data including POIs, routes, traffic, and mobility patterns to generate insights about urban areas.

## Features

- **Traffic Insights**: Analyze busiest hours, quiet zones, and mobility patterns
- **Route Comparison**: Compare fastest, cheapest, and eco-friendly routes
- **Interactive Maps**: Heatmaps and predictive analytics
- **Report Generation**: Generate PDF/CSV reports for government, researchers, and civil engineers
- **Real-time Analytics**: Live traffic data integration
- **ML Predictions**: Predictive analytics for traffic patterns

## Tech Stack

- **Backend**: Python, Flask, SQLAlchemy, PostgreSQL
- **Frontend**: React, Vite, Leaflet/Mapbox, Chart.js, Framer Motion
- **ML**: scikit-learn, pandas, numpy
- **Deployment**: Docker, Nginx, Gunicorn

## Project Structure

See the detailed file structure in the repository.

## Quick Start

### Backend Setup
```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

### Frontend Setup
```bash
cd frontend
npm install
npm run dev
```

### Docker Deployment
```bash
docker-compose up -d
```

## Environment Variables

Copy `.env.example` to `.env` and fill in your API keys and database credentials.

## Documentation

See `docs/` directory for detailed documentation.

## License

MIT


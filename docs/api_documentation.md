# API Documentation

## Base URL
`http://localhost:5000/api`

## Endpoints

### Insights
- `GET /api/insights/traffic` - Get traffic insights
- `GET /api/insights/busiest-hours` - Get busiest hours data
- `GET /api/insights/quiet-zones` - Get quiet zones data

### Routes
- `POST /api/routes/compare` - Compare routes (fastest, cheapest, eco-friendly)
- `GET /api/routes/:routeId` - Get route details

### Reports
- `POST /api/reports/generate` - Generate PDF/CSV report
- `GET /api/reports/:reportId` - Download report


# Deployment Steps

## Production Deployment Guide

### Prerequisites
- Docker and Docker Compose
- PostgreSQL database
- API keys for traffic services

### Steps

1. **Environment Setup**
   - Copy `.env.example` to `.env` in both backend and frontend
   - Fill in all required environment variables

2. **Database Setup**
   - Run migrations: `flask db upgrade`

3. **Build and Deploy**
   - `docker-compose up -d`

4. **Verify**
   - Check backend: `http://your-domain:5000/health`
   - Check frontend: `http://your-domain`


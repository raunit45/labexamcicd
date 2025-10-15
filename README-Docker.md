# Hospital Management System - Docker Setup

This document provides instructions for running the Hospital Management System using Docker containers.

## Prerequisites

- Docker Desktop installed and running
- Docker Compose installed
- Git (for cloning the repository)

## Quick Start

### 1. Clone the Repository
```bash
git clone <repository-url>
cd hospital-management-system
```

### 2. Run with Docker Compose
```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down
```

### 3. Access the Application

- **Frontend**: http://localhost (Port 80)
- **Backend API**: http://localhost:8081
- **MySQL Database**: localhost:3306

## Services

### Backend (Spring Boot)
- **Port**: 8081
- **Database**: MySQL
- **Health Check**: http://localhost:8081/actuator/health

### Frontend (React + Nginx)
- **Port**: 80
- **Build**: Production build with Nginx
- **API Proxy**: Routes `/api/*` to backend

### Database (MySQL 8.0)
- **Port**: 3306
- **Database**: hospital
- **Username**: hospital_user
- **Password**: hospital_password

## Development

### Building Individual Services

```bash
# Build backend
cd backend/hospital-backend-jenkins
docker build -t hospital-backend .

# Build frontend
cd frontend/hospital-frontend
docker build -t hospital-frontend .
```

### Running Tests

```bash
# Run test environment
docker-compose -f docker-compose.test.yml up --build

# Run tests and cleanup
docker-compose -f docker-compose.test.yml up --build --abort-on-container-exit
docker-compose -f docker-compose.test.yml down
```

## Environment Variables

### Backend
- `SPRING_DATASOURCE_URL`: Database connection URL
- `SPRING_DATASOURCE_USERNAME`: Database username
- `SPRING_DATASOURCE_PASSWORD`: Database password

### Database
- `MYSQL_ROOT_PASSWORD`: Root password
- `MYSQL_DATABASE`: Database name
- `MYSQL_USER`: Application user
- `MYSQL_PASSWORD`: Application password

## Troubleshooting

### Check Container Status
```bash
docker-compose ps
```

### View Container Logs
```bash
# All services
docker-compose logs

# Specific service
docker-compose logs backend
docker-compose logs frontend
docker-compose logs mysql
```

### Restart Services
```bash
# Restart all
docker-compose restart

# Restart specific service
docker-compose restart backend
```

### Clean Up
```bash
# Stop and remove containers
docker-compose down

# Remove volumes (WARNING: This will delete all data)
docker-compose down -v

# Remove images
docker-compose down --rmi all
```

## Production Deployment

### Using Jenkins Pipeline
1. Configure Jenkins with Docker support
2. Set up Docker registry credentials
3. Update `DOCKER_REGISTRY` in Jenkinsfile
4. Run the pipeline

### Manual Deployment
1. Build and push images to registry
2. Update docker-compose.yml with production settings
3. Deploy using docker-compose

## API Endpoints

- `POST /api/auth/signup` - User registration
- `POST /api/auth/login` - User login
- `GET /api/actuator/health` - Health check

## Database Schema

The application automatically creates the following tables:
- `users` - User accounts with username, email, and password

## Security Notes

- Change default passwords in production
- Use environment variables for sensitive data
- Enable HTTPS in production
- Configure proper firewall rules

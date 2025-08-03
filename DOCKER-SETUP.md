# Docker Compose Setup for Java Spring Microservices

This project now includes comprehensive Docker Compose configurations for all microservices.

## Quick Start

### Start All Services
```bash
# Using the convenience script (Windows)
.\start-all.bat

# Using the convenience script (Linux/Mac)
./start-all.sh

# Or directly with Docker Compose
docker-compose up --build -d
```

### Stop All Services
```bash
# Using the convenience script (Windows)
.\stop-all.bat

# Using the convenience script (Linux/Mac)
./stop-all.sh

# Or directly with Docker Compose
docker-compose down -v
```

## Service Endpoints

| Service | HTTP Port | Additional Ports | Database Port |
|---------|-----------|------------------|---------------|
| API Gateway | 4004 | Debug: 5009 | - |
| Auth Service | 4005 | Debug: 5005 | 5433 |
| Patient Service | 4000 | Debug: 5006 | 5432 |
| Billing Service | 4001 | gRPC: 9001, Debug: 5007 | 5434 |
| Analytics Service | 4002 | Debug: 5008 | 5435 |

## Infrastructure Services

- **Kafka**: localhost:9092
- **Zookeeper**: localhost:2181
- **PostgreSQL Databases**: Multiple instances on ports 5432-5435

## Docker Compose Files

### Main Compose File
- `docker-compose.yml` - Complete setup with all services and infrastructure

### Individual Service Compose Files
Each service has its own `docker-compose.yml` for isolated development:

- `auth-service/docker-compose.yml` - Auth service with its database
- `patient-service/docker-compose.yml` - Patient service with database and Kafka
- `billing-service/docker-compose.yml` - Billing service with database
- `analytics-service/docker-compose.yml` - Analytics service with database and Kafka
- `api-gateway/docker-compose.yml` - API Gateway (standalone)

## Development Features

### Debug Support
All services include Java debug ports:
- Auth Service: 5005
- Patient Service: 5006  
- Billing Service: 5007
- Analytics Service: 5008
- API Gateway: 5009

### Environment Variables
Each service is configured with appropriate environment variables for:
- Database connections
- Kafka configuration
- Debug settings
- Service-specific configurations

### Persistent Data
Database volumes are configured for data persistence:
- `patient_db_data`
- `auth_db_data`
- `billing_db_data`
- `analytics_db_data`

## Usage Examples

### Run Individual Services
```bash
# Start only patient service with its dependencies
cd patient-service
docker-compose up --build -d

# Start only auth service
cd auth-service
docker-compose up --build -d
```

### View Logs
```bash
# View all service logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f patient-service
```

### Scale Services
```bash
# Scale a specific service
docker-compose up --scale patient-service=2 -d
```

### Rebuild Specific Service
```bash
# Rebuild and restart a single service
docker-compose up --build -d patient-service
```

## Network Configuration

All services communicate through a custom bridge network `microservices-network`, ensuring:
- Service discovery by container name
- Isolated network communication
- Proper service dependencies

## Troubleshooting

### Port Conflicts
If you encounter port conflicts, modify the port mappings in `docker-compose.yml`:
```yaml
ports:
  - "NEW_HOST_PORT:CONTAINER_PORT"
```

### Memory Issues
For systems with limited memory, you can run services individually or reduce the number of services:
```bash
# Start only core services
docker-compose up auth-service patient-service api-gateway -d
```

### Database Connection Issues
Ensure databases are fully started before services:
```bash
# Start databases first
docker-compose up -d patient-service-db auth-service-db

# Wait a moment, then start services
docker-compose up -d auth-service patient-service
```

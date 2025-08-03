#!/bin/bash

# Build and start all services
echo "Building and starting all microservices..."
docker-compose up --build -d

echo "Waiting for services to be ready..."
sleep 30

echo "Services status:"
docker-compose ps

echo ""
echo "Service endpoints:"
echo "- API Gateway: http://localhost:4004"
echo "- Auth Service: http://localhost:4005"
echo "- Patient Service: http://localhost:4000"
echo "- Billing Service: http://localhost:4001 (HTTP), localhost:9001 (gRPC)"
echo "- Analytics Service: http://localhost:4002"
echo ""
echo "Infrastructure:"
echo "- Kafka: localhost:9092"
echo "- Patient DB: localhost:5432"
echo "- Auth DB: localhost:5433"
echo "- Billing DB: localhost:5434"
echo "- Analytics DB: localhost:5435"
echo ""
echo "Debug ports:"
echo "- Auth Service: 5005"
echo "- Patient Service: 5006"
echo "- Billing Service: 5007"
echo "- Analytics Service: 5008"
echo "- API Gateway: 5009"

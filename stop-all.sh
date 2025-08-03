#!/bin/bash

echo "Stopping all services..."
docker-compose down

echo "Removing all containers, networks, and volumes..."
docker-compose down -v --remove-orphans

echo "Cleaning up unused Docker resources..."
docker system prune -f

echo "All services stopped and cleaned up."

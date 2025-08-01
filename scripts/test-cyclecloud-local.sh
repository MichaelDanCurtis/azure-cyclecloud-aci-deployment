#!/bin/bash

# Test Azure CycleCloud Container Locally
# This script tests the Microsoft CycleCloud container image locally

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

CONTAINER_NAME="cyclecloud-test"
CYCLECLOUD_IMAGE="mcr.microsoft.com/hpc/azure-cyclecloud"

echo -e "${GREEN}🧪 Testing Azure CycleCloud container locally...${NC}"

# Check if Docker is running
if ! docker info &> /dev/null; then
    echo -e "${RED}❌ Docker is not running. Please start Docker first.${NC}"
    exit 1
fi

# Stop and remove existing container if it exists
if docker ps -a --format "table {{.Names}}" | grep -q "^${CONTAINER_NAME}$"; then
    echo -e "${YELLOW}🛑 Stopping existing container...${NC}"
    docker stop $CONTAINER_NAME || true
    docker rm $CONTAINER_NAME || true
fi

# Pull the latest CycleCloud image
echo -e "${BLUE}📥 Pulling Azure CycleCloud container image...${NC}"
docker pull $CYCLECLOUD_IMAGE

# Run CycleCloud container
echo -e "${GREEN}🚀 Starting Azure CycleCloud container...${NC}"
docker run -d \
    --name $CONTAINER_NAME \
    -p 8080:80 \
    -p 8443:443 \
    -e "JAVA_HEAP_SIZE=1024" \
    $CYCLECLOUD_IMAGE

# Wait for container to start
echo -e "${YELLOW}⏳ Waiting for CycleCloud to initialize (this may take 1-2 minutes)...${NC}"
sleep 30

# Check container status
if docker ps --filter "name=$CONTAINER_NAME" --filter "status=running" | grep -q $CONTAINER_NAME; then
    echo -e "${GREEN}✅ Azure CycleCloud is running successfully!${NC}"
    echo -e "${GREEN}📱 HTTP URL: http://localhost:8080${NC}"
    echo -e "${GREEN}🔒 HTTPS URL: https://localhost:8443${NC}"
    echo -e "${YELLOW}⚠️  Note: HTTPS may show a security warning (self-signed certificate)${NC}"
    echo -e "${BLUE}📚 Open your browser and navigate to the URL above to access CycleCloud${NC}"
    echo ""
    echo -e "${GREEN}🔧 To stop the container: docker stop $CONTAINER_NAME${NC}"
    echo -e "${GREEN}🗑️  To remove the container: docker rm $CONTAINER_NAME${NC}"
    echo ""
    echo -e "${BLUE}📊 Container logs: docker logs $CONTAINER_NAME${NC}"
else
    echo -e "${RED}❌ Failed to start CycleCloud container${NC}"
    echo -e "${YELLOW}📊 Check container logs:${NC}"
    docker logs $CONTAINER_NAME
    exit 1
fi

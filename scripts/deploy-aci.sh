#!/bin/bash

# Azure CycleCloud Container Instances Deployment Script
# This script deploys Microsoft Azure CycleCloud using the official container image

set -e

# Configuration
RESOURCE_GROUP=${RESOURCE_GROUP:-"rg-cyclecloud-aci"}
LOCATION=${LOCATION:-"East US"}
CONTAINER_GROUP_NAME=${CONTAINER_GROUP_NAME:-"cg-cyclecloud"}
STORAGE_ACCOUNT_NAME=${STORAGE_ACCOUNT_NAME:-"stcycleclouddata$(date +%s)"}
FILE_SHARE_NAME=${FILE_SHARE_NAME:-"cyclecloud-data"}
DNS_NAME_LABEL=${DNS_NAME_LABEL:-"cyclecloud-$(date +%s)"}

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Starting Azure CycleCloud deployment...${NC}"
echo -e "${BLUE}Using Microsoft's official CycleCloud container: mcr.microsoft.com/hpc/azure-cyclecloud${NC}"

# Check if Azure CLI is installed
if ! command -v az &> /dev/null; then
    echo -e "${RED}❌ Azure CLI is not installed. Please install it first.${NC}"
    exit 1
fi

# Check if logged in to Azure
if ! az account show &> /dev/null; then
    echo -e "${YELLOW}⚠️  Not logged in to Azure. Please run 'az login' first.${NC}"
    exit 1
fi

# Create resource group if it doesn't exist
echo -e "${GREEN}📁 Checking resource group...${NC}"
if ! az group show --name $RESOURCE_GROUP &> /dev/null; then
    echo -e "${GREEN}🆕 Creating resource group: $RESOURCE_GROUP${NC}"
    az group create --name $RESOURCE_GROUP --location "$LOCATION"
else
    echo -e "${GREEN}✅ Resource group $RESOURCE_GROUP already exists${NC}"
fi

# Create storage account and file share
echo -e "${GREEN}💾 Setting up persistent storage...${NC}"
if ! az storage account show --name $STORAGE_ACCOUNT_NAME --resource-group $RESOURCE_GROUP &> /dev/null; then
    echo -e "${GREEN}🆕 Creating storage account: $STORAGE_ACCOUNT_NAME${NC}"
    az storage account create \
        --name $STORAGE_ACCOUNT_NAME \
        --resource-group $RESOURCE_GROUP \
        --location "$LOCATION" \
        --sku Standard_LRS \
        --kind StorageV2
else
    echo -e "${GREEN}✅ Storage account $STORAGE_ACCOUNT_NAME already exists${NC}"
fi

# Get storage account key
echo -e "${GREEN}🔑 Getting storage account key...${NC}"
STORAGE_KEY=$(az storage account keys list \
    --account-name $STORAGE_ACCOUNT_NAME \
    --resource-group $RESOURCE_GROUP \
    --query '[0].value' --output tsv)

# Create file share
if ! az storage share show --name $FILE_SHARE_NAME --account-name $STORAGE_ACCOUNT_NAME --account-key "$STORAGE_KEY" &> /dev/null; then
    echo -e "${GREEN}🆕 Creating file share: $FILE_SHARE_NAME${NC}"
    az storage share create \
        --name $FILE_SHARE_NAME \
        --account-name $STORAGE_ACCOUNT_NAME \
        --account-key "$STORAGE_KEY" \
        --quota 100
else
    echo -e "${GREEN}✅ File share $FILE_SHARE_NAME already exists${NC}"
fi
# Deploy using ARM template
echo -e "${GREEN}🚀 Deploying Azure CycleCloud to Container Instances...${NC}"
az deployment group create \
    --resource-group $RESOURCE_GROUP \
    --template-file azure-templates/aci-template.json \
    --parameters \
        containerGroupName=$CONTAINER_GROUP_NAME \
        dnsNameLabel=$DNS_NAME_LABEL \
        storageAccountName=$STORAGE_ACCOUNT_NAME \
        storageAccountKey="$STORAGE_KEY" \
        fileShareName=$FILE_SHARE_NAME

# Get deployment details
echo -e "${GREEN}📊 Getting deployment details...${NC}"
CONTAINER_IP=$(az container show --resource-group $RESOURCE_GROUP --name $CONTAINER_GROUP_NAME --query ipAddress.ip --output tsv)
CONTAINER_FQDN=$(az container show --resource-group $RESOURCE_GROUP --name $CONTAINER_GROUP_NAME --query ipAddress.fqdn --output tsv)

echo -e "${GREEN}🎉 Azure CycleCloud deployment completed successfully!${NC}"
echo -e "${GREEN}📍 Container IP: $CONTAINER_IP${NC}"
echo -e "${GREEN}🌐 Container FQDN: $CONTAINER_FQDN${NC}"
echo -e "${GREEN}📱 HTTP URL: http://$CONTAINER_FQDN${NC}"
echo -e "${GREEN}🔒 HTTPS URL: https://$CONTAINER_FQDN${NC}"
echo -e "${YELLOW}⏳ Please wait 2-3 minutes for CycleCloud to fully initialize before accessing the web interface.${NC}"
echo -e "${BLUE}📚 Access the CycleCloud web interface to complete initial setup and configuration.${NC}"

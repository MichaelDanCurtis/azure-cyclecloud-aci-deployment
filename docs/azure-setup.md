# Azure Setup Guide

This guide will help you set up the necessary Azure resources for deploying your containerized application to Azure Container Instances.

## Prerequisites

- Azure CLI installed and logged in
- An active Azure subscription
- Appropriate permissions to create resources

## Step 1: Create Resource Group

```bash
az group create \
  --name rg-cyclecloud-aci \
  --location "East US"
```

## Step 2: Create Azure Container Registry

```bash
az acr create \
  --resource-group rg-cyclecloud-aci \
  --name your-acr-name \
  --sku Basic \
  --admin-enabled true
```

Replace `your-acr-name` with a unique name for your container registry.

## Step 3: Get ACR Credentials

```bash
az acr credential show --name your-acr-name
```

Save the username and password for GitHub secrets configuration.

## Step 4: Create Service Principal for GitHub Actions

```bash
az ad sp create-for-rbac \
  --name "cyclecloud-github-actions" \
  --role contributor \
  --scopes /subscriptions/{subscription-id}/resourceGroups/rg-cyclecloud-aci \
  --sdk-auth
```

Replace `{subscription-id}` with your Azure subscription ID. Save the entire JSON output for GitHub secrets.

## Step 5: Configure GitHub Secrets

In your GitHub repository, go to Settings > Secrets and variables > Actions, and add:

- `AZURE_CREDENTIALS`: The JSON output from step 4
- `ACR_USERNAME`: The username from step 3
- `ACR_PASSWORD`: The password from step 3

## Step 6: Update Configuration

Update the following files with your specific values:

### `.github/workflows/deploy-to-aci.yml`
- `REGISTRY_NAME`: Your ACR name
- `RESOURCE_GROUP`: Your resource group name
- `CONTAINER_GROUP_NAME`: Your desired container group name

### `scripts/deploy-aci.sh`
- `ACR_NAME`: Your ACR name
- `RESOURCE_GROUP`: Your resource group name

## Step 7: Test Deployment

Push your code to the main branch to trigger the GitHub Actions workflow, or run the deployment script manually:

```bash
./scripts/deploy-aci.sh
```

## Additional Configuration

### Custom Domain (Optional)

If you want to use a custom domain:

1. Create a DNS zone in Azure
2. Add a CNAME record pointing to your container instance FQDN
3. Update your application configuration

### SSL Certificate (Optional)

For HTTPS support, consider using:
- Azure Application Gateway with SSL termination
- Azure Front Door with custom certificates
- Let's Encrypt with automatic renewal

### Monitoring and Logging

Set up monitoring with:
- Azure Monitor for metrics and alerts
- Azure Log Analytics for centralized logging
- Application Insights for application performance monitoring

## Troubleshooting

### Common Issues

1. **ACR Access Denied**: Ensure the service principal has AcrPull role
2. **Resource Creation Failed**: Check subscription limits and quotas
3. **Container Start Failed**: Review container logs for application errors

### Useful Commands

```bash
# Check container status
az container show --resource-group rg-cyclecloud-aci --name your-container-group

# View container logs
az container logs --resource-group rg-cyclecloud-aci --name your-container-group

# Restart container
az container restart --resource-group rg-cyclecloud-aci --name your-container-group
```

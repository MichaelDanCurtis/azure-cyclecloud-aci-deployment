# Azure CycleCloud Container Deployment

Deploy Microsoft's Azure CycleCloud HPC cluster management platform using Azure Container Instances (ACI) with automated GitHub Actions CI/CD pipeline.

## 🚀 What This Project Does

This project deploys the **actual Azure CycleCloud server** (the HPC cluster management platform) using:
- **Microsoft's Official CycleCloud Container**: `mcr.microsoft.com/hpc/azure-cyclecloud`
- **Azure Container Instances**: Serverless container deployment
- **Persistent Storage**: Azure File Share for data persistence
- **CI/CD Pipeline**: Automated deployment with GitHub Actions
- **SSL Support**: Automatic SSL certificate generation

## 📋 Prerequisites

- Azure CLI installed and configured
- Azure subscription with appropriate permissions
- Docker installed locally (for testing)
- GitHub account for CI/CD

## 🔧 CycleCloud Requirements

- **Memory**: Minimum 4GB (8GB recommended)
- **CPU**: 2+ cores recommended
- **Storage**: Persistent Azure File Share for data
- **Ports**: 80 (HTTP) and 443 (HTTPS)
- **Java Heap**: Set to half of container memory

## 🎯 Quick Start

### 1. Clone and Setup

```bash
git clone <your-repo-url>
cd CycleCloudContainer
npm install
```

### 2. Environment Configuration

Copy the example environment file and configure your values:

```bash
cp .env.example .env
```

Update the following variables in `.env`:
- `ACR_NAME`: Your Azure Container Registry name
- `RESOURCE_GROUP`: Azure resource group name
- `AZURE_SUBSCRIPTION_ID`: Your Azure subscription ID

### 3. Azure Resources Setup

Create Azure Container Registry:

```bash
az acr create \
  --resource-group your-resource-group \
  --name your-acr-name \
  --sku Basic \
  --admin-enabled true
```

### 4. GitHub Secrets Configuration

Add the following secrets to your GitHub repository:

- `AZURE_CREDENTIALS`: Azure service principal JSON
- `ACR_USERNAME`: Azure Container Registry username
- `ACR_PASSWORD`: Azure Container Registry password

#### Creating Azure Credentials

```bash
az ad sp create-for-rbac \
  --name "cyclecloud-github-actions" \
  --role contributor \
  --scopes /subscriptions/{subscription-id}/resourceGroups/{resource-group} \
  --sdk-auth
```

## 🐳 Local Development

### Run with Node.js
```bash
npm run dev
```

### Run with Docker
```bash
# Build and run with Docker
npm run docker:build
npm run docker:run

# Or use Docker Compose
npm run docker:compose
```

The application will be available at `http://localhost:3000`

## ☁️ Azure Deployment

### Manual Deployment

Use the provided deployment script:

```bash
./scripts/deploy-aci.sh
```

### Automated Deployment

Push to main branch to trigger GitHub Actions workflow:

```bash
git add .
git commit -m "Deploy to Azure ACI"
git push origin main
```

## 📚 API Endpoints

- `GET /` - Welcome message and app info
- `GET /health` - Health check endpoint
- `GET /api/status` - Service status information

## 🏗️ Project Structure

```
├── .github/
│   ├── workflows/
│   │   └── deploy-to-aci.yml    # GitHub Actions workflow
│   └── copilot-instructions.md  # Copilot customization
├── azure-templates/
│   └── aci-template.json        # ARM template for ACI
├── scripts/
│   └── deploy-aci.sh           # Deployment script
├── src/
│   └── app.js                  # Main application file
├── Dockerfile                  # Container definition
├── docker-compose.yml         # Local development setup
├── package.json               # Node.js dependencies
└── README.md                  # This file
```

## 🔒 Security Considerations

- Environment variables for sensitive configuration
- Helmet.js for security headers
- CORS configuration
- Azure service principal with minimal permissions
- Container image security scanning (recommended)

## 📊 Monitoring and Logs

View container logs in Azure:

```bash
az container logs \
  --resource-group your-resource-group \
  --name your-container-group
```

Monitor container metrics:

```bash
az monitor metrics list \
  --resource /subscriptions/{subscription}/resourceGroups/{rg}/providers/Microsoft.ContainerInstance/containerGroups/{name} \
  --metric CPUUsage,MemoryUsage
```

## 🛠️ Troubleshooting

### Common Issues

1. **Container fails to start**: Check container logs
2. **Build fails**: Verify Docker syntax and dependencies
3. **Deployment fails**: Check Azure credentials and permissions
4. **Network issues**: Verify security groups and networking

### Debug Commands

```bash
# Check container status
az container show --resource-group <rg> --name <container-group>

# View container logs
az container logs --resource-group <rg> --name <container-group>

# Execute command in container
az container exec --resource-group <rg> --name <container-group> --exec-command "/bin/sh"
```

## 🚀 Next Steps

- [ ] Set up Application Insights for monitoring
- [ ] Implement auto-scaling with Azure Container Apps
- [ ] Add database integration
- [ ] Set up staging environment
- [ ] Implement blue-green deployment
- [ ] Add comprehensive testing suite

## 📝 License

MIT License - see LICENSE file for details

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

---

For more information about Azure Container Instances, visit the [official documentation](https://docs.microsoft.com/en-us/azure/container-instances/).

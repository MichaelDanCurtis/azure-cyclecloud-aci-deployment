# Azure CycleCloud ACI Deployment Package

## 📦 Package Contents

This zip package contains a complete Azure CycleCloud deployment solution using Azure Container Instances (ACI) with GitHub Actions CI/CD.

### 🗂️ Directory Structure

```
Azure-CycleCloud-ACI-Deployment/
├── .github/
│   ├── workflows/
│   │   └── deploy-to-aci.yml        # GitHub Actions CI/CD pipeline
│   └── copilot-instructions.md      # GitHub Copilot customization
├── .vscode/
│   └── tasks.json                   # VS Code tasks for development
├── azure-templates/
│   └── aci-template.json            # ARM template for Azure Container Instances
├── docs/
│   └── azure-setup.md               # Azure setup guide
├── scripts/
│   ├── deploy-aci.sh                # Azure deployment script
│   └── test-cyclecloud-local.sh     # Local testing script
├── src/
│   └── app.js                       # Sample Node.js app (for reference)
├── tests/
│   └── app.test.js                  # Test files
├── .dockerignore                    # Docker ignore file
├── .env.example                     # Environment variables template
├── .gitignore                       # Git ignore file
├── docker-compose.yml               # Docker Compose for local development
├── Dockerfile                       # Docker configuration
├── package.json                     # Node.js package configuration
├── package-lock.json               # Package lock file
└── README.md                        # Project documentation
```

## 🚀 Quick Start

1. **Extract the zip file**
2. **Install Azure CLI** and log in with `az login`
3. **Test locally**: Run `./scripts/test-cyclecloud-local.sh`
4. **Deploy to Azure**: Run `./scripts/deploy-aci.sh`

## 🎯 Key Features

- ✅ **Official Microsoft CycleCloud Container**: Uses `mcr.microsoft.com/hpc/azure-cyclecloud`
- ✅ **Azure Container Instances**: Serverless deployment
- ✅ **Persistent Storage**: Azure File Share for data persistence
- ✅ **GitHub Actions**: Automated CI/CD pipeline
- ✅ **ARM Templates**: Infrastructure as Code
- ✅ **Local Testing**: Docker-based local testing

## 📚 What This Deploys

**Azure CycleCloud** - Microsoft's HPC cluster management platform that provides:
- HPC cluster orchestration and management
- Support for multiple schedulers (Slurm, PBS Pro, LSF, Grid Engine, HTCondor)
- Autoscaling compute resources
- Template-based cluster deployment
- Web-based management interface

## 🌐 Access URLs

**Local Testing:**
- HTTP: http://localhost:8080
- HTTPS: https://localhost:8443

**Azure Deployment:**
- Will be provided after deployment completes

## 📋 Prerequisites

- Azure CLI installed
- Docker installed (for local testing)
- Azure subscription with appropriate permissions
- GitHub account (for CI/CD)

## 📞 Support

See `docs/azure-setup.md` for detailed setup instructions and troubleshooting.

---
Created: August 1, 2025
Version: 1.0.0

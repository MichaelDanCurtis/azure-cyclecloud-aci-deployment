<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

# CycleCloud Container Project Instructions

This is an Azure Container Instances (ACI) deployment project with GitHub Actions CI/CD pipeline.

## Project Context
- **Technology Stack**: Node.js, Express.js, Docker, Azure Container Instances
- **Deployment**: GitHub Actions workflow for automated CI/CD
- **Infrastructure**: Azure Resource Manager (ARM) templates
- **Container Registry**: Azure Container Registry (ACR)

## Code Style and Patterns
- Use modern JavaScript (ES6+) with Node.js best practices
- Follow RESTful API conventions for endpoints
- Implement proper error handling and logging
- Use environment variables for configuration
- Include health checks and monitoring endpoints

## Azure Specific Guidelines
- Use ARM templates for infrastructure as code
- Follow Azure naming conventions for resources
- Implement proper security practices for container deployments
- Use Azure Container Registry for image storage
- Configure proper resource limits and scaling

## Docker Best Practices
- Use multi-stage builds when possible
- Minimize image size with alpine base images
- Include health checks in Dockerfiles
- Follow security best practices for container images
- Use .dockerignore to exclude unnecessary files

## GitHub Actions Workflow
- Use secure secrets management for Azure credentials
- Implement proper caching for faster builds
- Include proper error handling and rollback strategies
- Use semantic versioning for container tags
- Implement security scanning for container images

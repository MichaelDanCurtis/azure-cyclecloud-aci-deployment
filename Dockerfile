# Multi-stage build for Azure CycleCloud management container
FROM node:18-alpine AS builder

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install all dependencies (including dev dependencies for build)
RUN npm ci

# Copy application code
COPY . .

# Production stage
FROM node:18-alpine AS production

# Install curl for health checks and other utilities
RUN apk add --no-cache curl

# Create non-root user for security
RUN addgroup -g 1001 -S cyclecloud && \
    adduser -S cyclecloud -u 1001 -G cyclecloud

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install only production dependencies
RUN npm ci --only=production && npm cache clean --force

# Copy application code from builder stage
COPY --from=builder /app/src ./src

# Change ownership to non-root user
RUN chown -R cyclecloud:cyclecloud /app

# Switch to non-root user
USER cyclecloud

# Expose port
EXPOSE 3000

# Add labels for better container management
LABEL maintainer="Azure CycleCloud Team"
LABEL version="1.0.0"
LABEL description="Azure CycleCloud HPC cluster management container"
LABEL org.opencontainers.image.source="https://github.com/your-org/cyclecloud-container"

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/health || exit 1

# Start application
CMD ["npm", "start"]

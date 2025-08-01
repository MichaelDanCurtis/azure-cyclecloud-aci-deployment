const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Health check endpoint
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'healthy',
    timestamp: new Date().toISOString(),
    uptime: process.uptime(),
    environment: process.env.NODE_ENV || 'development'
  });
});

// Root endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'Azure CycleCloud Management Container',
    description: 'HPC cluster orchestration and management platform for Azure',
    version: '1.0.0',
    features: [
      'HPC cluster management',
      'Autoscaling compute resources',
      'Scheduler integration (Slurm, PBS Pro, LSF, Grid Engine, HTCondor)',
      'Template-based cluster deployment',
      'Azure resource orchestration'
    ],
    environment: process.env.NODE_ENV || 'development',
    timestamp: new Date().toISOString()
  });
});

// API routes
app.get('/api/status', (req, res) => {
  res.json({
    status: 'running',
    service: 'cyclecloud-management-container',
    platform: 'Azure CycleCloud',
    capabilities: [
      'cluster-management',
      'hpc-orchestration',
      'autoscaling',
      'scheduler-integration'
    ],
    timestamp: new Date().toISOString()
  });
});

// CycleCloud specific endpoints
app.get('/api/clusters', (req, res) => {
  res.json({
    message: 'CycleCloud cluster management endpoint',
    available_schedulers: ['Slurm', 'PBS Pro', 'LSF', 'Grid Engine', 'HTCondor'],
    cluster_templates: ['HPC', 'AI/ML', 'Genomics', 'Financial Services'],
    autoscaling: 'enabled',
    timestamp: new Date().toISOString()
  });
});

app.get('/api/compute', (req, res) => {
  res.json({
    message: 'Compute resource management',
    vm_types: ['Standard_HB', 'Standard_HC', 'Standard_ND', 'Standard_NC'],
    scaling: 'automatic',
    max_nodes: process.env.MAX_CLUSTER_NODES || 1000,
    timestamp: new Date().toISOString()
  });
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({
    error: 'Something went wrong!',
    timestamp: new Date().toISOString()
  });
});

// 404 handler
app.use('*', (req, res) => {
  res.status(404).json({
    error: 'Route not found',
    timestamp: new Date().toISOString()
  });
});

// Start server
app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server is running on port ${PORT}`);
  console.log(`Environment: ${process.env.NODE_ENV || 'development'}`);
  console.log(`Health check: http://localhost:${PORT}/health`);
});

module.exports = app;

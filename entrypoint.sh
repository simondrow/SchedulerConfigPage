#!/bin/bash

app_env=${1:-development}

# Define build target (switch to Express app)
build_target="app"

# Default port to 3000 if not provided by environment
PORT_ENV=${PORT:-3000}

# Development environment commands
dev_commands() {
    echo "Running development environment commands..."
    NODE_ENV=development PORT=${PORT_ENV} node "${build_target}.js"
}

# Production environment commands
# ※Compiled before release
prod_commands() {
    echo "Running production environment commands..."
    NODE_ENV=production PORT=${PORT_ENV} node "${build_target}.js"
}

# Check environment variables to determine the running environment
if [ "$app_env" = "production" ] || [ "$app_env" = "prod" ] ; then
    echo "Production environment detected"
    prod_commands
else
    echo "Development environment detected"
    dev_commands
fi

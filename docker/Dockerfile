# VibeConsole Starter Kit - Simple Dockerfile
# This Dockerfile is intentionally simple for learning purposes

FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy frontend files
COPY ../frontend/index.html ./
COPY ../frontend/package.json ./

# Install a simple HTTP server
RUN npm install -g http-server

# Expose port
EXPOSE 8080

# Start the server
CMD ["http-server", "-p", "8080"]

# Multi-stage Dockerfile for StyleVault
# Stage 1: Build frontend
FROM node:18-alpine AS frontend-builder

WORKDIR /app/client
COPY client/package*.json ./
RUN npm install
COPY client/ ./
RUN npm run build

# Stage 2: Backend + serve frontend
FROM node:18-alpine

WORKDIR /app

# Install backend dependencies
COPY server/package*.json ./server/
WORKDIR /app/server
RUN npm install --production

# Copy backend source
COPY server/ ./

# Copy built frontend
COPY --from=frontend-builder /app/client/dist ./public

# Expose port
EXPOSE 5000

# Start the server
CMD ["node", "index.js"]

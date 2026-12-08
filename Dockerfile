
# Stage 1: Build Angular application
FROM node:16-bullseye AS build

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install project dependencies
RUN npm ci

# Copy application source code
COPY . .

# Build Angular application for production
RUN npm run build -- --configuration production


# Stage 2: Serve application using Nginx
FROM nginx:alpine

# Copy custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy Angular production files
COPY --from=build /app/dist/angular-social-network/ /usr/share/nginx/html/

# Expose HTTP port
EXPOSE 80

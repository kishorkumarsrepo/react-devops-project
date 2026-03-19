# Stage 1: Build stage
FROM node:18-alpine AS build
WORKDIR /app

# Copy only package files first to leverage Docker cache
COPY package*.json ./
RUN npm install

# Copy the rest of the code and build the React app
COPY . .
RUN npm run build

# Stage 2: Production stage
# Using a lightweight Nginx server instead of 'serve' for better performance
FROM nginx:stable-alpine

# Copy the build output from the first stage to Nginx's html folder
COPY --from=build /app/build /usr/share/nginx/html

# Expose port 80 (standard for Nginx)
EXPOSE 80

# Nginx starts automatically, no CMD needed for standard setups

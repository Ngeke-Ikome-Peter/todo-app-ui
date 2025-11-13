# ===========================
# Stage 1 — Build the Angular frontend
# ===========================
FROM node:18-alpine AS build

WORKDIR /app

# Copy only package files and install dependencies
COPY package*.json ./
RUN npm ci

# Copy the rest of the source code
COPY . .

# Build the app for production
RUN npm run build -- --configuration production

# ===========================
# Stage 2 — Serve with Nginx
# ===========================
FROM nginx:alpine

# Copy the built files from the previous stage
COPY --from=build /app/dist/todo-app-ui /usr/share/nginx/html

# Remove default Nginx configuration and add a simple one (optional)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]

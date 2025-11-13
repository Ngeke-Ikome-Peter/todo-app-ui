# ===========================
# Stage 1 — Build the app
# ===========================
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy package files and install ONLY production deps
COPY package*.json ./
RUN npm ci --omit=dev

# Copy the rest of the app
COPY . .

# ===========================
# Stage 2 — Run the app
# ===========================
FROM node:18-alpine

WORKDIR /app

# Copy production node_modules and app files from build stage
COPY --from=build /app ./

# Expose application port
EXPOSE 8080

# Start the app
CMD ["npm", "start"]

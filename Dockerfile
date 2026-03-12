# Use official Node runtime
FROM node:20-alpine

# Create app directory
WORKDIR /app

# Copy dependency files first (better caching)
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy application source
COPY . .

# App runs on this port
EXPOSE 3000

# Start the application
CMD ["node", "server.js"]
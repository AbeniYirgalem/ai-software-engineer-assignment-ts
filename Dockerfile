# Use a lightweight Node.js image
FROM node:20-alpine 

# Set working directory
WORKDIR /app

# Copy package.json and tsconfig.json
COPY package.json tsconfig.json ./

# Install dependencies
RUN npm install

# Copy source code and tests
COPY src/ ./src
COPY tests/ ./tests

# Run tests by default when container starts
CMD ["npm", "test"]

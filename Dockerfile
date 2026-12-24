# always remember do not use single stage Dockerfile in production.
# DevBoard Fundamentals - UI Only
FROM node:20-alpine

# Create a dedicated non-root user (running as root inside a container is a security risk)
RUN addgroup -S app && adduser -S -G app app

# All files live under /app
WORKDIR /app

# npm ci installs the exact versions from package-lock.json
COPY package*.json ./
RUN npm ci

# Now copy rest of source and build the production bundle into dist
COPY . .
RUN npm run build

# Give non-root user ownership of /app, then switch to it
RUN chown -R app:app /app
USER app

# The preview server listens on this port (document it for tooling/humans)
EXPOSE 4173

# Start the application
CMD ["npm", "run", "preview", "--", "--host", "0.0.0.0", "--port", "4173"]


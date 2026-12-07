# Small official Node.js image (Alpine based)
FROM node:22-alpine
WORKDIR /usr/src/app
# Install only the production dependencies first, so this layer is cached
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force
# Then copy the application code
COPY . .
# Do not run as root
USER node
EXPOSE 8080
CMD ["node", "index.js"]

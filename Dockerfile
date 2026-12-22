FROM node:24-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY src ./src
COPY config.example.yaml ./

# Writable logs directory for the non-root runtime user
RUN mkdir -p /app/logs && chown node:node /app/logs

ENV NODE_ENV=production
ENV CONFIG_PATH=/app/config.yaml

USER 1000:1000

# No init shim is needed: the app spawns no child processes and handles SIGINT/SIGTERM itself.
CMD ["node", "src/index.js"]

# Build context is the repo root (see docker-compose.yml)
FROM node:20-alpine
WORKDIR /app
COPY backend/package.json ./backend/
RUN cd backend && npm install --omit=dev
COPY backend ./backend
COPY frontend ./frontend
WORKDIR /app/backend
EXPOSE 8080
CMD ["node", "src/server.js"]

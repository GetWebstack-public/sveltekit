FROM node:20-alpine
WORKDIR /app
COPY package.json ./
RUN npm install
COPY svelte.config.js vite.config.ts ./
COPY src ./src
EXPOSE 5173
ENV HOST=0.0.0.0
CMD ["npx", "vite", "dev", "--host", "0.0.0.0", "--port", "5173"]

FROM n8nio/n8n:latest

USER root

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY index.js .
COPY entrypoint.js .

ENV GENERIC_TIMEZONE=Asia/Kolkata

EXPOSE 5678
EXPOSE 3000

CMD ["node", "entrypoint.js"]
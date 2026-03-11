FROM n8nio/n8n:latest

USER root

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY index.js .

ENV GENERIC_TIMEZONE=Asia/Kolkata

EXPOSE 5678
EXPOSE 3000

CMD ["sh", "-c", "node index.js & n8n"]
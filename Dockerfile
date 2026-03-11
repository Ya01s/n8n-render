FROM n8nio/n8n:latest

USER root

RUN apk add --no-cache busybox

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY index.js .

EXPOSE 5678
EXPOSE 3000

CMD ["sh", "-c", "node index.js & n8n"]
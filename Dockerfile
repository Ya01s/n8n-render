FROM n8nio/n8n:latest

USER root

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY index.js .

ENV N8N_HOST=your-domain.com
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=https
ENV WEBHOOK_URL=https://n8n.roboticsclubsrmcem.in
ENV GENERIC_TIMEZONE=Asia/Kolkata
ENV N8N_BASIC_AUTH_ACTIVE=true
ENV N8N_BASIC_AUTH_USER=admin
ENV N8N_BASIC_AUTH_PASSWORD=strongpassword
ENV PORT=3000

EXPOSE 5678
EXPOSE 3000

CMD [ "sh", "-c", 'node index.js & n8n' ]
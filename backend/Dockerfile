FROM node:22-alpine

RUN npm install -g npm@latest

WORKDIR /app

COPY package*.json ./

RUN npm install --omit=dev

COPY . .

RUN chown -R node:node /app

USER node

EXPOSE 5000

CMD ["node", "server.js"]
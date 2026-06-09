FROM node:18-alpine
EXPOSE 3000
RUN mkdir -p /usr/src/node-app && chown -R node:node /usr/src/node-app

WORKDIR /usr/src/node-app

COPY package.json yarn.lock ./

USER root

RUN npm install && chown -R node:node /usr/src/node-app

USER node
COPY --chown=node:node . .

CMD ["npm", "run", "dev"]
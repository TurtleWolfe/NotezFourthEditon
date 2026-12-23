# Container recipe for running Notez locally. Node 14 matches this code's age (ES modules flag, sqlite3 5.0).
FROM node:14-bullseye
WORKDIR /usr/src/app
COPY package.json package-lock.json ./
RUN npm ci
COPY --chown=node:node . .
# The app writes its note stores here, so run as the unprivileged "node" user that owns this folder.
RUN chown node:node .
USER node
EXPOSE 3000
CMD ["npm", "run", "start-fs"]

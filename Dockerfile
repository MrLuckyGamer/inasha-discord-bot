FROM node:24.24.0-alpine
WORKDIR /app
RUN chown node:node /app
USER node
COPY --chown=node:node package.json yarn.lock* ./
RUN yarn install --production --frozen-lockfile || yarn install --production
COPY --chown=node:node . .
CMD ["node", "index.js"]

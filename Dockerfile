# Coolify build: compile the Vite application with the pinned Node 26 LTS
# toolchain, then serve only the generated production files with Node.
FROM node:26.15.0-alpine3.25@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e AS build

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --ignore-scripts --no-audit --no-fund

COPY . .
RUN npm run build

FROM node:26.15.0-alpine3.25@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e

WORKDIR /app
ENV NODE_ENV=production
ENV PORT=8080
ENV PUBLIC_ORIGIN=https://www.bsc70linz.at

COPY --chown=node:node --from=build /app/dist ./dist
COPY --chown=node:node server/coolify.mjs ./server/coolify.mjs

EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:8080/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

USER node
CMD ["node", "server/coolify.mjs"]

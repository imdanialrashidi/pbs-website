# The Iranian registry mirror keeps builds working from networks where
# Docker Hub is filtered. Override these build arguments to build anywhere.
ARG NODE_IMAGE=docker.iranserver.com/library/node:24-alpine
ARG NGINX_IMAGE=docker.iranserver.com/library/nginx:1.29-alpine

FROM ${NODE_IMAGE} AS build

# The deployment host also runs other production services. A bounded heap keeps
# the Astro build from competing with them for memory.
ENV NODE_OPTIONS=--max-old-space-size=512

WORKDIR /app

# Copy the manifests first so dependency installation stays cached between
# content-only deployments.
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund

COPY . .
RUN npm run verify

FROM ${NGINX_IMAGE} AS runtime

# Keep the image to the static site and one explicit server block.
RUN rm -f /etc/nginx/conf.d/default.conf
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/healthz >/dev/null || exit 1

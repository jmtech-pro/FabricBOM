# FabricBOM — static site served by unprivileged nginx
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Replace the default site config
COPY --chown=nginx:nginx nginx.conf /etc/nginx/conf.d/default.conf

# App files (see .dockerignore for what is excluded)
COPY --chown=nginx:nginx . /usr/share/nginx/html

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/healthz || exit 1

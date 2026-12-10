# nginx stable line (1.30.x) on current Alpine, "slim" = without curl, njs and extra modules
# (we need none of them; sub_filter and realip are built into nginx itself).
# Unprivileged: runs as UID 101 on port 8080, works with a read-only root filesystem.
FROM nginxinc/nginx-unprivileged:1.30-alpine-slim

# Pull in Alpine security fixes released after the base image was built.
USER root
RUN apk upgrade --no-cache
USER 101

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY app /usr/share/nginx/html

EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]

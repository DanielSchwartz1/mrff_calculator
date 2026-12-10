# Official nginx image, stable line (1.30.x), "slim" = without curl, njs and extra modules
# (sub_filter and realip, which we use, are built into nginx itself).
# The official image gets nginx security releases quickly; nginxinc/nginx-unprivileged lagged weeks behind.
FROM nginx:1.30-alpine-slim

# Pull in Alpine security fixes released after the base image was built.
RUN apk upgrade --no-cache

# Own main config: non-root, pid + temp files in /tmp, logs to stdout/stderr.
COPY nginx/nginx.conf   /etc/nginx/nginx.conf
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY app                /usr/share/nginx/html

# Run as the image's built-in "nginx" user (UID 101), listening on 8080.
USER 101
EXPOSE 8080

# Start nginx directly (skips the image's entrypoint scripts, which try to edit config
# files and would only print warnings on a read-only filesystem).
ENTRYPOINT ["nginx", "-g", "daemon off;"]
CMD []

FROM nginx:stable

RUN apt-get update \
    && apt-get install -y --no-install-recommends iputils-ping curl \
    && rm -rf /var/lib/apt/lists/*

RUN printf '%s\n' \
    'events {}' \
    'stream {' \
    '    server {' \
    '        listen 8080;' \
    '        proxy_pass webserver:80;' \
    '    }' \
    '}' > /etc/nginx/nginx.conf

EXPOSE 8080

FROM nginx:alpine

# Remover config default
RUN rm -rf /etc/nginx/conf.d/default.conf /usr/share/nginx/html/*

# Copiar site
COPY index.html /usr/share/nginx/html/index.html

# Config nginx servindo em :80 (Coolify detecta automaticamente)
COPY nginx-docker.conf /etc/nginx/conf.d/default.conf

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1/healthz || exit 1

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
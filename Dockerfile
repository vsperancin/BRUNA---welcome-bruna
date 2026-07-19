# Dockerfile do site de boas-vindas Bruna
# Imagem leve baseada em nginx alpine

FROM nginx:1.28-alpine

# Metadata
LABEL maintainer="Bruna <bruna@vs2b.com.br>" \
      version="1.0.0" \
      description="Site HTML5 cinematográfico de boas-vindas - IA local da Bruna"

# Remover config default do nginx
RUN rm -rf /etc/nginx/conf.d/default.conf /usr/share/nginx/html/*

# Copiar site
COPY index.html /usr/share/nginx/html/index.html

# Config nginx customizada (servir HTML estático)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8080/healthz || exit 1

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
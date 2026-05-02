# Dockerfile — Padaria Imigrante
# Servir o site estático com Nginx Alpine (imagem enxuta, ~25MB).

FROM nginx:1.27-alpine

LABEL maintainer="Padaria Imigrante <contato@padariaimigrante.com.br>"
LABEL description="Site institucional da Padaria Imigrante - Vera Cruz/RS"

# Configuração customizada do nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Conteúdo do site
COPY index.html  /usr/share/nginx/html/index.html
COPY styles.css  /usr/share/nginx/html/styles.css
COPY script.js   /usr/share/nginx/html/script.js
COPY logo.png    /usr/share/nginx/html/logo.png

# Healthcheck simples
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

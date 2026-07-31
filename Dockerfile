# Start from a small, official Nginx image
FROM nginx:alpine

# Copy our webpage into the folder Nginx serves files from
COPY index.html /usr/share/nginx/html/index.html

# Tell Docker the container listens on port 80
EXPOSE 80

# Simple health check: Nginx should respond on port 80
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

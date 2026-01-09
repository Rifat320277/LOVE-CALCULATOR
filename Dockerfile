FROM nginx:alpine
COPY --chown=nginx:nginx . /usr/share/nginx/html

# Replace default nginx site configuration with our optimized config
COPY default.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

# Basic healthcheck: ensure index exists
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
	CMD ["/bin/sh", "-c", "[ -f /usr/share/nginx/html/index.html ] || exit 1"]
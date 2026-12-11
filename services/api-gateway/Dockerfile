FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/templates/default.conf.template
ENV PORT=8080 IDENTITY_SERVICE_URL=http://identity-customer-service:8081 PRODUCT_SERVICE_URL=http://product-service:8082 FD_SERVICE_URL=http://fd-account-service:8083 FRONTEND_ALLOWED_ORIGINS=http://localhost:4200 NGINX_ENTRYPOINT_LOCAL_RESOLVERS=1

EXPOSE 8080

HEALTHCHECK --interval=5s --timeout=3s --retries=12 --start-period=5s \
  CMD wget -q -O - "http://127.0.0.1:${PORT}/gateway/health" | grep -q UP || exit 1

CMD ["nginx", "-g", "daemon off;"]

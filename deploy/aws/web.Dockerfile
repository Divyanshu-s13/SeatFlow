FROM node:22-alpine AS build
WORKDIR /app
COPY client/package*.json ./
RUN npm ci
COPY client/ ./
ENV VITE_API_BASE_URL=/api
ENV VITE_WS_URL=
ENV VITE_ENABLE_DEMO_LOGIN=false
RUN npm run build

FROM nginx:stable-alpine
COPY --from=build /app/dist /usr/share/nginx/html
COPY deploy/aws/nginx.conf.template /etc/nginx/templates/default.conf.template
EXPOSE 80

# Stage 1: Build React
FROM node:18 AS build_front
WORKDIR /app/front
COPY front/package*.json ./
RUN npm install
COPY front ./
RUN npm run build

# Stage 2: Backend
FROM python:3.12-slim AS backend
WORKDIR /app
COPY back/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY back ./back
COPY --from=build_front /app/front/build ./front_build

# Stage 3: Final image
FROM nginx:alpine
WORKDIR /app

# Устанавливаем python и supervisor
RUN apk add --no-cache python3 py3-pip bash supervisor

# Копируем backend и фронт
COPY --from=backend /app/back /app/back
COPY --from=backend /app/front_build /usr/share/nginx/html

# Копируем конфиги
COPY nginx.conf /etc/nginx/nginx.conf
COPY supervisord.conf /etc/supervisord.conf

EXPOSE 80

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]
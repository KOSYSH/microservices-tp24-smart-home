FROM docker.io/library/node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --no-audit --no-fund
COPY . ./
RUN npm run build

FROM docker.io/library/nginx:latest
COPY --from=build /app/dist/smart-home /usr/share/nginx/html
EXPOSE 80

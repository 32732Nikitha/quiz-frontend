# Stage 1: Build the React app
FROM node:18-alpine AS build
WORKDIR /app
COPY package.json .
COPY package-lock.json .
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Serve with Nginx on Port 8080
FROM nginx:1.23-alpine

# Copy the built app
COPY --from=build /app/dist /usr/share/nginx/html

# Create a custom Nginx config to run on port 8080
RUN echo "server { \
      listen 8080; \
      location / { \
        root /usr/share/nginx/html; \
        index index.html index.htm; \
        try_files \$uri \$uri/ /index.html; \
      } \
    }" > /etc/nginx/conf.d/default.conf
    
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
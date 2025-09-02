# Stage 1: Base Image
FROM nginx:alpine

# Stage 2: Set Working Directory
WORKDIR /usr/share/nginx/html

# Stage 3: Remove default nginx static assets
RUN rm -rf ./*

# Stage 4: Copy project files into the container
COPY . .

# Stage 5: Expose port 80 for HTTP traffic
EXPOSE 80

# Stage 6: Start Nginx server
CMD ["nginx", "-g", "daemon off;"]


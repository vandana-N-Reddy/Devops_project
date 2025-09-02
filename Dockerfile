# Use lightweight Nginx to serve static files
FROM nginx:alpine

# Remove default Nginx static site
RUN rm -rf /usr/share/nginx/html/*

# Copy our static site
COPY . /usr/share/nginx/html

# Expose port 80 (Nginx default)
EXPOSE 80

# Nginx already has a default CMD in the base image

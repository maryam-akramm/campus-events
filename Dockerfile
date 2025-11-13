# Build stage: only needed if you want to build inside image (we will build locally with Parcel)
# We'll assume Parcel already produced /dist

FROM nginx:alpine
LABEL maintainer="teamlead@example.com"

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy built site
COPY src/dist/ /usr/share/nginx/html/


# Expose port
EXPOSE 80

# Start nginx (default)
CMD ["nginx", "-g", "daemon off;"]

# Use an official Dart SDK image as a parent image
FROM dart:2.18.0 as builder

# Set the working directory in the container
WORKDIR /app

# Copy the pubspec.yaml and pubspec.lock files to the working directory
COPY pubspec.yaml pubspec.lock ./

# Download all dependencies
RUN flutter pub get

# Copy the rest of the application code to the working directory
COPY . .

# Build the Flutter web app
RUN flutter build web --release

# Use a lightweight Nginx image as the final runtime environment
FROM nginx:alpine as runner

# Remove default Nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy the built Flutter web app to the Nginx directory
COPY --from=builder /app/build/web /usr/share/nginx/html

# Expose port 80 for HTTP traffic
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
# -------------------------
# Build stage
# -------------------------
FROM dart:stable AS build

WORKDIR /src
COPY . ./

# Install Flutter via FVM and build Flutter Web in release mode
RUN dart pub global activate fvm \
    && fvm install \
    && fvm flutter pub get \
    && fvm flutter build web --release

# -------------------------
# Runtime stage
# -------------------------
FROM nginx:alpine AS runtime

# Remove default nginx config
RUN rm /etc/nginx/conf.d/default.conf

# Copy custom nginx config
COPY ./nginx.conf /etc/nginx/conf.d/default.conf

# Copy built Flutter web app
COPY --from=build /src/build/web /usr/share/nginx/html

# Expose HTTP port
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

FROM php:8.4-cli

# Install system dependencies & PHP extensions
RUN apt-get update && apt-get install -y \
    git curl unzip libpng-dev libonig-dev libxml2-dev libsqlite3-dev sqlite3 \
    && docker-php-ext-install pdo_sqlite mbstring exif pcntl bcmath gd

# Copy modern Node.js & npm (v22)
COPY --from=node:22-slim /usr/local/bin /usr/local/bin
COPY --from=node:22-slim /usr/local/lib/node_modules /usr/local/lib/node_modules

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app
COPY . .

# Install PHP & JS dependencies and build frontend
RUN composer install --no-dev --optimize-autoloader
RUN npm install && npm run build

# Ensure SQLite database exists
RUN touch database/database.sqlite

# Expose port and start Laravel
EXPOSE 8000
CMD php artisan migrate --force --seed && php artisan serve --host=0.0.0.0 --port=${PORT:-8000}
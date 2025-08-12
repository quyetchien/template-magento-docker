FROM php:8.2-fpm

# Cài các gói hệ thống bắt buộc
RUN apt-get update && apt-get install -y \
    apt-transport-https \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libicu-dev \
    libxml2-dev \
    libxslt-dev \
    libzip-dev \
    libcurl4-openssl-dev \
    libonig-dev \
    git vim unzip cron \
    --no-install-recommends \
    && rm -r /var/lib/apt/lists/*

# Cấu hình & cài GD
RUN docker-php-ext-configure gd --enable-shared \
    --with-jpeg=/usr/include/ \
    --with-freetype=/usr/include/freetype2/freetype \
    && docker-php-ext-install -j$(nproc) gd

# Cài các extension cần cho Magento 2.4.8
RUN docker-php-ext-configure intl \
    && docker-php-ext-install -j$(nproc) \
    intl \
    opcache \
    bcmath \
    pdo_mysql \
    soap \
    xsl \
    zip \
    sockets \
    curl \
    mbstring \
    simplexml \
    fileinfo \
    ftp

# Cài Composer (v2)
RUN curl -sS https://getcomposer.org/installer | php \
    && mv composer.phar /usr/local/bin/composer

# Tạo user "magento" để dev
RUN useradd -m -s /bin/bash magento \
    && usermod -a -G www-data magento

# Sử dụng php.ini-development làm mặc định
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# Thêm custom ini nếu có
ADD ./php-custom.ini $PHP_INI_DIR/conf.d/

# Default CMD
CMD ["php-fpm"]

EXPOSE 9000

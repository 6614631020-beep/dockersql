FROM php:8.4-apache

# 1. ติดตั้ง PHP Extensions และเครื่องมือที่จำเป็นสำหรับ Laravel
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libzip-dev \
    zip \
    unzip \
    git \
    curl \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install pdo_mysql gd zip bcmath

# 2. เปิดใช้งาน Apache mod_rewrite เพื่อให้ Routing ของ Laravel ทำงานได้
RUN a2enmod rewrite

# 3. เปลี่ยน DocumentRoot ของ Apache ไปที่โฟลเดอร์ /public ของ Laravel
ENV APACHE_DOCUMENT_ROOT /var/www/html/public
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/sites-available/*.conf
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/apache2.conf /etc/apache2/conf-available/*.conf

# 4. ตั้งค่าสิทธิ์โฟลเดอร์สำหรับ Laravel
RUN chown -R www-data:www-data /var/www/html

# 5. ทำงานที่ตำแหน่งโฟลเดอร์โปรเจกต์
WORKDIR /var/www/html

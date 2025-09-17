#!/bin/bash

# Script to create a new Apache2 virtual host
# Usage: sudo ./add-apache-site.sh

read -p "Enter domain name (example.com): " domain
read -p "Enter root directory [/var/www/$domain]: " rootdir

# Set default root dir if empty
if [ -z "$rootdir" ]; then
    rootdir="/var/www/$domain"
fi

config_file="/etc/apache2/sites-available/$domain.conf"

# Create root directory if not exists
if [ ! -d "$rootdir" ]; then
    echo "Creating root directory: $rootdir"
    mkdir -p "$rootdir"
    chown -R www-data:www-data "$rootdir"
fi

# Create a sample index.html
if [ ! -f "$rootdir/index.html" ]; then
    echo "<h1>Welcome to $domain</h1>" > "$rootdir/index.html"
fi

# Create Apache virtual host config
if [ -f "$config_file" ]; then
    echo "Config file $config_file already exists!"
    exit 1
fi

cat > "$config_file" <<EOL
<VirtualHost *:80>
    ServerName $domain
    ServerAlias www.$domain

    DocumentRoot $rootdir

    <Directory $rootdir>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>

    ErrorLog \${APACHE_LOG_DIR}/${domain}_error.log
    CustomLog \${APACHE_LOG_DIR}/${domain}_access.log combined
</VirtualHost>
EOL

# Enable site
a2ensite "$domain.conf"

# Test Apache config
apache2ctl configtest
if [ $? -eq 0 ]; then
    systemctl reload apache2
    echo "Site $domain added and Apache reloaded!"
else
    echo "Apache config test failed. Check your config."
fi


#!/bin/bash

set -e

echo "================================"
echo "Starting Nginx Installation"
echo "================================"

# Update packages
sudo apt-get update -y

# Install Nginx
sudo apt-get install nginx -y

# Start Nginx
sudo systemctl start nginx

# Enable Nginx
sudo systemctl enable nginx

# Create custom index page
echo "<h1>Nginx Installed Successfully using Terraform!</h1>" | sudo tee /var/www/html/index.html

# Verify Nginx
sudo systemctl status nginx --no-pager

echo "================================"
echo "Nginx Installation Completed"
echo "================================"

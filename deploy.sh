#!/bin/bash
# =============================================================================
# Hotel Deployment Script - Can Serena Boutique Hotel
# =============================================================================
# Usage: sudo ./deploy.sh
# =============================================================================

set -e

echo "🚀 Deploying Can Serena Hotel Website..."

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Please run as root (sudo ./deploy.sh)${NC}"
    exit 1
fi

# 1. Copy Nginx config
echo -e "${YELLOW}[1/5] Copying Nginx configuration...${NC}"
cp /home/simple/hotel/nginx/hotel.studiomeyer.io.conf /etc/nginx/sites-available/

# 2. Enable site
echo -e "${YELLOW}[2/5] Enabling site...${NC}"
ln -sf /etc/nginx/sites-available/hotel.studiomeyer.io.conf /etc/nginx/sites-enabled/

# 3. Check if SSL cert exists, if not create it
echo -e "${YELLOW}[3/5] Checking SSL certificate...${NC}"
if [ ! -d "/etc/letsencrypt/live/hotel.studiomeyer.io" ]; then
    echo -e "${YELLOW}Creating SSL certificate for hotel.studiomeyer.io...${NC}"

    # Update config to use existing studiomeyer.io cert temporarily or run certbot
    certbot certonly --nginx -d hotel.studiomeyer.io --non-interactive --agree-tos --email admin@studiomeyer.io || {
        echo -e "${YELLOW}Certbot nginx plugin failed, trying webroot...${NC}"
        certbot certonly --webroot -w /var/www/html -d hotel.studiomeyer.io --non-interactive --agree-tos --email admin@studiomeyer.io
    }
fi

# 4. Update SSL cert path in config
echo -e "${YELLOW}[4/5] Updating SSL certificate paths...${NC}"
sed -i 's|/etc/letsencrypt/live/studiomeyer.io/|/etc/letsencrypt/live/hotel.studiomeyer.io/|g' /etc/nginx/sites-available/hotel.studiomeyer.io.conf

# 5. Test and Reload Nginx
echo -e "${YELLOW}[5/5] Testing and reloading Nginx...${NC}"
nginx -t && systemctl reload nginx

echo ""
echo -e "${GREEN}✅ Deployment complete!${NC}"
echo ""
echo "The hotel website is now available at:"
echo "  https://hotel.studiomeyer.io"
echo ""
echo "iFrame Embedding enabled for:"
echo "  - studiomeyer.io"
echo "  - *.studiomeyer.io (all subdomains)"
echo ""
echo "PM2 Status:"
su - simple -c "pm2 list | grep hotel" 2>/dev/null || pm2 list | grep hotel

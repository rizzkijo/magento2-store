#!/bin/bash
clear
echo "Setup Static Content Deploy"
rm -rf pub/static/*
php bin/magento setup:static-content:deploy -f -t RizzkiJo/rizztheme en_US id_ID
rm -rf var/di var/generation/
echo "Cache Flush"
php bin/magento cache:flush
chmod -R 777 var pub/static generated

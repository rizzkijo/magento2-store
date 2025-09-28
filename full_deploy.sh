#!/bin/bash
clear
echo "Maintenance Mode On"
php bin/magento maintenance:enable
php bin/magento setup:upgrade
echo "Maintenance Mode Off"
php bin/magento maintenance:disable
echo "Setup Di Compile"
rm -rf var/di var/generation/ var/page_cache/ var/report/ var/view_preprocessed var/cache/ var/tmp/
php bin/magento setup:di:compile
echo "Setup Static Content Deploy"
rm -rf pub/static/*
php bin/magento setup:static-content:deploy -f
rm -rf var/di var/generation/
echo "Cache Flush"
php bin/magento cache:flush
chmod -R 777 var pub/static generated

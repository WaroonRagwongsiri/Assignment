#!/usr/bin/env bash
set -e
docker compose run --rm -T certbot renew --force-renewal
docker exec nginx nginx -s reload

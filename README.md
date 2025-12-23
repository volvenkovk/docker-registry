Run registry

chmod +x /opt/docker-registry/registry-gc.sh

crontab -e

0 3 * * * /opt/docker-registry/registry-gc.sh >> /var/log/registry-gc.log 2>&1

test: /opt/docker-registry/registry-gc.sh
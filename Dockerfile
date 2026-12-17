# The 8.6.0 tag is rebuilt daily, so it's pinned by digest (the 12-17 build). 8.7.0 is the dev line.
FROM openemr/openemr:8.6.0@sha256:3c43c7f42c9a63abee1d452f20d73df0c07e3191d0fe7cfbcd91a1d2e7821c3a

# Pristine copy of sites/ — the entrypoint seeds Railway's empty volume
# from it on first boot (Railway volumes don't auto-copy image content).
RUN cp -a /var/www/localhost/htdocs/openemr/sites /openemr-sites-dist

# The image's MariaDB 11.4+ client verifies the server's certificate by default, and MySQL's
# own certificate is self-signed, so its readiness check never passes. Traffic stays on
# Railway's private network.
RUN printf '[client-mariadb]\nskip-ssl-verify-server-cert\n' > /etc/my.cnf.d/railway-mysql.cnf

COPY --chmod=0755 railway-entrypoint.sh /railway-entrypoint.sh

ENTRYPOINT ["/railway-entrypoint.sh"]

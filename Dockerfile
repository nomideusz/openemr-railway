FROM openemr/openemr:8.5.0

# Pristine copy of sites/ — the entrypoint seeds Railway's empty volume
# from it on first boot (Railway volumes don't auto-copy image content).
RUN cp -a /var/www/localhost/htdocs/openemr/sites /openemr-sites-dist

# The image's MariaDB 11.4+ client verifies the server's certificate by default, and MySQL's
# own certificate is self-signed, so its readiness check never passes. Traffic stays on
# Railway's private network.
RUN printf '[client-mariadb]\nskip-ssl-verify-server-cert\n' > /etc/my.cnf.d/railway-mysql.cnf

COPY --chmod=0755 railway-entrypoint.sh /railway-entrypoint.sh

ENTRYPOINT ["/railway-entrypoint.sh"]

#!/bin/bash
# Crea la cartella mancante per i log di Apache
mkdir -p /var/www/miq/vmdb/log/apache

# Imposta i permessi corretti (l'utente è "root" o "apache", dipende dall'immagine)
chown -R apache:apache /var/www/miq/vmdb/log/apache 2>/dev/null || \
chown -R root:root /var/www/miq/vmdb/log/apache

# Avvia il processo originale (dumb-init + entrypoint di ManageIQ)
exec "$@"
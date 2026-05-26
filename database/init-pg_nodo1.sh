#!/bin/bash
# Script de inicialización para pg_nodo1
# Crea la base de datos adicional fhir_db para HAPI FHIR Server
set -e

echo "Inicializando pg_nodo1..."

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    -- La base historia_clinica ya fue creada por POSTGRES_DB
    -- Crear base de datos fhir_db para HAPI FHIR Server
    SELECT 'CREATE DATABASE fhir_db OWNER $POSTGRES_USER'
    WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'fhir_db')\gexec
EOSQL

echo "pg_nodo1: fhir_db creada (o ya existía)."

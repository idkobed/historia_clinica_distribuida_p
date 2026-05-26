#!/bin/bash
# Script de inicialización del event_outbox (Outbox Pattern)
# Se ejecuta en pg_nodo1 después del schema principal
set -e

echo "Creando tabla event_outbox para patrón Outbox..."

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    CREATE TABLE IF NOT EXISTS event_outbox (
        id          SERIAL PRIMARY KEY,
        event_id    VARCHAR(64) UNIQUE NOT NULL,
        event_type  VARCHAR(128) NOT NULL,
        source      VARCHAR(128),
        data        JSONB,
        status      VARCHAR(32) DEFAULT 'pending',
        created_at  TIMESTAMP DEFAULT NOW(),
        published_at TIMESTAMP
    );

    CREATE INDEX IF NOT EXISTS idx_event_outbox_status ON event_outbox(status);
    CREATE INDEX IF NOT EXISTS idx_event_outbox_event_type ON event_outbox(event_type);
    CREATE INDEX IF NOT EXISTS idx_event_outbox_created_at ON event_outbox(created_at);

    CREATE TABLE IF NOT EXISTS patients (
        id               VARCHAR(64) PRIMARY KEY,
        sede             VARCHAR(64),
        documento        VARCHAR(64),
        nombres          VARCHAR(128),
        apellidos        VARCHAR(128),
        fecha_nacimiento VARCHAR(64),
        sexo             VARCHAR(64),
        sync_status      VARCHAR(64) DEFAULT 'PENDIENTE_SYNC',
        data             JSONB,
        created_at       TIMESTAMP DEFAULT NOW()
    );

    CREATE TABLE IF NOT EXISTS clinical_records (
        id               SERIAL PRIMARY KEY,
        patient_id       VARCHAR(64),
        sede             VARCHAR(64),
        encounter_data   JSONB,
        observation_data JSONB,
        condition_data   JSONB,
        medication_data  JSONB,
        created_at       TIMESTAMP DEFAULT NOW()
    );
EOSQL

echo "event_outbox, patients y clinical_records creados en pg_nodo1."

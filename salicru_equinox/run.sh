#!/usr/bin/with-contenv bashio

bashio::log.info "Salicru EQUINOX: iniciando run.sh"
bashio::log.info "Salicru EQUINOX: obteniendo configuración MQTT..."

MQTT_CONFIG="$(bashio::services mqtt)"

if [ -z "${MQTT_CONFIG}" ] || [ "${MQTT_CONFIG}" = "null" ]; then
    bashio::log.error "Supervisor no ha proporcionado la configuración MQTT."
    exit 1
fi

export MQTT_HOST="$(bashio::services mqtt 'host')"
export MQTT_PORT="$(bashio::services mqtt 'port')"
export MQTT_USER="$(bashio::services mqtt 'username')"
export MQTT_PASSWORD="$(bashio::services mqtt 'password')"

if [ -z "${MQTT_HOST}" ] || [ -z "${MQTT_PORT}" ]; then
    bashio::log.error "Faltan host o puerto en la configuración MQTT."
    exit 1
fi

bashio::log.info "Salicru EQUINOX: MQTT configurado en ${MQTT_HOST}:${MQTT_PORT}"
bashio::log.info "Salicru EQUINOX: iniciando Python..."

exec /opt/venv/bin/python -u /app/run.py

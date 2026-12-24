#!/usr/bin/with-contenv bashio

bashio::log.info "Salicru EQUINOX: diagnóstico de Supervisor y MQTT"

bashio::log.info "Comprobando token de Supervisor..."
if [ -z "${SUPERVISOR_TOKEN}" ]; then
    bashio::log.error "SUPERVISOR_TOKEN no está disponible."
    exit 1
fi

bashio::log.info "Token disponible."

bashio::log.info "Consultando servicios registrados..."
SERVICES="$(bashio::api.supervisor GET /services)"
bashio::log.info "Respuesta de /services:"
bashio::log.info "${SERVICES}"

bashio::log.info "Consultando servicio MQTT..."
MQTT_CONFIG="$(bashio::api.supervisor GET /services/mqtt)"
bashio::log.info "Respuesta de /services/mqtt:"
bashio::log.info "${MQTT_CONFIG}"

bashio::log.info "Fin del diagnóstico."
sleep 300

#!/usr/bin/env bash

set -euo pipefail

DEFAULT_INFRA="--storage --observability"
DEFAULT_SERVICE="authz,admin-hub,watchtower,reporting,mavs-engine,ingestion,chat-server,mcp-server"

INFRA_RUN=${1:-DEFAULT_INFRA}
SERVICE_RUN=${2:-DEFAULT_SERVICE}

infra-start $INFRA_RUN
service-start $SERVICE_RUN

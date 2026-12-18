mkcdir() {
  mkdir -p "$1" && cd "$1"
}

remind_me() {
  remind -hq "$REMIND_DIR"
}

tmux-watch() {
  SESSION="logs"

  if [[ -z "$1" ]]; then
    echo "Expected a directory as first arguement" >&2
    return
  fi

  if [[ -z "$2" ]]; then
    echo "Expected a extension as second arguement" >&2
    return
  fi

  # Remove existing session
  if tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux kill-session -t "$SESSION"
  fi

  tmux new-session -d -s "$SESSION"

  DIR=$(realpath "$1")
  EXT="$2"

  for file in "$DIR"/*."$EXT"; do

    if [[ ! -f "$file" ]]; then
      continue
    fi

    base_file=$(basename "$file" ".$EXT")

    name=$(echo $base_file | sed -E "s|.+/(.*)$|\1|")

    tmux new-window -t "$SESSION" -n "$name" \
      "watch -c -n 1 -- tail -n 40 \"$file\""
  done

  tmux attach -t "$SESSION"
}

start-work() {
  DEFAULT_INFRA="--storage --observability"
  DEFAULT_SERVICE="authz,admin-hub,watchtower,reporting,mavs-engine,ingestion,chat-server,mcp-server"

  INFRA_RUN=${1:-"$DEFAULT_INFRA"}
  SERVICE_RUN=${2:-"$DEFAULT_SERVICE"}

  infra-start $INFRA_RUN
  service-start $SERVICE_RUN
}

end-work() {
  service-stop
  infra-stop
}

logs-work() {
  DEFAULT_DIR="$WORK/scripts/dev/logs"
  DEFAULT_EXT="log"

  DIR="${1:-"$DEFAULT_DIR"}"
  EXT="${2:-"$DEFAULT_EXT"}"

  tmux-watch "$DIR" "$EXT"
}

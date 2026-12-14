mkcdir() {
  mkdir -p "$1" && cd "$1"
}

remind_me() {
  remind -n "$REMIND_DIR"
}

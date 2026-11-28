# Start colima the first time `docker` needs it. The idle check in
# docker/colima-idle-stop.sh stops it again once no containers are running.
# Tools that talk to the Docker socket directly (VS Code's container
# extensions, for one) don't go through this, so run `colima start` for those.
docker() {
  if ! colima status > /dev/null 2>&1; then
    echo "Starting colima…" >&2
    colima start || return
  fi
  command docker "$@"
}

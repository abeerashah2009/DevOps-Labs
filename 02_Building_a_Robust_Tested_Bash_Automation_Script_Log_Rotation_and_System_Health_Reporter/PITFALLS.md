# Strict-mode pitfalls verified in this project

- ((i++)) returns failure when the old value is 0; use i=$((i + 1)).
- local x=$(cmd) hides the command substitution exit status; declare first, then assign.
- cmd | head under pipefail can return 141 (SIGPIPE); use awk 'NR<=n'.
- set -e is ignored inside functions called from ||, &&, if and while contexts.
- Traps run between commands; always put timeouts on network calls.
- NUL-delimited find and xargs protect filenames containing spaces.
- flock releases locks automatically when the owning process exits.

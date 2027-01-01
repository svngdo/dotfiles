#!/usr/bin/env bash
# Custom Antigravity CLI (agy) status line (responsive 1-line / 2-line)
# Wide:   directory & git │ model name & level │ mode │ ctx & tokens
# Narrow: Line 1: directory & git │ model name & level
#         Line 2: mode │ ctx & tokens
# Usage: /statusline ~/.gemini/antigravity-cli/statusline.sh

set -u

INPUT="$(cat 2>/dev/null || true)"

# ANSI colors
RESET=$'\033[0m'
DIM=$'\033[2m'
BOLD=$'\033[1m'
CYAN=$'\033[36m'
BLUE=$'\033[34m'
MAGENTA=$'\033[35m'
GREEN=$'\033[32m'
YELLOW=$'\033[33m'
RED=$'\033[31m'
WHITE=$'\033[37m'

SEP="${DIM} │ ${RESET}"

MODE=""
MODEL="agy"
EFFORT=""
CWD=""
PROJECT_DIR=""
PCT="0"
CTX_SIZE="0"
IN_TOKENS="0"
OUT_TOKENS="0"
TERM_WIDTH="0"

if [ -n "$INPUT" ] && command -v jq >/dev/null 2>&1; then
  IFS=$'\x1f' read -r MODE MODEL EFFORT CWD PROJECT_DIR PCT CTX_SIZE IN_TOKENS OUT_TOKENS TERM_WIDTH < <(
    printf '%s' "$INPUT" | jq -r '
      def str_or_name(v):
        if (v | type) == "string" then v
        elif (v | type) == "object" then (v.name // v.id // v.mode // "")
        else "" end;
      [
        (([.mode, .agent_mode, .agentMode, .permission_mode, .permissionMode, .approval_mode]
          | map(str_or_name(.)) | map(select(. != "")) | first) // ""),
        (.model.display_name // .model.id // "agy"),
        (.model.effort // .model.thinking_level // ""),
        (.workspace.current_dir // .cwd // ""),
        (.workspace.project_dir // ""),
        ((.context_window.used_percentage // 0) | tonumber | round | tostring),
        ((.context_window.context_window_size // .context_window.total_tokens // 0) | tonumber | floor | tostring),
        ((.context_window.total_input_tokens // 0) | tonumber | floor | tostring),
        ((.context_window.total_output_tokens // 0) | tonumber | floor | tostring),
        ((.terminal_width // .width // .columns // 0) | tonumber | floor | tostring)
      ] | join("\u001f")' 2>/dev/null || printf '\x1fagy\x1f\x1f\x1f\x1f0\x1f0\x1f0\x1f0\x1f0\n'
  )
fi

# Clamp percentage to 0..100
if ! [[ "$PCT" =~ ^[0-9]+$ ]]; then PCT=0; fi
if [ "$PCT" -lt 0 ]; then PCT=0; fi
if [ "$PCT" -gt 100 ]; then PCT=100; fi

# Format compact token counts (e.g. 950, 12.4k, 1M)
fmt_tokens() {
  local n="${1:-0}"
  if ! [[ "$n" =~ ^[0-9]+$ ]]; then
    printf '0'
    return
  fi
  if [ "$n" -ge 1000000 ]; then
    awk -v n="$n" 'BEGIN { s = sprintf("%.1f", n / 1000000); sub(/\.0$/, "", s); printf "%sM", s }'
  elif [ "$n" -ge 1000 ]; then
    awk -v n="$n" 'BEGIN { s = sprintf("%.1f", n / 1000); sub(/\.0$/, "", s); printf "%sk", s }'
  else
    printf '%s' "$n"
  fi
}

# 1. Directory & Git segment
DIR_SEGMENT=""
if [ -n "$CWD" ]; then
  if [ -n "$PROJECT_DIR" ] && [ "$CWD" != "$PROJECT_DIR" ] && [[ "$CWD" == "$PROJECT_DIR"/* ]]; then
    DIR_LABEL="$(basename "$PROJECT_DIR")/${CWD#"$PROJECT_DIR"/}"
  else
    DIR_LABEL="$(basename "$CWD")"
  fi
  DIR_SEGMENT="${BOLD}${BLUE}${DIR_LABEL}${RESET}"

  if [ -d "$CWD" ] && command -v git >/dev/null 2>&1; then
    BRANCH="$(git -C "$CWD" --no-optional-locks symbolic-ref --short HEAD 2>/dev/null ||
      git -C "$CWD" --no-optional-locks rev-parse --short HEAD 2>/dev/null || true)"
    if [ -n "$BRANCH" ]; then
      DIRTY=""
      if ! git -C "$CWD" --no-optional-locks diff --quiet --ignore-submodules 2>/dev/null; then
        DIRTY+="*"
      fi
      if ! git -C "$CWD" --no-optional-locks diff --cached --quiet --ignore-submodules 2>/dev/null; then
        DIRTY+="+"
      fi
      if [ -n "$DIRTY" ]; then
        DIR_SEGMENT+=" ${DIM}(${RESET}${MAGENTA}${BRANCH}${YELLOW}${DIRTY}${RESET}${DIM})${RESET}"
      else
        DIR_SEGMENT+=" ${DIM}(${RESET}${MAGENTA}${BRANCH}${RESET}${DIM})${RESET}"
      fi
    fi
  fi
fi

# 2. Model name & effort level segment
MODEL_SEGMENT="${BOLD}${CYAN}${MODEL}${RESET}"
if [ -n "$EFFORT" ]; then
  MODEL_LOWER="$(printf '%s' "$MODEL" | tr '[:upper:]' '[:lower:]')"
  EFFORT_LOWER="$(printf '%s' "$EFFORT" | tr '[:upper:]' '[:lower:]')"
  if [[ "$MODEL_LOWER" != *"($EFFORT_LOWER)"* ]]; then
    MODEL_SEGMENT+=" ${DIM}(${RESET}${CYAN}${EFFORT}${RESET}${DIM})${RESET}"
  fi
fi

# 3. Mode segment
MODE_SEGMENT=""
if [ -n "$MODE" ]; then
  MODE_LOWER="$(printf '%s' "$MODE" | tr '[:upper:]' '[:lower:]')"
  case "$MODE_LOWER" in
  plan*) MODE_COLOR="${BOLD}${YELLOW}" ;;
  accept* | auto*) MODE_COLOR="${BOLD}${GREEN}" ;;
  turbo* | yolo* | bypass*) MODE_COLOR="${BOLD}${RED}" ;;
  *) MODE_COLOR="${DIM}${WHITE}" ;;
  esac
  MODE_SEGMENT="${MODE_COLOR}${MODE}${RESET}"
fi

# 4. Context window & tokens segment (8-cell compact bar)
BAR_WIDTH=8
FILLED=$(((PCT * BAR_WIDTH + 50) / 100))
if [ "$FILLED" -gt "$BAR_WIDTH" ]; then FILLED=$BAR_WIDTH; fi
EMPTY=$((BAR_WIDTH - FILLED))

BAR_FILLED=""
BAR_EMPTY=""
for ((i = 0; i < FILLED; i++)); do BAR_FILLED+="█"; done
for ((i = 0; i < EMPTY; i++)); do BAR_EMPTY+="░"; done

if [ "$PCT" -ge 85 ]; then
  CTX_COLOR="$RED"
elif [ "$PCT" -ge 60 ]; then
  CTX_COLOR="$YELLOW"
else
  CTX_COLOR="$GREEN"
fi

CTX_SEGMENT="${DIM}ctx${RESET} ${CTX_COLOR}${BAR_FILLED}${DIM}${BAR_EMPTY}${RESET} ${CTX_COLOR}${PCT}%${RESET}"
if [[ "$CTX_SIZE" =~ ^[0-9]+$ ]] && [ "$CTX_SIZE" -gt 0 ]; then
  CTX_SEGMENT+="${DIM}/$(fmt_tokens "$CTX_SIZE")${RESET}"
fi
if [[ "$IN_TOKENS" =~ ^[0-9]+$ ]] && [[ "$OUT_TOKENS" =~ ^[0-9]+$ ]] && [ $((IN_TOKENS + OUT_TOKENS)) -gt 0 ]; then
  CTX_SEGMENT+=" ${DIM}· ↑$(fmt_tokens "$IN_TOKENS") ↓$(fmt_tokens "$OUT_TOKENS")${RESET}"
fi

# Line 1: directory & git │ model & level
LINE1=""
if [ -n "$DIR_SEGMENT" ]; then
  LINE1+="${DIR_SEGMENT}${SEP}"
fi
LINE1+="${MODEL_SEGMENT}"

# Line 2: mode │ ctx & tokens
LINE2=""
if [ -n "$MODE_SEGMENT" ]; then
  LINE2+="${MODE_SEGMENT}${SEP}"
fi
LINE2+="${CTX_SEGMENT}"

SINGLE_LINE="${LINE1}${SEP}${LINE2}"

# Detect terminal width (JSON -> $COLUMNS -> /dev/tty -> tput -> fallback 80)
if ! [[ "$TERM_WIDTH" =~ ^[0-9]+$ ]] || [ "$TERM_WIDTH" -le 0 ]; then
  if [[ "${COLUMNS:-}" =~ ^[0-9]+$ ]] && [ "$COLUMNS" -gt 0 ]; then
    TERM_WIDTH="$COLUMNS"
  else
    TTY_SIZE="$(stty size </dev/tty 2>/dev/null || true)"
    TTY_COLS="${TTY_SIZE##* }"
    if [[ "$TTY_COLS" =~ ^[0-9]+$ ]] && [ "$TTY_COLS" -gt 0 ]; then
      TERM_WIDTH="$TTY_COLS"
    else
      TPUT_COLS="$(tput cols 2>/dev/null || true)"
      if [[ "$TPUT_COLS" =~ ^[0-9]+$ ]] && [ "$TPUT_COLS" -gt 0 ]; then
        TERM_WIDTH="$TPUT_COLS"
      else
        TERM_WIDTH=80
      fi
    fi
  fi
fi

# Measure visible width of single-line output (strip ANSI codes)
PLAIN_SINGLE="$(printf '%s' "$SINGLE_LINE" | sed $'s/\033\\[[0-9;]*m//g')"
VISIBLE_LEN="${#PLAIN_SINGLE}"

if [ $((VISIBLE_LEN + 4)) -le "$TERM_WIDTH" ]; then
  printf '%s\n' "$SINGLE_LINE"
else
  printf '%s\n%s\n' "$LINE1" "$LINE2"
fi
exit 0

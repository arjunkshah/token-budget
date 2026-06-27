# Token Budget - SuperCompress Context Compression Skill
# This skill runs before every LLM call to compress context

token_budget_before() {
  # Get the current context
  local context="$1"
  local question="$2"
  
  # If supercompress is installed, use it
  if command -v supercompress &>/dev/null; then
    local result
    result=$(supercompress --context "$context" --question "$question" --budget "${BUDGET_RATIO:-0.35}" 2>/dev/null)
    echo "$result"
  else
    # Fallback: use Python
    python3 -c "
from supercompress import compress
try:
    result = compress('''$context''', '''$question''')
    print(result['compressed_text'])
except Exception as e:
    print('$context')
" 2>/dev/null || echo "$context"
  fi
}

# Register the hook
export -f token_budget_before

#!/bin/sh

# Generate config.toml from environment variables
cat > /home/perplexica/config.toml << EOF
[GENERAL]
SIMILARITY_MEASURE = "${SIMILARITY_MEASURE:-cosine}"
KEEP_ALIVE = "${KEEP_ALIVE:-5m}"

[MODELS.OPENAI]
API_KEY = "${OPENAI_API_KEY:-}"

[MODELS.GROQ]
API_KEY = "${GROQ_API_KEY:-}"

[MODELS.ANTHROPIC]
API_KEY = "${ANTHROPIC_API_KEY:-}"

[MODELS.GEMINI]
API_KEY = "${GEMINI_API_KEY:-}"

[MODELS.CUSTOM_OPENAI]
API_KEY = "${CUSTOM_OPENAI_API_KEY:-}"
API_URL = "${CUSTOM_OPENAI_API_URL:-}"
MODEL_NAME = "${CUSTOM_OPENAI_MODEL_NAME:-}"

[MODELS.OLLAMA]
API_URL = "${OLLAMA_API_URL:-}"

[MODELS.DEEPSEEK]
API_KEY = "${DEEPSEEK_API_KEY:-}"

[MODELS.AIMLAPI]
API_KEY = "${AIMLAPI_API_KEY:-}"

[MODELS.LM_STUDIO]
API_URL = "${LM_STUDIO_API_URL:-}"

[API_ENDPOINTS]
SEARXNG = "${SEARXNG_API_URL:-http://searxng:8080}"
EOF

echo "Generated config.toml with environment variables"
cat /home/perplexica/config.toml

# Call the original entrypoint
exec ./entrypoint.sh
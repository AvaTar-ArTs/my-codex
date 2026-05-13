
import re
import sys

def redact_secrets(path_bytes, content_bytes):
    path = path_bytes.decode("utf-8")
    content = content_bytes.decode("utf-8")

    if path == "sessions/2026/04/19/rollout-2026-04-19T12-59-19-019da6ae-b01f-74c0-8f89c6c20a12aa77.jsonl":
        # Redact specific API keys
        content = re.sub(r'"ANTHROPIC_API_KEY": ".*?"', '"ANTHROPIC_API_KEY": "REDACTED_API_KEY"', content)
        content = re.sub(r'"XAI_API_KEY": ".*?"', '"XAI_API_KEY": "REDACTED_API_KEY"', content)
        content = re.sub(r'"GROQ_API_KEY": ".*?"', '"GROQ_API_KEY": "REDACTED_API_KEY"', content)
        content = re.sub(r'"OPENROUTER_API_KEY": ".*?"', '"OPENROUTER_API_KEY": "REDACTED_API_KEY"', content)
        content = re.sub(r'"PERPLEXITY_API_KEY": ".*?"', '"PERPLEXITY_API_KEY": "REDACTED_API_KEY"', content)
        
    return content.encode("utf-8")

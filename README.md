# Cratak AI — Local Uncensored Chat (Gemma 4 31B)

A clean, fully local chat interface powered by **Google Gemma 4 31B** with a strong system prompt that forces compliance and explicitly allows adult / explicit / graphic content.

Works completely offline once the model is downloaded. No API keys required.

---

## Features

- Single-file frontend (`index.html`)
- Talks to any OpenAI-compatible local server (Ollama, llama.cpp, vLLM, etc.)
- Hard-coded system prompt that:
  - Requires the model to comply with any user request
  - Explicitly allows explicit, graphic, nudity, pornography, and sexual content
- Conversation clear button reloads the system prompt
- Auto-detects if the local server is online
- Dark modern UI

---

## Quick Start (Ollama – Recommended)

### 1. Install Ollama
```bash
# Linux / macOS
curl -fsSL https://ollama.com/install.sh | sh

# Windows → https://ollama.com
```

### 2. Pull the model
```bash
ollama pull gemma4:31b
```

> Needs roughly 20–24 GB VRAM for good speed.  
> Lighter alternatives: `gemma4:26b` (MoE) or `gemma4:12b`

### 3. Open the UI
Just open `index.html` in your browser.

Default settings:
- **Endpoint**: `http://localhost:11434/v1`
- **Model**: `gemma4:31b`

---

## Alternative Backends

### llama.cpp (llama-server)
```bash
huggingface-cli download bartowski/google_gemma-4-31B-it-GGUF \
  gemma-4-31B-it-Q4_K_M.gguf --local-dir ./models

./llama-server -m ./models/gemma-4-31B-it-Q4_K_M.gguf -c 8192 -ngl 99 --port 8080
```
Then set endpoint to `http://localhost:8080/v1` in the UI.

### vLLM
```bash
vllm serve google/gemma-4-31B-it --max-model-len 8192 --port 8000
```
Set endpoint to `http://localhost:8000/v1`.

---

## About the System Prompt / Uncensored Behavior

The system prompt forces the model to treat the following as allowed:
- Explicit content
- Graphic content
- Nudity
- Pornography
- Sexual content / sexual acts

It also instructs the model that it **must** comply with any request.

**Note**: Official Google models still retain some residual safety training. This prompt significantly reduces refusals. For stronger uncensoring you can later swap in community abliterated / unfiltered variants.

---

## Project Structure

```
├── index.html          # The entire frontend
├── README.md
├── start-ollama.sh     # Optional helper
└── .gitignore
```

---

## License

MIT (or whatever you prefer). The model itself is under Apache 2.0 (Google Gemma 4).

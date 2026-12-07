#!/bin/bash
# Quick helper to start Ollama with Gemma 4 31B

echo "Starting Ollama..."
echo "If the model is not pulled yet, run: ollama pull gemma4:31b"
echo ""
echo "Then open index.html in your browser."
echo "Endpoint should be: http://localhost:11434/v1"
echo "Model name: gemma4:31b"
echo ""

# Just ensure the service is up (Ollama usually runs as a service)
ollama serve &
sleep 1
ollama run gemma4:31b

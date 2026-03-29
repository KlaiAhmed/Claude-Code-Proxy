# Claude Code Proxy (Dockerized)

A Docker container for running the [free-claude-code](https://github.com/Alishahryar1/free-claude-code) proxy, which allows you to use Claude Code with alternative LLM providers like NVIDIA NIM or OpenRouter.

## What This Does

This proxy acts as a middleware between Claude Code CLI and alternative LLM providers. It translates Anthropic API requests to work with other model providers, enabling you to use Claude Code without an Anthropic API key.

**Workflow:**
```
Claude Code CLI → Local Proxy (localhost:8082) → LLM Provider (NVIDIA NIM/OpenRouter)
```

## Prerequisites

1. **Install Claude Code CLI**
   ```bash
   npm install -g @anthropic-ai/claude-code
   ```

2. **Get an API Key** from one of these providers:
   - **NVIDIA NIM** (free tier available): [https://build.nvidia.com/](https://build.nvidia.com/)
   - **OpenRouter**: [https://openrouter.ai/](https://openrouter.ai/)

## Quick Start

### 1. Clone this repository

```bash
git clone <this-repo-url>
cd claude-code-proxy
```

### 2. Configure environment

Copy the example environment file and add your API key:

```bash
cp .env.example .env
```

Edit `.env` and add your NVIDIA NIM API key (or OpenRouter key):

```env
# API key
NVIDIA_NIM_API_KEY="api-key-placeholder"

# Assign model IDs from API

# Opus → GLM5 (multimodal + thinking mode, best for complex tasks but slower)
MODEL_OPUS="nvidia_nim/z-ai/glm5"

# Sonnet → Kimi K2.5 (multimodal + thinking mode)
MODEL_SONNET="nvidia_nim/moonshotai/kimi-k2.5"

# Haiku → Kimi K2 Instruct (lighter, faster, great for quick tasks)
MODEL_HAIKU="nvidia_nim/moonshotai/kimi-k2-instruct"

# Default fallback
MODEL="nvidia_nim/moonshotai/kimi-k2-instruct"
```

### 3. Build and run the container

```bash
docker-compose up -d --build
```

The proxy will be running at `http://localhost:8082`.

### 4. Configure Claude Code

Create or edit the Claude Code settings file:

**Windows:** `C:\Users\<your_username>\.claude\settings.json`
**Linux/macOS:** `~/.claude/settings.json`

Add the following configuration:

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "http://localhost:8082",
    "ANTHROPIC_AUTH_TOKEN": "",
    "ANTHROPIC_API_KEY": "freecc"
  }
}
```

### 5. Run Claude Code

```bash
claude
```

Claude Code will now route requests through your local proxy to your chosen LLM provider.

## Settings Explained

| Setting | Value | Purpose |
|---------|-------|---------|
| `ANTHROPIC_BASE_URL` | `http://localhost:8082` | Routes Claude Code requests to your local proxy |
| `ANTHROPIC_AUTH_TOKEN` | `""` | Empty - not needed for this setup |
| `ANTHROPIC_API_KEY` | `"freecc"` | Arbitrary value required by Claude Code; the proxy handles real auth |

## Using OpenRouter Instead

To use OpenRouter, modify your `.env` file:

```env
OPENROUTER_API_KEY="your-openrouter-key"
MODEL_OPUS="openrouter/anthropic/claude-3-opus"
MODEL_SONNET="openrouter/anthropic/claude-3-sonnet"
MODEL_HAIKU="openrouter/anthropic/claude-3-haiku"
MODEL="openrouter/anthropic/claude-3-sonnet"
```

## Troubleshooting

- **Port already in use:** Change the port mapping in `docker-compose.yml` and update `ANTHROPIC_BASE_URL` accordingly
- **API errors:** Verify your API key is correct in the `.env` file and restart the container with `docker-compose restart`
- **Claude Code not connecting:** Ensure the container is running (`docker ps`) and the settings.json path is correct

## Credits

This project is a Docker wrapper for the [free-claude-code](https://github.com/Alishahryar1/free-claude-code) proxy. All credit for the proxy functionality goes to the original authors.

## License

See the [original repository](https://github.com/Alishahryar1/free-claude-code) for license information.

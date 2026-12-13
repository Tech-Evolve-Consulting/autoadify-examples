# Autoadify examples

Connect AI assistants and your own code to [Autoadify](https://autoadify.com), so they can schedule and publish to Instagram, Facebook, TikTok, YouTube, LinkedIn, Reddit, X, Threads and Bluesky, and generate AI images and video.

- **MCP server:** `https://mcp.autoadify.com/mcp` (remote, Streamable HTTP, OAuth 2.1 sign-in or API key)
- **Registry:** [`com.autoadify/social`](https://registry.modelcontextprotocol.io/v0/servers?search=com.autoadify/social) in the official MCP Registry · [Glama](https://glama.ai/mcp/connectors/com.autoadify/social)
- **REST API:** `https://api.autoadify.com/v1` · [Docs](https://docs.autoadify.com) · [OpenAPI 3.1](https://docs.autoadify.com/openapi.json)
- **Setup guides per assistant:** https://autoadify.com/mcp

API and MCP access are on paid plans (see https://autoadify.com/pricing). Create API keys in Settings → API & MCP.

## MCP: 17 tools

| Group | Tools |
| --- | --- |
| Account | `whoami`, `list_channels` |
| Posts | `create_post` (schedule, publish now or save a draft, up to 20 channels), `list_posts`, `get_post`, `update_post`, `delete_post` |
| Media | `list_media`, `get_media`, `import_media`, `create_media_upload`, `complete_media_upload`, `delete_media` |
| Generation | `list_ai_models`, `generate_image`, `generate_video`, `get_generation` |

The server has no analytics, comment or DM tools.

## Connect an assistant

| Client | How |
| --- | --- |
| Claude (claude.ai, desktop, mobile) | Settings → Connectors → Add custom connector → paste the URL → Connect and sign in. Also listed in Claude's connectors directory (the directory version doesn't generate images or video). |
| ChatGPT | Settings → Apps & Connectors → Advanced → Developer mode on → add a custom MCP server with the URL, OAuth. |
| Claude Code | [`mcp/claude-code.sh`](mcp/claude-code.sh) |
| Cursor, Windsurf and other `mcp.json` clients | [`mcp/mcp.json`](mcp/mcp.json), or [`mcp/mcp.api-key.json`](mcp/mcp.api-key.json) with a key |
| Gemini CLI | [`mcp/gemini-cli.sh`](mcp/gemini-cli.sh) |

## REST API

- [`api/create-post.sh`](api/create-post.sh): schedule one post to several channels with curl.
- [`api/create-post.mjs`](api/create-post.mjs): the same from Node 18+, no dependencies.

## Licence

MIT. The examples are free to copy.

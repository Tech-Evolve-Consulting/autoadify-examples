#!/usr/bin/env sh
# Add the Autoadify MCP server to Claude Code, then run /mcp → autoadify → Authenticate.
claude mcp add --transport http autoadify https://mcp.autoadify.com/mcp

# Or with an API key instead of signing in:
# claude mcp add --transport http autoadify https://mcp.autoadify.com/mcp \
#   --header "Authorization: Bearer YOUR_KEY"

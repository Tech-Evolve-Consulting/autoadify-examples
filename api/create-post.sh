#!/usr/bin/env sh
# Schedule one post to LinkedIn and X, with different text on X.
# Channel ids come from GET /v1/channels; media ids from the media endpoints.
curl https://api.autoadify.com/v1/posts \
  -H "Authorization: Bearer $AUTOADIFY_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "content": "We just shipped dark mode 🌙",
    "channelIds": ["ch_linkedin", "ch_x"],
    "contentByPlatform": { "X": "Dark mode is here 🌙" },
    "mediaIds": ["med_123"],
    "publishAt": "2026-10-20T09:00:00Z"
  }'

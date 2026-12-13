// Schedule one post to several channels. Node 18+, no dependencies.
// AUTOADIFY_API_KEY=... node create-post.mjs
const res = await fetch("https://api.autoadify.com/v1/posts", {
  method: "POST",
  headers: {
    Authorization: `Bearer ${process.env.AUTOADIFY_API_KEY}`,
    "Content-Type": "application/json",
  },
  body: JSON.stringify({
    content: "We just shipped dark mode 🌙",
    channelIds: ["ch_linkedin", "ch_x"],
    contentByPlatform: { X: "Dark mode is here 🌙" },
    publishAt: "2026-10-20T09:00:00Z",
  }),
});
console.log(res.status, await res.json());

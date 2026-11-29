# API Interaction Summary

## What is a REST API?
A REST API allows client applications to communicate with servers over HTTP using standard methods like GET, POST, PUT, and DELETE. It addresses resources through URLs and exchanges structured data such as JSON in a stateless manner.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and the server returned the requested response data.
- **404 (Not Found):** The requested resource or endpoint does not exist at the specified URL.

## jq Filter Breakdown
Filter used:
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{...}` builds a new JSON object with chosen output field names.
- `name:.name` reads `.name` from the input JSON and sets it as `name`.
- `repos:.public_repos` reads `.public_repos` (public repository count) and sets it as `repos`.
- `followers:.followers` reads `.followers` (follower count) and sets it as `followers`.
- `joined:.created_at` reads `.created_at` (creation timestamp) and sets it as `joined`.

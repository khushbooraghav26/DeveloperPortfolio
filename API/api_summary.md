# API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a set of rules that allows different software applications to communicate over the web using standard HTTP methods like GET and POST. It lets a client request data from a server and receive structured JSON responses.

## HTTP Status Codes Observed
- **200 OK:** Indicates that the HTTP request succeeded and the server returned the requested JSON data (observed when fetching the valid GitHub profile and JSONPlaceholder posts).
- **404 Not Found:** Indicates that the requested resource or endpoint URL does not exist on the server (for example, requesting a non-existent username or wrong API path).

## Explanation of the `jq` Filter Used
The filter `jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'` parses the raw JSON response and constructs a new JSON object with four selected fields:
- `{ ... }`: Creates a new custom JSON object.
- `name:.name`: Extracts the `name` field from the source JSON and maps it to `name`.
- `repos:.public_repos`: Extracts the `public_repos` count and renames the output key to `repos`.
- `followers:.followers`: Extracts the `followers` count.
- `joined:.created_at`: Extracts the account creation timestamp from `created_at` and labels it `joined`.

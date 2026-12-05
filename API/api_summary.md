# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for applications to communicate with each other over the internet using HTTP requests. It allows users to retrieve, send, update, and delete data from a server. REST APIs commonly exchange information in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Explanation

Command used:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `cat API/github_profile.json` reads the GitHub profile JSON file.
- `|` passes the output to jq.
- `jq` processes and filters JSON data.
- `.name` displays the GitHub user's name.
- `.public_repos` displays the number of public repositories.
- `.followers` displays the follower count.
- `.created_at` displays the account creation date.
- The `{}` creates a new JSON object containing only these selected fields.

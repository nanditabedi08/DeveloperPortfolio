# API Summary

## What is a REST API?
A REST API lets one program request data from another over the internet using HTTP. You send a request to a URL and the server sends back data, usually in JSON format. It is how apps like websites and mobile apps get information from servers.

## HTTP Status Codes Observed
- **200 OK**: the request succeeded and the server returned the data. I got this for both the GitHub and JSONPlaceholder requests.
- **404 Not Found**: the requested resource does not exist, for example if the GitHub username or the URL is wrong.

## jq Filter Used

cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- cat API/github_profile.json: reads the saved profile file.
- | : sends that output into jq.
- jq '{...}': builds a new JSON object with only the fields I choose.
- name:.name : takes the name field.
- repos:.public_repos : takes public_repos and renames it repos.
- followers:.followers : takes the follower count.
- joined:.created_at : takes the account creation date and renames it joined.

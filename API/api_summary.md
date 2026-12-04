# Public API lab

A REST API gives resources an address that programs can request over HTTP. In this lab a GET request returns JSON describing one GitHub account or a collection of posts.

From the repository root:

```bash
curl -fsS https://api.github.com/users/vanshikaa5772-ai -o API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
curl -fsS https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq length API/sample_posts.json
python3 API/profile_summary.py
```

The braces construct an object. Each key on the left names an output field; the dot on the right selects a property of the input. The filter keeps the display name, renames public_repos to repos, keeps followers, and renames created_at to joined. At capture time the display name was null, the account had 5 public repositories and 0 followers, and the posts array had 100 entries.

HTTP 200 indicates that the server successfully returned the resource. HTTP 404 means the requested resource could not be found. Compare the status lines during the demo:

```bash
curl -sS -o /dev/null -w '%{http_code}\n' https://api.github.com/users/vanshikaa5772-ai
curl -sS -o /dev/null -w '%{http_code}\n' https://api.github.com/users/vanshikaa5772-ai/not-a-route
```

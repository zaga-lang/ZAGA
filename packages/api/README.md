# api

For services on the web that answer in JSON. Works from Zaga 0.15 on.

```
zaga add api
```

```zaga
use "api"

gh = api.new("https://api.github.com", {key: file.read("key.txt")})
me = gh.get("/users/octocat")
say me.name, me.public_repos
for each r in gh.pages("/users/octocat/repos", {per_page: 50})
  say r.name
end
```

| | |
|---|---|
| `new(base, settings)` | a service; settings may have `headers`, `key` (sent as `Authorization: Bearer …`), `tries` (3) and `wait` (30 seconds) |
| `get(path, query)` | asks; `query` goes after the address, such as `{q: "tea", page: 2}` |
| `post` `put` `patch` `(path, body)`, `delete(path)` | sends a record as JSON |
| `pages(path, query, "page")` | a flow of everything, page after page, until a page is empty |
| `address(base, path, query)` | the whole address |

The answer is a record or list when the service sends JSON, and text when it does not. When the service is busy (429, or 500 and
above) it tries again a little later, as often as `tries` says. A mistake has `status` and `text` beside its message, so `catch e`
can look at `e.status`.

---
name: thermoptic
description: >
  Fetch a web page through thermoptic, a local proxy that sends requests through
  a real Chrome browser, so sites that block bots are more likely to respond.
  Use when a website blocks both your normal fetch tool and plain `curl`. Try
  `curl` first.
---

# Fetch a blocked page through thermoptic

Use this only after plain `curl` has been blocked. It is not a way around a
login or any other auth error. For those, stop and tell the user.

## 1. Make sure OrbStack is running

thermoptic runs in Docker, which OrbStack provides.

```
orb status
```

If it is not running, start it with `orb start`.

## 2. Start thermoptic

```
cd ~/code/Vendor/thermoptic && dc up -d
```

`dc` is an alias for `docker compose`. The proxy may need a short time to be
ready after the command returns.

## 3. Fetch the page

Use `tcurl` exactly as you would use `curl`. It is an alias that sends the
request through the proxy.

```
tcurl URL > FILENAME.html
```

## 4. Stop thermoptic

Do this when you are done, even if the fetch failed:

```
cd ~/code/Vendor/thermoptic && dc down
```

If the page was still blocked, tell the user.

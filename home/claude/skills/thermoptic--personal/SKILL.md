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
cd ~/code/Vendor/thermoptic && docker compose up -d
```

The proxy may need a short time to be ready after the command returns.

## 3. Fetch the page

Send the request through the proxy. `--insecure` is needed because thermoptic
re-signs HTTPS responses with its own certificate.

```
curl --proxy http://127.0.0.1:1234 --insecure URL > FILENAME.html
```

If the page is still blocked, tell the user.

## 4. Remind the user that thermoptic is running

Leave thermoptic running, since you may need to make more requests. When you
finish the task, even if the fetch failed, remind the user that it is still
running and ask if they want you to stop it. Only if they say yes, run:

```
cd ~/code/Vendor/thermoptic && docker compose down
```

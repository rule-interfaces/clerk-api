# Notice

`openapi.yaml` in this folder is Clerk's description of its Backend API, copied unchanged from
https://github.com/clerk/openapi-specs, where it is `bapi/2026-11-18.yml` on `main`. The weekly update (`.github/workflows/update.yml`) copies it
again, from the address in `source.json`, so the history of the file says when its copy was made.
A newer dated version there is taken by hand, together with the version header below.
It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged; the update stops when that text
changes.

## Names

`profile.json` states no correction of the description. It only gives names where the description's own words would
read badly: the steps of addresses that end in an identifier, the lists, and the types the description numbers `-2`.

## The version header

The description states no header for the API version. `Clerk HTTP Client` sends `Clerk-API-Version: 2026-11-18`, the
header Clerk's own Go library sends (https://github.com/clerk/clerk-sdk-go, `clerk.go`).

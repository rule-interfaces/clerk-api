# Notice

`openapi.yaml` in this folder is Clerk's description of its Backend API, copied from
https://github.com/clerk/openapi-specs at commit `3716b7539205d7581f15688c5ef77cdf9951e574` (committed 18 December
2026), where it is `bapi/2026-11-18.yml`. It was copied on 27 December 2026; it was then still the newest dated
version there. It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged.

The file was not changed: it is byte-identical to the one at that commit.

## Names

`profile.json` states no correction of the description. It only gives names where the description's own words would
read badly: the steps of addresses that end in an identifier, the lists, and the types the description numbers `-2`.

## The version header

The description states no header for the API version. `Clerk HTTP Client` sends `Clerk-API-Version: 2026-11-18`, the
header Clerk's own Go library sends (https://github.com/clerk/clerk-sdk-go, `clerk.go`).

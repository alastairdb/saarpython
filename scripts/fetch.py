#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p python311Packages.requests

import requests
print(requests.get("https://example.com").status_code)

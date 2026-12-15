#!/bin/sh
# Makes one branch for each test environment: testing-<name>. A branch is the
# same as main, but with that environment's server address, its own extension
# name, and its own client document for the sign-in.
#
# Gemini CLI has one extension in one repository, with its file at the root.
# So the test extensions cannot be folders of one branch, as they are in
# Bonify/arigato-automation-plugins: each one is a branch, installed with
#   gemini extensions install https://github.com/Bonify/arigato-automation-gemini-plugin --ref testing-<name>
#
# Run it on the testing branch after a change to main, or to the list below.
# It makes the branches on this computer only. To publish them:
#   git push --force origin $(git branch --list 'testing-*' --format='%(refname:short)')
# This file is on the testing branch only: main holds what a merchant installs.
set -e
cd "$(dirname "$0")"

REPO="Bonify/arigato-automation-gemini-plugin"

# name|label|site address
ENVIRONMENTS="
aa-p1|aa-p1|https://aa-p1.projects.bonify.io
aa-p2|aa-p2|https://aa-p2.projects.bonify.io
aa-p3|aa-p3|https://aa-p3.projects.bonify.io
aa-p4|aa-p4|https://aa-p4.projects.bonify.io
aa-p5|aa-p5|https://aa-p5.projects.bonify.io
aa-p6|aa-p6|https://aa-p6.projects.bonify.io
bryan-local|Bryan local|https://bryan-bonify.ngrok.io
dan-local|Dan local|https://djp.ngrok.io
"

# The same version as main: a tester gets a change only when it changes.
VERSION=$(git show main:gemini-extension.json | sed -n 's/.*"version": "\(.*\)".*/\1/p')
WORK=$(mktemp -d)
trap 'git worktree remove --force "$WORK/tree" 2>/dev/null; rm -rf "$WORK"' EXIT

for line in $(printf '%s' "$ENVIRONMENTS" | tr ' ' '_'); do
  name=$(printf '%s' "$line" | cut -d'|' -f1)
  label=$(printf '%s' "$line" | cut -d'|' -f2 | tr '_' ' ')
  site=$(printf '%s' "$line" | cut -d'|' -f3)
  branch="testing-$name"
  client="https://raw.githubusercontent.com/$REPO/$branch/oauth-client.json"

  git worktree remove --force "$WORK/tree" 2>/dev/null || true
  git worktree add -q -B "$branch" "$WORK/tree" main

  cat > "$WORK/tree/gemini-extension.json" <<JSON
{
  "name": "arigato-automation-$name",
  "version": "$VERSION",
  "description": "TESTING ONLY. The Arigato Automation extension, connected to the $label environment.",
  "contextFileName": "GEMINI.md",
  "mcpServers": {
    "arigato": {
      "httpUrl": "$site/api/v2/mcp",
      "timeout": 60000,
      "oauth": {
        "enabled": true,
        "clientId": "$client",
        "authorizationUrl": "$site/oauth/triggers/authorize",
        "tokenUrl": "$site/oauth/triggers/token"
      }
    }
  }
}
JSON
  cat > "$WORK/tree/oauth-client.json" <<JSON
{
  "client_id": "$client",
  "client_name": "Arigato Automation for Gemini CLI ($label)",
  "client_uri": "https://github.com/$REPO",
  "redirect_uris": [
    "http://localhost/oauth/callback",
    "http://127.0.0.1/oauth/callback"
  ],
  "grant_types": ["authorization_code", "refresh_token"],
  "response_types": ["code"],
  "token_endpoint_auth_method": "none"
}
JSON
  git -C "$WORK/tree" commit -q -am "Testing: the extension for the $label environment ($VERSION)"
  echo "$branch -> $site"
done

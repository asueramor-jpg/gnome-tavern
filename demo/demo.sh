#!/usr/bin/env bash
# The Tavern - scripted demo walkthrough.
#
# Runs the full patron flow against a Gno chain with real gnokey
# transactions: render the empty tavern, check in, order (with an
# overpayment refund), order again, tip, sign the guestbook, and
# render the now-lively tavern.
#
# Prerequisites:
#   - a running chain with the tavern realm deployed. For a local
#     chain:  gnodev local   (from this repo's root, then Ctrl-C the
#     reload watcher is fine - the node keeps serving)
#   - a gnokey key with some ugnot (testnet faucet GNOT on Onyx).
#
# Configuration via environment (defaults target a local gnodev):
#   GNOKEY_BIN          gnokey binary            (default: gnokey)
#   GNO_HOME            gnokey home dir          (default: ~/.config/gno)
#   TAVERN_REMOTE       RPC endpoint             (default: http://127.0.0.1:26657)
#   TAVERN_CHAINID      chain id                 (default: dev)
#   TAVERN_PKGPATH      realm path               (default: see below)
#   TAVERN_KEY          key name                 (default: tavern-deployer)
#   TAVERN_KEY_PASSWORD key password (fed via -insecure-password-stdin)
set -u

GNOKEY_BIN="${GNOKEY_BIN:-gnokey}"
GNO_HOME="${GNO_HOME:-$HOME/.config/gno}"
REMOTE="${TAVERN_REMOTE:-http://127.0.0.1:26657}"
CHAINID="${TAVERN_CHAINID:-dev}"
PKGPATH="${TAVERN_PKGPATH:-gno.land/r/g1vpv3ax60fyk44wv92kexqg7wrfs8x4lu54v3rr/tavern}"
KEY="${TAVERN_KEY:-tavern-deployer}"
PW="${TAVERN_KEY_PASSWORD:-}"

say() { printf '\n\033[1;36m# %s\033[0m\n' "$*"; sleep 1.2; }
run() { printf '\033[0;33m$ %s\033[0m\n' "$*"; sleep 0.6; eval "$*"; sleep 0.8; }

CALL="$GNOKEY_BIN maketx call -pkgpath $PKGPATH -gas-fee 1000000ugnot -gas-wanted 20000000 -broadcast -chainid $CHAINID -remote $REMOTE --home $GNO_HOME $KEY"
QUERY="$GNOKEY_BIN query vm/qrender --home $GNO_HOME -remote $REMOTE"
pw() { printf '%s\n' "$PW" | eval "$1" 2>/dev/null | grep -E '\(|OK!'; }

clear
say "THE TAVERN - an on-chain tavern on Gno.land"
say "The tavern front page, rendered by the realm itself (Render):"
run "$QUERY -data \"$PKGPATH:\" | head -18"

say "A patron arrives and checks in:"
pw "$CALL -func CheckIn -args Keeper -insecure-password-stdin"

say "They order a Gnome Ale (menu #0) and overpay with 5 GNOT - the realm refunds the change:"
pw "$CALL -func Order -args 0 -send 5000000ugnot -insecure-password-stdin"

say "A Berry Pie (menu #3) to go with it:"
pw "$CALL -func Order -args 3 -send 1200000ugnot -insecure-password-stdin"

say "A tip for the keeper:"
pw "$CALL -func LeaveTip -send 250000ugnot -insecure-password-stdin"

say "And a line in the guestbook:"
pw "$CALL -func SignGuestbook -args 'Best ale on chain, will return!' -insecure-password-stdin"

say "The tavern now - menu sales, leaderboards, kitchen feed, guestbook:"
run "$QUERY -data \"$PKGPATH:\""

say "Every patron gets a card (patron/<address>):"
run "$QUERY -data \"$PKGPATH:patron/g1vpv3ax60fyk44wv92kexqg7wrfs8x4lu54v3rr\""

say "That is The Tavern: check-ins, orders, refunds, tips and stories - all on-chain."

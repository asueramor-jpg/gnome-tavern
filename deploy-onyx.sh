#!/usr/bin/env bash
# Deploy The Tavern realm to the Gno.land Onyx testnet.
#
# Prerequisites:
#   - gnokey (v1.8.1) on PATH, or set GNOKEY_BIN
#   - a key named $TAVERN_KEY (default: tavern-deployer) in $GNO_HOME
#     whose address matches the module path in gnomod.toml
#     (g1vpv3ax60fyk44wv92kexqg7wrfs8x4lu54v3rr)
#   - that account funded with testnet GNOT from https://faucet.gno.land
#     (Onyx network, 100 GNOT per claim; one claim is plenty)
#
# The deploy is a single addpkg transaction. On Onyx, new packages go
# through an automated approval (gpas) that usually clears within a
# minute; the realm page returns 404 until then.
set -eu

GNOKEY_BIN="${GNOKEY_BIN:-gnokey}"
GNO_HOME="${GNO_HOME:-$HOME/.config/gno}"
KEY="${TAVERN_KEY:-tavern-deployer}"
PKGPATH="gno.land/r/g1vpv3ax60fyk44wv92kexqg7wrfs8x4lu54v3rr/tavern"
RPC="https://rpc.onyx.testnets.gno.land:443"
cd "$(dirname "$0")"

echo "Balance before deploy:"
"$GNOKEY_BIN" query bank/balances/g1vpv3ax60fyk44wv92kexqg7wrfs8x4lu54v3rr \
  --home "$GNO_HOME" -remote "$RPC"

echo "Deploying $PKGPATH ..."
"$GNOKEY_BIN" maketx addpkg \
  -pkgpath "$PKGPATH" \
  -pkgdir . \
  -gas-fee 5000000ugnot -gas-wanted 50000000 \
  -max-deposit 30000000ugnot \
  -broadcast -chainid onyx-1 -remote "$RPC" \
  --home "$GNO_HOME" "$KEY"

echo
echo "Deployed. Once package approval clears, browse it at:"
echo "  https://onyx.testnets.gno.land/r/g1vpv3ax60fyk44wv92kexqg7wrfs8x4lu54v3rr/tavern"
echo "Smoke test:"
echo "  $GNOKEY_BIN query vm/qrender -remote $RPC -data \"$PKGPATH:\""

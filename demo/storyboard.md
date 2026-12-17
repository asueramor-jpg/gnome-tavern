# Demo storyboard — The Tavern

The demo exists in two forms in this folder:

- `demo.cast` / `demo.gif` — a real terminal recording of `demo.sh`
  driving the realm with actual `gnokey` transactions against a local
  Gno chain (gnodev). Nothing is mocked: every reply line is a
  transaction result, every page is the realm's own `Render` output.
- This storyboard — the shot list for a narrated video version
  (60–90 seconds), if one is produced for the submission.

## Shot list (narrated version)

| # | Visual | Narration |
|---|--------|-----------|
| 1 | Title card: "The Tavern — an on-chain tavern on Gno.land" | "The Tavern is a small social dApp that lives entirely in one Gno realm." |
| 2 | Terminal: `gnokey query vm/qrender` of the empty tavern home page | "The realm renders its own front page: a menu, leaderboards, a kitchen feed and a guestbook — all from on-chain state." |
| 3 | `CheckIn` transaction → "patron #1" | "A patron checks in under a display name. Names are validated on-chain — length and a tight character allowlist." |
| 4 | Menu close-up: Gnome Ale marked house special, 0.75 GNOT | "One menu item is always the house special — 25% off, rotating every 100 blocks, derived purely from chain height so everyone agrees on it." |
| 5 | `Order` with a 5 GNOT send → order served | "Ordering is a real payment. Send too much and the realm refunds the change in the same transaction." |
| 6 | Patron card showing "Spent: 0.75" | "See? Paid 5, charged 0.75, refunded 4.25 — the card proves the accounting." |
| 7 | Second order (Berry Pie) + `LeaveTip` → tip jar line | "Orders feed the kitchen log and the regulars leaderboard. Tips accumulate in the tip jar." |
| 8 | `SignGuestbook` → entry appears on the home page | "Patrons sign the guestbook. Messages are length-checked, single-line, and markdown-escaped at render time." |
| 9 | Final home page: stats, sales counts, leaderboards, feed, guestbook | "Everything you see is realm state — no server, no database, no admin keys." |
| 10 | End card: repo URL + testnet link | "The Tavern — deployed on the Onyx testnet. Come have an ale." |

## Reproducing the recording

```sh
# terminal 1: local chain with the realm loaded
gnodev local            # from the repository root

# terminal 2: the walkthrough (uses the env defaults for gnodev)
export TAVERN_KEY_PASSWORD=<your key password>
bash demo/demo.sh

# re-record / re-render the GIF
asciinema rec -c "bash demo/demo.sh" demo/demo.cast
agg demo.cast demo.gif
```

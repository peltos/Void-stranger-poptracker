# Void Stranger PopTracker

[PopTracker](https://poptracker.github.io/) pack for [Void Stranger](https://store.steampowered.com/app/2008390/Void_Stranger/), for the [Archipelago randomizer](https://github.com/CriminalPancake/void-stranger-ap).

## Load it

1. Install PopTracker: https://poptracker.github.io/
2. Open / install this folder as a pack.
3. Choose a variant:
   - **Map (Vertical)** — items left, maps right
   - **Map (Horizontal)** — maps on top, items along the bottom
   - **Items Only** — item grid only
4. For autotracking: connect via **AP** to your Archipelago room.

## Pack layout

| Path | Purpose |
|------|---------|
| `manifest.json` | Pack identity + variants |
| `items/` | Burdens, seals, brands, idols, shortcuts, consumables |
| `locations/locations.jsonc` | AP checks + map pins |
| `maps/maps.jsonc` + `images/maps/` | Domain room-grid maps |
| `layouts/` | Item grid, map tabs, vertical tracker, broadcast |
| `var_horizontal/` | Horizontal map layout override |
| `var_itemsonly/` | Items-only layout override |
| `scripts/` | `init.lua`, logic, AP autotracking |

## References

- PopTracker packs: https://github.com/black-sliver/PopTracker/blob/master/doc/PACKS.md
- Void Stranger AP: https://github.com/CriminalPancake/void-stranger-ap
- Archipelago wiki: https://archipelago.miraheze.org/wiki/Void_Stranger

## License note

Game assets belong to System Erasure — only use what their terms allow for fan trackers.

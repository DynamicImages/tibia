# Datapack

Item definitions for the 8.6 server, taken from
[otg-br/global860](https://github.com/otg-br/global860) (single ClientID
namespace — Mateuzkl 1.8 reads `ClientID` natively and ignores the legacy
OTB server ID).

- `items/items.otb` — compiled item database
- `items/items.xml` — item attributes

Copy both into the engine's `data/items/` directory.

## Full datapack

Only the item files are vendored here. For the complete datapack (NPCs,
monsters, quests, raids, etc.), clone the upstream repo and copy what you
need:

```bash
git clone https://github.com/otg-br/global860.git
cp global860/data/items/items.otb  engine/data/items/
cp global860/data/items/items.xml  engine/data/items/
```

## World map

The RL 8.6 map (`World.otbm`, ~100MB) is **not** included in this repo.
Source it separately (e.g. `otservme/global860`) and place it at
`engine/data/world/World.otbm`.

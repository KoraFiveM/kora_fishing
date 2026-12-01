> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_fishing

Fishing and magnet fishing for the Kora framework.

## Features

- Fishing zones (`Config.zones`, polygons): a pole only works inside a zone that lists it; a level-dependent wait, then the `kora_lib` fishing minigame, a fish or salvage item and fishing XP.
- Baits with required levels and catch lists; `magnet_pole` with `magnet_2lb`..`magnet_20lb` for rusty salvage.
- Fishing Shop ped (poles, baits, magnets), Fish Buyer ped (cash) and a refine spot that breaks salvage into materials.
- `/fishcatalog` panel listing poles, baits, unlock levels and catches.

## Requirements

- `kora_lib`
- `kora_target`
- `kora_inventory` and `kora_skills` for the items and XP (runtime)

## Installation

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe) (the normal path), or copy this folder into your `resources` directory.
2. Start the requirements first, then `kora_fishing`.
3. Add `ensure kora_fishing` to your `server.cfg` if you are not using the installer.

## Configuration

Settings live in `shared/config.lua`. Debug output is off by default. The items to define are listed in [docs/items.md](.workspace/docs/items.md).

Full documentation: [.workspace/docs/](.workspace/docs/index.md).

## Licence

GPL-3.0, see [LICENSE](LICENSE).

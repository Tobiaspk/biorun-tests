# silly-embed

Test model for biorun: takes an `.h5ad`, returns an `.h5ad` holding a random
`n_cells x 10` embedding in `obsm["X_silly"]`, with the input's cell names. Seeded, so the same seed gives the same embedding.

    docker build -t silly-embed:0.1 .
    ./test.sh                      # runs it the way biorun does and checks the output
    docker run --rm -v "$PWD:/d" silly-embed:0.1 /d/in.h5ad /d/out.h5ad 0

## Registering with biorun

GitHub Actions (`.github/workflows/silly-embed.yml`) builds amd64 + arm64 and pushes
`ghcr.io/tobiaspk/silly-embed:0.1` on every push to `main` that touches this folder.
Then `register_image_model` with:

```json
{
  "kind": "model", "name": "silly-embed", "display_name": "Silly embed (random, for testing)",
  "takes": {"cells": {"values": "counts", "genes": "any"}},
  "gives": {"vectors": {"path": "embedding.h5ad"}},
  "container": {
    "image": "ghcr.io/tobiaspk/silly-embed:0.1", "gpu": false, "network": "none",
    "adapter": {
      "mode": "command", "use_entrypoint": true, "input_format": "h5ad",
      "command": ["{input}", "{out}/embedding.h5ad", "{seed}"],
      "output": {"kind": "h5ad", "path": "embedding.h5ad", "obsm": "X_silly"}
    }
  }
}
```

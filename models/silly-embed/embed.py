"""silly-embed: random n_cells x 10 embedding, for testing biorun wiring.

Usage: python embed.py <input.h5ad> <output.h5ad> [seed]
"""
import sys

import anndata as ad
import numpy as np
import pandas as pd

src, dst = sys.argv[1], sys.argv[2]
seed = int(sys.argv[3]) if len(sys.argv) > 3 else 0

print(f"reading {src}", flush=True)
# backed="r" was killed while reading on biorun's cloud machine; so read it plainly.
# shortcut: loads all of X, fine for tests; read only obs if this ever sees big files.
cells = ad.read_h5ad(src)
print(f"read {cells.n_obs} cells", flush=True)
emb = np.random.default_rng(seed).standard_normal((cells.n_obs, 10)).astype(np.float32)

out = ad.AnnData(obs=pd.DataFrame(index=cells.obs_names.copy()), obsm={"X_silly": emb})
print(f"writing {dst}", flush=True)
out.write_h5ad(dst)
print(f"wrote {out.n_obs} x 10 embedding to {dst}")

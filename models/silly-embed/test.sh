#!/bin/sh
# Self-check: run the image like biorun does (/work mounted, no network) and check the output.
set -e
W=$(mktemp -d); mkdir -p "$W/in" "$W/out"
docker run --rm -v "$W:/work" --entrypoint python silly-embed:0.1 -c "
import anndata as ad, numpy as np
ad.AnnData(np.ones((300, 50), dtype='float32')).write_h5ad('/work/in/cells.h5ad')"
docker run --rm --network none -v "$W:/work" silly-embed:0.1 /work/in/cells.h5ad /work/out/embedding.h5ad 0
docker run --rm -v "$W:/work" --entrypoint python silly-embed:0.1 -c "
import anndata as ad, numpy as np
i, o = ad.read_h5ad('/work/in/cells.h5ad'), ad.read_h5ad('/work/out/embedding.h5ad')
assert o.obsm['X_silly'].shape == (300, 10) and np.isfinite(o.obsm['X_silly']).all()
assert list(o.obs_names) == list(i.obs_names)
print('OK')"
rm -rf "$W"

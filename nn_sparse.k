namespace nn_sparse;

import std;
import math;
import .internal.nn_sparse_core;

struct SparseStep {
    ok:       bool    = false,
    rc:       i64     = 0,
    nonzero:  i64     = 0,
    sparsity: f64     = 0.0,
    weights:  f64[16] = [0.0; 16],
}

inline fn sparse_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid or mismatched weight/grad vectors"; }
    return "invalid learning rate or negative prune threshold";
}

inline fn train_sparse(w: const f64[:], g: const f64[:], lr: f64, prune_thresh: f64) -> SparseStep {
    let n = w.len;
    if n < 1 || n > 16 || g.len != n {
        return SparseStep { ok: false, rc: 1, .. };
    }
    if lr <= 0.0 || prune_thresh < 0.0 {
        return SparseStep { ok: false, rc: 2, .. };
    }
    var out = SparseStep { ok: true, rc: 0, .. };
    var nz: i64 = 0;
    for i in 0..n {
        let updated = w[i] - lr * g[i];
        let pruned = nn_sparse_core::apply_prune(updated, prune_thresh);
        out.weights[i] = pruned;
        if abs(pruned) > 0.0 { nz += 1; }
    }
    out.nonzero = nz;
    out.sparsity = ((n - nz) * 1.0) / (n * 1.0);
    return out;
}

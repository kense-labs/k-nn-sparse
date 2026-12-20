import std;
import math;
import nn_sparse from "..";

fn main() {
    let w = [0.05, 1.0, -0.02, -2.0];
    let g = [0.0, 0.0, 0.0, 0.0];
    let r = nn_sparse::train_sparse(w[..], g[..], 0.1, 0.1);
    assert(r.ok && r.nonzero == 2 && abs(r.sparsity - 0.5) < 1.0e-12 && abs(r.weights[0]) < 1.0e-12);

    let bad = nn_sparse::train_sparse(w[..], g[..], 0.1, -0.1);
    assert(!bad.ok && bad.rc == 2);
    assert(nn_sparse::sparse_diagnostic(bad.rc) == "invalid learning rate or negative prune threshold");
    print("E2E OK");
}

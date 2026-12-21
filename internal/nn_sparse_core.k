namespace nn_sparse_core;

import std;
import math;

inline fn apply_prune(w: f64, thresh: f64) -> f64 {
    return if abs(w) < thresh { 0.0 } else { w };
}

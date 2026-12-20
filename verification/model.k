import std;
import nn_sparse from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let w = [0.2, 0.8, -0.2, -0.8];
    let g = [0.0, 0.0, 0.0, 0.0];
    let ths = [-0.1, 0.0, 0.5, 1.0];
    for ti in 0..4 {
        let th = ths[ti];
        for lr_ok in 0..2 {
            let lr = if lr_ok == 1 { 0.1 } else { 0.0 };
            let res = nn_sparse::train_sparse(w[..], g[..], lr, th);
            let expected = lr_ok == 1 && th >= 0.0;
            let post = if expected {
                res.rc == 0 && res.sparsity >= 0.0 && res.sparsity <= 1.0 && (th != 0.5 || res.nonzero == 2)
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}

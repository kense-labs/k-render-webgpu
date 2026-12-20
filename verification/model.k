import std;
import render_webgpu from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bgs:  i64[3] = [0, 4, 5];
    let dims: i64[2] = [4096, 16384];
    for bi in 0..3 {
        for di in 0..2 {
            for lost in 0..2 {
                let bg = bgs[bi];
                let dm = dims[di];
                var r0 = render_webgpu::WebGpuRequest {
                    adapter_bind_groups: 4, req_bind_groups: bg, adapter_tex_dim: 8192, req_tex_dim: dm, uniform_bytes: 65536, adapter_lost: lost == 1,
                };
                let res = render_webgpu::request_device(r0);
                let exp = (lost == 0) && (bg >= 1 && bg <= 4) && (dm <= 8192);
                let post = if exp {
                    res.rc == 0 && res.bind_groups == bg && res.tex_dim == dm
                } else {
                    res.rc > 0 && res.bind_groups == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}

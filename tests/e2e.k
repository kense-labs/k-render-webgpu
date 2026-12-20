import std;
import render_webgpu from "..";

fn main() {
    var r0 = render_webgpu::WebGpuRequest { adapter_bind_groups: 4, req_bind_groups: 4, adapter_tex_dim: 8192, req_tex_dim: 4096, uniform_bytes: 65536, adapter_lost: false };
    let r = render_webgpu::request_device(r0);
    assert(r.ok && r.bind_groups == 4 && r.tex_dim == 4096);

    var bad = render_webgpu::WebGpuRequest { adapter_bind_groups: 4, req_bind_groups: 5, adapter_tex_dim: 8192, req_tex_dim: 4096, uniform_bytes: 65536, adapter_lost: false };
    let e = render_webgpu::request_device(bad);
    assert(!e.ok && e.rc == 2);
    assert(render_webgpu::webgpu_diagnostic(e.rc) == "bind_group_limit_exceeded");
    print("E2E OK");
}

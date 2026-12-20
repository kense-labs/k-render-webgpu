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
    assert(render_webgpu::webgpu_diagnostic(0) == "ok");
    assert(render_webgpu::webgpu_diagnostic(1) == "adapter_lost");
    assert(render_webgpu::webgpu_diagnostic(2) == "bind_group_limit_exceeded");
    assert(render_webgpu::webgpu_diagnostic(3) == "texture_limit_exceeded");
    assert(render_webgpu::webgpu_diagnostic(4) == "invalid_uniform_alignment");
    assert(render_webgpu::webgpu_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_webgpu::WebGpuRequest { adapter_bind_groups: 4, req_bind_groups: 4, adapter_tex_dim: 8192, req_tex_dim: 4096, uniform_bytes: 65536, adapter_lost: true };
    let cov_r_1 = render_webgpu::request_device(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_webgpu::WebGpuRequest { adapter_bind_groups: 4, req_bind_groups: 4, adapter_tex_dim: 8192, req_tex_dim: 0, uniform_bytes: 65536, adapter_lost: false };
    let cov_r_2 = render_webgpu::request_device(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_ua = render_webgpu::WebGpuRequest { adapter_bind_groups: 4, req_bind_groups: 4, adapter_tex_dim: 8192, req_tex_dim: 4096, uniform_bytes: 100, adapter_lost: false };
    let cov_e4 = render_webgpu::request_device(cov_ua);
    assert(!cov_e4.ok && cov_e4.rc == 4);
    print("E2E OK");
}

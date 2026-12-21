namespace render_webgpu;

import std;
import .internal.render_webgpu_core;

struct WebGpuRequest {
    adapter_bind_groups: i64  = 4,
    req_bind_groups:     i64  = 4,
    adapter_tex_dim:     i64  = 8192,
    req_tex_dim:         i64  = 4096,
    uniform_bytes:       i64  = 65536,
    adapter_lost:        bool = false,
}

struct WebGpuDevice {
    ok:          bool = false,
    rc:          i64  = 0,
    bind_groups: i64  = 0,
    tex_dim:     i64  = 0,
}

inline fn webgpu_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "adapter_lost"; }
    if rc == 2 { return "bind_group_limit_exceeded"; }
    if rc == 3 { return "texture_limit_exceeded"; }
    if rc == 4 { return "invalid_uniform_alignment"; }
    return "unknown_error";
}

inline fn request_device(req: WebGpuRequest&) -> WebGpuDevice {
    if req.adapter_lost {
        return WebGpuDevice { ok: false, rc: 1, .. };
    }
    if req.req_bind_groups <= 0 || req.req_bind_groups > req.adapter_bind_groups {
        return WebGpuDevice { ok: false, rc: 2, .. };
    }
    if req.req_tex_dim <= 0 || req.req_tex_dim > req.adapter_tex_dim {
        return WebGpuDevice { ok: false, rc: 3, .. };
    }
    if !render_webgpu_core::aligned_uniform_limit(req.uniform_bytes) {
        return WebGpuDevice { ok: false, rc: 4, .. };
    }
    return WebGpuDevice { ok: true, rc: 0, bind_groups: req.req_bind_groups, tex_dim: req.req_tex_dim };
}

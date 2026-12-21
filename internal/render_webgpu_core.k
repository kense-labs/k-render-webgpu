namespace render_webgpu_core;

import std;

inline fn aligned_uniform_limit(v: i64) -> bool {
    return v >= 16384 && (v % 256) == 0;
}

namespace widgets_modal;

import std;
import .internal.widgets_modal_core;

struct ModalStack {
    depth:       i64    = 0,
    max_depth:   i64    = 4,
    saved_focus: i64[8] = [0; 8],
    trap_active: bool   = false,
}

struct ModalResult {
    ok:          bool = false,
    rc:          i64  = 0,
    depth:       i64  = 0,
    trap_active: bool = false,
}

inline fn modal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_modal_params"; }
    if rc == 2 { return "modal_stack_overflow"; }
    return "unknown_error";
}

inline fn open_modal(stack: ModalStack&, prev_focus: i64) -> ModalResult {
    if prev_focus < 0 || stack.max_depth <= 0 || stack.max_depth > 8 || stack.depth < 0 {
        return ModalResult { ok: false, rc: 1, depth: stack.depth, trap_active: stack.trap_active };
    }
    if stack.depth >= stack.max_depth {
        return ModalResult { ok: false, rc: 2, depth: stack.depth, trap_active: stack.trap_active };
    }
    stack.saved_focus[stack.depth & 7] = prev_focus;
    stack.depth += 1;
    stack.trap_active = true;
    return ModalResult { ok: true, rc: 0, depth: stack.depth, trap_active: true };
}

inline fn close_modal(stack: ModalStack&) -> i64 {
    if stack.depth <= 0 { return -1; }
    stack.depth -= 1;
    let restored = stack.saved_focus[stack.depth & 7];
    stack.trap_active = stack.depth > 0;
    return restored;
}

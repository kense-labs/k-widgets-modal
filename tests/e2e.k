import std;
import widgets_modal from "..";

fn main() {
    var st = widgets_modal::ModalStack { depth: 0, max_depth: 2, .. };
    let r1 = widgets_modal::open_modal(st, 7);
    let r2 = widgets_modal::open_modal(st, 12);
    assert(r1.ok && r2.ok && st.depth == 2 && st.trap_active);

    let ov = widgets_modal::open_modal(st, 15);
    assert(!ov.ok && ov.rc == 2 && st.depth == 2);
    assert(widgets_modal::modal_diagnostic(ov.rc) == "modal_stack_overflow");

    assert(widgets_modal::close_modal(st) == 12 && st.trap_active);
    assert(widgets_modal::close_modal(st) == 7 && !st.trap_active);
    print("E2E OK");
}

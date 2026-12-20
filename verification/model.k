import std;
import widgets_modal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for md_i in 0..3 {
        for dep in 0..4 {
            for pf_i in 0..3 {
                let md = if md_i == 0 { 0 } else if md_i == 1 { 2 } else { 4 };
                let pf = if pf_i == 0 { -1 } else if pf_i == 1 { 0 } else { 9 };
                var st = widgets_modal::ModalStack { depth: dep, max_depth: md, trap_active: dep > 0, .. };
                let exp = pf >= 0 && md > 0 && dep < md;
                let r = widgets_modal::open_modal(st, pf);
                let post = if exp {
                    r.rc == 0 && st.depth == dep + 1 && st.trap_active && st.saved_focus[dep] == pf
                } else {
                    r.rc > 0 && st.depth == dep
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

namespace widgets_modal_core;

fn can_push(depth: i64, max_depth: i64) -> bool {
    return depth >= 0 && depth < max_depth && max_depth <= 8;
}

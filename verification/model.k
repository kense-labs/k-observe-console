import std;
import observe_console from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lvl in -1..6 {
        for min_l in 1..4 {
            for tty_i in 0..2 {
                var sink = observe_console::ConsoleSink { min_level: min_l, tty: tty_i == 1, written: 0, filtered: 0 };
                let exp = lvl >= 0 && lvl <= 4;
                let want_emit = exp && lvl >= min_l;
                let r = observe_console::write_console(sink, lvl, "ev");
                let post = if exp {
                    r.rc == 0 && r.emitted == want_emit && r.colored == (want_emit && tty_i == 1) && sink.written == (if want_emit { 1 } else { 0 }) && sink.filtered == (if want_emit { 0 } else { 1 })
                } else {
                    r.rc == 1 && sink.written == 0 && sink.filtered == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}

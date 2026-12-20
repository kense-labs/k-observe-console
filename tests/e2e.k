import std;
import observe_console from "..";

fn main() {
    var sink = observe_console::ConsoleSink { min_level: 2, tty: true, .. };
    let r1 = observe_console::write_console(sink, 1, "debug");
    assert(r1.ok && !r1.emitted && sink.filtered == 1 && sink.written == 0);

    let r2 = observe_console::write_console(sink, 2, "ready");
    assert(r2.ok && r2.emitted && r2.colored && sink.written == 1);
    assert(r2.line[..] == "[C][INF] ready");

    let bad = observe_console::write_console(sink, 9, "x");
    assert(!bad.ok && bad.rc == 1);
    assert(observe_console::console_diagnostic(bad.rc) == "invalid_log_level");
    print("E2E OK");
}

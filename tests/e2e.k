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
    assert(observe_console::console_diagnostic(2) == "empty_log_message");
    assert(observe_console::console_diagnostic(99) == "unknown_error");
    let e2 = observe_console::write_console(sink, 2, "");
    assert(!e2.ok && e2.rc == 2);
    let r3 = observe_console::write_console(sink, 3, "warn");
    assert(r3.ok && r3.line[..] == "[C][WRN] warn");
    let r4 = observe_console::write_console(sink, 4, "err");
    assert(r4.ok && r4.line[..] == "[C][ERR] err");
    print("E2E OK");
}

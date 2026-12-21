namespace observe_console;

import std;
import .internal.observe_console_core;

struct ConsoleSink {
    min_level: i64  = 2,
    tty:       bool = true,
    written:   i64  = 0,
    filtered:  i64  = 0,
}

struct ConsoleOut {
    ok:      bool      = false,
    rc:      i64       = 0,
    emitted: bool      = false,
    colored: bool      = false,
    line:    u8[..127] = "",
}

inline fn console_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_log_level"; }
    if rc == 2 { return "empty_log_message"; }
    return "unknown_error";
}

inline fn write_console(sink: ConsoleSink&, level: i64, msg: const u8[:]) -> ConsoleOut {
    if level < 0 || level > 4 || sink.min_level < 0 || sink.min_level > 4 {
        return ConsoleOut { ok: false, rc: 1, .. };
    }
    if msg.len == 0 || msg.len > 80 {
        return ConsoleOut { ok: false, rc: 2, .. };
    }
    if level < sink.min_level {
        sink.filtered += 1;
        return ConsoleOut { ok: true, rc: 0, emitted: false, colored: false, .. };
    }
    var buf: u8[>..] = [];
    if sink.tty { buf.append("[C]"); }
    buf.append("[");
    buf.append(observe_console_core::level_tag(level));
    buf.append("] ");
    buf.append(msg);
    sink.written += 1;
    var out = ConsoleOut { ok: true, rc: 0, emitted: true, colored: sink.tty, .. };
    out.line = buf[..];
    return out;
}

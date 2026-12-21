namespace observe_console_core;

import std;

inline fn level_tag(level: i64) -> const u8[:] {
    if level == 0 { return "TRC"; }
    if level == 1 { return "DBG"; }
    if level == 2 { return "INF"; }
    if level == 3 { return "WRN"; }
    return "ERR";
}

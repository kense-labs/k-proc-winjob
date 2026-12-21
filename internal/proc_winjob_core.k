namespace proc_winjob_core;
import std;

inline fn has_pid(pids: const i64[16]&, n: i64, pid: i64) -> bool {
    for i in n {
        if pids[(i) & 15] == pid { return true; }
    }
    return false;
}

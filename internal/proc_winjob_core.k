namespace proc_winjob_core;
import std;

fn has_pid(pids: i64[16], n: i64, pid: i64) -> bool {
    for i in n {
        if pids[i] == pid { return true; }
    }
    return false;
}

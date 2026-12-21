namespace proc_winjob;
import std;
import .internal.proc_winjob_core;

struct JobObject {
    active:    bool    = true,
    max_procs: i64     = 4,
    count:     i64     = 0,
    pids:      i64[16] = [0; 16],
}

inline fn winjob_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "job closed or invalid pid"; }
    if rc == 2 { return "pid already attached"; }
    return "job process limit reached";
}

inline fn attach_process(job: JobObject&, pid: i64) -> i64 {
    if !job.active || pid <= 0 || job.max_procs < 1 || job.max_procs > 16 {
        return 1;
    }
    if proc_winjob_core::has_pid(job.pids, job.count, pid) {
        return 2;
    }
    if job.count >= job.max_procs {
        return 3;
    }
    job.pids[(job.count) & 15] = pid;
    job.count += 1;
    return 0;
}

inline fn terminate_all(job: JobObject&) -> i64 {
    let killed = job.count;
    job.count = 0;
    job.active = false;
    return killed;
}

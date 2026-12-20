import std;
import proc_winjob from "..";

fn main() {
    var job = proc_winjob::JobObject { active: true, max_procs: 2, .. };
    // 01: attach up to quota
    assert(proc_winjob::attach_process(job, 10) == 0);
    assert(proc_winjob::attach_process(job, 20) == 0 && job.count == 2);

    // 02: quota exceeded & duplicate diagnostics
    let rc_lim = proc_winjob::attach_process(job, 30);
    assert(rc_lim == 3 && job.count == 2 && proc_winjob::winjob_diagnostic(rc_lim) == "job process limit reached");
    let rc_dup = proc_winjob::attach_process(job, 10);
    assert(rc_dup == 2 && proc_winjob::winjob_diagnostic(rc_dup) == "pid already attached");

    // 03: terminate_all closes job and returns count
    assert(proc_winjob::terminate_all(job) == 2 && !job.active && job.count == 0);
    assert(proc_winjob::attach_process(job, 40) == 1);
    print("E2E OK");
}

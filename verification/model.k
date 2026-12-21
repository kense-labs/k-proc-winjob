import std;
import proc_winjob from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for active in 0..2 {
        for lim in 1..3 {
            for pre in 0..3 {
                let n_pre = if pre > lim { lim } else { pre };
                for pid in 0..3 {
                    var job = proc_winjob::JobObject { active: active == 1, max_procs: lim, .. };
                    for i in n_pre { job.pids[i] = i + 1; }
                    job.count = n_pre;
                    let is_dup = pid >= 1 && pid <= n_pre;
                    let want = active == 1 && pid > 0 && !is_dup && n_pre < lim;
                    let rc = proc_winjob::attach_process(job, pid);
                    var ok = true;
                    if want {
                        if rc != 0 || job.count != n_pre + 1 { ok = false; }
                    } else {
                        if rc == 0 || job.count != n_pre { ok = false; }
                    }
                    law(k, want, rc == 0, ok);
                    k += 1;
                }
            }
        }
    }
    var job = proc_winjob::JobObject { active: true, max_procs: 3, .. };
    let _ = proc_winjob::attach_process(job, 10);
    let _ = proc_winjob::attach_process(job, 20);
    let rd = proc_winjob::detach_process(job, 10);
    law(k, true, rd == 0 && !proc_winjob::contains_process(job, 10), proc_winjob::contains_process(job, 20) && proc_winjob::remaining_slots(job) == 2); k += 1;
    let killed = proc_winjob::terminate_all(job);
    law(k, true, killed == 1 && !proc_winjob::is_active(job), proc_winjob::remaining_slots(job) == 0); k += 1;
}

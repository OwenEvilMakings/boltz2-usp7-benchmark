import os
import subprocess

os.makedirs("/content/usp7-work/out", exist_ok=True)
subprocess.run(["tar", "xzf", "/content/usp7_payload.tgz", "-C", "/content/usp7-work"], check=True)

pid_file = "/content/usp7-work/job.pid"
alive = False
if os.path.exists(pid_file):
    try:
        os.kill(int(open(pid_file).read().strip()), 0)
        alive = True
    except Exception:
        alive = False

if alive:
    print("ALREADY_RUNNING", open(pid_file).read().strip())
elif os.path.exists("/content/usp7-work/out/03_usp7_aspirin.done"):
    print("ALREADY_DONE")
else:
    log_fh = open("/content/usp7-work/job.log", "w")
    proc = subprocess.Popen(
        ["bash", "/content/usp7-work/run_benchmark.sh"],
        cwd="/content/usp7-work",
        stdin=subprocess.DEVNULL,
        stdout=log_fh,
        stderr=subprocess.STDOUT,
        start_new_session=True,
        close_fds=True,
    )
    log_fh.close()
    open(pid_file, "w").write(str(proc.pid))
    print("LAUNCHED_PID", proc.pid)

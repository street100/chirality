import os,sys,resource
for e in sys.argv[1:]:
    rows=[]
    for _ in range(5):
        pid=os.fork()
        if pid==0:
            resource.setrlimit(resource.RLIMIT_STACK,(resource.RLIM_INFINITY,resource.RLIM_INFINITY))
            fd=os.open(os.devnull,os.O_WRONLY); os.dup2(fd,1); os.execv(e,[e])
        _,st,ru=os.wait4(pid,0); rows.append((ru.ru_minflt,ru.ru_utime,ru.ru_stime))
    print(os.path.basename(e), "minflt", sorted(r[0] for r in rows), "user", ["%.3f"%r[1] for r in rows], "sys", ["%.3f"%r[2] for r in rows])

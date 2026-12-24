import sys, csv, datetime
rows = list(csv.DictReader(open(sys.argv[1]), delimiter='\t'))
min_ms = float(sys.argv[2]) if len(sys.argv) > 2 else 400
T = [float(r['t'])*1000 for r in rows]; R = [int(r['run_ns'])/1e6 for r in rows]
n = len(rows); i = 0
print('start(UTC)\tdur_ms\tmain_run\tmain_wait\traster_cpu\tdisk_cpu\tdartworker_cpu\tthrottled\tmain states (samples)')
while i < n:
    j = i
    while j + 1 < n and R[j+1] - R[i] <= 3 + 0.01 * (T[j+1] - T[i]): j += 1
    dt = T[j] - T[i]
    if dt >= min_ms:
        a, b = rows[i], rows[j]
        st = {}
        for r in rows[i:j+1]:
            k = r['state'] + ':' + r['syscall']; st[k] = st.get(k, 0) + 1
        top = sorted(st.items(), key=lambda x: -x[1])[:4]
        print('\t'.join(str(x) for x in (datetime.datetime.fromtimestamp(T[i]/1000, datetime.UTC).strftime('%H:%M:%S.%f')[:-3], round(dt),
            round(R[j]-R[i]), round((int(b['wait_ns'])-int(a['wait_ns']))/1e6),
            (int(b['raster_ticks'])-int(a['raster_ticks']))*10, (int(b['llvmpipe_ticks'])-int(a['llvmpipe_ticks']))*10,
            (int(b['worker_ticks'])-int(a['worker_ticks']))*10, round((int(b['throttled_ns'])-int(a['throttled_ns']))/1e6), top)))
        i = j + 1
    else:
        i += 1

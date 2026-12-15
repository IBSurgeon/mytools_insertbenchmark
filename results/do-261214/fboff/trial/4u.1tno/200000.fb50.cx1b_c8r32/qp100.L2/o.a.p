vmstat: no process found
iostat: no process found
top: no process found
Before perf loops
After perf loops
Fork loops 1 of 4
Fork loops 2 of 4
Fork loops 3 of 4
Fork loops 4 of 4
rates
per interval
4 processes, 2000 rows-per-process, 25 seconds, 320.0 rows-per-second, 80.0 rows-per-second-per-user, 204192 queries, 8167.6 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	2.4	0.0	829.3	13.0	0.007	0.075	2.592	41.475	320.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	44061	36.4	137.691	0.113750

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	2.4	0.0	829.3	13.0	0.000	0.003	0.102	1.625	8167.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	44061	36.4	5.395	0.004457

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	915.5	14640.3	0.200	0.020	0.050	15.99	0.000	0.000	0.000	0.000	0.000	0.000	0.000	0.000	0.040	3.347	

dbGB	0.047
dbdirGB	0.047	/data/m/fb

bench       4335 42.1  2.0 25853336 680848 ?     Sl   11:33   1:01 /opt/fb50/bin/firebird

Max insert
0.020
0.016
0.016
Max delete
0.011
0.009
0.007
Max query
0.005
0.005
0.004

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        40         0         0         0         0         0         0    0.015922
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        39         1         0         0         0         0         0    0.016074
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        40         0         0         0         0         0         0    0.015920
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        39         1         0         0         0         0         0    0.019840

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        32         8         0         0         0         0         0         0    0.009235
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        37         3         0         0         0         0         0         0    0.006749
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        37         3         0         0         0         0         0         0    0.006765
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        36         4         0         0         0         0         0         0    0.011287

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      6370     44909        63         2         0         0         0         0         0         0    0.004771
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      2068     47987        55         2         0         0         0         0         0         0    0.004716
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      1559     48465        56         0         0         0         0         0         0         0    0.003197
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      6359     46251        46         0         0         0         0         0         0         0    0.003763

insert, delete and query rate at nth percentile
50th, 10 / 21 = 100 insert, 100 delete, 2400 query
75th, 16 / 21 = 100 insert, 100 delete, 2368 query
90th, 19 / 21 = 100 insert, 100 delete, 2303 query
95th, 20 / 21 = 50 insert, 50 delete, 2272 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 2416 query
75th, 16 / 21 = 100 insert, 100 delete, 2383 query
90th, 19 / 21 = 100 insert, 100 delete, 2352 query
95th, 20 / 21 = 50 insert, 50 delete, 2320 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 2448 query
75th, 16 / 21 = 100 insert, 100 delete, 2400 query
90th, 19 / 21 = 100 insert, 100 delete, 2368 query
95th, 20 / 21 = 50 insert, 50 delete, 2320 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 2464 query
75th, 16 / 21 = 100 insert, 100 delete, 2384 query
90th, 19 / 21 = 100 insert, 100 delete, 2367 query
95th, 20 / 21 = 50 insert, 50 delete, 2336 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query

CPU seconds
client: 7.71 user, 1.35 system, 9.1 total
dbms: 0.0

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
4 processes, 2000 rows-per-process, 25 seconds, 320.0 rows-per-second, 80.0 rows-per-second-per-user, 217056 queries, 8682.2 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	2.4	0.0	1664.2	13.0	0.007	0.075	5.200	41.740	320.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	48862	36.2	152.694	0.113125

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	2.4	0.0	1664.2	13.0	0.000	0.003	0.192	1.538	8682.2

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	48862	36.2	5.628	0.004169

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	1839.1	14736.0	1.133	0.060	0.033	8.013	0.000	0.000	0.000	0.000	0.000	0.000	916.7	0.020	0.083	4.487	

dbGB	0.047
dbdirGB	0.047	/data/m/fb

bench       4375 42.4  2.0 25779476 680556 ?     Sl   11:33   1:02 /opt/fb50/bin/firebird

Max insert
0.022
0.021
0.020
Max delete
0.009
0.007
0.007
Max query
0.004
0.004
0.003

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        30        10         0         0         0         0         0    0.021058
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        34         6         0         0         0         0         0    0.021981
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        31         9         0         0         0         0         0    0.019593
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        37         3         0         0         0         0         0    0.017053

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        36         4         0         0         0         0         0         0    0.006194
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        38         2         0         0         0         0         0         0    0.006860
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        38         2         0         0         0         0         0         0    0.006607
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        37         3         0         0         0         0         0         0    0.009474

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      7989     46747        64         0         0         0         0         0         0         0    0.003763
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      3751     49477        52         0         0         0         0         0         0         0    0.003605
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      3916     49127        45         0         0         0         0         0         0         0    0.003065
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      9237     46616        35         0         0         0         0         0         0         0    0.002360

insert, delete and query rate at nth percentile
50th, 10 / 21 = 100 insert, 100 delete, 2576 query
75th, 16 / 21 = 100 insert, 100 delete, 2511 query
90th, 19 / 21 = 100 insert, 100 delete, 2448 query
95th, 20 / 21 = 50 insert, 50 delete, 2415 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 2576 query
75th, 16 / 21 = 100 insert, 100 delete, 2511 query
90th, 19 / 21 = 100 insert, 100 delete, 2464 query
95th, 20 / 21 = 50 insert, 50 delete, 2448 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 2608 query
75th, 16 / 21 = 100 insert, 100 delete, 2528 query
90th, 19 / 21 = 100 insert, 50 delete, 2464 query
95th, 20 / 21 = 50 insert, 50 delete, 2448 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 2623 query
75th, 16 / 21 = 100 insert, 100 delete, 2512 query
90th, 19 / 21 = 100 insert, 100 delete, 2480 query
95th, 20 / 21 = 50 insert, 50 delete, 2479 query
99th, 21 / 21 = 50 insert, 50 delete, 48 query

CPU seconds
client: 7.78 user, 1.29 system, 9.1 total
dbms: 0.0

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
4 processes, 60000 rows-per-process, 604 seconds, 397.3 rows-per-second, 99.3 rows-per-second-per-user, 1163968 queries, 1927.0 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.1	0.0	1257.9	19.6	0.000	0.002	3.166	50.605	397.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	13119	47.3	33.020	0.119078

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.1	0.0	1257.9	19.6	0.000	0.000	0.653	10.434	1927.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	13119	47.3	6.808	0.024551

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	1262.0	20171.6	0.681	0.055	0.042	15.98	0.022	227.4	0.000	0.000	0.017	284.4	0.074	0.021	0.053	3.749	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11569  193  8.8 25995940 2899720 ?    Sl   14:22  24:00 /opt/fb50/bin/firebird

Max insert
0.030
0.029
0.026
Max delete
0.014
0.013
0.012
Max query
0.017
0.017
0.015

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      1121        79         0         0         0         0         0    0.024706
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      1019       181         0         0         0         0         0    0.029447
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      1062       138         0         0         0         0         0    0.029767
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      1042       158         0         0         0         0         0    0.026199

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       887       313         0         0         0         0         0         0    0.012511
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       848       352         0         0         0         0         0         0    0.014467
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       933       267         0         0         0         0         0         0    0.011755
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       887       313         0         0         0         0         0         0    0.012122

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     45003    147537      2513     96659         0         0         0         0         0         0    0.015479
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     42822    147900      2392     96613         1         0         0         0         0         0    0.017080
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     44632    147439      2326     96818         1         0         0         0         0         0    0.016623
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     42904    149205      2406     96813         0         0         0         0         0         0    0.014449

insert, delete and query rate at nth percentile
50th, 300 / 600 = 100 insert, 100 delete, 480 query
75th, 450 / 600 = 100 insert, 100 delete, 464 query
90th, 540 / 600 = 100 insert, 100 delete, 432 query
95th, 570 / 600 = 100 insert, 100 delete, 431 query
99th, 594 / 600 = 50 insert, 50 delete, 400 query
50th, 300 / 601 = 100 insert, 100 delete, 480 query
75th, 451 / 601 = 100 insert, 100 delete, 464 query
90th, 541 / 601 = 100 insert, 100 delete, 432 query
95th, 571 / 601 = 100 insert, 100 delete, 416 query
99th, 595 / 601 = 100 insert, 100 delete, 400 query
50th, 300 / 601 = 100 insert, 100 delete, 480 query
75th, 451 / 601 = 100 insert, 100 delete, 464 query
90th, 541 / 601 = 100 insert, 50 delete, 432 query
95th, 571 / 601 = 100 insert, 50 delete, 416 query
99th, 595 / 601 = 100 insert, 0 delete, 400 query
50th, 300 / 601 = 100 insert, 100 delete, 480 query
75th, 451 / 601 = 100 insert, 100 delete, 464 query
90th, 541 / 601 = 100 insert, 50 delete, 432 query
95th, 571 / 601 = 100 insert, 50 delete, 432 query
99th, 595 / 601 = 50 insert, 0 delete, 400 query

CPU seconds
client: 38.60 user, 7.73 system, 46.3 total
dbms: 2188.0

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
4 processes, 300000 rows-per-process, 605 seconds, 1983.4 rows-per-second, 495.8 rows-per-second-per-user, 1089696 queries, 1801.1 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.1	0.0	12700.4	99.3	0.000	0.000	6.403	51.242	1983.4

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	42476	50.2	21.416	0.025293

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.1	0.0	12700.4	99.3	0.000	0.000	7.051	56.429	1801.1

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	42476	50.2	23.583	0.027853

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	12590.6	100748	1.324	0.011	0.030	8.000	0.035	433.7	0.000	0.000	0.002	541.4	6293.2	0.020	0.483	33.58	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11886  235  8.8 26009388 2909748 ?    Sl   14:22  79:21 /opt/fb50/bin/firebird

Max insert
0.856
0.679
0.639
Max delete
0.580
0.427
0.213
Max query
0.021
0.016
0.016

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5360       636         1         3         0         0         0    0.855511
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5366       633         0         1         0         0         0    0.638857
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5216       782         0         2         0         0         0    0.679261
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5300       699         0         1         0         0         0    0.465608

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5462       532         2         2         2         0         0         0    0.579749
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5465       532         1         1         1         0         0         0    0.426663
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5470       528         1         1         0         0         0         0    0.093177
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5443       554         2         1         0         0         0         0    0.212564

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     32292    142689      6453     90933         1         0         0         0         0         0    0.021092
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     32768    142982      6230     90708         0         0         0         0         0         0    0.015696
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     33253    140834      6166     90627         0         0         0         0         0         0    0.015921
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     35365    141646      5621     91128         0         0         0         0         0         0    0.014894

insert, delete and query rate at nth percentile
50th, 300 / 601 = 500 insert, 500 delete, 448 query
75th, 451 / 601 = 500 insert, 500 delete, 432 query
90th, 541 / 601 = 500 insert, 500 delete, 400 query
95th, 571 / 601 = 499 insert, 499 delete, 399 query
99th, 595 / 601 = 498 insert, 498 delete, 368 query
50th, 300 / 601 = 500 insert, 500 delete, 448 query
75th, 451 / 601 = 500 insert, 500 delete, 432 query
90th, 541 / 601 = 500 insert, 500 delete, 400 query
95th, 571 / 601 = 499 insert, 499 delete, 400 query
99th, 595 / 601 = 499 insert, 499 delete, 384 query
50th, 300 / 601 = 500 insert, 500 delete, 448 query
75th, 451 / 601 = 500 insert, 500 delete, 432 query
90th, 541 / 601 = 500 insert, 500 delete, 400 query
95th, 571 / 601 = 499 insert, 499 delete, 400 query
99th, 595 / 601 = 499 insert, 499 delete, 352 query
50th, 300 / 601 = 500 insert, 500 delete, 448 query
75th, 451 / 601 = 500 insert, 500 delete, 432 query
90th, 541 / 601 = 500 insert, 500 delete, 416 query
95th, 571 / 601 = 499 insert, 499 delete, 400 query
99th, 595 / 601 = 499 insert, 499 delete, 368 query

CPU seconds
client: 39.66 user, 8.54 system, 48.2 total
dbms: 2312.0

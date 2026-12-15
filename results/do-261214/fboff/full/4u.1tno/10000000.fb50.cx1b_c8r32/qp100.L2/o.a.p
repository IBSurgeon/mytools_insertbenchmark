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
4 processes, 60000 rows-per-process, 605 seconds, 396.6 rows-per-second, 99.1 rows-per-second-per-user, 5749232 queries, 9502.8 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.1	0.0	1311.3	20.5	0.000	0.002	3.306	52.906	396.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	55538	45.9	140.035	0.115786

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.1	0.0	1311.3	20.5	0.000	0.000	0.138	2.208	9502.8

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	55538	45.9	5.844	0.004832

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	1286.2	20573.8	1.355	0.106	0.046	16.00	0.034	433.9	0.000	0.000	0.008	721.5	0.074	0.021	0.061	4.720	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11569  251  8.8 26003236 2908940 ?    Sl   14:22  64:08 /opt/fb50/bin/firebird

Max insert
0.404
0.401
0.034
Max delete
0.468
0.099
0.096
Max query
0.006
0.006
0.005

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       956       242         0         2         0         0         0    0.404271
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       949       250         0         1         0         0         0    0.401405
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       957       243         0         0         0         0         0    0.033760
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       998       202         0         0         0         0         0    0.024181

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1111        88         0         1         0         0         0         0    0.095593
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1104        94         1         1         0         0         0         0    0.098540
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1130        69         0         0         1         0         0         0    0.467967
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1118        81         0         1         0         0         0         0    0.079238

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     10230   1418013      1642         3         0         0         0         0         0         0    0.006117
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      8654   1422451      1615         0         0         0         0         0         0         0    0.003993
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      8580   1429711      1627         2         0         0         0         0         0         0    0.004839
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     12358   1432811      1534         1         0         0         0         0         0         0    0.006164

insert, delete and query rate at nth percentile
50th, 300 / 601 = 100 insert, 100 delete, 2368 query
75th, 451 / 601 = 100 insert, 100 delete, 2335 query
90th, 541 / 601 = 100 insert, 100 delete, 2303 query
95th, 571 / 601 = 100 insert, 100 delete, 2271 query
99th, 595 / 601 = 100 insert, 100 delete, 2223 query
50th, 300 / 601 = 100 insert, 100 delete, 2384 query
75th, 451 / 601 = 100 insert, 100 delete, 2336 query
90th, 541 / 601 = 100 insert, 100 delete, 2303 query
95th, 571 / 601 = 100 insert, 100 delete, 2287 query
99th, 595 / 601 = 100 insert, 100 delete, 2239 query
50th, 300 / 601 = 100 insert, 100 delete, 2384 query
75th, 451 / 601 = 100 insert, 100 delete, 2352 query
90th, 541 / 601 = 100 insert, 100 delete, 2304 query
95th, 571 / 601 = 100 insert, 100 delete, 2288 query
99th, 595 / 601 = 100 insert, 100 delete, 2240 query
50th, 300 / 601 = 100 insert, 100 delete, 2400 query
75th, 451 / 601 = 100 insert, 100 delete, 2367 query
90th, 541 / 601 = 100 insert, 100 delete, 2320 query
95th, 571 / 601 = 100 insert, 100 delete, 2304 query
99th, 595 / 601 = 100 insert, 100 delete, 2272 query

CPU seconds
client: 224.23 user, 34.83 system, 259.1 total
dbms: 1192.0

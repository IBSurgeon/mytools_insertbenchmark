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
4 processes, 600000 rows-per-process, 623 seconds, 3852.3 rows-per-second, 963.0 rows-per-second-per-user, 5312896 queries, 8527.9 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
124	0.1	0.0	12316.2	192.4	0.000	0.000	3.197	51.152	3852.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
130	73443	50.7	19.065	0.013155

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
124	0.1	0.0	12316.2	192.4	0.000	0.000	1.444	23.107	8527.9

nsamp	cs/s	cpu/s	cs/q	cpu/q
130	73443	50.7	8.612	0.005942

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	12410.4	198554	1.330	0.012	0.045	16.00	0.034	418.4	0.000	0.000	0.008	523.0	0.081	0.022	0.565	29.23	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11569  282  8.8 26151148 2910520 ?    Sl   14:22 190:03 /opt/fb50/bin/firebird

Max insert
0.877
0.667
0.368
Max delete
0.926
0.606
0.601
Max query
0.008
0.008
0.008

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      7214      4775         5         6         0         0         0    0.877491
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      7812      4182         3         3         0         0         0    0.666695
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      8272      3723         4         1         0         0         0    0.368398
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      7023      4972         5         0         0         0         0    0.111329

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     10533      1462         2         0         3         0         0         0    0.926500
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     10542      1453         2         1         2         0         0         0    0.600532
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     11609       388         2         0         1         0         0         0    0.606087
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     10712      1286         2         0         0         0         0         0    0.033486

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      7404   1302387     11988        13         0         0         0         0         0         0    0.008313
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      3928   1307151     11376        25         0         0         0         0         0         0    0.008137
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      4415   1311925     11035        17         0         0         0         0         0         0    0.008118
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     10261   1320166     10789        16         0         0         0         0         0         0    0.008148

insert, delete and query rate at nth percentile
50th, 310 / 620 = 1000 insert, 1000 delete, 2128 query
75th, 465 / 620 = 950 insert, 950 delete, 2095 query
90th, 558 / 620 = 900 insert, 900 delete, 2048 query
95th, 589 / 620 = 850 insert, 850 delete, 2016 query
99th, 614 / 620 = 0 insert, 0 delete, 1792 query
50th, 310 / 619 = 1000 insert, 1000 delete, 2144 query
75th, 464 / 619 = 950 insert, 998 delete, 2096 query
90th, 557 / 619 = 900 insert, 900 delete, 2064 query
95th, 588 / 619 = 800 insert, 850 delete, 2032 query
99th, 613 / 619 = 0 insert, 0 delete, 1808 query
50th, 310 / 619 = 1000 insert, 1000 delete, 2144 query
75th, 464 / 619 = 1000 insert, 1000 delete, 2111 query
90th, 557 / 619 = 1000 insert, 1000 delete, 2064 query
95th, 588 / 619 = 999 insert, 999 delete, 2032 query
99th, 613 / 619 = 0 insert, 0 delete, 1792 query
50th, 310 / 619 = 1000 insert, 1000 delete, 2160 query
75th, 464 / 619 = 950 insert, 1000 delete, 2127 query
90th, 557 / 619 = 850 insert, 1000 delete, 2080 query
95th, 588 / 619 = 800 insert, 999 delete, 2063 query
99th, 613 / 619 = 0 insert, 0 delete, 1839 query

CPU seconds
client: 229.16 user, 38.84 system, 268.0 total
dbms: 1446.0

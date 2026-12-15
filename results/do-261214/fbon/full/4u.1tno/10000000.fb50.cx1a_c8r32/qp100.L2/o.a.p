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
4 processes, 60000 rows-per-process, 604 seconds, 397.3 rows-per-second, 99.3 rows-per-second-per-user, 5874272 queries, 9725.6 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.1	0.0	2621.4	20.5	0.000	0.002	6.598	52.843	397.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	61099	45.7	153.787	0.114982

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.1	0.0	2621.4	20.5	0.000	0.000	0.270	2.159	9725.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	61099	45.7	6.282	0.004697

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	2568.5	20563.7	1.319	0.052	0.031	8.007	0.020	432.1	0.000	0.000	0.008	540.4	1281.9	0.020	0.114	7.628	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11886  234  8.8 26003428 2909124 ?    Sl   14:22  76:22 /opt/fb50/bin/firebird

Max insert
0.702
0.681
0.078
Max delete
0.554
0.492
0.110
Max query
0.006
0.006
0.005

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       592       607         1         0         0         0         0    0.078488
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       596       601         2         1         0         0         0    0.680959
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       610       590         0         0         0         0         0    0.033347
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       641       558         0         1         0         0         0    0.701849

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1040       159         0         1         0         0         0         0    0.109991
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1063       135         1         0         1         0         0         0    0.553550
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1059       140         0         0         1         0         0         0    0.492480
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      1107        93         0         0         0         0         0         0    0.012990

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     19156   1438556      1727         1         0         0         0         0         0         0    0.004561
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     15534   1442803      1693         2         0         0         0         0         0         0    0.006468
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     18859   1452446      1638         1         0         0         0         0         0         0    0.004162
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     22593   1457671      1591         1         0         0         0         0         0         0    0.005578

insert, delete and query rate at nth percentile
50th, 300 / 601 = 100 insert, 100 delete, 2416 query
75th, 451 / 601 = 100 insert, 100 delete, 2384 query
90th, 541 / 601 = 100 insert, 100 delete, 2336 query
95th, 571 / 601 = 100 insert, 100 delete, 2320 query
99th, 595 / 601 = 100 insert, 100 delete, 2240 query
50th, 300 / 601 = 100 insert, 100 delete, 2431 query
75th, 451 / 601 = 100 insert, 100 delete, 2384 query
90th, 541 / 601 = 100 insert, 100 delete, 2351 query
95th, 571 / 601 = 100 insert, 100 delete, 2320 query
99th, 595 / 601 = 100 insert, 100 delete, 2256 query
50th, 300 / 601 = 100 insert, 100 delete, 2448 query
75th, 451 / 601 = 100 insert, 100 delete, 2400 query
90th, 541 / 601 = 100 insert, 100 delete, 2368 query
95th, 571 / 601 = 100 insert, 100 delete, 2336 query
99th, 595 / 601 = 100 insert, 100 delete, 2272 query
50th, 300 / 601 = 100 insert, 100 delete, 2463 query
75th, 451 / 601 = 100 insert, 100 delete, 2416 query
90th, 541 / 601 = 100 insert, 100 delete, 2368 query
95th, 571 / 601 = 100 insert, 100 delete, 2351 query
99th, 595 / 601 = 100 insert, 100 delete, 2288 query

CPU seconds
client: 219.61 user, 36.58 system, 256.2 total
dbms: 1205.0

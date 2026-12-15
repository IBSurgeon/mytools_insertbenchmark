TODO: reset Postgres replication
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
TODO reset replication state
4 processes, 300000 rows-per-process, 603 seconds, 1990.0 rows-per-second, 497.5 rows-per-second-per-user, 12248656 queries, 20312.8 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	23.5	2.3	0.000	0.000	0.012	1.202	1990.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	75532	49.3	37.956	0.024771

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	23.5	2.3	0.000	0.000	0.001	0.118	20312.8

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	75532	49.3	3.718	0.002427

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	23.57	2399.5	1.262	5.705	0.320	140.8	0.069	0.477	0.000	0.000	0.006	0.678	5.534	0.081	0.008	0.325	

dbGB	2.842
dbdirGB	8.020	/data/m/pg

bench      28593  0.7  0.8 24740048 268292 ?     Ss   14:56   0:04 postgres: root ib 127.0.0.1(53304) idle

Max insert
0.008
0.007
0.007
Max delete
0.005
0.005
0.005
Max query
0.009
0.007
0.007

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        46      5880        74         0         0         0         0         0         0    0.006397
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        60      5903        37         0         0         0         0         0         0    0.006675
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       117      5848        35         0         0         0         0         0         0    0.006644
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        85      5846        69         0         0         0         0         0         0    0.007947

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      3120      2866        14         0         0         0         0         0         0    0.005179
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      3359      2640         1         0         0         0         0         0         0    0.004075
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      3191      2805         4         0         0         0         0         0         0    0.004581
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      3124      2869         7         0         0         0         0         0         0    0.005066

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3010301     50047      3151         5         0         0         0         0         0         0    0.007219
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2985607     51361      2816         8         0         0         0         0         0         0    0.007147
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3012374     51226      2762         6         0         0         0         0         0         0    0.009336
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3026870     49106      3006        10         0         0         0         0         0         0    0.005360

insert, delete and query rate at nth percentile
50th, 300 / 600 = 500 insert, 500 delete, 5055 query
75th, 450 / 600 = 500 insert, 500 delete, 4911 query
90th, 540 / 600 = 500 insert, 500 delete, 4799 query
95th, 570 / 600 = 450 insert, 450 delete, 4733 query
99th, 594 / 600 = 350 insert, 350 delete, 4607 query
50th, 300 / 600 = 500 insert, 500 delete, 5023 query
75th, 450 / 600 = 500 insert, 500 delete, 4879 query
90th, 540 / 600 = 450 insert, 500 delete, 4765 query
95th, 570 / 600 = 400 insert, 450 delete, 4671 query
99th, 594 / 600 = 350 insert, 300 delete, 4575 query
50th, 300 / 600 = 500 insert, 500 delete, 5071 query
75th, 450 / 600 = 500 insert, 500 delete, 4943 query
90th, 540 / 600 = 450 insert, 500 delete, 4847 query
95th, 570 / 600 = 400 insert, 450 delete, 4783 query
99th, 594 / 600 = 300 insert, 350 delete, 4575 query
50th, 300 / 600 = 500 insert, 500 delete, 5086 query
75th, 450 / 600 = 500 insert, 500 delete, 4943 query
90th, 540 / 600 = 450 insert, 500 delete, 4847 query
95th, 570 / 600 = 450 insert, 450 delete, 4783 query
99th, 594 / 600 = 350 insert, 300 delete, 4591 query

CPU seconds
client: 178.00 user, 54.40 system, 232.4 total
dbms: -1.0

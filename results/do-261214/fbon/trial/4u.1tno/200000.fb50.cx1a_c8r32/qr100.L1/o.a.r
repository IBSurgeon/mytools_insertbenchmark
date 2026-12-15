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
4 processes, 2000 rows-per-process, 24 seconds, 333.3 rows-per-second, 83.3 rows-per-second-per-user, 263088 queries, 10962.0 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	2.4	0.0	1653.6	12.9	0.007	0.072	4.961	39.737	333.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	56890	35.6	170.687	0.106811

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	2.4	0.0	1653.6	12.9	0.000	0.002	0.151	1.208	10962.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	56890	35.6	5.190	0.003248

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	1834.2	14696.0	0.800	0.043	0.030	8.013	0.000	0.000	0.000	0.000	0.000	0.000	916.0	0.020	0.080	4.267	

dbGB	0.047
dbdirGB	0.047	/data/m/fb

bench       4375 17.9  2.0 25736092 663940 ?     Sl   11:33   0:21 /opt/fb50/bin/firebird

Max insert
0.019
0.019
0.018
Max delete
0.008
0.007
0.007
Max query
0.004
0.003
0.003

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        31         9         0         0         0         0         0    0.018192
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        35         5         0         0         0         0         0    0.019119
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        35         5         0         0         0         0         0    0.018851
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        33         7         0         0         0         0         0    0.017905

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        35         5         0         0         0         0         0         0    0.006966
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        36         4         0         0         0         0         0         0    0.006646
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        37         3         0         0         0         0         0         0    0.007035
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        37         3         0         0         0         0         0         0    0.007680

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     22030     43612        54         0         0         0         0         0         0         0    0.003534
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     20894     44000        50         0         0         0         0         0         0         0    0.003158
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     18695     45016        49         0         0         0         0         0         0         0    0.003181
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     26955     41698        35         0         0         0         0         0         0         0    0.002017

insert, delete and query rate at nth percentile
50th, 10 / 21 = 100 insert, 100 delete, 3135 query
75th, 16 / 21 = 100 insert, 100 delete, 3023 query
90th, 19 / 21 = 100 insert, 100 delete, 2976 query
95th, 20 / 21 = 50 insert, 50 delete, 2943 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 3152 query
75th, 16 / 21 = 100 insert, 100 delete, 3087 query
90th, 19 / 21 = 100 insert, 100 delete, 3023 query
95th, 20 / 21 = 50 insert, 50 delete, 2896 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 3119 query
75th, 16 / 21 = 100 insert, 100 delete, 3040 query
90th, 19 / 21 = 100 insert, 100 delete, 3005 query
95th, 20 / 21 = 50 insert, 50 delete, 2976 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 3215 query
75th, 16 / 21 = 100 insert, 100 delete, 3071 query
90th, 19 / 21 = 100 insert, 100 delete, 3007 query
95th, 20 / 21 = 50 insert, 50 delete, 2992 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query

CPU seconds
client: 7.63 user, 1.35 system, 9.0 total
dbms: 0.0

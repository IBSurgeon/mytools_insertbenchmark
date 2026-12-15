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
4 processes, 2000 rows-per-process, 24 seconds, 333.3 rows-per-second, 83.3 rows-per-second-per-user, 780080 queries, 32503.3 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	0.0	0.0	9.3	1.1	0.000	0.000	0.028	3.390	333.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	109584	38.6	328.785	0.115812

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	0.0	0.0	9.3	1.1	0.000	0.000	0.000	0.035	32503.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	109584	38.6	3.371	0.001188

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	8.667	736.5	0.133	1.233	0.193	79.02	0.000	0.000	0.000	0.000	0.000	0.000	4.267	0.080	0.000	0.180	

dbGB	0.074
dbdirGB	0.235	/data/m/pg

bench       7045  0.0  0.0 24739260 9216 ?       Ss   11:33   0:00 postgres: autovacuum launcher 

Max insert
0.005
0.004
0.004
Max delete
0.002
0.002
0.002
Max query
0.004
0.004
0.003

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        40         0         0         0         0         0         0         0    0.003149
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        40         0         0         0         0         0         0         0    0.003552
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        39         1         0         0         0         0         0         0    0.004115
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         3        34         3         0         0         0         0         0         0    0.004514

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        31         9         0         0         0         0         0         0         0    0.002028
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        26        14         0         0         0         0         0         0         0    0.002046
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        31         9         0         0         0         0         0         0         0    0.001840
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        34         6         0         0         0         0         0         0         0    0.002452

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    199976       143        25         0         0         0         0         0         0         0    0.003457
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    191676       190        21         1         0         0         0         0         0         0    0.004129
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    186349       168        27         0         0         0         0         0         0         0    0.003675
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    201317       178        25         0         0         0         0         0         0         0    0.003381

insert, delete and query rate at nth percentile
50th, 10 / 21 = 100 insert, 100 delete, 9455 query
75th, 16 / 21 = 100 insert, 100 delete, 9102 query
90th, 19 / 21 = 100 insert, 100 delete, 8847 query
95th, 20 / 21 = 50 insert, 50 delete, 8815 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 20 = 100 insert, 100 delete, 9214 query
75th, 15 / 20 = 100 insert, 100 delete, 8911 query
90th, 18 / 20 = 100 insert, 100 delete, 8878 query
95th, 19 / 20 = 100 insert, 100 delete, 8782 query
99th, 20 / 20 = 50 insert, 50 delete, 8751 query
50th, 10 / 20 = 100 insert, 100 delete, 9007 query
75th, 15 / 20 = 100 insert, 100 delete, 8862 query
90th, 18 / 20 = 100 insert, 50 delete, 8734 query
95th, 19 / 20 = 100 insert, 50 delete, 8719 query
99th, 20 / 20 = 50 insert, 50 delete, 8703 query
50th, 10 / 20 = 100 insert, 100 delete, 9406 query
75th, 15 / 20 = 100 insert, 100 delete, 9231 query
90th, 18 / 20 = 100 insert, 100 delete, 9118 query
95th, 19 / 20 = 100 insert, 100 delete, 9055 query
99th, 20 / 20 = 50 insert, 50 delete, 8638 query

CPU seconds
client: 6.47 user, 3.16 system, 9.6 total
dbms: 0.0

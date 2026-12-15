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
4 processes, 2000 rows-per-process, 24 seconds, 333.3 rows-per-second, 83.3 rows-per-second-per-user, 503184 queries, 20966.0 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	0.0	0.0	7.3	0.2	0.000	0.000	0.022	0.754	333.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	69583	38.6	208.769	0.115812

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	0.0	0.0	7.3	0.2	0.000	0.000	0.000	0.012	20966.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	69583	38.6	3.319	0.001841

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	7.933	285.9	3.067	22.93	0.263	36.58	0.000	0.000	0.000	0.000	0.000	0.000	3.200	0.083	0.000	0.107	

dbGB	0.074
dbdirGB	0.235	/data/m/pg

bench       7045  0.0  0.0 24739260 9216 ?       Ss   11:33   0:00 postgres: autovacuum launcher 

Max insert
0.004
0.003
0.003
Max delete
0.003
0.002
0.001
Max query
0.006
0.005
0.004

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        40         0         0         0         0         0         0         0    0.002926
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1        39         0         0         0         0         0         0         0    0.002660
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         2        38         0         0         0         0         0         0         0    0.003978
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         3        37         0         0         0         0         0         0         0    0.002928

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        38         2         0         0         0         0         0         0         0    0.001459
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        32         8         0         0         0         0         0         0         0    0.001424
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        33         7         0         0         0         0         0         0         0    0.003378
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        35         5         0         0         0         0         0         0         0    0.001999

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    126822       620        29         1         0         0         0         0         0         0    0.006299
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    124284       446        22         0         0         0         0         0         0         0    0.002937
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    125156       437        38         1         0         0         0         0         0         0    0.005027
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    124788       508        48         0         0         0         0         0         0         0    0.003783

insert, delete and query rate at nth percentile
50th, 10 / 20 = 100 insert, 100 delete, 5852 query
75th, 15 / 20 = 100 insert, 100 delete, 5710 query
90th, 18 / 20 = 50 insert, 50 delete, 5583 query
95th, 19 / 20 = 50 insert, 50 delete, 5487 query
99th, 20 / 20 = 50 insert, i_dps delete, 5471 query
50th, 10 / 21 = 100 insert, 100 delete, 5967 query
75th, 16 / 21 = 100 insert, 100 delete, 5759 query
90th, 19 / 21 = 100 insert, 100 delete, 5535 query
95th, 20 / 21 = 50 insert, 50 delete, 5470 query
99th, 21 / 21 = 50 insert, 50 delete, 64 query
50th, 10 / 21 = 100 insert, 100 delete, 6047 query
75th, 16 / 21 = 100 insert, 100 delete, 5615 query
90th, 19 / 21 = 100 insert, 100 delete, 5423 query
95th, 20 / 21 = 50 insert, 50 delete, 5390 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 5967 query
75th, 16 / 21 = 100 insert, 100 delete, 5519 query
90th, 19 / 21 = 100 insert, 100 delete, 5470 query
95th, 20 / 21 = 50 insert, 50 delete, 5263 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query

CPU seconds
client: 7.02 user, 2.20 system, 9.2 total
dbms: 0.0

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
4 processes, 2000 rows-per-process, 24 seconds, 333.3 rows-per-second, 83.3 rows-per-second-per-user, 250144 queries, 10422.6 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	2.4	0.0	821.5	12.8	0.007	0.072	2.465	39.419	333.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	51313	35.4	153.953	0.106211

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	2.4	0.0	821.5	12.8	0.000	0.002	0.079	1.261	10422.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	51313	35.4	4.923	0.003396

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	912.0	14592.0	0.000	0.000	0.050	16.00	0.000	0.000	0.000	0.000	0.000	0.000	0.000	0.000	0.040	3.233	

dbGB	0.047
dbdirGB	0.047	/data/m/fb

bench       4335 17.1  2.0 25670940 664400 ?     Sl   11:33   0:20 /opt/fb50/bin/firebird

Max insert
0.017
0.017
0.016
Max delete
0.009
0.008
0.008
Max query
0.004
0.004
0.003

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        40         0         0         0         0         0         0    0.015923
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        39         1         0         0         0         0         0    0.016793
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        40         0         0         0         0         0         0    0.015157
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0        39         1         0         0         0         0         0    0.016752

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        39         1         0         0         0         0         0         0    0.008486
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        35         5         0         0         0         0         0         0    0.006924
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        38         2         0         0         0         0         0         0    0.008339
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0        38         2         0         0         0         0         0         0    0.009269

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     16195     46066        59         0         0         0         0         0         0         0    0.003667
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     12654     48226        64         0         0         0         0         0         0         0    0.003297
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     14824     47002        46         0         0         0         0         0         0         0    0.003725
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     19103     45863        42         0         0         0         0         0         0         0    0.002654

insert, delete and query rate at nth percentile
50th, 10 / 21 = 100 insert, 100 delete, 2944 query
75th, 16 / 21 = 100 insert, 100 delete, 2864 query
90th, 19 / 21 = 100 insert, 100 delete, 2752 query
95th, 20 / 21 = 50 insert, 50 delete, 2751 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 2960 query
75th, 16 / 21 = 100 insert, 100 delete, 2879 query
90th, 19 / 21 = 100 insert, 100 delete, 2848 query
95th, 20 / 21 = 50 insert, 50 delete, 2800 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 2959 query
75th, 16 / 21 = 100 insert, 100 delete, 2928 query
90th, 19 / 21 = 100 insert, 100 delete, 2847 query
95th, 20 / 21 = 50 insert, 50 delete, 2800 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 3055 query
75th, 16 / 21 = 100 insert, 100 delete, 3007 query
90th, 19 / 21 = 100 insert, 100 delete, 2976 query
95th, 20 / 21 = 50 insert, 50 delete, 2896 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query

CPU seconds
client: 7.44 user, 1.44 system, 8.9 total
dbms: 0.0

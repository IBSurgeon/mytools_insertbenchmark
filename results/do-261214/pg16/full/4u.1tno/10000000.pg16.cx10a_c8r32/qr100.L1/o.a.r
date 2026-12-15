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
4 processes, 60000 rows-per-process, 603 seconds, 398.0 rows-per-second, 99.5 rows-per-second-per-user, 21744352 queries, 36060.2 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	11.2	1.2	0.000	0.000	0.028	3.041	398.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	132539	49.2	333.013	0.123614

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	11.2	1.2	0.000	0.000	0.000	0.034	36060.2

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	132539	49.2	3.675	0.001364

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	11.19	1190.8	0.859	5.545	0.278	107.6	0.015	0.061	0.000	0.000	0.008	0.303	4.271	0.078	0.002	0.169	

dbGB	2.742
dbdirGB	7.919	/data/m/pg

bench      20130  0.4  2.0 24740044 662004 ?     Ss   14:26   0:00 postgres: root ib 127.0.0.1(42952) idle

Max insert
0.009
0.007
0.007
Max delete
0.004
0.004
0.004
Max query
0.008
0.006
0.004

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1167        33         0         0         0         0         0         0    0.007436
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1163        37         0         0         0         0         0         0    0.008971
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1166        34         0         0         0         0         0         0    0.006307
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1167        33         0         0         0         0         0         0    0.007013

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       632       568         0         0         0         0         0         0         0    0.003804
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       746       454         0         0         0         0         0         0         0    0.003881
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       663       537         0         0         0         0         0         0         0    0.003544
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       742       457         1         0         0         0         0         0         0    0.004110

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5406643      5392       892         1         0         0         0         0         0         0    0.007862
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5427590      5469      1052         1         0         0         0         0         0         0    0.006422
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5432524      5071       949         0         0         0         0         0         0         0    0.003591
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5452498      5244      1025         1         0         0         0         0         0         0    0.004383

insert, delete and query rate at nth percentile
50th, 300 / 600 = 100 insert, 100 delete, 8877 query
75th, 450 / 600 = 100 insert, 100 delete, 8607 query
90th, 540 / 600 = 100 insert, 100 delete, 8399 query
95th, 570 / 600 = 100 insert, 100 delete, 8303 query
99th, 594 / 600 = 50 insert, 100 delete, 8079 query
50th, 300 / 600 = 100 insert, 100 delete, 8942 query
75th, 450 / 600 = 100 insert, 100 delete, 8671 query
90th, 540 / 600 = 100 insert, 100 delete, 8447 query
95th, 570 / 600 = 100 insert, 100 delete, 8303 query
99th, 594 / 600 = 50 insert, 50 delete, 8110 query
50th, 300 / 600 = 100 insert, 100 delete, 8959 query
75th, 450 / 600 = 100 insert, 100 delete, 8686 query
90th, 540 / 600 = 100 insert, 100 delete, 8463 query
95th, 570 / 600 = 100 insert, 100 delete, 8335 query
99th, 594 / 600 = 50 insert, 100 delete, 8063 query
50th, 300 / 600 = 100 insert, 100 delete, 8990 query
75th, 450 / 600 = 100 insert, 100 delete, 8718 query
90th, 540 / 600 = 100 insert, 100 delete, 8526 query
95th, 570 / 600 = 100 insert, 100 delete, 8366 query
99th, 594 / 600 = 50 insert, 50 delete, 8110 query

CPU seconds
client: 182.47 user, 89.13 system, 271.6 total
dbms: 0.0

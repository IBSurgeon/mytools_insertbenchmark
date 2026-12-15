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
4 processes, 300000 rows-per-process, 603 seconds, 1990.0 rows-per-second, 497.5 rows-per-second-per-user, 21138160 queries, 35054.9 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	25.0	2.6	0.000	0.000	0.013	1.352	1990.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	128796	49.9	64.722	0.025062

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	25.0	2.6	0.000	0.000	0.001	0.077	35054.9

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	128796	49.9	3.674	0.001423

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	25.10	2688.0	1.193	5.832	0.319	122.7	0.057	0.356	0.000	0.000	0.008	0.941	6.815	0.081	0.012	0.266	

dbGB	2.796
dbdirGB	7.974	/data/m/pg

bench      25735  0.7  0.8 24740048 289984 ?     Ss   14:46   0:04 postgres: root ib 127.0.0.1(54154) idle

Max insert
0.021
0.013
0.010
Max delete
0.015
0.011
0.006
Max query
0.006
0.005
0.005

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       174      5794        30         2         0         0         0         0         0    0.020663
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        78      5836        86         0         0         0         0         0         0    0.007134
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        79      5794       127         0         0         0         0         0         0    0.009767
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        66      5828       106         0         0         0         0         0         0    0.013220

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      3150      2844         6         0         0         0         0         0         0    0.014855
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      2907      3081        12         0         0         0         0         0         0    0.005801
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      3045      2932        23         0         0         0         0         0         0    0.005664
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      2913      3056        31         0         0         0         0         0         0    0.010730

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5203321     12928      2747        12         0         0         0         0         0         0    0.004762
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5263304     12182      3144        10         0         0         0         0         0         0    0.005557
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5297160     12535      2892         5         0         0         0         0         0         0    0.004630
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5312245     12683      2980        12         0         0         0         0         0         0    0.005191

insert, delete and query rate at nth percentile
50th, 300 / 600 = 500 insert, 500 delete, 8591 query
75th, 450 / 600 = 500 insert, 500 delete, 8350 query
90th, 540 / 600 = 450 insert, 500 delete, 8142 query
95th, 570 / 600 = 450 insert, 499 delete, 8030 query
99th, 594 / 600 = 350 insert, 400 delete, 7781 query
50th, 300 / 600 = 500 insert, 500 delete, 8719 query
75th, 450 / 600 = 500 insert, 500 delete, 8463 query
90th, 540 / 600 = 450 insert, 450 delete, 8235 query
95th, 570 / 600 = 400 insert, 400 delete, 8143 query
99th, 594 / 600 = 300 insert, 250 delete, 7839 query
50th, 300 / 600 = 500 insert, 500 delete, 8767 query
75th, 450 / 600 = 500 insert, 500 delete, 8495 query
90th, 540 / 600 = 500 insert, 500 delete, 8319 query
95th, 570 / 600 = 450 insert, 500 delete, 8222 query
99th, 594 / 600 = 350 insert, 350 delete, 7982 query
50th, 300 / 600 = 500 insert, 500 delete, 8767 query
75th, 450 / 600 = 500 insert, 500 delete, 8511 query
90th, 540 / 600 = 450 insert, 500 delete, 8318 query
95th, 570 / 600 = 400 insert, 450 delete, 8175 query
99th, 594 / 600 = 350 insert, 300 delete, 7902 query

CPU seconds
client: 183.46 user, 86.48 system, 269.9 total
dbms: -1.0

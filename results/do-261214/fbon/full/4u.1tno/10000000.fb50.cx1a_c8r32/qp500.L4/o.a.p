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
4 processes, 300000 rows-per-process, 612 seconds, 1960.7 rows-per-second, 490.1 rows-per-second-per-user, 5739120 queries, 9377.6 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
122	0.1	0.0	12606.4	98.5	0.000	0.000	6.430	51.446	1960.7

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	84537	48.2	43.116	0.024565

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
122	0.1	0.0	12606.4	98.5	0.000	0.000	1.344	10.757	9377.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	84537	48.2	9.015	0.005136

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	12699.7	101617	1.521	0.013	0.030	8.000	0.035	425.2	0.000	0.000	0.003	531.6	6347.3	0.020	0.529	31.82	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11886  264  8.8 26003748 2909892 ?    Rl   14:22 126:15 /opt/fb50/bin/firebird

Max insert
0.951
0.858
0.842
Max delete
0.787
0.741
0.448
Max query
0.012
0.007
0.007

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      3888      2108         0         4         0         0         0    0.858020
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      3602      2395         0         3         0         0         0    0.841555
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      3207      2792         0         1         0         0         0    0.951249
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      3620      2379         1         0         0         0         0    0.202943

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5833       161         3         1         2         0         0         0    0.787060
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5863       132         3         0         2         0         0         0    0.741055
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5874       124         1         0         1         0         0         0    0.448335
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5848       151         1         0         0         0         0         0    0.019684

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     17573   1403391      4259         9         0         0         0         0         0         0    0.007398
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     13594   1415155      4139         8         0         0         0         0         0         0    0.007365
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     14312   1416778      4041         5         0         0         0         0         0         0    0.011563
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     19752   1422156      3942         6         0         0         0         0         0         0    0.005549

insert, delete and query rate at nth percentile
50th, 304 / 608 = 500 insert, 500 delete, 2336 query
75th, 456 / 608 = 500 insert, 500 delete, 2304 query
90th, 547 / 608 = 500 insert, 500 delete, 2271 query
95th, 578 / 608 = 500 insert, 500 delete, 2255 query
99th, 602 / 608 = 0 insert, 0 delete, 1919 query
50th, 304 / 609 = 500 insert, 500 delete, 2352 query
75th, 457 / 609 = 500 insert, 500 delete, 2319 query
90th, 548 / 609 = 500 insert, 500 delete, 2287 query
95th, 579 / 609 = 500 insert, 500 delete, 2256 query
99th, 603 / 609 = 0 insert, 0 delete, 2000 query
50th, 304 / 609 = 500 insert, 500 delete, 2367 query
75th, 457 / 609 = 500 insert, 500 delete, 2320 query
90th, 548 / 609 = 500 insert, 500 delete, 2287 query
95th, 579 / 609 = 500 insert, 500 delete, 2256 query
99th, 603 / 609 = 0 insert, 0 delete, 2032 query
50th, 304 / 609 = 500 insert, 500 delete, 2383 query
75th, 457 / 609 = 500 insert, 500 delete, 2335 query
90th, 548 / 609 = 500 insert, 500 delete, 2288 query
95th, 579 / 609 = 500 insert, 500 delete, 2256 query
99th, 603 / 609 = 0 insert, 0 delete, 2080 query

CPU seconds
client: 221.63 user, 36.58 system, 258.2 total
dbms: 1316.0

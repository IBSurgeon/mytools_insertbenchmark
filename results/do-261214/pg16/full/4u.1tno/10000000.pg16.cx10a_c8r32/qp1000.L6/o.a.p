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
4 processes, 600000 rows-per-process, 603 seconds, 3980.0 rows-per-second, 995.0 rows-per-second-per-user, 12061904 queries, 20003.1 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	23.4	4.3	0.000	0.000	0.006	1.107	3980.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	74270	50.3	18.661	0.012643

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	23.4	4.3	0.000	0.000	0.001	0.220	20003.1

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	74270	50.3	3.713	0.002515

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	23.35	4425.8	2.356	7.037	0.315	199.5	0.156	359.0	0.000	0.000	0.006	124.7	6.938	0.079	0.008	0.382	

dbGB	2.869
dbdirGB	8.094	/data/m/pg

bench      34242  1.6  1.6 24740048 541732 ?     Ss   15:17   0:08 postgres: root ib 127.0.0.1(46536) idle

Max insert
0.010
0.008
0.008
Max delete
0.007
0.007
0.006
Max query
0.039
0.039
0.035

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       123     11677       200         0         0         0         0         0         0    0.007877
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0        90     11777       133         0         0         0         0         0         0    0.007894
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       399     11536        65         0         0         0         0         0         0    0.006007
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       296     11551       153         0         0         0         0         0         0    0.009916

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5144      6824        32         0         0         0         0         0         0    0.006705
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5121      6826        53         0         0         0         0         0         0    0.006275
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5945      6052         3         0         0         0         0         0         0    0.004142
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5714      6248        38         0         0         0         0         0         0    0.006766

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2933033     68385      4360        13         1         0         0         0         0         0    0.038702
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2936423     67507      4300         9         1         0         0         0         0         0    0.038595
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2954432     65535      4197        11         1         0         0         0         0         0    0.033805
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2955271     64155      4253        16         1         0         0         0         0         0    0.034664

insert, delete and query rate at nth percentile
50th, 300 / 600 = 1000 insert, 1000 delete, 4943 query
75th, 450 / 600 = 1000 insert, 1000 delete, 4815 query
90th, 540 / 600 = 900 insert, 998 delete, 4703 query
95th, 570 / 600 = 800 insert, 900 delete, 4639 query
99th, 594 / 600 = 700 insert, 800 delete, 4463 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4960 query
75th, 450 / 600 = 1000 insert, 1000 delete, 4831 query
90th, 540 / 600 = 950 insert, 998 delete, 4703 query
95th, 570 / 600 = 900 insert, 949 delete, 4623 query
99th, 594 / 600 = 750 insert, 850 delete, 4479 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4991 query
75th, 450 / 600 = 950 insert, 1000 delete, 4847 query
90th, 540 / 600 = 800 insert, 850 delete, 4735 query
95th, 570 / 600 = 750 insert, 800 delete, 4703 query
99th, 594 / 600 = 650 insert, 699 delete, 4575 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4991 query
75th, 450 / 600 = 950 insert, 950 delete, 4831 query
90th, 540 / 600 = 898 insert, 850 delete, 4735 query
95th, 570 / 600 = 800 insert, 800 delete, 4687 query
99th, 594 / 600 = 650 insert, 650 delete, 4574 query

CPU seconds
client: 177.37 user, 55.97 system, 233.3 total
dbms: -2.0

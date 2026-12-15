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
4 processes, 600000 rows-per-process, 622 seconds, 3858.5 rows-per-second, 964.6 rows-per-second-per-user, 5426416 queries, 8724.1 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
124	0.1	0.0	24566.6	192.0	0.000	0.000	6.367	50.942	3858.5

nsamp	cs/s	cpu/s	cs/q	cpu/q
130	111843	51.3	28.986	0.013283

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
124	0.1	0.0	24566.6	192.0	0.000	0.000	2.816	22.531	8724.1

nsamp	cs/s	cpu/s	cs/q	cpu/q
130	111843	51.3	12.820	0.005875

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	24753.6	198048	1.473	0.003	0.030	8.000	0.020	418.1	0.000	0.000	0.002	522.8	12373.6	0.020	1.050	53.58	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11886  280  8.8 26077352 2910412 ?    Rl   14:22 193:58 /opt/fb50/bin/firebird

Max insert
1.301
0.916
0.529
Max delete
1.300
0.969
0.440
Max query
0.007
0.007
0.007

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      7610      4387         0         2         1         0         0    1.300731
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      6065      5933         0         2         0         0         0    0.916124
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      4077      7920         1         2         0         0         0    0.528783
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      3803      8197         0         0         0         0         0    0.033316

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     11700       293         3         0         3         1         0         0    1.299625
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     11341       655         1         1         2         0         0         0    0.969412
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     11501       496         2         0         1         0         0         0    0.439538
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         1     11457       540         1         0         1         0         0         0    0.280396

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     10194   1330668      8971        23         0         0         0         0         0         0    0.006575
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      9432   1337769      8630         9         0         0         0         0         0         0    0.007185
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      9485   1337243      8527         9         0         0         0         0         0         0    0.007005
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     11445   1345719      8289         3         0         0         0         0         0         0    0.005752

insert, delete and query rate at nth percentile
50th, 310 / 620 = 1000 insert, 1000 delete, 2176 query
75th, 465 / 620 = 950 insert, 1000 delete, 2144 query
90th, 558 / 620 = 900 insert, 1000 delete, 2112 query
95th, 589 / 620 = 850 insert, 999 delete, 2063 query
99th, 614 / 620 = 0 insert, 0 delete, 1872 query
50th, 310 / 620 = 1000 insert, 1000 delete, 2192 query
75th, 465 / 620 = 1000 insert, 1000 delete, 2160 query
90th, 558 / 620 = 1000 insert, 1000 delete, 2127 query
95th, 589 / 620 = 999 insert, 999 delete, 2095 query
99th, 614 / 620 = 0 insert, 0 delete, 1920 query
50th, 310 / 619 = 1000 insert, 1000 delete, 2192 query
75th, 464 / 619 = 1000 insert, 1000 delete, 2160 query
90th, 557 / 619 = 950 insert, 950 delete, 2112 query
95th, 588 / 619 = 950 insert, 899 delete, 2096 query
99th, 613 / 619 = 0 insert, 0 delete, 1920 query
50th, 310 / 619 = 1000 insert, 1000 delete, 2208 query
75th, 464 / 619 = 1000 insert, 1000 delete, 2176 query
90th, 557 / 619 = 1000 insert, 1000 delete, 2143 query
95th, 588 / 619 = 999 insert, 999 delete, 2111 query
99th, 613 / 619 = 0 insert, 0 delete, 1967 query

CPU seconds
client: 221.32 user, 39.54 system, 260.9 total
dbms: 1467.0

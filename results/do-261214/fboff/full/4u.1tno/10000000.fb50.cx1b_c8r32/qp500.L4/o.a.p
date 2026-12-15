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
4 processes, 300000 rows-per-process, 613 seconds, 1957.5 rows-per-second, 489.3 rows-per-second-per-user, 5509200 queries, 8987.2 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
122	0.1	0.0	6316.7	98.7	0.000	0.000	3.227	51.621	1957.5

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	62388	47.6	31.871	0.024330

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
122	0.1	0.0	6316.7	98.7	0.000	0.000	0.703	11.244	8987.2

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	62388	47.6	6.942	0.005299

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	6363.6	101799	1.420	0.023	0.040	16.00	0.021	425.0	0.000	0.000	0.008	531.5	0.081	0.025	0.266	22.23	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11569  269  8.8 26003492 2909428 ?    Sl   14:22 123:25 /opt/fb50/bin/firebird

Max insert
0.639
0.562
0.510
Max delete
0.636
0.603
0.242
Max query
0.006
0.005
0.005

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5104       889         1         6         0         0         0    0.639028
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5458       541         0         1         0         0         0    0.561980
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5430       569         0         1         0         0         0    0.510358
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5241       759         0         0         0         0         0    0.027554

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5846       148         2         1         3         0         0         0    0.635573
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5888       107         2         1         2         0         0         0    0.602779
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5883       115         1         1         0         0         0         0    0.241727
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5852       147         1         0         0         0         0         0    0.027107

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      6657   1352554      4707         2         0         0         0         0         0         0    0.004130
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      5685   1364038      4495         6         0         0         0         0         0         0    0.005219
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:      6916   1371093      4421         2         0         0         0         0         0         0    0.004720
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     11806   1372464      4352         2         0         0         0         0         0         0    0.005813

insert, delete and query rate at nth percentile
50th, 304 / 608 = 500 insert, 500 delete, 2240 query
75th, 456 / 608 = 450 insert, 500 delete, 2208 query
90th, 547 / 608 = 450 insert, 500 delete, 2175 query
95th, 578 / 608 = 400 insert, 500 delete, 2143 query
99th, 602 / 608 = 0 insert, 0 delete, 1903 query
50th, 304 / 609 = 500 insert, 500 delete, 2256 query
75th, 457 / 609 = 500 insert, 500 delete, 2224 query
90th, 548 / 609 = 500 insert, 500 delete, 2191 query
95th, 579 / 609 = 500 insert, 500 delete, 2159 query
99th, 603 / 609 = 0 insert, 0 delete, 1919 query
50th, 304 / 609 = 500 insert, 500 delete, 2272 query
75th, 457 / 609 = 500 insert, 500 delete, 2239 query
90th, 548 / 609 = 500 insert, 500 delete, 2192 query
95th, 579 / 609 = 500 insert, 500 delete, 2160 query
99th, 603 / 609 = 0 insert, 0 delete, 1967 query
50th, 304 / 609 = 500 insert, 500 delete, 2272 query
75th, 457 / 609 = 500 insert, 500 delete, 2240 query
90th, 548 / 609 = 450 insert, 500 delete, 2207 query
95th, 579 / 609 = 449 insert, 500 delete, 2191 query
99th, 603 / 609 = 0 insert, 0 delete, 2032 query

CPU seconds
client: 225.99 user, 36.52 system, 262.5 total
dbms: 1292.0

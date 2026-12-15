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
4 processes, 600000 rows-per-process, 611 seconds, 3927.9 rows-per-second, 981.9 rows-per-second-per-user, 871392 queries, 1426.1 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
122	0.1	0.0	12568.2	196.4	0.000	0.000	3.200	51.195	3927.9

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	36438	52.8	9.277	0.013447

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
122	0.1	0.0	12568.2	196.4	0.000	0.001	8.813	141.006	1426.1

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	36438	52.8	25.551	0.037038

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	12663.7	202609	1.392	0.011	0.040	16.00	0.033	426.3	0.000	0.000	0.011	709.2	0.084	0.019	0.520	34.28	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11569  264  8.8 26083056 2910084 ?    Rl   14:22 137:38 /opt/fb50/bin/firebird

Max insert
0.598
0.457
0.255
Max delete
0.592
0.354
0.319
Max query
0.044
0.036
0.029

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0     11875       115         3         7         0         0         0    0.597619
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0     10257      1740         0         3         0         0         0    0.456835
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0     10521      1478         1         0         0         0         0    0.255265
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0     10250      1749         1         0         0         0         0    0.144484

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     10810      1177         4         2         7         0         0         0    0.591637
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     10577      1418         2         1         2         0         0         0    0.353977
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      9870      2124         5         0         1         0         0         0    0.318877
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      9943      2051         6         0         0         0         0         0    0.020642

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     12343     91680     39705     73077        27         0         0         0         0         0    0.026264
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     13377     92631     39582     73043       119         0         0         0         0         0    0.028782
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     13034     92146     39342     72779       187         0         0         0         0         0    0.044316
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     13651     92136     39049     73329       171         0         0         0         0         0    0.035522

insert, delete and query rate at nth percentile
50th, 304 / 607 = 1000 insert, 1000 delete, 352 query
75th, 455 / 607 = 950 insert, 950 delete, 320 query
90th, 546 / 607 = 948 insert, 949 delete, 304 query
95th, 577 / 607 = 900 insert, 900 delete, 288 query
99th, 601 / 607 = 250 insert, 150 delete, 272 query
50th, 304 / 607 = 1000 insert, 1000 delete, 352 query
75th, 455 / 607 = 999 insert, 999 delete, 320 query
90th, 546 / 607 = 999 insert, 998 delete, 304 query
95th, 577 / 607 = 998 insert, 998 delete, 288 query
99th, 601 / 607 = 50 insert, i_dps delete, 224 query
50th, 304 / 607 = 1000 insert, 1000 delete, 352 query
75th, 455 / 607 = 999 insert, 999 delete, 320 query
90th, 546 / 607 = 999 insert, 999 delete, 304 query
95th, 577 / 607 = 998 insert, 998 delete, 288 query
99th, 601 / 607 = 50 insert, i_dps delete, 192 query
50th, 304 / 607 = 1000 insert, 1000 delete, 352 query
75th, 455 / 607 = 1000 insert, 1000 delete, 320 query
90th, 546 / 607 = 999 insert, 999 delete, 304 query
95th, 577 / 607 = 998 insert, 998 delete, 288 query
99th, 601 / 607 = 50 insert, i_dps delete, 192 query

CPU seconds
client: 45.39 user, 9.55 system, 54.9 total
dbms: 2426.0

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
4 processes, 600000 rows-per-process, 610 seconds, 3934.4 rows-per-second, 983.6 rows-per-second-per-user, 942560 queries, 1545.1 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
122	0.1	0.0	25053.4	195.8	0.000	0.000	6.368	50.949	3934.4

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	76327	54.2	19.400	0.013771

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
122	0.1	0.0	25053.4	195.8	0.000	0.001	16.215	129.736	1545.1

nsamp	cs/s	cpu/s	cs/q	cpu/q
128	76327	54.2	49.399	0.035065

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	25243.1	201966	1.420	0.003	0.030	8.000	0.021	425.0	0.000	0.000	0.008	708.5	12618.1	0.020	1.038	47.16	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11886  260  8.8 26083184 2910408 ?    Sl   14:22 140:45 /opt/fb50/bin/firebird

Max insert
0.848
0.760
0.522
Max delete
0.884
0.737
0.359
Max query
0.053
0.033
0.031

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      8138      3856         1         5         0         0         0    0.759947
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      9069      2929         0         2         0         0         0    0.847847
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      6129      5869         1         1         0         0         0    0.521861
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5837      6163         0         0         0         0         0    0.039309

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0     10787      1205         4         0         4         0         0         0    0.736729
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         1     10333      1661         0         1         4         0         0         0    0.884216
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      9867      2131         1         0         1         0         0         0    0.359464
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         1     10170      1825         3         0         1         0         0         0    0.346862

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     18521    100234     38049     78571        65         0         0         0         0         0    0.024829
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     18795     99901     37721     78972       115         0         0         0         0         0    0.052518
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     19060     99185     37691     78674       142         0         0         0         0         0    0.032787
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     20741     99609     37469     78910       135         0         0         0         0         0    0.030682

insert, delete and query rate at nth percentile
50th, 304 / 608 = 1000 insert, 1000 delete, 384 query
75th, 456 / 608 = 1000 insert, 1000 delete, 352 query
90th, 547 / 608 = 999 insert, 999 delete, 320 query
95th, 578 / 608 = 998 insert, 998 delete, 304 query
99th, 602 / 608 = 50 insert, 300 delete, 272 query
50th, 304 / 608 = 1000 insert, 1000 delete, 384 query
75th, 456 / 608 = 999 insert, 999 delete, 352 query
90th, 547 / 608 = 999 insert, 999 delete, 320 query
95th, 578 / 608 = 998 insert, 998 delete, 319 query
99th, 602 / 608 = 50 insert, i_dps delete, 224 query
50th, 304 / 607 = 1000 insert, 1000 delete, 384 query
75th, 455 / 607 = 1000 insert, 1000 delete, 352 query
90th, 546 / 607 = 999 insert, 999 delete, 320 query
95th, 577 / 607 = 998 insert, 998 delete, 304 query
99th, 601 / 607 = 50 insert, i_dps delete, 208 query
50th, 304 / 607 = 1000 insert, 1000 delete, 384 query
75th, 455 / 607 = 1000 insert, 1000 delete, 352 query
90th, 546 / 607 = 999 insert, 999 delete, 320 query
95th, 577 / 607 = 998 insert, 998 delete, 304 query
99th, 601 / 607 = 50 insert, i_dps delete, 192 query

CPU seconds
client: 44.05 user, 10.01 system, 54.1 total
dbms: 2462.0

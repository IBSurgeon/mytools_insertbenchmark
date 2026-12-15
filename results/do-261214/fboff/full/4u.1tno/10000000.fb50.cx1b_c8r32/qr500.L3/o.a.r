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
4 processes, 300000 rows-per-process, 605 seconds, 1983.4 rows-per-second, 495.8 rows-per-second-per-user, 996592 queries, 1647.2 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.1	0.0	6378.7	99.7	0.000	0.000	3.216	51.457	1983.4

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	22976	49.7	11.584	0.025045

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.1	0.0	6378.7	99.7	0.000	0.000	3.872	61.960	1647.2

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	22976	49.7	13.948	0.030157

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	6297.5	100753	1.234	0.020	0.040	16.00	0.020	432.1	0.000	0.000	0.008	540.4	0.079	0.029	0.248	21.94	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11569  243  8.8 26009132 2909552 ?    Sl   14:22  77:01 /opt/fb50/bin/firebird

Max insert
0.487
0.313
0.037
Max delete
0.400
0.312
0.151
Max query
0.019
0.017
0.017

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5902        97         0         1         0         0         0    0.313039
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5899        95         2         4         0         0         0    0.487337
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5756       244         0         0         0         0         0    0.032734
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0      5800       200         0         0         0         0         0    0.036730

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         2      5377       618         2         1         0         0         0         0    0.150503
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         3      5423       568         1         1         4         0         0         0    0.399554
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         2      5468       529         1         0         0         0         0         0    0.021925
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0      5419       579         1         0         1         0         0         0    0.311888

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     23955    131221     11149     83242         1         0         0         0         0         0    0.016571
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     22672    131443     11177     82898         2         0         0         0         0         0    0.016742
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     22691    132275     11010     83383         1         0         0         0         0         0    0.016238
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     22758    132532     10760     83420         2         0         0         0         0         0    0.018799

insert, delete and query rate at nth percentile
50th, 300 / 601 = 500 insert, 500 delete, 416 query
75th, 451 / 601 = 500 insert, 500 delete, 384 query
90th, 541 / 601 = 499 insert, 499 delete, 368 query
95th, 571 / 601 = 499 insert, 499 delete, 352 query
99th, 595 / 601 = 499 insert, 499 delete, 336 query
50th, 300 / 601 = 500 insert, 500 delete, 416 query
75th, 451 / 601 = 500 insert, 500 delete, 384 query
90th, 541 / 601 = 500 insert, 500 delete, 368 query
95th, 571 / 601 = 499 insert, 499 delete, 352 query
99th, 595 / 601 = 499 insert, 499 delete, 336 query
50th, 300 / 601 = 500 insert, 500 delete, 416 query
75th, 451 / 601 = 500 insert, 500 delete, 384 query
90th, 541 / 601 = 499 insert, 499 delete, 368 query
95th, 571 / 601 = 499 insert, 499 delete, 352 query
99th, 595 / 601 = 498 insert, 498 delete, 336 query
50th, 300 / 601 = 500 insert, 500 delete, 416 query
75th, 451 / 601 = 500 insert, 500 delete, 384 query
90th, 541 / 601 = 499 insert, 499 delete, 368 query
95th, 571 / 601 = 499 insert, 499 delete, 352 query
99th, 595 / 601 = 499 insert, 499 delete, 336 query

CPU seconds
client: 39.22 user, 8.12 system, 47.3 total
dbms: 2291.0

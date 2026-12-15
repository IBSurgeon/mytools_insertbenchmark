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
4 processes, 60000 rows-per-process, 604 seconds, 397.3 rows-per-second, 99.3 rows-per-second-per-user, 1180720 queries, 1954.8 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.1	0.0	2515.5	19.7	0.000	0.002	6.331	50.682	397.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	17285	47.5	43.505	0.119597

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.1	0.0	2515.5	19.7	0.000	0.000	1.287	10.301	1954.8

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	17285	47.5	8.842	0.024307

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	2523.8	20202.7	1.131	0.045	0.031	8.007	0.020	227.6	0.000	0.000	0.000	285.5	1259.3	0.020	0.107	5.215	

dbGB	2.178
dbdirGB	2.178	/data/m/fb

bench      11886  178  8.8 25995876 2899652 ?    Sl   14:22  25:49 /opt/fb50/bin/firebird

Max insert
0.034
0.033
0.032
Max delete
0.015
0.012
0.011
Max query
0.025
0.017
0.017

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       590       610         0         0         0         0         0    0.033148
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       603       597         0         0         0         0         0    0.031522
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       881       319         0         0         0         0         0    0.028406
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0         0       635       565         0         0         0         0         0    0.033692

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       789       411         0         0         0         0         0         0    0.014757
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       847       353         0         0         0         0         0         0    0.011516
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       893       307         0         0         0         0         0         0    0.011497
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         0       913       287         0         0         0         0         0         0    0.010004

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     57879    137710      1923     98199         1         0         0         0         0         0    0.024912
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     56963    137496      1963     98344         2         0         0         0         0         0    0.017015
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     58130    136713      1801     98218         2         0         0         0         0         0    0.016612
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     59765    135203      1913     98526         1         0         0         0         0         0    0.017281

insert, delete and query rate at nth percentile
50th, 300 / 600 = 100 insert, 100 delete, 496 query
75th, 450 / 600 = 100 insert, 100 delete, 464 query
90th, 540 / 600 = 100 insert, 100 delete, 448 query
95th, 570 / 600 = 50 insert, 50 delete, 432 query
99th, 594 / 600 = 50 insert, 50 delete, 415 query
50th, 300 / 600 = 100 insert, 100 delete, 496 query
75th, 450 / 600 = 100 insert, 100 delete, 464 query
90th, 540 / 600 = 100 insert, 100 delete, 448 query
95th, 570 / 600 = 100 insert, 50 delete, 432 query
99th, 594 / 600 = 100 insert, 50 delete, 400 query
50th, 300 / 600 = 100 insert, 100 delete, 496 query
75th, 450 / 600 = 100 insert, 100 delete, 464 query
90th, 540 / 600 = 100 insert, 100 delete, 448 query
95th, 570 / 600 = 100 insert, 50 delete, 432 query
99th, 594 / 600 = 50 insert, 0 delete, 415 query
50th, 300 / 601 = 100 insert, 100 delete, 496 query
75th, 451 / 601 = 100 insert, 100 delete, 464 query
90th, 541 / 601 = 100 insert, 100 delete, 448 query
95th, 571 / 601 = 100 insert, 100 delete, 432 query
99th, 595 / 601 = 100 insert, 100 delete, 415 query

CPU seconds
client: 36.93 user, 7.87 system, 44.8 total
dbms: 2208.0

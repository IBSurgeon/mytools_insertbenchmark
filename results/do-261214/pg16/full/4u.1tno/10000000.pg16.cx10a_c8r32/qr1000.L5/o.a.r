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
4 processes, 600000 rows-per-process, 604 seconds, 3973.5 rows-per-second, 993.3 rows-per-second-per-user, 20754496 queries, 34361.7 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	26.1	3.7	0.000	0.000	0.007	0.949	3973.5

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	126892	51.0	31.935	0.012845

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	26.1	3.7	0.000	0.000	0.001	0.110	34361.7

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	126892	51.0	3.693	0.001485

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	26.22	3775.6	1.407	4.744	0.345	189.3	0.059	0.309	0.000	0.000	0.014	0.882	6.227	0.077	0.012	0.385	

dbGB	2.917
dbdirGB	8.095	/data/m/pg

bench      31439  1.6  1.1 24740048 371244 ?     Ss   15:06   0:09 postgres: root ib 127.0.0.1(36392) idle

Max insert
0.010
0.009
0.009
Max delete
0.007
0.006
0.005
Max query
0.007
0.005
0.005

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       374     11516       110         0         0         0         0         0         0    0.008672
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       183     11702       115         0         0         0         0         0         0    0.008618
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       601     11343        56         0         0         0         0         0         0    0.006617
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0       422     11461       117         0         0         0         0         0         0    0.010333

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5082      6895        23         0         0         0         0         0         0    0.007192
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      4826      7150        24         0         0         0         0         0         0    0.005452
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5666      6327         7         0         0         0         0         0         0    0.005210
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0      5866      6118        16         0         0         0         0         0         0    0.006126

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5124589     22335      3548         8         0         0         0         0         0         0    0.004961
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5149089     22786      3830         7         0         0         0         0         0         0    0.007137
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5181780     21902      3658         4         0         0         0         0         0         0    0.004741
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   5195194     22008      3752         6         0         0         0         0         0         0    0.005295

insert, delete and query rate at nth percentile
50th, 300 / 600 = 1000 insert, 1000 delete, 8495 query
75th, 450 / 600 = 950 insert, 1000 delete, 8223 query
90th, 540 / 600 = 850 insert, 950 delete, 8031 query
95th, 570 / 600 = 750 insert, 850 delete, 7919 query
99th, 594 / 600 = 650 insert, 700 delete, 7695 query
50th, 300 / 600 = 1000 insert, 1000 delete, 8527 query
75th, 450 / 600 = 1000 insert, 1000 delete, 8254 query
90th, 540 / 600 = 900 insert, 950 delete, 8031 query
95th, 570 / 600 = 850 insert, 900 delete, 7951 query
99th, 594 / 600 = 650 insert, 800 delete, 7758 query
50th, 300 / 600 = 1000 insert, 1000 delete, 8575 query
75th, 450 / 600 = 950 insert, 1000 delete, 8350 query
90th, 540 / 600 = 850 insert, 900 delete, 8140 query
95th, 570 / 600 = 800 insert, 800 delete, 8013 query
99th, 594 / 600 = 700 insert, 650 delete, 7742 query
50th, 300 / 600 = 1000 insert, 1000 delete, 8622 query
75th, 450 / 600 = 1000 insert, 1000 delete, 8351 query
90th, 540 / 600 = 900 insert, 949 delete, 8142 query
95th, 570 / 600 = 850 insert, 850 delete, 7982 query
99th, 594 / 600 = 650 insert, 750 delete, 7647 query

CPU seconds
client: 184.75 user, 86.64 system, 271.4 total
dbms: 327.0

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
4 processes, 60000 rows-per-process, 603 seconds, 398.0 rows-per-second, 99.5 rows-per-second-per-user, 12585632 queries, 20871.6 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	9.5	0.3	0.000	0.000	0.024	0.804	398.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	75327	48.6	189.265	0.122178

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	9.5	0.3	0.000	0.000	0.000	0.015	20871.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	75327	48.6	3.609	0.002330

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	9.543	320.9	1.113	7.747	0.263	37.92	0.077	8.094	0.000	0.000	0.011	5.173	3.413	0.084	0.002	0.121	

dbGB	2.758
dbdirGB	7.936	/data/m/pg

bench      22937  0.4  1.1 24740044 379156 ?     Ss   14:36   0:00 postgres: root ib 127.0.0.1(56192) idle

Max insert
0.008
0.008
0.007
Max delete
0.006
0.005
0.005
Max query
0.005
0.005
0.004

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1156        44         0         0         0         0         0         0    0.007851
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1176        24         0         0         0         0         0         0    0.008060
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1176        24         0         0         0         0         0         0    0.006681
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1158        42         0         0         0         0         0         0    0.005959

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       212       981         7         0         0         0         0         0         0    0.006160
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       161      1035         4         0         0         0         0         0         0    0.005228
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       178      1019         3         0         0         0         0         0         0    0.004338
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       188      1007         5         0         0         0         0         0         0    0.005177

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3117149     27518      1204         1         0         0         0         0         0         0    0.004665
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3111192     30235      1388         1         0         0         0         0         0         0    0.004116
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3137450     28284      1241         1         0         0         0         0         0         0    0.004424
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   3099204     29218      1542         4         0         0         0         0         0         0    0.004590

insert, delete and query rate at nth percentile
50th, 300 / 600 = 100 insert, 100 delete, 5151 query
75th, 450 / 600 = 100 insert, 100 delete, 4991 query
90th, 540 / 600 = 100 insert, 100 delete, 4879 query
95th, 570 / 600 = 100 insert, 100 delete, 4831 query
99th, 594 / 600 = 50 insert, 50 delete, 4687 query
50th, 300 / 600 = 100 insert, 100 delete, 5135 query
75th, 450 / 600 = 100 insert, 100 delete, 4991 query
90th, 540 / 600 = 100 insert, 100 delete, 4878 query
95th, 570 / 600 = 100 insert, 100 delete, 4815 query
99th, 594 / 600 = 50 insert, 50 delete, 4735 query
50th, 300 / 600 = 100 insert, 100 delete, 5183 query
75th, 450 / 600 = 100 insert, 100 delete, 5023 query
90th, 540 / 600 = 100 insert, 100 delete, 4895 query
95th, 570 / 600 = 100 insert, 100 delete, 4847 query
99th, 594 / 600 = 50 insert, 50 delete, 4719 query
50th, 300 / 600 = 100 insert, 100 delete, 5150 query
75th, 450 / 600 = 100 insert, 100 delete, 4975 query
90th, 540 / 600 = 100 insert, 100 delete, 4879 query
95th, 570 / 600 = 50 insert, 50 delete, 4815 query
99th, 594 / 600 = 50 insert, 50 delete, 4687 query

CPU seconds
client: 179.18 user, 54.76 system, 233.9 total
dbms: 366.0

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
--------------
show engine rocksdb status
--------------

ERROR 1286 (42000) at line 1: Unknown storage engine 'rocksdb'
--------------
show engine tokudb status
--------------

ERROR 1286 (42000) at line 1: Unknown storage engine 'tokudb'
--------------
show memory status
--------------

ERROR 1064 (42000) at line 1: You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'memory status' at line 1
--------------
select * from rocksdb_perf_context
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'rocksdb_perf_context' in information_schema
--------------
select * from innodb_cached_indexes
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'innodb_cached_indexes' in information_schema
--------------
select * from innodb_indexes
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'innodb_indexes' in information_schema
--------------
select * from innodb_tables
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'innodb_tables' in information_schema
--------------
select * from innodb_tablespaces
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'innodb_tablespaces' in information_schema
--------------
select * from innodb_tablespaces_brief
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'innodb_tablespaces_brief' in information_schema
--------------
select * from innodb_tablestats
--------------

ERROR 1109 (42S02) at line 1: Unknown table 'innodb_tablestats' in information_schema
4 processes, 60000 rows-per-process, 604 seconds, 397.3 rows-per-second, 99.3 rows-per-second-per-user, 11792368 queries, 19523.7 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	5.6	0.5	0.000	0.000	0.014	1.398	397.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	102813	50.8	258.780	0.127787

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	5.6	0.5	0.000	0.000	0.000	0.028	19523.7

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	102813	50.8	5.266	0.002600

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	5.605	557.6	5.835	56.00	0.403	130.6	0.017	0.074	0.000	0.000	0.008	0.370	2.010	0.152	0.002	0.105	

dbGB	2.172
dbdirGB	33.000	/data/m/my

bench      13132  287  9.3 25604188 3064344 ?    Sl   14:22  14:37 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.008
0.008
0.007
Max delete
0.007
0.006
0.006
Max query
0.007
0.007
0.006

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1141        59         0         0         0         0         0         0    0.006574
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1125        75         0         0         0         0         0         0    0.008130
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1115        85         0         0         0         0         0         0    0.008236
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1131        69         0         0         0         0         0         0    0.007208

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        14      1172        14         0         0         0         0         0         0    0.006534
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        22      1162        16         0         0         0         0         0         0    0.005818
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        21      1159        20         0         0         0         0         0         0    0.005699
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        25      1161        14         0         0         0         0         0         0    0.004834

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2818068    123572      1657        15         0         0         0         0         0         0    0.007214
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2834704    114910      1621        13         0         0         0         0         0         0    0.006016
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2817579    119935      1722        12         0         0         0         0         0         0    0.007331
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2842422    114431      1698         9         0         0         0         0         0         0    0.005712

insert, delete and query rate at nth percentile
50th, 300 / 600 = 100 insert, 100 delete, 4863 query
75th, 450 / 600 = 100 insert, 100 delete, 4655 query
90th, 540 / 600 = 100 insert, 100 delete, 4479 query
95th, 570 / 600 = 100 insert, 100 delete, 4415 query
99th, 594 / 600 = 50 insert, 50 delete, 4271 query
50th, 300 / 600 = 100 insert, 100 delete, 4879 query
75th, 450 / 600 = 100 insert, 100 delete, 4671 query
90th, 540 / 600 = 100 insert, 100 delete, 4543 query
95th, 570 / 600 = 100 insert, 100 delete, 4463 query
99th, 594 / 600 = 50 insert, 50 delete, 4271 query
50th, 300 / 600 = 100 insert, 100 delete, 4894 query
75th, 450 / 600 = 100 insert, 100 delete, 4655 query
90th, 540 / 600 = 100 insert, 100 delete, 4495 query
95th, 570 / 600 = 100 insert, 100 delete, 4431 query
99th, 594 / 600 = 50 insert, 50 delete, 4255 query
50th, 300 / 600 = 100 insert, 100 delete, 4911 query
75th, 450 / 600 = 100 insert, 100 delete, 4671 query
90th, 540 / 600 = 100 insert, 100 delete, 4543 query
95th, 570 / 600 = 100 insert, 100 delete, 4463 query
99th, 594 / 600 = 50 insert, 50 delete, 4319 query

CPU seconds
client: 168.57 user, 36.63 system, 205.2 total
dbms: 1708.0

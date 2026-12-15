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
4 processes, 60000 rows-per-process, 603 seconds, 398.0 rows-per-second, 99.5 rows-per-second-per-user, 10937456 queries, 18138.4 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	6.1	0.5	0.000	0.000	0.015	1.386	398.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	94885	50.4	238.405	0.126725

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	6.1	0.5	0.000	0.000	0.000	0.030	18138.4

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	94885	50.4	5.231	0.002781

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	6.079	553.8	5.988	53.86	0.404	118.3	0.018	0.108	0.000	0.000	0.008	0.538	2.015	0.157	0.002	0.111	

dbGB	2.172
dbdirGB	33.000	/data/m/my

bench      13132  284  9.2 25718412 3055400 ?    Sl   14:22  41:47 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.008
0.008
0.007
Max delete
0.008
0.007
0.007
Max query
0.009
0.007
0.006

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1131        69         0         0         0         0         0         0    0.007269
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1131        69         0         0         0         0         0         0    0.007656
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1096       104         0         0         0         0         0         0    0.007490
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      1104        96         0         0         0         0         0         0    0.007852

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        12      1161        27         0         0         0         0         0         0    0.006904
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        21      1158        21         0         0         0         0         0         0    0.007150
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        11      1164        25         0         0         0         0         0         0    0.005753
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        12      1166        22         0         0         0         0         0         0    0.008175

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2605117    140712      1839        12         0         0         0         0         0         0    0.006745
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2572777    142504      1797        10         0         0         0         0         0         0    0.006484
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2586499    144412      1795        14         0         0         0         0         0         0    0.005066
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2599135    139058      1763        12         0         0         0         0         0         0    0.008732

insert, delete and query rate at nth percentile
50th, 300 / 600 = 100 insert, 100 delete, 4527 query
75th, 450 / 600 = 100 insert, 100 delete, 4303 query
90th, 540 / 600 = 100 insert, 100 delete, 4159 query
95th, 570 / 600 = 100 insert, 100 delete, 4111 query
99th, 594 / 600 = 50 insert, 50 delete, 3967 query
50th, 300 / 600 = 100 insert, 100 delete, 4495 query
75th, 450 / 600 = 100 insert, 100 delete, 4303 query
90th, 540 / 600 = 100 insert, 100 delete, 4176 query
95th, 570 / 600 = 50 insert, 100 delete, 4111 query
99th, 594 / 600 = 50 insert, 50 delete, 3967 query
50th, 300 / 600 = 100 insert, 100 delete, 4511 query
75th, 450 / 600 = 100 insert, 100 delete, 4303 query
90th, 540 / 600 = 100 insert, 100 delete, 4159 query
95th, 570 / 600 = 100 insert, 100 delete, 4079 query
99th, 594 / 600 = 50 insert, 50 delete, 3951 query
50th, 300 / 600 = 100 insert, 100 delete, 4559 query
75th, 450 / 600 = 100 insert, 100 delete, 4335 query
90th, 540 / 600 = 100 insert, 100 delete, 4191 query
95th, 570 / 600 = 100 insert, 100 delete, 4111 query
99th, 594 / 600 = 50 insert, 50 delete, 3999 query

CPU seconds
client: 156.59 user, 33.71 system, 190.3 total
dbms: 1751.0

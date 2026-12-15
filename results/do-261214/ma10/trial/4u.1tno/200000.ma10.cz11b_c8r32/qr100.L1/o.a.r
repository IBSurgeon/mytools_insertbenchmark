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
4 processes, 2000 rows-per-process, 24 seconds, 333.3 rows-per-second, 83.3 rows-per-second-per-user, 448576 queries, 18690.6 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	0.0	0.0	3.2	0.7	0.000	0.000	0.010	2.247	333.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	90981	39.6	272.971	0.118812

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	0.0	0.0	3.2	0.7	0.000	0.000	0.000	0.040	18690.6

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	90981	39.6	4.868	0.002119

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	3.000	728.3	6.000	66.67	0.377	242.8	0.000	0.000	0.000	0.000	0.000	0.000	2.000	0.167	0.000	0.107	

dbGB	0.094
dbdirGB	30.922	/data/m/my

bench       5718  7.5  2.5 25576060 829960 ?     Sl   11:33   0:08 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.006
0.006
0.004
Max delete
0.006
0.006
0.003
Max query
0.005
0.004
0.004

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        39         1         0         0         0         0         0         0    0.004008
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1        38         1         0         0         0         0         0         0    0.005860
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        40         0         0         0         0         0         0         0    0.003194
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        39         1         0         0         0         0         0         0    0.006429

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        11        28         1         0         0         0         0         0         0    0.006240
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         2        38         0         0         0         0         0         0         0    0.003202
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        17        23         0         0         0         0         0         0         0    0.003047
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         4        35         1         0         0         0         0         0         0    0.006176

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    113169      1288        38         1         0         0         0         0         0         0    0.004997
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    109612      1418        42         0         0         0         0         0         0         0    0.003172
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    108913      1444        43         0         0         0         0         0         0         0    0.003574
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    110874      1694        40         0         0         0         0         0         0         0    0.003698

insert, delete and query rate at nth percentile
50th, 10 / 21 = 100 insert, 100 delete, 5503 query
75th, 16 / 21 = 100 insert, 100 delete, 5167 query
90th, 19 / 21 = 100 insert, 100 delete, 4959 query
95th, 20 / 21 = 50 insert, 50 delete, 4895 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 5455 query
75th, 16 / 21 = 100 insert, 100 delete, 5167 query
90th, 19 / 21 = 100 insert, 100 delete, 5023 query
95th, 20 / 21 = 50 insert, 50 delete, 4991 query
99th, 21 / 21 = 50 insert, 50 delete, 16 query
50th, 10 / 21 = 100 insert, 100 delete, 5311 query
75th, 16 / 21 = 100 insert, 100 delete, 5055 query
90th, 19 / 21 = 100 insert, 100 delete, 4847 query
95th, 20 / 21 = 50 insert, 50 delete, 4767 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 5311 query
75th, 16 / 21 = 100 insert, 100 delete, 5023 query
90th, 19 / 21 = 50 insert, 50 delete, 4878 query
95th, 20 / 21 = 50 insert, 50 delete, 4815 query
99th, 21 / 21 = 50 insert, i_dps delete, 16 query

CPU seconds
client: 5.84 user, 1.45 system, 7.3 total
dbms: 0.0

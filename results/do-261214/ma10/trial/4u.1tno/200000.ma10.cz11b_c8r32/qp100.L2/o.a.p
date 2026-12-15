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
4 processes, 2000 rows-per-process, 24 seconds, 333.3 rows-per-second, 83.3 rows-per-second-per-user, 416064 queries, 17336.0 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
4	0.0	0.0	4.9	0.5	0.000	0.000	0.015	1.616	333.3

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	87883	40.2	263.674	0.120612

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
4	0.0	0.0	4.9	0.5	0.000	0.000	0.000	0.031	17336.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
5	87883	40.2	5.069	0.002319

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	5.133	610.1	8.333	63.60	0.443	146.4	0.000	0.000	0.000	0.000	0.000	0.000	2.000	0.133	0.003	0.113	

dbGB	0.094
dbdirGB	30.922	/data/m/my

bench       5718 46.4  2.5 25595532 833744 ?     Sl   11:33   1:05 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.005
0.004
0.004
Max delete
0.004
0.003
0.003
Max query
0.004
0.004
0.003

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1        37         2         0         0         0         0         0         0    0.004118
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        40         0         0         0         0         0         0         0    0.003596
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        40         0         0         0         0         0         0         0    0.003748
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0        37         3         0         0         0         0         0         0    0.004822

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         4        35         1         0         0         0         0         0         0    0.004207
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        11        29         0         0         0         0         0         0         0    0.002614
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         2        38         0         0         0         0         0         0         0    0.003303
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0         4        36         0         0         0         0         0         0         0    0.002396

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    104693      1386        49         0         0         0         0         0         0         0    0.003573
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:     99991      1817        32         0         0         0         0         0         0         0    0.003221
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    101798      1714        40         0         0         0         0         0         0         0    0.003444
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:    102975      1540        45         0         0         0         0         0         0         0    0.003595

insert, delete and query rate at nth percentile
50th, 10 / 20 = 100 insert, 100 delete, 4975 query
75th, 15 / 20 = 100 insert, 100 delete, 4830 query
90th, 18 / 20 = 100 insert, 100 delete, 4735 query
95th, 19 / 20 = 50 insert, 50 delete, 4687 query
99th, 20 / 20 = 50 insert, 50 delete, 4639 query
50th, 10 / 21 = 100 insert, 100 delete, 4879 query
75th, 16 / 21 = 100 insert, 100 delete, 4719 query
90th, 19 / 21 = 100 insert, 100 delete, 4671 query
95th, 20 / 21 = 50 insert, 50 delete, 4623 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 5119 query
75th, 16 / 21 = 100 insert, 100 delete, 4686 query
90th, 19 / 21 = 100 insert, 100 delete, 4655 query
95th, 20 / 21 = 50 insert, 50 delete, 4479 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query
50th, 10 / 21 = 100 insert, 100 delete, 4911 query
75th, 16 / 21 = 100 insert, 100 delete, 4735 query
90th, 19 / 21 = 100 insert, 100 delete, 4623 query
95th, 20 / 21 = 50 insert, 50 delete, 4607 query
99th, 21 / 21 = 50 insert, 50 delete, 32 query

CPU seconds
client: 5.55 user, 1.30 system, 6.8 total
dbms: 0.0

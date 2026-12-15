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
4 processes, 300000 rows-per-process, 603 seconds, 1990.0 rows-per-second, 497.5 rows-per-second-per-user, 11581920 queries, 19207.1 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	25.5	2.9	0.000	0.000	0.013	1.513	1990.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	101448	52.1	50.979	0.026190

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	25.5	2.9	0.000	0.000	0.001	0.157	19207.1

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	101448	52.1	5.282	0.002714

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	8.020	2504.4	6.344	46.53	0.660	355.9	0.044	0.323	0.000	0.000	0.013	1.345	2.012	0.150	0.004	0.136	

dbGB	2.172
dbdirGB	33.000	/data/m/my

bench      13132  287  9.3 25725368 3066788 ?    Sl   14:22  71:03 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.019
0.017
0.013
Max delete
0.011
0.011
0.009
Max query
0.009
0.009
0.008

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1      5534       464         1         0         0         0         0         0    0.018902
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      5568       432         0         0         0         0         0         0    0.012341
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      5528       472         0         0         0         0         0         0    0.012831
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      5799       200         1         0         0         0         0         0    0.016769

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       157      5580       263         0         0         0         0         0         0    0.011231
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       117      5704       179         0         0         0         0         0         0    0.011005
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        89      5699       212         0         0         0         0         0         0    0.009188
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       189      5767        44         0         0         0         0         0         0    0.008933

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2734760    137171      5413        64         0         0         0         0         0         0    0.009172
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2758927    132040      5235        54         0         0         0         0         0         0    0.006912
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2765859    130946      5285        70         0         0         0         0         0         0    0.008121
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2771793    129203      5031        69         0         0         0         0         0         0    0.009086

insert, delete and query rate at nth percentile
50th, 300 / 600 = 500 insert, 500 delete, 4751 query
75th, 450 / 600 = 500 insert, 500 delete, 4558 query
90th, 540 / 600 = 500 insert, 500 delete, 4415 query
95th, 570 / 600 = 450 insert, 450 delete, 4335 query
99th, 594 / 600 = 350 insert, 350 delete, 4223 query
50th, 300 / 600 = 500 insert, 500 delete, 4815 query
75th, 450 / 600 = 500 insert, 500 delete, 4607 query
90th, 540 / 600 = 449 insert, 450 delete, 4463 query
95th, 570 / 600 = 400 insert, 400 delete, 4367 query
99th, 594 / 600 = 250 insert, 300 delete, 4239 query
50th, 300 / 600 = 500 insert, 500 delete, 4815 query
75th, 450 / 600 = 500 insert, 500 delete, 4602 query
90th, 540 / 600 = 500 insert, 500 delete, 4431 query
95th, 570 / 600 = 449 insert, 450 delete, 4351 query
99th, 594 / 600 = 349 insert, 350 delete, 4239 query
50th, 300 / 600 = 500 insert, 500 delete, 4798 query
75th, 450 / 600 = 500 insert, 500 delete, 4607 query
90th, 540 / 600 = 450 insert, 498 delete, 4479 query
95th, 570 / 600 = 400 insert, 400 delete, 4415 query
99th, 594 / 600 = 350 insert, 300 delete, 4303 query

CPU seconds
client: 170.30 user, 36.18 system, 206.5 total
dbms: 1769.0

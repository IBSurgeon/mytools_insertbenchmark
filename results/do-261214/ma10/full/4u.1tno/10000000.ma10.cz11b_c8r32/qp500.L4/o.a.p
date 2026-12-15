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
4 processes, 300000 rows-per-process, 604 seconds, 1986.7 rows-per-second, 496.6 rows-per-second-per-user, 10690016 queries, 17698.7 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	28.7	2.9	0.000	0.000	0.014	1.476	1986.7

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	92757	51.5	46.689	0.025938

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	28.7	2.9	0.000	0.000	0.002	0.166	17698.7

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	92757	51.5	5.241	0.002912

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	28.83	2949.5	6.800	45.20	0.663	338.1	0.050	0.390	0.000	0.000	0.017	1.546	2.624	0.151	0.014	0.156	

dbGB	2.172
dbdirGB	33.000	/data/m/my

bench      13132  288  9.3 25735096 3059468 ?    Sl   14:22 100:36 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.014
0.013
0.011
Max delete
0.009
0.009
0.008
Max query
0.007
0.007
0.007

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      5741       259         0         0         0         0         0         0    0.012908
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      5678       322         0         0         0         0         0         0    0.009355
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1      5822       177         0         0         0         0         0         0    0.014470
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0      5653       347         0         0         0         0         0         0    0.010624

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       146      5720       134         0         0         0         0         0         0    0.008674
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       111      5778       111         0         0         0         0         0         0    0.007457
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       171      5735        94         0         0         0         0         0         0    0.007590
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       191      5682       127         0         0         0         0         0         0    0.009218

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2488904    174903      4982        59         0         0         0         0         0         0    0.007394
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2501106    170160      4903        55         0         0         0         0         0         0    0.007406
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2490365    174494      4849        52         0         0         0         0         0         0    0.007422
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2498183    172103      4857        41         0         0         0         0         0         0    0.007156

insert, delete and query rate at nth percentile
50th, 300 / 600 = 500 insert, 500 delete, 4399 query
75th, 450 / 600 = 500 insert, 500 delete, 4239 query
90th, 540 / 600 = 450 insert, 500 delete, 4095 query
95th, 570 / 600 = 450 insert, 450 delete, 4030 query
99th, 594 / 600 = 350 insert, 350 delete, 3919 query
50th, 300 / 600 = 500 insert, 500 delete, 4431 query
75th, 450 / 600 = 500 insert, 500 delete, 4255 query
90th, 540 / 600 = 499 insert, 500 delete, 4126 query
95th, 570 / 600 = 450 insert, 450 delete, 4063 query
99th, 594 / 600 = 350 insert, 350 delete, 3919 query
50th, 300 / 600 = 500 insert, 500 delete, 4415 query
75th, 450 / 600 = 500 insert, 500 delete, 4239 query
90th, 540 / 600 = 450 insert, 450 delete, 4095 query
95th, 570 / 600 = 400 insert, 400 delete, 4031 query
99th, 594 / 600 = 300 insert, 350 delete, 3935 query
50th, 300 / 600 = 500 insert, 500 delete, 4431 query
75th, 450 / 600 = 500 insert, 500 delete, 4255 query
90th, 540 / 600 = 450 insert, 450 delete, 4111 query
95th, 570 / 600 = 350 insert, 400 delete, 4015 query
99th, 594 / 600 = 250 insert, 300 delete, 3951 query

CPU seconds
client: 155.81 user, 33.89 system, 189.7 total
dbms: 1818.0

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
4 processes, 600000 rows-per-process, 604 seconds, 3973.5 rows-per-second, 993.3 rows-per-second-per-user, 10472480 queries, 17338.5 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	97.5	6.5	0.000	0.000	0.025	1.676	3973.5

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	91516	53.6	23.031	0.013490

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	97.5	6.5	0.000	0.000	0.006	0.384	17338.5

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	91516	53.6	5.278	0.003092

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	98.24	6700.4	7.807	33.26	1.011	428.6	0.076	0.645	0.000	0.000	0.017	2.218	4.844	0.151	0.057	0.288	

dbGB	2.172
dbdirGB	33.000	/data/m/my

bench      13132  294  9.3 25737656 3065380 ?    Sl   14:22 163:32 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.037
0.022
0.019
Max delete
0.028
0.020
0.017
Max query
0.008
0.007
0.007

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0     11211       788         1         0         0         0         0         0    0.036684
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1     11472       524         3         0         0         0         0         0    0.022396
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0     11394       605         1         0         0         0         0         0    0.016124
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1     11538       458         3         0         0         0         0         0    0.019355

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       117     11316       566         1         0         0         0         0         0    0.019710
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       317     11354       328         1         0         0         0         0         0    0.027925
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       177     11592       231         0         0         0         0         0         0    0.011592
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       231     11545       223         1         0         0         0         0         0    0.017414

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2397878    207430      7488        68         0         0         0         0         0         0    0.007036
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2394104    207441      6804        67         0         0         0         0         0         0    0.006738
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2414438    199547      7379        60         0         0         0         0         0         0    0.007760
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2420965    202112      6633        66         0         0         0         0         0         0    0.006403

insert, delete and query rate at nth percentile
50th, 300 / 600 = 1000 insert, 1000 delete, 4319 query
75th, 450 / 600 = 1000 insert, 1000 delete, 4157 query
90th, 540 / 600 = 900 insert, 900 delete, 4047 query
95th, 570 / 600 = 850 insert, 800 delete, 3982 query
99th, 594 / 600 = 700 insert, 650 delete, 3823 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4319 query
75th, 450 / 600 = 950 insert, 997 delete, 4158 query
90th, 540 / 600 = 850 insert, 850 delete, 4047 query
95th, 570 / 600 = 800 insert, 800 delete, 3983 query
99th, 594 / 600 = 600 insert, 600 delete, 3870 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4335 query
75th, 450 / 600 = 999 insert, 1000 delete, 4159 query
90th, 540 / 600 = 898 insert, 899 delete, 4047 query
95th, 570 / 600 = 800 insert, 800 delete, 3999 query
99th, 594 / 600 = 650 insert, 650 delete, 3903 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4351 query
75th, 450 / 600 = 950 insert, 950 delete, 4175 query
90th, 540 / 600 = 900 insert, 850 delete, 4047 query
95th, 570 / 600 = 850 insert, 800 delete, 3999 query
99th, 594 / 600 = 748 insert, 700 delete, 3903 query

CPU seconds
client: 157.39 user, 33.80 system, 191.2 total
dbms: 1906.0

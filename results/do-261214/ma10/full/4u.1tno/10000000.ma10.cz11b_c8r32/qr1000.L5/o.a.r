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
4 processes, 600000 rows-per-process, 603 seconds, 3980.0 rows-per-second, 995.0 rows-per-second-per-user, 11291200 queries, 18725.0 queries-per-second, yes deletes

iostat, vmstat normalized by insert rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/i	rKB/i	w/i	wKB/i	ips
120	0.0	0.0	94.2	6.5	0.000	0.000	0.024	1.661	3980.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	98862	53.8	24.840	0.013510

iostat, vmstat normalized by query rate
nsamp	r/s	rMB/s	w/s	wMB/s	r/q	rKB/q	w/q	wKB/q	qps
120	0.0	0.0	94.2	6.5	0.000	0.000	0.005	0.353	18725.0

nsamp	cs/s	cpu/s	cs/q	cpu/q
126	98862	53.8	5.280	0.002872

average values from iostat for vda
r/s	rkB/s	rrqm/s	%rrqm	r_await	rareq-s	w/s	wkB/s	wrqm/s	%wrqm	w_await	wareq-s	d/s	dkB/s	drqm/s	%drqm	d_await	dareq-s	f/s	f_await	aqu-sz	%util	
0.000	0.000	0.000	0.000	0.000	0.000	94.90	6652.6	7.778	33.48	1.015	440.8	0.059	0.410	0.000	0.000	0.015	1.417	4.439	0.154	0.055	0.282	

dbGB	2.172
dbdirGB	33.000	/data/m/my

bench      13132  292  9.3 25743292 3064556 ?    Sl   14:22 135:34 /usr/sbin/mariadbd --defaults-file=/opt/ma10/etc/my.cnf --basedir=/usr --datadir=/data/m/my/data --plugin-dir=/usr/lib/mysql/plugin --log-error=/data/m/my/data/ib-maria-261214.err --pid-file=ib-maria-261214.pid

Max insert
0.061
0.039
0.038
Max delete
0.041
0.038
0.027
Max query
0.036
0.016
0.014

Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         0     11206       792         2         0         0         0         0         0    0.022179
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         1     11351       642         6         0         0         0         0         0    0.038799
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         2     11465       529         4         0         0         0         0         0    0.061380
Insert rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Insert rt:         0         2     11475       519         4         0         0         0         0         0    0.038453

Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0        99     11303       597         1         0         0         0         0         0    0.019246
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       191     11487       320         2         0         0         0         0         0    0.038031
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       152     11628       218         2         0         0         0         0         0    0.040891
Delete rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
Delete rt:         0       170     11565       263         2         0         0         0         0         0    0.026943

 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2622908    187420      7150        74         0         0         0         0         0         0    0.014042
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2635182    177797      7314        74         1         0         0         0         0         0    0.035921
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2644750    175816      7591        83         0         0         0         0         0         0    0.015716
 Query rt:     256us       1ms       4ms      16ms      64ms     256ms        1s        4s       16s        gt         max
 Query rt:   2633902    183305      7734        99         0         0         0         0         0         0    0.009229

insert, delete and query rate at nth percentile
50th, 300 / 600 = 1000 insert, 1000 delete, 4655 query
75th, 450 / 600 = 1000 insert, 1000 delete, 4479 query
90th, 540 / 600 = 900 insert, 949 delete, 4319 query
95th, 570 / 600 = 800 insert, 850 delete, 4255 query
99th, 594 / 600 = 650 insert, 700 delete, 4153 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4671 query
75th, 450 / 600 = 950 insert, 999 delete, 4478 query
90th, 540 / 600 = 850 insert, 850 delete, 4351 query
95th, 570 / 600 = 750 insert, 800 delete, 4303 query
99th, 594 / 600 = 550 insert, 600 delete, 4191 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4671 query
75th, 450 / 600 = 950 insert, 999 delete, 4479 query
90th, 540 / 600 = 850 insert, 900 delete, 4351 query
95th, 570 / 600 = 800 insert, 849 delete, 4303 query
99th, 594 / 600 = 550 insert, 650 delete, 4201 query
50th, 300 / 600 = 1000 insert, 1000 delete, 4655 query
75th, 450 / 600 = 950 insert, 950 delete, 4479 query
90th, 540 / 600 = 850 insert, 850 delete, 4349 query
95th, 570 / 600 = 750 insert, 800 delete, 4287 query
99th, 594 / 600 = 600 insert, 650 delete, 4127 query

CPU seconds
client: 168.76 user, 36.25 system, 205.0 total
dbms: 1858.0

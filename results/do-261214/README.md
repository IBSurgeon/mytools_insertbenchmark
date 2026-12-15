# Insert benchmark on DigitalOcean, 2026-12-14

Droplets: 4 x gd-8vcpu-32gb (8 dedicated vCPU, 32 GB, local NVMe), lon1, Ubuntu 24.04. One DBMS per droplet.
Run: `rall1.sh <dbms.cnf> 4 600 ... 10000000 5000000 ... vda no /opt none 0 yes 100:range 100:point 500:range 500:point 1000:range 1000:point`
4 clients, one table per client, 10M rows per table after l.i0. Cache 23 GB for every DBMS: the database is cached.
Code: IBSurgeon/mytools_insertbenchmark master 876d3e47.

| Step | FB 5.0 FW ON | FB 5.0 FW OFF | PG 16.16 | MariaDB 10.11.14 |
|---|---|---|---|---|
| l.i0 rows/s | 108 695 | 114 942 | 232 558 | 227 272 |
| l.i1 rows/s | 10 638 | 13 840 | 97 560 | 56 338 |
| l.i2 rows/s | 5 102 | 5 988 | 26 315 | 24 390 |
| qr100 qps | 1 954 | 1 927 | 36 060 | 19 523 |
| qp100 qps | 9 725 | 9 502 | 20 871 | 18 138 |
| qr500 qps | 1 801 | 1 647 | 35 054 | 19 207 |
| qp500 qps | 9 377 | 8 987 | 20 312 | 17 698 |
| qr1000 qps | 1 545 | 1 426 | 34 361 | 18 725 |
| qp1000 qps | 8 724 | 8 527 | 20 003 | 17 338 |

CPU per query (vmstat cpu/q for the whole host, the benchmark client is included): qr100 FB 0.0243, PG 0.0014, MariaDB 0.0026; qp100 FB 0.0047, PG 0.0023, MariaDB 0.0028.

Firebird is the HQbird build 5.0.5.1878.
Configs: FB `cx1a_c8r32` (forced_writes=sync) and `cx1b_c8r32` (async); PG `cx10a_c8r32` (synchronous_commit=off);
MariaDB `cz11b_c8r32` (innodb_flush_log_at_trx_commit=2, binlog on), without 3 options that exist only in 11.x.
PG and MariaDB do not sync on commit, so compare them with FB FW OFF.
Each directory has `full` (this run) and `trial` (small check run).

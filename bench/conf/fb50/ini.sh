# Run this in the Firebird install directory, for example $HOME/d/fb50. It needs:
#   conf.diff.c$1 - replaces firebird.conf
#   db.diff.c$1   - per-database options used by np.sh when it creates the database
bdir=/data/m/fb

if [ "$#" -ge 1 ]; then
  for f in conf.diff db.diff ; do
    if [ -f ${f}.c${1} ]; then
      cp ${f}.c${1} $f
    else
      echo ${f}.c${1} does not exist
      exit 1
    fi
  done
fi

bash down.sh
mkdir -p $bdir

echo "init"
if [ ! -f firebird.conf.orig ]; then cp firebird.conf firebird.conf.orig ; fi
cp conf.diff firebird.conf

# security3.fdb, security4.fdb or security5.fdb
secdb=$( ls security?.fdb | tail -1 )
cat > databases.conf <<EOF
ib = $bdir/ib.fdb
security.db = \$(dir_secDb)/$secdb
{
  RemoteAccess = false
  DefaultDbCachePages = 256
}
EOF

echo "create user"
# This is embedded access to the security database, the server isn't running
echo "create or alter user root password 'pw' grant admin role; commit; grant create database to user root; commit;" | bin/isql -q -user sysdba security.db

numa=""
if command -v numactl > /dev/null ; then numa="numactl --interleave=all" ; fi
$numa bin/fbguard -daemon -forever < /dev/null
sleep 5

# The database is created by np.sh
pgrep -a -x firebird

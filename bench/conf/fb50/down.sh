echo "stop and remove files"
# fbguard restarts the server, so stop fbguard first
pkill -x fbguard
sleep 1
pkill -x firebird
for x in $( seq 1 60 ); do
  if ! pgrep -x firebird > /dev/null ; then break ; fi
  sleep 1
done
pkill -9 -x firebird

rm -f /data/m/fb/ib.fdb
: > firebird.log

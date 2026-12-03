ps
ps -ef
ps aux
ps -u $USER
ps -p 2450

top

sleep 300 &
jobs -l
ps -ef | grep '[s]leep 300'
kill 2450
ps -p 2450
kill -9 2450

# nice
nice -n 10 sleep 300 &
ps -o pid,ni,cmd -C sleep
renice 15 -p 2450

# jobs
sleep 300
jobs
bg
fg
bg %1
fg %1

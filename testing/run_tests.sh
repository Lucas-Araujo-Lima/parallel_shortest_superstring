if (( $# < 1 ))
then
  echo Especifique ate qual tamanho de problema deseja testar "(6)"
  exit 1
fi
if (( $# < 2 ))
then
  echo Especifique quantas vezes deseja testar "(20)"
  exit 1
fi
if (( $# < 3 ))
then
  echo Especifique ate quantas threads deseja testar "(8)"
  exit 1
fi

echo Activating performance mode and disabling scalling
doas cpupower frequency-set -g performance
echo 0 | doas tee /sys/devices/system/cpu/cpufreq/boost

gen_input="./input_generator"
run_s="./shsup"
run_p="./shsup_p"
n=$1

times=$2
ran=0

((thread_cout = 1))
max_thread_count=$3

# generate inputs
((x = 1))
arg=""
while ((x <= n))
do
  arg="${arg}${x}"
  echo "$arg" | $gen_input > "in_${x}"
  ((x++))
done


echo beggining sequential tests
while (( ran < times ))
do
  for ((i=1; i<=n; i++))
  do
    echo running $run_s "< in_${i}"
    { time $run_s < "in_${i}"; } 2>&1 | grep "real" >> "${i}_s_${thread_count}t"
  done

  ((ran++))
done
echo sequential tests done



((ran = 0))
echo beggining parallel tests
while (( ran < times ))
do

  ((thread_count=1))
  while (( thread_count <= max_thread_count ))
  do

    for ((i=1; i<=n; i++))
    do
      echo running OMP_NUM_THREADS=$thread_count $run_p "< in_${i})"
      { time OMP_NUM_THREADS=$thread_count $run_p < "in_${i}"; } 2>&1 | grep "real" >> "${i}_p_${thread_count}t"
    done

    ((thread_count*=2))
  done

  ((ran++))
done
echo parallel tests done


echo All tests done, returning to power save mode with clock scalling
doas cpupower frequency-set -g powersave
echo 1 | doas tee /sys/devices/system/cpu/cpufreq/boost

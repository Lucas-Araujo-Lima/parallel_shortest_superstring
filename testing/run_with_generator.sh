if [ -z $2 ]
then
  echo specify if you want parallel or sequential
else
  if [ $2 == "p" ]
  then
    echo $1 | ./input_generator | ./shsup_p
  fi

  if [ $2 == "s" ]
  then
    echo $1 | ./input_generator | ./shsup
  fi
fi



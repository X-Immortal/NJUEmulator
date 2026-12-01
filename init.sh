#!/bin/bash

# usage: addenv env_name path
function addenv() {
  sed -i -e "/^export $1=.*/d" ~/.bashrc
  echo -e "\nexport $1=`readlink -e $2`" >> ~/.bashrc
  echo "By default this script will add environment variables into ~/.bashrc."
  echo "After that, please run 'source ~/.bashrc' to let these variables take effect."
  echo "If you use shell other than bash, please add these environment variables manually."
}

# usage: init repo branch directory [env]
function init() {
  if [ -d $3 ]; then
    echo "$3 is already initialized, skipping..."
    return
  fi

  while [ ! -d $3 ]; do
    git clone -b $2 git@github.com:$1.git $3
  done

  if [ $4 ] ; then
    addenv $4 $3
  fi
}

case $1 in
  nemu)
    init NJU-ProjectN/nemu ics2024 nemu NEMU_HOME
    ;;
  abstract-machine)
    init NJU-ProjectN/abstract-machine ics2024 abstract-machine AM_HOME
    init NJU-ProjectN/fceux-am ics2021 fceux-am
    ;;
  am-kernels)
    init NJU-ProjectN/am-kernels ics2021 am-kernels
    if [ -d extra-tests ]; then
      for f in extra-tests/cpu-tests/*.c; do
        [ -e "$f" ] && ln -sf "../../../../$f" am-kernels/tests/cpu-tests/tests/
      done
      mkdir -p am-kernels/benchmarks/klib-bench
      ln -sf ../../../extra-tests/klib-bench/Makefile ../../../extra-tests/klib-bench/klib-bench.c am-kernels/benchmarks/klib-bench/
    fi
    ;;
  nanos-lite)
    init NJU-ProjectN/nanos-lite ics2021 nanos-lite
    ;;
  navy-apps)
    init NJU-ProjectN/navy-apps ics2024 navy-apps NAVY_HOME
    ;;
  riscv-tests-am)
    init NJU-ProjectN/riscv-tests-am master riscv-tests-am
    ;;
  *)
    echo "Invalid input..."
    exit
    ;;
esac

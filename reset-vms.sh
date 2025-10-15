#!/bin/bash

for i in {1..1}
do
  echo "vboxmanage controlvm poweroff controller-0${i}"
  vboxmanage controlvm controller-0${i} poweroff

  echo "vboxmanage unregistervm controller-0${i} --delete-all"
  vboxmanage unregistervm controller-0${i} --delete-all

  echo "vboxmanage clonevm controller-01-base --name controller-0${i} --register"
  vboxmanage clonevm controller-01-base --name controller-0${i} --register

  echo "vboxmanage startvm --type headless controller-0${i}"
  vboxmanage startvm --type headless controller-0${i}
done

for i in {1..3}
do
  echo "vboxmanage controlvm poweroff worker-0${i}"
  vboxmanage controlvm worker-0${i} poweroff

  echo "vboxmanage unregistervm worker-0${i} --delete-all"
  vboxmanage unregistervm worker-0${i} --delete-all

  echo "vboxmanage clonevm worker-0${i}-base --name worker-0${i} --register"
  vboxmanage clonevm worker-0${i}-base --name worker-0${i} --register

  echo "vboxmanage startvm --type headless worker-0${i}"
  vboxmanage startvm --type headless worker-0${i}
done

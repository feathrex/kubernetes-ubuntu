#!/bin/bash

#echo "Shutting down controller-01 and worker-01 VMs"
#
#echo "vboxmanage controlvm poweroff controller-01"
#vboxmanage controlvm controller-01 poweroff
#
#echo "vboxmanage controlvm poweroff worker-01"
#vboxmanage controlvm worker-01 poweroff
#
#echo "Removing controller-01 and worker-01 VMs"
#
#echo "vboxmanage unregistervm controller-01 --delete-all"
#vboxmanage unregistervm controller-01 --delete-all
#
#echo "vboxmanage unregistervm worker-01 --delete-all"
#vboxmanage unregistervm worker-01 --delete-all
#
#echo "Cloning controller-01 and worker-01 VMs"
#
#echo "vboxmanage clonevm controller-01-base --name controller-01 --register"
#vboxmanage clonevm controller-01-base --name controller-01 --register
#
#echo "vboxmanage clonevm worker-01-base --name worker-01 --register"
#vboxmanage clonevm worker-01-base --name worker-01 --register
#
#echo "Starting controller-01 and worker-01 VMs"
#
#echo "vboxmanage startvm --type headless controller-01"
#vboxmanage startvm --type headless controller-01
#
#echo "vboxmanage startvm --type headless worker-01"
#vboxmanage startvm --type headless worker-01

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

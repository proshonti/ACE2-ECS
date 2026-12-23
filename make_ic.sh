#!/bin/bash
#YEAR=$1
#cd /work/gg0304/g260239/datasets/ACE2
#./ace2_mkinitial -d ${YEAR}-12-01
#mv output.nc INITIAL/ic_${YEAR}_dec.nc

YEAR=$1

cd /work/gg0304/g260239/datasets/ACE2 || exit 1

./ace2_mkinitial -d ${YEAR}-12-01

mv output.nc INITIAL/ic_${YEAR}_dec.nc
#!/usr/bin/awk -f

{
    noise = $NF;
    victim = $2;
    if (noise > th) {
        print victim, noise;
    }
}



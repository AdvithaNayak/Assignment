#!/usr/bin/awk
{
    noise = $NF;
    victim = $2;
    if (noise > th) {
        print victim, noise;
    }
}


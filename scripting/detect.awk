#!/usr/bin/awk

# Input Format after cleaning: Net A coupled with Net B 0.120
{
    noise = $NF;
    victim = $2;
    if (noise > th) {
        print victim, noise;
    }
}

}


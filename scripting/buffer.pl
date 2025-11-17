#!/usr/bin/perl

while (<>) {
    my ($net, $noise) = split;
    print "insert_buffer -net $net -type BUF_X2  # Crosstalk $noise\n";
}


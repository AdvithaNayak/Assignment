#!/usr/bin/perl
use strict;
use warnings;

my @array = (1, 2, 3, 4);
print "Original: @array\n";

my $first = shift(@array);
push(@array, $first);
print "Rotated: @array\n";


#!/usr/bin/perl
use strict;
use warnings;
my @numbers = (10, 25, 60, 75, 90, 15);
print "Original: @numbers\n";

my @greater_than_50 = grep { $_ > 50} @numbers;
print "Numbers > 50: @greater_than_50\n";


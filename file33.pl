#!/usr/bin/perl
use strict;
use warnings;
my @nums = (2, 3, 4, 5);
print "Original: @nums\n";

my @squared = map { $_ * $_ } @nums;
print "Squared: @squared\n";


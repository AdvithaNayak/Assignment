#!/usr/bin/perl

use strict;
use warnings;

my @colors = ("red","green","blue");
print "Original : @colors.\n";

my $first_color = shift(@colors);
print "Shifted element : $first_color.\n";
print "Remaining : @colors.\n";


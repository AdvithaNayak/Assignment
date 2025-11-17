#!/usr/bin/perl

use strict;
use warnings;

my @colors = ("red","green","blue");
print "Original : @colors.\n";

my $last_color = pop(@colors);
print "Popped element : $last_color.\n";
print "Remaining : @colors.\n";


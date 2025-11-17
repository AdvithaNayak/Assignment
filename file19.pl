#!/usr/bin/perl

use strict;
use warnings;

my @colors = ("red","green","blue");
print "Before push : @colors.\n";

push(@colors, "yellow");
print "After push : @colors.\n";


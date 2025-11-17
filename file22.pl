#!/usr/bin/perl

use strict;
use warnings;

my @colors = ("red","green","blue");
print "Original : @colors.\n";

unshift(@colors, "black");
print "After unshift : @colors.\n";


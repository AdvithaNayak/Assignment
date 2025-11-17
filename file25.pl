#!/usr/bin/perl

use strict;
use warnings;

my @names = ("Zara", "Alice", "Bob");
print "Original : @names.\n";

my @sorted = sort(@names);
print "Sorted : @sorted.\n";


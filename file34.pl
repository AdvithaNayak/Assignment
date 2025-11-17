#!/usr/bin/perl
use strict;
use warnings;

my $string = "red, green, blue";
my @array = split(/,/, $string);

print "String: $string\n";
print "Array: @array\n";


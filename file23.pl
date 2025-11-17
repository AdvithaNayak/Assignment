#!/usr/bin/perl

use strict;
use warnings;

my @fruits = qw(apple banana cherry date);
print "Original : @fruits.\n";

my @removed = splice(@fruits,1,2);
print "Removed elements : @removed.\n";
print "Modified array : @fruits.\n";


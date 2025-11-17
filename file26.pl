#!/usr/bin/perl

use strict;
use warnings;

my @odd = (1,3,5);
my @even = (2,4,6);

my @merged = (@odd,@even);
print "Merged : @merged.\n";

my @sorted_merged = sort{$a <=> $b}(@odd,@even);
print "Sorted merged : @sorted_merged.\n";


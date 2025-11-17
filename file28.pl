#!/usr/bin/perl
use strict;
use warnings;

my @items = qw(book pen laptop mouse);

my $length = @items;
print "The array has $length elements.\n";
print scalar @items. "\n"; 

my $last_index = $#items;
print "The last index is $last_index (which means length is ". ($last_index + 1). ")\n";


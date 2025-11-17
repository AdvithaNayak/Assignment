#!/usr/bin/perl
use strict;
use warnings;
my @array1 = (1, 2, 3, 4, 5);
my @array2 = (4, 5, 6, 7, 8);
print "Array 1: @array1\n";
print "Array 2: @array2\n";
my @intersection;
foreach my $item2 (@array2){
	foreach my $item1 (@array1){
		if ($item1 == $item2){
			push(@intersection, $item2);
			last; 
		}
	}
}
print "Intersection: @intersection\n";


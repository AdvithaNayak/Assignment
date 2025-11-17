#!/usr/bin/perl
use strict;
use warnings;

my @array = ("a", "b", "a", "c", "b", "d", "a");
print "Original: @array\n";
my @unique;
foreach my $item(@array){
	my $found = 0; 
	foreach my $unique_item (@unique){
		if ($item eq $unique_item){
			$found = 1; 
			last;
		}
	}
	if (not $found){
		push (@unique, $item);
	}
}
print "Unique: @unique\n";


#!/usr/bin/perl

use strict;
use warnings;

my  @fruits = qw(apple banana cherry grape);
my $search_fruit = "orange";
my $found = 0; 

foreach my $fruit(@fruits){
	if($fruit eq $search_fruit){
		$found = 1;
		last; 
	}
}
if ($found){
	print "'$search_fruit' was found in the array.\n";
}
else{
	print "'$search_fruit' was NOT found in the array.\n";
}


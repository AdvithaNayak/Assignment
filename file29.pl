#!/usr/bin/perl
use strict;
use warnings;
sub get_largest
{
	my @array = @_;
	return undef unless @array;
	my $max = $array[0]; 
	foreach my $num (@array){
		if ($num > $max){
			$max = $num;
		}
	}
	return $max;
}

my @nums = (18, 15, 120, 3, 48);
my $largest = get_largest(@nums);
print "The largest element in (@nums) is: $largest.\n";


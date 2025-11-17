#!/usr/bin/perl
use strict;
use warnings;
sub find_maximum
{
	my $array_ref = shift(@_);
	my @array = @{$array_ref};
	return undef unless @array;
	my $max = $array[0];
	foreach my $num (@array){
		if ($num > $max){
			$max = $num;
		}
	}
return $max;
}
my @my_numbers = (10, 45, 2, 500, 88);

my $largest_num = find_maximum(\@my_numbers);
print "Array: @my_numbers\n";
print "The maximum element is: $largest_num\n";


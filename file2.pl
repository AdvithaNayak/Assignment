#!/usr/bin/perl
use strict;
use warnings;
my $total_sum = 0;
for (my $i = 1; $i <= 100; $i++)
{
	if ($i %2==0){
		$total_sum += $i; 
	}
}
print "The sum of all even numbers from 1 to 100 is: $total_sum\n";


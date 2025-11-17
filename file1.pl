#!/usr/bin/perl
use strict;
use warnings;
my %marks = (
Math => 90,
Science => 85,
English => 88,
);
print "Student Marks:\n";

foreach my $subject (sort keys %marks)
{
	print "- $subject: $marks{$subject}\n";
}


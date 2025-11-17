#!/usr/bin/perl
use strict;
use warnings;

my $infile = 'netlist.v';
my $count = 0;

open(my $fh, '<', $infile)
	or die "Could not open file '$infile': $!\n";

while (my $line = <$fh>){
	if ($line =~ /^\s*\bINV\b/i){
	$count++;
	}
}
close $fh;
print "Found $count instances of INV gates.\n";


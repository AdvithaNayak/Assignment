#!/usr/bin/perl
use strict;
use warnings;

if (@ARGV != 1)
{
die "Usage: $0 <filename>\n";
}
my $filename = $ARGV[0];
open(my $fh, '<', $filename)
or die "Could not open '$filename': $!\n";
print "--- Found lines in '$filename' containing 'error' ---\n";
while (my $line = <$fh>)
{
	if ($line =~ m/error/i) {
		print $line; 
	}
}
close $fh;


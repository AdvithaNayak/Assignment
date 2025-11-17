#!/usr/bin/perl
use strict;
use warnings;
my $filename = $ARGV[0];
my $line_count = 0;
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!\n";
while (my $line = <$fh>)
{
	$line_count++;
}
close($fh);
print "File '$filename' has $line_count lines\n";
open(my $fh2, '<', $filename) or die "Could not open file '$filename': $!\n";
while (<$fh2>) { } 
print "(using \$.) File '$filename' has $. lines\n";
close($fh2);


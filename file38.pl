#!/usr/bin/perl
use strict;
use warnings;

my $filename = $ARGV[0];
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!\n";
print "--- Start of file: $filename ---\n";
while (my $line = <$fh>){
	print $line;
}
print "--- End of file: $filename ---\n";
close($fh);

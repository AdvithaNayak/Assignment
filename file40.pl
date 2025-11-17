#!/usr/bin/perl
use strict;
use warnings;
if (@ARGV == 0)
{
	die "Usage: $0 <file1.v> <file2.v> ...\n";
}
foreach my $filename (@ARGV)
{
	print "--- Modules in: $filename ---\n";
	open(my $fh, '<', $filename) 
		or do { warn "Could not open '$filename': $!"; next; };
	while (my $line = <$fh>){
		if ($line =~/^\s*module\s+(\w+)\s*[#(;]/) {
			print" -> $1\n"; 
		}
	} 
	close($fh);
	print "\n";
}

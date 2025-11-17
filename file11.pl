#!/usr/bin/perl
use strict;
use warnings;

my $infile = 'design.v';
my $outfile = 'modules.txt';

open(my $in_fh, '<', $infile)
	or die "Could not open file '$infile': $1\n";
open(my $out_fh, '>', $outfile) 
	or die "Could not open file '$outfile': $!\n";

while (my $line = <$in_fh>){
	if($line =~ /^\s*modules\s+(\w+)/){
		print $out_fh "$1\n";
	}
}
close $in_fh;
close $out_fh;


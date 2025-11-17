#!/usr/bin/perl
use strict;
use warnings;

my $infile = 'netlist.v';
my $outfile = 'netlist_out.v';

open(my $in_fh, '<', $infile)
	or die "Could not open file '$infile': $!\n";
open(my $out_fh, '>', $outfile)
	or die "Could not open file '$outfile': $!\n";
while(my $line = <$in_fh>){
	$line =~ s/\bNAND2\b/NAND3/g;
	print $out_fh $line;
}
close $in_fh;
close $out_fh;


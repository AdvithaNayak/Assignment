#!/usr/bin/perl
use strict;
use warnings;

my $infile = 'netlist.sp';
my $outfile = 'netlist_out.sp';

open(my $in_fh, '<', $infile)
	or die "Could not open file '$infile': $1\n";
open(my $out_fh, '>', $outfile) 
	or die "Could not open file '$outfile': $!\n";

while (my $line = <$in_fh>){
	$line =~ s/^(m\w+)/uc($1)/ei;
	print $out_fh $line;
}
close $in_fh;
close $out_fh;


#!/usr/bin/perl
use strict;
use warnings;

my $infile = 'input.txt';
my $outfile = 'output.txt';

open(my $in_fh, '<', $infile)
	or die "Could not open file '$infile': $!\n";
open(my $out_fh, '>', $outfile)
	or die "Could not open file '$outfile': $!\n";
while(my $line = <$in_fh>){
	$line =~ s/(\d+)/$1 * $1/ge;
	print $out_fh $line;
}
close $in_fh;
close $out_fh;



#!/usr/bin/perl

use strict;
use warnings;

my $file = '/etc/group';
open(my $fh, '<', $file)
	or die "Could not open file '$file'; $!\n";

while (<$fh>){
	# $. is incremented for each line read
}

close $fh;
print "The file '$file' has $. lines.\n";	


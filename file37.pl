#!/usr/bin/perl
use strict;
use warnings;
if (@ARGV == 0){
	print "No command-line arguments were provided.\n";
	exit;
}
my $count = 1;
foreach my $arg (@ARGV){
	print "Argument $count: $arg\n";
	$count++;
}


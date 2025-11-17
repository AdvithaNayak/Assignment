#!/usr/bin/perl
use strict;
use warnings;

my $filename = $ARGV[0];
unless ($filename) { 
	die "Usage: $0 <filename>\n";
}
unless (-f $filename) {
	die "Error: File '$filename' does not exist.\n";
}

open(my $fh, '<', $filename)
	or die "Error: Could not open '$filename': $!\n";

my $max_mark = -1;
my @top_students;

while (my $line = <$fh>) {
	chomp $line;
	my ($first, $last, $mark) = split /\s+/, $line;
	next unless defined $mark;
	if ($mark > $max_mark){ 
		$max_mark = $mark;               
		@top_students = ("$first $last");
	}
	elsif ($mark == $max_mark){
		push @top_students, "$first $last";
	}
}
close $fh;

if ($max_mark == -1){
	print "No valid data found in '$filename'.\n";
}
else{
	print "Highest Mark: $max_mark\n";     
	print "Top Student(s):\n";
	foreach my $student (@top_students){ 
		print " $student\n";
	}
}


#!/usr/bin/perl
use strict;
use warnings;

my $dir = '/etc';
opendir(my $dh, $dir) or die "Could not open directory '$dir': $!\n";

my $max_lines = -1;
my $max_file = "";
while (my $file = readdir $dh){
	my $path = "$dir/$file";
	next unless -f $path && -r $path;
	open(my $fh,'<', $path) or (warn "Cannot open '$path': $!" && next); 
	while (<$fh>) {} 
	my $current_lines = $.;
	close $fh;	
	if ($current_lines > $max_lines){
	$max_lines = $current_lines;
	$max_file = $file;
	}
}
closedir $dh;
print "File in $dir with the most lines: \n";

print "$max_file ($max_lines lines)\n";



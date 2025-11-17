#!/usr/bin/perl
use strict;
use warnings;

my $dir = '/etc';
my %file_lines;

opendir(my $dh, $dir) or die "Could not open directory $dir: $!\n";

while (my $file = readdir $dh){ 
	my $path = "$dir/$file";
	next unless -f $path && -r $path;
	open(my $fh, '<', $path) or (warn "Cannot open '$path': $!" && next);
	while (<$fh>){ }
	$file_lines{$file} = $.; 
	close($fh);
}
closedir($dh);

print "Files in '$dir' sorted by line count (ascending):\n";

foreach my $file (sort { $file_lines{$a} <=> $file_lines{$b} } keys %file_lines){
	print "%-30s %d\n", $file, $file_lines{$file};
}


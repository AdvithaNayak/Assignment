#!/usr/bin/perl
use strict;
use warnings;
sub print_hash_contents
{
	my $hash_ref = shift;
	my %data = %{$hash_ref};
	print "--- Printing Hash Contents ---\n";
	foreach my $key (sort keys %data){
		print "$key => $data{$key}\n";
	}
	print "--------------------\n";
}
my %vlsi_step = (
	step1 => "RTL Design",
	step2 => "Verification",
	step3 => "Synthesis",
	step4 => "Place and Route",
);
print_hash_contents(\%vlsi_step);


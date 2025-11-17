#!/usr/bin/perl
use strict;
use warnings;
my $string = "This is a test of the test. This is only a test.";
print "String: $string\n\n";
my %word_count;
my $lc_string = lc($string);
my @words = $lc_string =~m/(\w+)/g;
foreach my $word (@words){
	$word_count{$word}++;
}
print "Word Frequencies:\n";
foreach my $word (sort keys %word_count)
{
	print "- $word: $word_count{$word}\n";
}


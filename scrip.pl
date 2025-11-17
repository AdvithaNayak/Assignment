#!/usr/bin/perl
use strict;
use warnings;

my $dir = "./rtl";
opendir(my $dh, $dir) or die "Cannot open directory: $!";
my @files = grep { /\.v$/ } readdir($dh);
closedir($dh);

my $total = 0;
print "=== Verilog Connectivity Report ===\n\n";

foreach my $file (@files) {
    open(my $fh, '<', "$dir/$file") or die $!;
    my (%decl, %driven, @unconnected, $module);

    while (<$fh>) {
        s/\/\/.*//;  # remove comments

        # Module name
        $module = $1 if /module\s+(\w+)/;

        # Wire/reg declarations (handles multiple and ranges)
        if (/\b(?:wire|reg)\b\s*(?:\[[^\]]+\])?\s*([^;]+);/) {
            my $nets = $1;
            for my $net (split /,/, $nets) {
                $net =~ s/\s+//g;          # remove spaces
                $net =~ s/\[[^\]]+\]//g;   # remove [3:0]
                $decl{$net} = 1 if $net;
            }
        }

        # Driven signals
        $driven{$1} = 1 if /assign\s+(\w+)/;     # continuous assignment
        $driven{$1} = 1 if /(\w+)\s*(<=|=)\s/;   # procedural assignment

        # Unconnected ports with instance name
        if (/(\w+)\s+(\w+)\s*\(/) {   # instance pattern: module inst_name (
            my $inst = $2;
            if (/\.(\w+)\s*\(\s*\)/) {  # .port()
                push @unconnected, "$1 (instance $inst)";
            }
        }
    }
    close($fh);

    my @undriven = grep { !$driven{$_} } keys %decl;

    print "[$file]    Module: $module\n";
    foreach my $net (@undriven) {
        print " Undriven Net: $net\n";
        $total++;
    }
    foreach my $port (@unconnected) {
        print " Unconnected Port: $port\n";
        $total++;
    }
    print "\n" if @undriven or @unconnected;
}

print "------------------------------------\n";
print "Total Issues Found: $total\n";


#!/usr/bin/env perl
use warnings;
use strict;

open(my $filehandle, 'input.txt') or die "Could not open file";

my $total = 50;
my $result = 0;

while(<$filehandle>) {
  my $line = $_;
  chomp($line);

  my $dir = substr($line, 0, 1);
  my $val = substr($line, 1, length($line) - 1) + 0;

  if ($dir eq 'R') {
    $total = $total + $val;
  } else {

    # If we're at 0, avoid double-counting it
    if ($total == 0) {
      $total = 100;
    }

    $total = $total - $val;
  }

  while ($total > 100) {
    $result = $result + 1;
    $total = $total - 100;
  }

  while ($total < 0) {
    $result = $result + 1;
    $total = $total + 100;
  }

  if ($total == 0) {
    $result = $result + 1;
  } elsif ($total == 100) {
    $result = $result + 1;
    $total = 0;
  }

  print "$line: $total, $result\n";
}

print "$result\n";

close($filehandle) or die "Could not close";

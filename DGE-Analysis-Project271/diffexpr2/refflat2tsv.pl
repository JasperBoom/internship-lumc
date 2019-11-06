#!/usr/bin/perl

print join( "\t", "gene", "transcript", "chr", "strand", "geneStart", "geneEnd", "bStart", "bEnd", "exonsNum", "sumExonLengths" ), "\n";
while( my $l = <> ) {
  chomp( $l );
  my( $gene, $transcript, $chr, $strand, $geneStart, $geneEnd, $bStart, $bEnd, $exonsNum, $exonsStarts, $exonsEnds ) = split( /\t/, $l );
  my @ess = split( /[,]/, $exonsStarts );
  my @ees = split( /[,]/, $exonsEnds );
  my $sumExonLengths = 0;
  for( my $i = 0; $i < $exonsNum; ++$i ) {
    $sumExonLengths += $ees[$i] - $ess[$i];
  }
  print join( "\t", $gene, $transcript, $chr, $strand, $geneStart, $geneEnd, $bStart, $bEnd, $exonsNum, $sumExonLengths ), "\n";
}

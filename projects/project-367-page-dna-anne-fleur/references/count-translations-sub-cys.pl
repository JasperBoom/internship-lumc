#!/usr/bin/perl

#>GCCGAAACTGTTGAAAGTTGT_34621_2AA_FWD
#AETVESC

open(IN, $ARGV[0]);
open(OUT, ">$ARGV[1]");
while(<IN>){
	chop $_;
	if($_ =~ m/>/){
		#header
		@frags = split(/_/, $_);
		$count = $frags[1];
	}
	else{
		#aa
#		print $_." ".$count."\n";
		$aah{$_} += $count;
	}
}

for $aa(sort hashValueDescendingNum keys(%aah)){
	#if (substr($aa, 0, 2)  =~ m/AC/){	
	#	print OUT substr($aa,2,7)."\t".$aah{$aa}."\n";
	#}
  print OUT $aa."\t".$aah{$aa}."\n";
}

sub hashValueDescendingNum {
   $aah{$b} <=> $aah{$a};
}

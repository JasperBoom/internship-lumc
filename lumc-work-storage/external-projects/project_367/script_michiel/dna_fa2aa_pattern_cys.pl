#!/usr/bin/perl

#===============================================#
#       DNA fasta 2 AminoAcid (dna_fa2aa.pl)    #
#===============================================#
#       Created by 	m.van_galen@lumc	#
#       Last edit	May, 2009		#
#===============================================#

use strict;
use warnings;

# Initialize global variables
my $out_file = "default.2aa"; # Default output file
my $stop_val = "-"; # Default stop codon character
my $in_file = '';
my %dna2aa;
my $rev = 0; # Print reverse translation bool
my $suppress_codon_warn = 0; # Bool to ignore errors
my $print_codon_warning = 0; # Bool set when warnings suppressed but did occur
my $patt_no_match = 0;
my $patt_match = 0;

# Check for arguments
if(scalar(@ARGV>0)){
        for(my $i=0;$i<scalar(@ARGV);$i++){
                if($ARGV[$i] eq "-i"){
                        if($ARGV[$i+1]){
                                $in_file=$ARGV[$i+1];
                        }
                        else{
                                print STDERR "Please enter valid filename ...\n";
                                exit(3);     
                        }
                }
                if($ARGV[$i] eq "-o"){
	                $out_file=$ARGV[$i+1];
	                if($out_file eq $in_file){
	                        die ("ERROR inputfile can't be the same as inputfile ...\n")
	                }
                }
                if($ARGV[$i] eq "-s"){
                        $stop_val = $ARGV[$i+1];
                }
                if($ARGV[$i] eq "-r"){
                        $rev = 1;
                }
                if($ARGV[$i] eq "-w"){
                        $suppress_codon_warn = 1;
                }
        }
}

# Info block if invoked without parameters
else{
        print STDERR '  
	#WARN:EDITED FOR GGTGGA AFTER BP21!

	DNA fasta 2 AminoAcid (dna_fa2aa.pl) : A simple dna translation tool
        M. van Galen, m.van_galen@lumc.nl, 2009.
                
                Options:
                -i [string]        Inputfile in fa format (required; Recommended to have a readlength of a multiple of 3)
                -o [string]        Outputfile (optional; default="default.2aa")
                -s [string]        Stop codon character (optional; default="-")
                -r                 Iclude reverse translation (optional)
                -w                 Suppress errors concerning invalid codons due to readlength or invalid input (optional)
                
                Example usage:
                dna_fa2aa -i <input_file> -o <output_file> -s <stop_character> -r
';
        exit(1);
}

# Check inputfile existence
if(!-e $in_file){  
        print STDERR "Input file not found ...\n";
        exit(2);
}

#==========

print STDERR "Translating ${in_file}\nWriting to ${out_file}\nStopcodon character = \'${stop_val}\'\nTranslate reverse = ${rev}\n";
&init_aa_hash($stop_val);
&parse_dna;
print STDERR "Matched : $patt_match\nNo match : $patt_no_match\n";
print STDERR "Translation ok!\n";
if($print_codon_warning==1){print STDERR "WARNING Some codons were not found and translated into *, readlength may not be a multiple of 3.\n"}
exit(0);

#==========
# SUBS
#==========
# Read inputfile, invoke translation sub, write output
#==========
sub parse_dna{
#==========
        open(IN, "$in_file") || die ("Can't open input file!\n");
        open(OUT, ">$out_file") || die ("Can't open output file!\n");
        my $header;
        while(<IN>){
                chomp $_;
                if($_ =~ m/^>/){
                        $header = $_;
                }
                elsif( (substr $_, 21, 6) =~ m/GGTGGA/){
                	$_ = substr $_, 0, 21;
                	$patt_match++;
                	print OUT "${header}_2AA_FWD\n";
                        my $aa_str = &translate($_);
                        print OUT "${aa_str}\n";
                        
                        if($rev == 1){
                                my $rev_dna = reverse($_);
                                $aa_str = &translate($rev_dna);
                                print OUT "${header}_2AA_REV\n${aa_str}\n";
                        }
                }
                else{
                	$patt_no_match++;
                }
        }
        close(IN);
        close(OUT);
}

# Translate sequence string into aa-string
#==========
sub translate{
#==========
        my $aa_str = '';
        for(my $i=0;$i<length($_[0]);$i+=3){
                my $codon = substr($_[0], $i,3);
                
                if(exists $dna2aa{$codon} ){
                        my $aa2print = $dna2aa{$codon};
                                $aa_str .= $aa2print;
                        }
                else{
                        if($suppress_codon_warn == 0){
                                print STDERR "ERROR codon $codon not found. Did not finish, use -w to ignore this error ...\n";
                                exit(3);
                        }
                        elsif($suppress_codon_warn == 1){
                                $print_codon_warning = 1;
                                $aa_str .= "*";
                        }
                }
        }
        return $aa_str;
}

# Build hashmap with codon keys and one letter amino acid codes as values
#==========
sub init_aa_hash{
#==========
        $dna2aa{ATT} = 'I';
        $dna2aa{ATC} = 'I';
        $dna2aa{ATA} = 'I';
        
        $dna2aa{CTT} = 'L';
        $dna2aa{CTC} = 'L';
        $dna2aa{CTA} = 'L';
        $dna2aa{CTG} = 'L';
        $dna2aa{TTA} = 'L';	
        $dna2aa{TTG} = 'L';	
        
        $dna2aa{GTT} = 'V';
        $dna2aa{GTC} = 'V';
        $dna2aa{GTA} = 'V';
        $dna2aa{GTG} = 'V';
        
        $dna2aa{TTT} = 'F';
        $dna2aa{TTC} = 'F';
        
        $dna2aa{ATG} = 'M';
        
        $dna2aa{TGT} = 'C';
        $dna2aa{TGC} = 'C';
        
        $dna2aa{GCT} = 'A';
        $dna2aa{GCC} = 'A';
        $dna2aa{GCA} = 'A';
        $dna2aa{GCG} = 'A';
        
        $dna2aa{GGT} = 'G';
        $dna2aa{GGC} = 'G';
        $dna2aa{GGA} = 'G';
        $dna2aa{GGG} = 'G';
        
        $dna2aa{CCT} = 'P';
        $dna2aa{CCC} = 'P';
        $dna2aa{CCA} = 'P';
        $dna2aa{CCG} = 'P';
        
        $dna2aa{ACT} = 'T';
        $dna2aa{ACC} = 'T';
        $dna2aa{ACA} = 'T';
        $dna2aa{ACG} = 'T';
        
        $dna2aa{TCT} = 'S';
        $dna2aa{TCC} = 'S';
        $dna2aa{TCA} = 'S';
        $dna2aa{TCG} = 'S';
        $dna2aa{AGT} = 'S';
        $dna2aa{AGC} = 'S';
        
        $dna2aa{TAT} = 'Y';
        $dna2aa{TAC} = 'Y';
        
        $dna2aa{TGG} = 'W';
        
        $dna2aa{CAA} = 'Q';
        $dna2aa{CAG} = 'Q';
        
        $dna2aa{AAT} = 'N';
        $dna2aa{AAC} = 'N';
        
        $dna2aa{CAT} = 'H';
        $dna2aa{CAC} = 'H';
        
        $dna2aa{GAA} = 'E';
        $dna2aa{GAG} = 'E';
        
        $dna2aa{GAT} = 'D';
        $dna2aa{GAC} = 'D';
        
        $dna2aa{AAA} = 'K';
        $dna2aa{AAG} = 'K';
        
        $dna2aa{CGT} = 'R';
        $dna2aa{CGC} = 'R';
        $dna2aa{CGA} = 'R';
        $dna2aa{CGG} = 'R';
        $dna2aa{AGA} = 'R';
        $dna2aa{AGG} = 'R';
        
        $dna2aa{TAA} = $_[0];
        #$dna2aa{TAG} = $_[0];
        $dna2aa{TAG} = 'Q';
        $dna2aa{TGA} = $_[0];
}

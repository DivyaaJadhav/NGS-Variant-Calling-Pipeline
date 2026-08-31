# Software Requirements

This pipeline requires the following bioinformatics tools.

## Required Software

- FastQC
- Java / OpenJDK 17
- Trimmomatic 0.36
- BWA
- SAMtools
- Picard
- FreeBayes
- BCFtools
- IGV
- VEP

## Reference Genome

Reference genome:

Drosophila melanogaster BDGP6.46

Ensembl release:

111

## Genome Annotation

GTF annotation:

Drosophila_melanogaster.BDGP6.46.111.gtf.gz

## Installation Commands

### Java

```bash
sudo apt install openjdk-17-jdk

#FreeBayes
sudo apt-get install -y freebayes

#BWA
wget -O bwa.tar.bz2 https://sourceforge.net/projects/bio-bwa/files/latest/download

#PICARD
git clone https://github.com/broadinstitute/picard.git
cd picard
./gradlew shadowJar

#Reference Genome Download
wget https://ftp.ensembl.org/pub/release-111/fasta/drosophila_melanogaster/dna/Drosophila_melanogaster.BDGP6.46.dna.toplevel.fa.gz

#Genome Annotation Download
wget https://ftp.ensembl.org/pub/release-111/gtf/drosophila_melanogaster/Drosophila_melanogaster.BDGP6.46.111.gtf.gz



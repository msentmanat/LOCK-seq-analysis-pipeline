# LOCK-seq-analysis-pipeline
 A comprehensive pipeline for analyzing LOng-read sequencing of Captured Kilo-base targets 

Lock-seq Analysis Pipeline

This repository contains a Bash script for analyzing Lock-seq data. The script automates the essential steps required for processing FASTQ files and aligning them against a specified reference genome.

    Bash: Standard Unix shell (included in most Unix-based systems).

    Minimap2: For alignment of the FASTQ files against the reference.

    Samtools: For manipulating and analyzing alignment files.

If you don't have these installed, you can typically install them via a package manager such as apt, brew, or conda.
Setup

    Clone the repository to your local machine or server:

git clone https://github.com/your-username/lock-seq-analysis-pipeline.git
cd lock-seq-analysis-pipeline

Make the script executable:

    chmod +x lock-seq-analysis.sh

Input Files

To run the pipeline, you need to provide the following inputs:

    FASTQ Files: The raw sequence files from your Lock-seq experiment.

    Reference Genome: The reference genome you wish to align against. We recommend using the donor sequence, including homology arms. Optionally, you can include the vector backbone or ITRs if they are relevant to your analysis.

Example Folder Structure:

/project_dir/
  ├── fastq_files/
  │     ├── sample1_R1.fastq
  │     ├── sample1_R2.fastq
  ├── reference/
  │     ├── donor_reference.fasta
  ├── output/

Running the Pipeline

To run the script, use the following command:

./lock-seq-analysis.sh --fastq_dir /path/to/fastq_files --reference /path/to/reference.donor.fasta --output_dir /path/to/output

Arguments:

    --fastq_dir: Directory containing the FASTQ files.

    --reference: Path to the reference genome file (FASTA format). This should be the donor sequence, and you may optionally include vector backbone or ITRs.

    --output_dir: Directory where output files will be saved (alignment files, logs, etc.).

Example:

./lock-seq-analysis.sh --fastq_dir /home/user/lockseq/fastq_files --reference /home/user/lockseq/reference/donor_reference.fasta --output_dir /home/user/lockseq/output

Output:

The script will generate the following files in the specified output directory:

    Aligned BAM files

    Log files containing run details

    Optional files based on further analysis steps (e.g., QC reports)

Notes:

    FASTQ Files: Ensure that fastq are provided in the --fastq_dir. 

    Reference Genome: The reference should be a complete donor sequence, including homology arms, and optionally vector backbone or ITRs, as needed for your analysis.


Contact

For questions or feedback, please contact mfsentma@wustl.edu.

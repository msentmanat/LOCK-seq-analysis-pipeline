#!/bin/bash

# Define the reference FASTA file
reference=".fa"

# Specify the directory where your FASTQ files are located
fastq_dir="./fastq"

# Specify the output directory where you want to store the BAM and FASTQ files
output_dir="./lock_seq_output"

# Check if the output directory exists, if not, create it
if [ ! -d "$output_dir" ]; then
    mkdir -p "$output_dir"
fi

# Loop over each FASTQ file in the directory
for fastq_file in "$fastq_dir"/*.fastq; do
    # Check if the FASTQ file exists
    if [[ -f "$fastq_file" ]]; then
        # Extract the prefix (e.g., C11 from C11.fastq)
        fastq_prefix="${fastq_file%.fastq}"
        fastq_prefix="${fastq_prefix##*/}" # Removes the path, leaving only the file name

        # Extract the prefix of the reference file
        ref_prefix="${reference%.fa}"

        # Combine reference and fastq prefixes
        combined_prefix="${ref_prefix}_${fastq_prefix}"

        # Align long-read sequencing data to the reference using minimap2
        minimap2 -ax map-ont "$reference" "$fastq_file" > "${output_dir}/${combined_prefix}_alignment.sam"

        # Sort and index the resulting SAM file using samtools
        samtools view -S -b "${output_dir}/${combined_prefix}_alignment.sam" > "${output_dir}/${combined_prefix}_alignment.bam"
        samtools sort "${output_dir}/${combined_prefix}_alignment.bam" -o "${output_dir}/${combined_prefix}_alignment_sorted.bam"
        samtools index "${output_dir}/${combined_prefix}_alignment_sorted.bam"

        # Coverage information for every position in the reference, including those with no mapped reads.
        samtools depth -a -d 0 -g SECONDARY,QCFAIL,DUP "${output_dir}/${combined_prefix}_alignment_sorted.bam" > "${output_dir}/${combined_prefix}_full_coverage.txt"

        # Generate flagstat and save to a text file
        samtools flagstat "${output_dir}/${combined_prefix}_alignment_sorted.bam" > "${output_dir}/${combined_prefix}_flagstat.txt"
        samtools depth "${output_dir}/${combined_prefix}_alignment_sorted.bam" > "${output_dir}/${combined_prefix}_depth.txt"

        # Convert the mapped BAM file to FASTQ using samtools
        samtools fastq -@ 4 -n -F 4 "${output_dir}/${combined_prefix}_alignment_sorted.bam" > "${output_dir}/${combined_prefix}_mapped.fastq"

        echo "Alignment, post-processing, and mapped BAM conversion for $fastq_file with reference $reference completed!"
    else
        echo "FASTQ file $fastq_file does not exist."
    fi
done

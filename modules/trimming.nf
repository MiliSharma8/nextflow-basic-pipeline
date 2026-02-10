process TRIMMING {

    input:
    path r1
    path r2

    output:
    path "trimmed_R1.fastq.gz"
    path "trimmed_R2.fastq.gz"

    script:
    """
    ${params.cutadapt} \
      -q 20,20 \
      -m 50 \
      -o trimmed_R1.fastq.gz \
      -p trimmed_R2.fastq.gz \
      ${r1} ${r2}
    """
}

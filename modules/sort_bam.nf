process SORT_BAM {

    input:
    path bam

    output:
    path "aligned.sorted.bam"

    script:
    """
    ${params.samtools} sort ${bam} -o aligned.sorted.bam
    """
}

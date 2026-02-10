process VARIANT_CALLING {

    input:
    path bam
    path ref

    output:
    path "variants.vcf"

    script:
    """
    ${params.bcftools} mpileup -f ${ref} ${bam} | \
    ${params.bcftools} call -mv -Ov -o variants.vcf
    """
}

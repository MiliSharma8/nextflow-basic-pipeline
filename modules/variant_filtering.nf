process VARIANT_FILTERING {

    input:
    path vcf

    output:
    path "filtered_variants.vcf"

    script:
    """
    ${params.bcftools} filter -i 'QUAL>30' ${vcf} -Ov -o filtered_variants.vcf
    """
}

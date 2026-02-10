process ALIGNMENT {

    input:
    path r1
    path r2
    path ref

    output:
    path "aligned.sam"

    script:
    """
    ${params.bwa} mem ${ref} ${r1} ${r2} > aligned.sam
    """
}

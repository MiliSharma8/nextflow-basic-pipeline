process FASTQC {

    input:
    path reads

    output:
    path "*.html"
    path "*.zip"

    script:
    """
    ${params.fastqc} ${reads}
    """
}

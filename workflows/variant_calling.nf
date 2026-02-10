include { FASTQC as FASTQC_RAW } from '../modules/fastqc.nf'
include { FASTQC as FASTQC_TRIM } from '../modules/fastqc.nf'
include { TRIMMING } from '../modules/trimming.nf'
include { ALIGNMENT } from '../modules/alignment.nf'
include { SAM_TO_BAM } from '../modules/sam_to_bam.nf'
include { SORT_BAM } from '../modules/sort_bam.nf'
include { VARIANT_CALLING } from '../modules/variant_calling.nf'
include { VARIANT_FILTERING } from '../modules/variant_filtering.nf'

workflow VARIANT_CALLING_WORKFLOW {

    reads_ch = Channel.fromFilePairs('data/reads/*_{R1,R2}.fastq.gz')
    ref_ch   = Channel.fromPath('data/reference/*.fa')

    // FastQC on raw reads
    FASTQC_RAW(reads_ch.flatMap { it })

    // Trimming
    trimmed = TRIMMING(
        reads_ch.map { it[0] },
        reads_ch.map { it[1] }
    )

    // FastQC on trimmed reads
    FASTQC_TRIM(trimmed)

    // Alignment
    aligned = ALIGNMENT(
        trimmed[0],
        trimmed[1],
        ref_ch
    )

    // BAM processing
    bam    = SAM_TO_BAM(aligned)
    sorted = SORT_BAM(bam)

    // Variant calling + filtering
    vcf = VARIANT_CALLING(sorted, ref_ch)
    VARIANT_FILTERING(vcf)
}

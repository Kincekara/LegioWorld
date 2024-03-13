version 1.0

task coverage {
  input {
  String taxon
  String total_bases
  String docker = "kincekara/ncbi_datasets:v14.27.0"
  }

  command <<<
  datasets summary genome taxon "~{taxon}" --reference > ref.json
  gs=$(jq -r '.reports[0].assembly_stats.total_sequence_length' ref.json)
  echo "scale=2; ~{total_bases}/$gs" | bc > COVERAGE
  >>>

  output {
    Float coverage = read_float("COVERAGE")    
  }

  runtime {
      docker: "~{docker}"
      memory: "4 GB"
      cpu: 1
      disks: "local-disk 100 SSD"
      preemptible:  0
  }

}
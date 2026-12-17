config: "config/scRNA_pipeline.yaml"

rule all:
    input:
        expand(config["output_directory"] + "{sample}",sample=config["samples"])


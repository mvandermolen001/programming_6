rule cellbender:
    input:
        config["input_directory"] +"{sample}_raw_feature.hd5"
    output:
        config["output_directory"] + "{sample}_filtered_features.hd5"
    logs:
        "../../logs/cellbender/cellbender.log"
    conda:
        "../envs/cellbender.yaml"
    shell:
        """
        cellbender remove-background --input {input} --output {output}
        """
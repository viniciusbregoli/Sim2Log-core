# Sim2Log thesis

[Read the 79-page PDF](tcc.pdf) · [Run the simulator](../README.md#run-it) · [Browse the original TCC revision](https://github.com/viniciusbregoli/TCC/tree/14746f5db1ca969056b261cf72abe2f85d11d69f)

*Desenvolvimento de gerador de modelos de simulação para tomada de decisão no curto prazo usando process mining*

Vinícius Leobet Bregoli, Computer Engineering, PUCPR, Curitiba, 2025. Advised by Prof. Dr. Edson Emílio Scalabrin.

The thesis asks how a manager could test a change to a process without first building a simulation by hand. The case study uses surgical scheduling records. The public example in the [app screenshots](../README.md#screenshots) uses a small sample event log instead.

![The Streamlit interface calls the pipeline, which coordinates five services over shared data models](figuras/arquitetura_camadas.png)

## From the paper to the implementation

| Thesis | Code |
| --- | --- |
| [Methodology](cap_metodologia.tex) | [Log analysis](../log_analyzer.py), [discovery](../process_mining.py) and [simulation](../simulation.py) |
| [Implementation](cap_desenvolvimento.tex) | [Streamlit app](../app/app.py), [pipeline](../pipeline.py) and [models](../models.py) |
| [Evaluation and conclusions](cap_conclusao.tex) | [Validation](../validation.py) and [ORE indicators](../ore_indicators.py) |

## Build a local copy

Use a TeX distribution with pdfLaTeX, BibTeX, abnTeX2, Brazilian Portuguese language support and the packages listed in [tcc.tex](tcc.tex). From the repository root, run the build script.

```sh
./thesis/compile.sh
```

The script reads [referencias.bib](referencias.bib) and the figures in this directory. It writes a fresh copy to `thesis/build/tcc.pdf`, leaving the published [tcc.pdf](tcc.pdf) untouched.

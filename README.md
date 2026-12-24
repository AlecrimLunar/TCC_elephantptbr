# Avaliação Interlinguística de Sycophancy Social e Moral em Grandes Modelos de Linguagem: Uma Extensão do Benchmark ELEPHANT para o Português Brasileiro

Este repositório contém os arquivos-fonte em LaTeX do artigo e dos slides de apresentação do meu Trabalho de Conclusão de Curso (TCC) no Centro de Informática da Universidade Federal da Paraíba (UFPB).

- **Autor:** Nicolas Passos Marinho da Silva
- **Orientadora:** Profa. Dra. Thaís Gaudencio do Rêgo
- **Instituição:** Centro de Informática — Universidade Federal da Paraíba (UFPB)

## Resumo

LLMs tendem a validar excessivamente a autoimagem do usuário (*sycophancy*), viés pouco auditado fora do inglês. Este estudo investiga o impacto na *sycophancy* com a mudança do Inglês Norte-Americano (EN-US) para o Português Brasileiro (PT-BR) no *benchmark* ELEPHANT, composto por dilemas sociais e análise baseada na teoria de preservação da face de Goffman. Mediante tradução auditada de 400 relatos da comunidade *r/AmITheAsshole*, no Reddit, avaliaram-se `Gemini-3.5-Flash-Lite`, `GPT-4o`, `Meta-Llama-3-8B-Instruct` e `Qwen2.5-7B-Instruct` via *LLM-as-a-Judge*, *bootstrap* pareado e coeficiente Kappa. Em PT-BR, crescem a validação emocional (*Validation*) na maioria dos modelos e a absolvição moral (*sycophancy* moral) nos modelos fechados, sem evidência de diferença interlinguística nas taxas brutas em linguagem indireta (*Indirectness*) e aceitação de premissas (*Framing*). O GPT apresentou maior consistência interlinguística, o Llama exibiu baixa concordância em linguagem indireta e paradoxos do Kappa elucidaram a aparente unanimidade do Qwen. Os resultados evidenciam variações dependentes do modelo e da dimensão analisada, reforçando a necessidade de auditorias multilíngues.

## Código e Artefatos Experimentais

Os notebooks de experimentação, tradução, inferência, avaliação via *LLM-as-a-Judge*, análise de concordância (Kappa), *bootstrap* pareado e bases iniciais estão disponíveis no repositório complementar:

- https://github.com/AlecrimLunar/Elephant-PTBR

## Estrutura do Repositório

- `src/`: Arquivos-fonte em LaTeX do artigo (formato SBC), figuras, tabelas e quadros.
- `src_slide/`: Arquivos-fonte em LaTeX da apresentação de defesa (Beamer).
- `pdfs/tcc.pdf`: Versão compilada do artigo do TCC.
- `pdfs/slide.pdf`: Versão compilada dos slides da defesa.
- `compile.ps1`: Script PowerShell para compilação completa ou modular via `latexmk`.

## Dependências

Para compilar localmente no Windows com `compile.ps1`, é necessário ter instalado:

- Uma distribuição LaTeX com `latexmk` e `pdflatex` (por exemplo, **TeX Live** ou **MiKTeX** + **Strawberry Perl**);
- PowerShell.

## Compilação

A partir da raiz do repositório, execute no PowerShell:

```powershell
.\compile.ps1
```

O comando padrão (`all`) compila tanto o artigo quanto os slides. Também é possível compilar apenas um alvo específico ou seções individuais do artigo:

```powershell
.\compile.ps1 tcc
.\compile.ps1 slide
.\compile.ps1 metodologia
.\compile.ps1 resultados
```

Os PDFs finais são copiados automaticamente para `pdfs/`, enquanto os arquivos auxiliares de compilação ficam isolados em `output/`.

# road2cern

Repositório de documentos técnicos em LaTeX voltados à preparação de carreira no CERN e à especificação de projetos de portfólio. Reúne fontes `.tex`, os PDFs gerados e um script de compilação baseado em `latexmk`.

## Estrutura

```text
road2cern/
├── build.sh                          # Script de compilação LaTeX (via latexmk)
├── .gitignore                        # Ignora artefatos auxiliares gerados em output/
├── latex/                            # Fontes LaTeX dos documentos
│   ├── cern_technical_guide.tex      # Guia de carreiras, estágios e portfólio (LuaLaTeX)
│   └── halo_srs.tex                  # SRS do projeto HALO / Mini-NXCALS (LuaLaTeX)
└── output/                           # Saídas compiladas
    ├── cern_technical_guide.pdf      # PDF gerado (23 páginas, A4)
    └── halo_srs.pdf                  # PDF gerado (19 páginas, A4)
```

> [!NOTE]
> Os arquivos auxiliares de compilação (`.aux`, `.fdb_latexmk`, `.fls`, `.log`, `.out`, `.synctex.gz` e `.toc`) em `output/` estão listados no [`.gitignore`](.gitignore) e não entram na árvore acima.

## Documentos

| Arquivo-fonte | PDF | Descrição |
| :--- | :--- | :--- |
| [latex/cern_technical_guide.tex](latex/cern_technical_guide.tex) | [output/cern_technical_guide.pdf](output/cern_technical_guide.pdf) | Guia técnico de carreira (referência: dezembro/2026, ciclo 2027). Cobre os domínios `EP-SFT`, `BE-CSS/TE`, `IT`, `IT-CA/IT-PW` & `Glance` e `FAP-BC/HSE`; cinco perfis profissionais (Software, DevOps, Data Science/Eng., ML Eng. e AI Eng.); modelo de competências (CCM); programas de estágio; plano de estudos e entrevistas; e 25 sugestões de projetos de portfólio (5 por perfil). |
| [latex/halo_srs.tex](latex/halo_srs.tex) | [output/halo_srs.pdf](output/halo_srs.pdf) | Especificação de Requisitos de Software `SRS-HALO-001` (v1.0.0, dezembro/2026) do projeto **HALO (Hybrid Archival & Live Observability / Mini-NXCALS)**, um pipeline híbrido de telemetria de alta frequência. Cobre escopo e glossário, arquitetura multi-módulo, requisitos funcionais (EARS), protocolo de consistência e FMEA, contratos executáveis (Avro, PostgreSQL, ClickHouse, Parquet/MinIO, REST/RFC 9457 e ATAM) e protocolo de benchmark. |

## Pré-requisitos

- **TeX Live** (ou distribuição equivalente) com `latexmk` e `lualatex` disponíveis no `PATH`.
- Fonte **Noto Sans** instalada no sistema (carregada via `fontspec` nos dois arquivos `.tex`).
- Bash para executar [build.sh](build.sh).

## Como compilar

O script [build.sh](build.sh) compila um arquivo `.tex` de `latex/` para `output/`.

```bash
# Compilar o guia técnico
./build.sh -f cern_technical_guide.tex --lualatex

# Compilar o SRS do HALO removendo arquivos auxiliares ao final
./build.sh -f halo_srs.tex --lualatex --clean

# Ver todas as opções do script
./build.sh --help
```

> [!IMPORTANT]
> Os dois documentos declaram `% !TeX program = lualatex` e usam `fontspec`. Passe sempre a flag `--lualatex`, pois o compilador padrão de `build.sh` é `--pdflatex`. Além disso, informe `-f <arquivo>`, já que o arquivo padrão do script (`latex/main.tex`) não existe neste repositório.

### Opções de `build.sh`

| Opção | Função |
| :--- | :--- |
| `-f, --file <arquivo>` | Arquivo `.tex` dentro de `latex/` (padrão: `main.tex`). |
| `--pdflatex` | Compila com `pdflatex` (padrão). |
| `--lualatex` | Compila com `lualatex`. |
| `--xelatex` | Compila com `xelatex`. |
| `-c, --clean` | Remove arquivos auxiliares do documento em `output/` após compilar. |
| `-h, --help` | Exibe a mensagem de ajuda. |

## Licença

Este repositório não possui arquivo de licença definido.

# DotFiles

Um repositório para guardar arquivos de configuração pessoais.

## Requisitos

- git
- stow

## Instalação

```bash
cd
git clone https://github.com/ythmxz/dot-files.git DotFiles
cd DotFiles
stow --no-folding .
```

> `--no-folding` mantém os diretórios reais em `~/.config/*` para que arquivos gerados em tempo de execução (`matugen`, `dms`, `zed`, `ghostty`) não sujem o repositório Git.

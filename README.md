# OSINT-bLACKBIRD
A minimal workspace that includes the Blackbird OSINT tool (by p1ngul1n0).

Quick start:

```bash
cd /workspaces/OSINT-bLACKBIRD
./run.sh --username johndoe
```

Notes:
- The helper `run.sh` will clone the original Blackbird repo into `blackbird/` (if missing), create a virtualenv, install dependencies and run the script.
- The first run will download the WhatsMyName lists automatically. If you use `--no-update`, make sure the `data/wmn-data.json` file exists.
- To see available options: `./run.sh --help` (or `python blackbird.py --help` inside `blackbird/`).

Contributing and Pull Requests
--------------------------------

Se você quiser contribuir com o projeto, siga os passos abaixo:

1. Crie uma branch com um nome descritivo:

```bash
git checkout -b feature/minha-feature
```

2. Faça mudanças locais e commite com mensagem clara:

```bash
git add .
git commit -m "feat: adiciona script de exemplo para X"
```

3. Envie para o Github e abra um Pull Request (PR):

```bash
git push --set-upstream origin feature/minha-feature
# Abra o PR no GitHub (recomendado: use a interface do GitHub)
```

4. No PR, explique o que foi alterado, como testar e adicione um checklist. Há um template de PR que guiará você.

5. Após revisão e aprovação, dê merge (squash/merge) para `main`.

Boas práticas para PRs:
- Use nomes de branch descritivos (`feature/`, `fix/`, `chore/`).
- Faça commits pequenos e com mensagens claras.
- Adicione teste ou documentação para mudanças significativas.
- Teste localmente antes de abrir PR.

CI (GitHub Actions)
--------------------

Este repositório inclui um workflow de CI que roda em pushes e PRs. Ele:
- Faz checkout do código
- Usa Python 3.12
- Instala dependências (em `blackbird/requirements.txt`)
- Roda um teste básico (imprime `--help`) e um lint leve

Se o CI falhar, corrija os problemas localmente e atualize a branch; o CI será reexecutado.

Se quiser, eu posso:
- Atualizar o README com exemplos visuais passo-a-passo
- Adicionar GitHub Actions adicionais (tests, security scans)
- Criar um arquivo CONTRIBUTING.md com regras de contribuição


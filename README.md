# customIssabel5
Basic customization of Issabel interface and installation of "Issabel Panel".

# Script de Personalização para Issabel 5 (Rocky Linux 8)

## Descrição do Projeto

O script Bash (`personaliza_issabel.sh`) foi criado para automatizar a personalização de uma instalação do Issabel 5 (que tem como base o Rocky Linux 8). Ele realiza as seguintes tarefas:

- **Cópia de Template:** Copia o tema padrão do Issabel (`tenant`) para um novo diretório (`temaMEUTEMA`), servindo como base para as modificações.
- **Título da Interface:** Permite ao usuário definir um novo título para a interface de administração do Issabel.
- **Personalização do Menu:** Insere o nome da unidade ou campus (fornecido pelo usuário) no menu principal do Issabel.
- **Personalização da Página de Login:** Adiciona o logo desejado e o nome da unidade à página de login.
- **Cores:** Altera as cores padrão do tema para um novo esquema de cores.
- **Instalação de Painel de Controle:** Oferece a opção de baixar e instalar um painel de controle personalizado do GitHub, integrando-o ao menu do Issabel e configurando as permissões.

## Avisos de Segurança Importantes

**ATENÇÃO:** Este script modifica arquivos sensíveis do sistema e, por isso, **deve ser executado como o usuário `root`** (ou com `sudo`). A execução com privilégios de superusuário pode causar danos ao sistema se o script for alterado ou se houver entradas maliciosas.

- **Auditoria de Código:** Recomenda-se fortemente que você **leia e audite o código do script** antes de executá-lo em um ambiente de produção.
- **Downloads Externos:** O script baixa um arquivo ZIP (`control_panel.zip`) de um repositório público no GitHub. Embora a fonte seja confiável, é uma boa prática de segurança verificar a integridade do arquivo antes de sua execução em um ambiente crítico.
- **Ambiente de Testes:** Para maior segurança, execute o script em um ambiente de teste antes de aplicá-lo em um servidor em produção.

## Pré-requisitos

Para que o script seja executado com sucesso, o sistema deve ter as seguintes ferramentas instaladas:

- `cp`
- `mkdir`
- `sed`
- `sqlite3`
- `curl`
- `unzip`
- `chown`
- `bash`

## Como Usar

1.  **Baixe o Script:**
    ``` personaliza_issabel.sh ```
2.  **Execute o Script:**
3.  **Siga as Instruções:** O script irá guiar você com perguntas simples sobre o título da interface e o nome da unidade.
4.  **Configuração Final:** Se você optar por instalar o painel de controle, o script fornecerá uma instrução final sobre como ativá-lo nas permissões de grupo do Issabel.

## Contribuição

Contribuições são bem-vindas! Se você encontrar bugs ou tiver sugestões de melhorias, sinta-se à vontade para abrir uma *issue* ou enviar um *pull request*.

## Licença

Este projeto está licenciado sob a licença MIT License. Consulte o arquivo `LICENSE` para mais detalhes.

---
**Disclaimer:** Este script é fornecido "como está" e o autor não se responsabiliza por quaisquer danos ou problemas causados por seu uso.


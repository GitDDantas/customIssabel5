#!/bin/bash

#=============================================================================
# SCRIPT DE PERSONALIZAÇÃO DO ISSABEL
# Autor: Daniel Dantas
# Data: 12/AGO/2025
# Versão: 2.1
#=============================================================================

#-----------------------------------------------------------------------------
# Configurações e Variáveis
#-----------------------------------------------------------------------------
set -e

THEMES_DIR="/var/www/html/themes"
HTML_DIR="/var/www/html"
THEME_ORIG="tenant"
THEME_CUSTOM="temaMEUTEMA"
ACL_DB="/var/www/db/acl.db"
MENU_DB="/var/www/db/menu.db"

#-----------------------------------------------------------------------------
# Funções
#-----------------------------------------------------------------------------
instalar_painel() {
    local PANEL_DIR="/var/www/html/modules/control_panel"

    echo "Instalando painel de controle em $PANEL_DIR..."
    if [[ ! -d "$PANEL_DIR" ]]; then
        mkdir -p "$PANEL_DIR"
    fi

    # Entra no diretório e verifica se a operação foi bem-sucedida
    if ! cd "$PANEL_DIR"; then
        echo "ERRO: Não foi possível entrar no diretório $PANEL_DIR. Abortando."
        exit 1
    fi

    echo "Baixando e extraindo o painel de controle..."
    curl -L https://github.com/ISSABELPBX/panel-issabel5/archive/refs/heads/main.zip --output control_panel.zip
    unzip control_panel.zip
    mv panel-issabel5-main/control_panel/* "$PANEL_DIR"/
    
    
    # Limpa arquivos temporários
    if [[ -d "panel-issabel5-main" ]]; then
        rm -rf panel-issabel5-main
    fi
    if [[ -f "control_panel.zip" ]]; then
        rm control_panel.zip
    fi
    
    chown -R asterisk:asterisk .

    echo "Registrando módulo no sistema (acl.db e menu.db)..."
    
    # Inserção no banco de permissões
    sqlite3 "$ACL_DB" "INSERT INTO acl_resource (name, description) VALUES ('control_panel', 'Issabel Panel');"

    # Inserção no banco do menu
    sqlite3 "$MENU_DB" "INSERT INTO menu(id, IdParent, Link, Name, Type, order_no) VALUES ('control_panel', 'pbxconfig','', 'Issabel Panel','module',8);"
    
    echo "Painel de controle instalado e registrado!"
    echo "Lembre-se de ir até: Sistema > Permissões de Grupo > Administrador > pbxconfig e ativar o módulo 'control_panel'."
}

#-----------------------------------------------------------------------------
# Início do Script Principal
#-----------------------------------------------------------------------------

echo "==== Personalização do Issabel ==="
echo

# Passo 0: Cópia do template.
if [[ ! -d "$THEMES_DIR" ]]; then
    echo "ERRO: O diretório de temas ($THEMES_DIR) não existe. Abortando."
    exit 1
fi

mkdir -p "$THEMES_DIR/$THEME_CUSTOM"
cp -Rv "$THEMES_DIR/$THEME_ORIG/." "$THEMES_DIR/$THEME_CUSTOM"
echo "Cópia de arquivos finalizada."

# Passo 1: Definir título da interface.
read -p "Novo título para a interface (ex.: NRO, AJU, REI...):" NEW_TITLE
echo "Aplicando novo título: <$NEW_TITLE>..."
find "$THEMES_DIR/$THEME_CUSTOM" -type f -exec sed -i "s/<title>Issabel/<title>$NEW_TITLE/g" {} +
echo "Título da interface atualizado com sucesso."

# Passo 2: Nome da unidade/campus
read -p "Nome da unidade (ex.: Campus Aracaju, Reitoria...): " UNIDADE
echo "Atualizando nome da unidade para \"$UNIDADE\"..."

sed -i "/<ul id=\"main-menu\" class=\"\">/a <div><h5 style=\"color: #fff; margin: 0 0 0 35px; font-size: 14px; font-weight:bold;\">$UNIDADE</h5></div>" "$THEMES_DIR/$THEME_CUSTOM/_common/_menu.tpl"

echo "Nome da unidade inserido com sucesso!"

# Passo 3: Adicionar logo e nome da unidade na página de login
echo "Adicionando logo e nome da unidade à página de login..."

sed -i "/<form method=\"post\">/i <div style=\"display: flex; align-items: center; margin-top: 5px; margin-bottom: 15px\"><img src=\"https://emoji.miraheze.org/w/img_auth.php/f/fb/Grinning-face-with-big-eyes_1f603.png" /><h3 style=\"font-size: 24px; color: #fff;\">$UNIDADE</h3></div>" "$THEMES_DIR/$THEME_CUSTOM/_common/login.tpl"

echo "Página de login personalizada com sucesso!"

# Passo 4: Personalização das cores
echo "Alterando cores principais..."
find "$THEMES_DIR/$THEME_CUSTOM" -type f -exec sed -i 's/#522b76/#2b7645/g; s/#4a276a/#276a4a/g; s/#42225e/#225e42/g; s/#562d7b/#2d7b56/g; s/#271537/#153727/g' {} +
echo "Temas '$THEME_CUSTOM' criado e personalizado."

# Passo 5: Instalação do painel de controle Issabel Panel.
read -p "Deseja instalar o painel de controle personalizado? [s/n] " RESP_PANEL
if [[ "$RESP_PANEL" =~ ^[Ss]$ ]]; then
    instalar_painel
fi

#-----------------------------------------------------------------------------
# FIM DO SCRIPT
#-----------------------------------------------------------------------------

# Mãozinhas - Aplicativo de Gamificação para Rotina Infantil

## 🎯 Visão Geral do Projeto

O **Mãozinhas** é um aplicativo Flutter de gamificação projetado para auxiliar crianças com ansiedade, TDAH, TEA e outras necessidades a desenvolverem rotina, autonomia e foco. O sistema se baseia na criação de tarefas pelos pais, que são recompensadas com pontos que a criança pode trocar por prêmios.

Este projeto é um Mínimo Produto Viável (MVP) que implementa todas as telas e funcionalidades solicitadas, utilizando persistência de dados local (Hive) para simular o backend.

## 🎨 Identidade Visual

O aplicativo segue uma identidade visual amigável para crianças, com formas arredondadas e cores vibrantes:

| Cor | Código Hex | Uso Principal |
| :--- | :--- | :--- |
| Azul | `#4BA3C7` | Primária (Botões, Navegação) |
| Verde | `#63D1B3` | Secundária (Sucesso, Recompensas) |
| Amarelo | `#F4C645` | Destaque (Pontos) |
| Off-white | `#FBF9F5` | Fundo |
| Cinza Escuro | `#3A4A57` | Texto |

**Fontes:**
*   **Títulos e Botões:** Nunito
*   **Textos:** Inter

## 🧱 Arquitetura e Tecnologias

*   **Framework:** Flutter 3+
*   **Navegação:** `go_router`
*   **Gerenciamento de Estado:** `provider`
*   **Persistência Local (MVP):** `hive` (simulando o backend)
*   **Estilo:** Componentes customizados, suporte a modo claro/escuro (implementação básica).

### Estrutura de Pastas

A arquitetura do projeto segue a organização solicitada:

```
lib/
  app_constants.dart
  app_router.dart
  main.dart
  controllers/
    app_controller.dart (Provider)
    mock_data.dart
  models/
    child.dart
    reward.dart
    task.dart
    *.g.dart (Arquivos gerados pelo Hive)
  services/
    local_data_service.dart (Hive implementation)
  ui/
    screens/ (Todas as 12 telas)
    widgets/ (Componentes reutilizáveis)
    theme/ (Cores e temas)
```

## 🔧 Funcionalidades do MVP

1.  **Perfis de Acesso:** Telas de Login/Cadastro (Mock) para Pais e redirecionamento para a tela da Criança.
2.  **Cadastro da Criança:** Nome, idade e escolha de avatar (mãozinha colorida).
3.  **Gestão de Tarefas (Pais):** Criar, listar, editar e excluir tarefas com pontos, categoria e recorrência (diária/semanal).
4.  **Sistema de Pontos (Criança):** Visualização da pontuação atual e marcação de tarefas como concluídas, com adição de pontos.
5.  **Gestão de Recompensas (Pais):** Criar recompensas com custo em pontos.
6.  **Resgate de Recompensas (Criança):** Troca de pontos por recompensas.
7.  **Dashboard de Progresso (Pais):** Visualização de gráficos simples (mockados) de pontos e tarefas.

## 🚀 Como Configurar e Rodar o Projeto

Para rodar o projeto, você precisará ter o Flutter SDK instalado em sua máquina.

### 1. Clonar o Repositório

```bash
# O código está na pasta maozinhas_app
# Você deve criar um projeto Flutter e substituir a pasta lib/ e pubspec.yaml
# Ou, se preferir, crie a estrutura de pastas e arquivos manualmente.
```

### 2. Instalar Dependências

Navegue até a pasta `maozinhas_app` e execute:

```bash
flutter pub get
```

### 3. Gerar Arquivos Hive

O projeto utiliza `hive` para persistência local, que requer a geração de arquivos `*.g.dart`. Execute o comando:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```
**Nota:** Os arquivos `child.g.dart`, `task.g.dart` e `reward.g.dart` já foram gerados manualmente e estão inclusos no código para facilitar. Caso haja erros de build, tente o comando acima.

### 4. Rodar o Aplicativo

```bash
flutter run
```

O aplicativo iniciará na `SplashScreen` e, como não há um backend real, ele carregará dados mockados (presentes em `lib/controllers/mock_data.dart`) e navegará para a tela da criança se um perfil for encontrado, ou para a tela de autenticação dos pais.

---
*Documentação gerada por **Manus AI***

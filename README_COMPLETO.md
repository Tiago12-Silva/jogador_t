# Team Manager - Sistema de Gerenciamento de Jogadores

## 📋 Descrição do Projeto

Sistema completo de gerenciamento de **Jogadores**, **Times** e **Clubes Anteriores** desenvolvido com Spring Boot, JPA/Hibernate, MySQL e Thymeleaf. O sistema implementa operações CRUD completas com relacionamentos entre entidades.

## 🎯 Funcionalidades Implementadas

### 1. Cadastro de Três Entidades (2,5 pontos)

#### **Entidade 1: Clube Anterior**
- Representa clubes onde jogadores atuaram anteriormente
- Campos: ID, Nome, País, Ano Início, Ano Fim, Conquistas
- Tela de cadastro: `/clube-anterior/cadastro`

#### **Entidade 2: Time**
- Representa times/clubes atuais
- Campos: ID, Nome, Cidade, Fundação, Estádio, Títulos
- Tela de cadastro: `/time/cadastro`

#### **Entidade 3: Jogador (com associação obrigatória)**
- Representa jogadores de futebol
- Campos: ID, Nome, Idade, Nacionalidade, Altura, Peso, Número da Camisa, Posição
- **Associações:**
  - `Time Atual` (opcional): relacionamento ManyToOne com Time
  - `Clube Anterior` (obrigatório): relacionamento ManyToOne com ClubeAnterior
- Tela de cadastro: `/jogador/cadastro`

### 2. Consulta com Filtros (2,5 pontos)

#### **Consulta de Clubes Anteriores**
- URL: `/clube-anterior/consulta`
- Filtros disponíveis:
  - Busca por Nome do Clube
  - Busca por País

#### **Consulta de Times**
- URL: `/time/consulta`
- Filtros disponíveis:
  - Busca por Nome do Time
  - Busca por Cidade

#### **Consulta de Jogadores**
- URL: `/jogador/consulta`
- Filtros disponíveis:
  - Busca por Nome do Jogador
  - Busca por Posição
  - Busca por Nacionalidade

### 3. Operações de Update e Delete (2,0 pontos)

Todas as três entidades possuem:
- **Edição (Update):** Botão de editar na tela de consulta
- **Exclusão (Delete):** Botão de deletar com confirmação na tela de consulta

## 🏗️ Arquitetura do Sistema

### Estrutura de Pacotes

```
futebol.br.maneger/
├── model/
│   ├── JogadorEntity.java
│   ├── TimeEntity.java
│   └── ClubeAnterior.java
├── repository/
│   ├── JogadorRepository.java
│   ├── TimeRepository.java
│   └── ClubeAnteriorRepository.java
├── controller/
│   ├── JogadorEntityController.java
│   ├── TimeEntityController.java
│   ├── ClubeAnteriorController.java
│   └── HomeController.java
└── TeamManegerApplication.java
```

### Tecnologias Utilizadas

- **Backend:** Spring Boot 3.4.2
- **ORM:** JPA/Hibernate
- **Banco de Dados:** MySQL 8.0
- **Template Engine:** Thymeleaf
- **Frontend:** Bootstrap 5.3.2, Bootstrap Icons
- **Build Tool:** Maven

## 🚀 Como Executar o Projeto

### Pré-requisitos

1. **Java 17** ou superior
2. **MySQL 8.0** ou superior
3. **Maven** (ou usar o Maven Wrapper incluído)

### Passo 1: Configurar o Banco de Dados

Execute o script SQL fornecido:

```bash
mysql -u root -p < database_schema.sql
```

Ou execute manualmente no MySQL:

```sql
CREATE DATABASE futeboldb;
USE futeboldb;
-- Execute o restante do script database_schema.sql
```

### Passo 2: Configurar Credenciais do Banco

Edite o arquivo `src/main/resources/application.properties`:

```properties
spring.datasource.url = jdbc:mysql://localhost:3306/futeboldb
spring.datasource.username = root
spring.datasource.password = SUA_SENHA_AQUI
```

### Passo 3: Compilar e Executar

```bash
cd maneger
./mvnw clean install
./mvnw spring-boot:run
```

Ou se tiver Maven instalado:

```bash
mvn clean install
mvn spring-boot:run
```

### Passo 4: Acessar o Sistema

Abra o navegador e acesse:

```
http://localhost:8080
```

## 📱 Navegação do Sistema

### Página Inicial
- **URL:** `http://localhost:8080/`
- Menu principal com acesso a todas as funcionalidades

### Módulo de Clubes Anteriores
- **Cadastro:** `/clube-anterior/cadastro`
- **Consulta:** `/clube-anterior/consulta`
- **Edição:** `/clube-anterior/editar/{id}`
- **Exclusão:** `/clube-anterior/deletar/{id}`

### Módulo de Times
- **Cadastro:** `/time/cadastro`
- **Consulta:** `/time/consulta`
- **Edição:** `/time/editar/{id}`
- **Exclusão:** `/time/deletar/{id}`

### Módulo de Jogadores
- **Cadastro:** `/jogador/cadastro`
- **Consulta:** `/jogador/consulta`
- **Edição:** `/jogador/editar/{id}`
- **Exclusão:** `/jogador/deletar/{id}`

## 🔗 Relacionamentos Entre Entidades

### Diagrama de Relacionamento

```
ClubeAnterior (1) ----< (N) Jogador (N) >---- (1) Time
     |                        |                    |
  id_clube              id_clube_anterior     id_time
                        id_time_atual
```

### Descrição dos Relacionamentos

1. **Jogador → Clube Anterior (ManyToOne - Obrigatório)**
   - Um jogador deve ter um clube anterior
   - Vários jogadores podem ter o mesmo clube anterior

2. **Jogador → Time Atual (ManyToOne - Opcional)**
   - Um jogador pode ter um time atual
   - Vários jogadores podem estar no mesmo time

## 📊 Estrutura do Banco de Dados

### Tabela: clube_anterior
| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_clube | INT (PK) | Identificador único |
| nome | VARCHAR(100) | Nome do clube |
| pais | VARCHAR(100) | País do clube |
| ano_inicio | VARCHAR(4) | Ano de início |
| ano_fim | VARCHAR(4) | Ano de término |
| conquistas | VARCHAR(200) | Conquistas do período |

### Tabela: time
| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_time | INT (PK) | Identificador único |
| nome | VARCHAR(100) | Nome do time |
| cidade | VARCHAR(100) | Cidade sede |
| fundacao | VARCHAR(50) | Ano de fundação |
| estadio | VARCHAR(100) | Nome do estádio |
| titulos | VARCHAR(500) | Títulos conquistados |

### Tabela: jogador
| Campo | Tipo | Descrição |
|-------|------|-----------|
| id_jogador | INT (PK) | Identificador único |
| nome | VARCHAR(100) | Nome completo |
| idade | INT | Idade do jogador |
| nacionalidade | VARCHAR(50) | Nacionalidade |
| altura | DOUBLE | Altura em metros |
| peso | DOUBLE | Peso em kg |
| num_camisa | INT | Número da camisa |
| posicao | VARCHAR(50) | Posição em campo |
| id_time_atual | INT (FK) | Referência ao time atual |
| id_clube_anterior | INT (FK) | Referência ao clube anterior |

## 🎨 Interface do Usuário

### Características Visuais

- **Design Responsivo:** Compatível com desktop, tablet e mobile
- **Gradientes Coloridos:** Cada módulo possui uma identidade visual única
  - Jogadores: Rosa/Vermelho
  - Times: Verde
  - Clubes Anteriores: Roxo/Azul
- **Ícones Bootstrap:** Interface intuitiva com ícones
- **Alertas Dinâmicos:** Feedback visual para operações

### Validações

- Campos obrigatórios marcados com asterisco (*)
- Validação no frontend e backend
- Mensagens de erro e sucesso claras
- Confirmação antes de deletar registros

## 📝 Exemplos de Uso

### Cadastrar um Jogador

1. Acesse a página inicial
2. Clique em "Cadastrar Jogador"
3. Preencha os dados pessoais
4. Selecione o Time Atual (opcional)
5. **Selecione o Clube Anterior (obrigatório)**
6. Clique em "Cadastrar"

### Consultar Jogadores por Posição

1. Acesse "Consultar Jogadores"
2. No filtro, selecione "Posição"
3. Digite "Atacante" no campo de valor
4. Clique em "Buscar"
5. Visualize os resultados filtrados

### Editar um Time

1. Acesse "Consultar Times"
2. Localize o time desejado
3. Clique no botão de editar (ícone de lápis)
4. Modifique os dados necessários
5. Clique em "Atualizar"

### Deletar um Clube Anterior

1. Acesse "Consultar Clubes"
2. Localize o clube desejado
3. Clique no botão de deletar (ícone de lixeira)
4. Confirme a exclusão
5. O registro será removido

## 🔧 Configurações Adicionais

### Alterar a Porta do Servidor

Edite `application.properties`:

```properties
server.port = 8081
```

### Habilitar Log SQL Detalhado

Já está habilitado por padrão:

```properties
spring.jpa.show-sql = true
spring.jpa.properties.hibernate.format_sql = true
```

### Modo de Criação de Tabelas

```properties
# update: Atualiza o schema sem perder dados
# create: Recria as tabelas a cada execução
# create-drop: Cria e deleta ao finalizar
spring.jpa.hibernate.ddl-auto = update
```

## 🐛 Solução de Problemas

### Erro de Conexão com MySQL

```
Verifique se o MySQL está rodando:
sudo systemctl status mysql

Teste a conexão:
mysql -u root -p
```

### Erro de Compilação Maven

```bash
# Limpar cache do Maven
./mvnw clean

# Reinstalar dependências
./mvnw clean install -U
```

### Porta 8080 já em uso

```bash
# Encontrar processo usando a porta
lsof -i :8080

# Matar o processo
kill -9 <PID>
```

## 📦 Estrutura de Arquivos Entregues

```
TeamManeger-main/
├── maneger/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/futebol/br/maneger/
│   │   │   │   ├── model/
│   │   │   │   ├── repository/
│   │   │   │   ├── controller/
│   │   │   │   └── TeamManegerApplication.java
│   │   │   └── resources/
│   │   │       ├── templates/
│   │   │       │   ├── index.html
│   │   │       │   ├── cadJogador.html
│   │   │       │   ├── cadTime.html
│   │   │       │   ├── cadClubeAnterior.html
│   │   │       │   ├── consultaJogador.html
│   │   │       │   ├── consultaTime.html
│   │   │       │   ├── consultaClubeAnterior.html
│   │   │       │   ├── editarJogador.html
│   │   │       │   ├── editarTime.html
│   │   │       │   └── editarClubeAnterior.html
│   │   │       └── application.properties
│   │   └── test/
│   └── pom.xml
├── database_schema.sql
└── README_COMPLETO.md
```

## ✅ Checklist de Requisitos Atendidos

- [x] **Cadastro de 3 entidades básicas (2,5 pontos)**
  - [x] Clube Anterior
  - [x] Time
  - [x] Jogador com associação obrigatória ao Clube Anterior

- [x] **Consulta com filtros (2,5 pontos)**
  - [x] Consulta de Clubes Anteriores (filtro por nome e país)
  - [x] Consulta de Times (filtro por nome e cidade)
  - [x] Consulta de Jogadores (filtro por nome, posição e nacionalidade)

- [x] **Operações de Update e Delete (2,0 pontos)**
  - [x] Update de Clube Anterior
  - [x] Delete de Clube Anterior
  - [x] Update de Time
  - [x] Delete de Time
  - [x] Update de Jogador
  - [x] Delete de Jogador

## 👨‍💻 Desenvolvimento

Sistema desenvolvido utilizando:
- Spring Boot 3.4.2
- JPA/Hibernate para persistência
- MySQL para banco de dados
- Thymeleaf para templates
- Bootstrap 5 para interface responsiva

## 📄 Licença

Projeto desenvolvido para fins acadêmicos.

---

**Team Manager System v2.0** | Desenvolvido com Spring Boot + JPA + Thymeleaf

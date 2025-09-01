# Projeto CafePontos

## Descrição
O CafePontos é um sistema de fidelidade para cafeterias, onde os clientes acumulam pontos a cada compra e podem resgatá-los por recompensas. O sistema permite o gerenciamento de clientes, atendentes, transações e recompensas.

## Estrutura do Projeto
```
CafePontos/
├── db/                           # Scripts de banco de dados
│   └── Schema CafePontos.sql     # Script de criação do banco de dados
├── src/                          # Código-fonte
│   └── main/
│       ├── java/                 # Código Java
│       │   ├── br/com/cafepontos/
│       │   │   ├── controller/   # Controladores (Servlets)
│       │   │   ├── dao/          # Objetos de Acesso a Dados
│       │   │   └── model/        # Modelos de dados
│       │   └── utils/            # Classes utilitárias
│       └── webapp/               # Arquivos da aplicação web
│           ├── META-INF/         # Metadados
│           ├── WEB-INF/          # Configurações da aplicação web
│           │   └── lib/          # Bibliotecas
│           └── pages/            # Páginas JSP adicionais
├── *.jsp                         # Páginas JSP principais
└── README.md                     # Este arquivo
```

## Tecnologias Utilizadas
- Java Servlets
- JSP (JavaServer Pages)
- MySQL
- JDBC
- HTML/CSS/JavaScript

## Requisitos
- JDK 11 ou superior
- Apache Tomcat 9 ou superior
- MySQL 8.0 ou superior

## Configuração do Banco de Dados
1. Crie um banco de dados MySQL chamado `cafepontos`
2. Execute o script SQL localizado em `db/Schema CafePontos.sql`
3. Configure as credenciais de acesso ao banco de dados no arquivo `src/main/java/utils/Conexao.java`

## Compilação e Implantação
1. Compile o projeto usando sua IDE preferida ou via linha de comando:
   ```
   javac -d build/classes -cp "WEB-INF/lib/*" src/main/java/**/*.java
   ```
2. Crie um arquivo WAR:
   ```
   jar -cvf CafePontos.war -C build/classes . -C src/main/webapp .
   ```
3. Implante o arquivo WAR no Tomcat:
   - Copie o arquivo `CafePontos.war` para o diretório `webapps` do Tomcat
   - Inicie o Tomcat se ainda não estiver em execução

## Acesso ao Sistema
- URL de acesso: `http://localhost:8080/CafePontos/`
- Página inicial: `index.jsp`
- Login de cliente: `login_cliente.jsp`
- Login de atendente: `login_atendente.jsp`

## Funcionalidades Principais
- Cadastro e login de clientes
- Cadastro e login de atendentes
- Registro de compras e acúmulo de pontos
- Gerenciamento de recompensas
- Resgate de recompensas pelos clientes
- Aprovação de resgates pelos atendentes
- Visualização de ranking de clientes
- Histórico de transações

## Contribuição
Para contribuir com o projeto:
1. Faça um fork do repositório
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Faça commit das suas alterações (`git commit -m 'Adiciona nova feature'`)
4. Faça push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## Licença
Este projeto está licenciado sob a licença MIT - veja o arquivo LICENSE para detalhes.


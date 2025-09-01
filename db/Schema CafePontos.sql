-- Banco de Dados: cafepontos
create database if not exists cafepontos;
use cafepontos;


-- Tabela: Cliente
create table Cliente(
	id_cl 				int auto_increment primary key,
	nome_cl 			varchar(100) not null,
	cpf_cl 				varchar(14) not null unique,
	email_cl 			varchar(100) not null unique,
	telefone_cl 		varchar(20),
	senha_cl 			varchar(255) not null,
	pontos_cl 			int default 0 not null,
	dataCadastro_cl 	datetime(0) default current_timestamp not null
);

-- Tabela: Atendente
create table Atendente(
	id_at 		int auto_increment primary key,
	nome_at 	varchar(100) not null,
	email_at 	varchar(100) not null unique,
	senha_at 	varchar(255) not null
);

-- Tabela: Transacao
create table Transacao(
	id_tr 				int auto_increment primary key,
	valorCompra_tr		decimal(10,2) not null,
	pontosGanhos_tr 	int not null,
	data_tr 			datetime(0) default current_timestamp not null,
    cliente_id 			int not null,
    atendente_id 		int not null,
    
	foreign key (cliente_Id) references Cliente(id_cl),
	foreign key (atendente_Id) references Atendente(id_at)
);

-- Tabela: Recompensa
CREATE TABLE Recompensa(
    id_rp          INT AUTO_INCREMENT PRIMARY KEY,
    nome_rp        VARCHAR(100) NOT NULL,
    descricao_rp   TEXT,
    pontos_rp      INT NOT NULL,
    invisivel_rp   BOOLEAN NOT NULL DEFAULT 0  -- soft-delete: 0=visível, 1=invisível
);


-- Tabela: resgate
create table Resgate(
	id_rg			int auto_increment primary key,
    aprovacao_rg	tinyint default 0 not null,
    data_rg			datetime(0) default current_timestamp not null,
    cliente_id 		int not null,
    recompensa_id 	int not null,
    
    foreign key	(cliente_Id) references Cliente(id_cl),
    foreign key	(recompensa_Id) references Recompensa(id_rp)
);
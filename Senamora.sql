create database if not exists Senamora;
use Senamora;

create table usuarios (
  id int auto_increment primary key,
  nome varchar(100) not null,
  email varchar(150) not null unique,
  senha varchar(255) not null,
  data_nascimento date not null,
  genero varchar(20) not null,
  cidade varchar(100) not null,
  estado char(2) not null,
  bio varchar(500),
  profissao varchar(100),
  foto varchar(255),
  status varchar(20) not null default 'ativo',
  criado_em datetime default current_timestamp
);

create table preferencias (
  id int auto_increment primary key,
  usuario_id int not null unique,
  genero_preferido varchar(20) default 'todos',
  idade_minima int default 18,
  idade_maxima int default 99,
  foreign key (usuario_id) references usuarios(id) on delete cascade
);

create table interesses (
  id int auto_increment primary key,
  nome varchar(50) not null unique
);

create table usuario_interesses (
  usuario_id int not null,
  interesse_id int not null,
  primary key (usuario_id, interesse_id),
  foreign key (usuario_id) references usuarios(id) on delete cascade,
  foreign key (interesse_id) references interesses(id) on delete cascade
);

create table curtidas (
  id int auto_increment primary key,
  usuario_id int not null,
  alvo_id int not null,
  acao varchar(10) not null,
  criado_em datetime default current_timestamp,
  unique (usuario_id, alvo_id),
  foreign key (usuario_id) references usuarios(id) on delete cascade,
  foreign key (alvo_id) references usuarios(id) on delete cascade
);

create table matches (
  id int auto_increment primary key,
  usuario1_id int not null,
  usuario2_id int not null,
  criado_em datetime default current_timestamp,
  unique (usuario1_id, usuario2_id),
  foreign key (usuario1_id) references usuarios(id) on delete cascade,
  foreign key (usuario2_id) references usuarios(id) on delete cascade
);

insert ignore into interesses (nome) values
('música'), ('filmes'), ('séries'), ('viagens'), ('culinária'),
('esportes'), ('academia'), ('leitura'), ('games'), ('tecnologia'),
('fotografia'), ('animais'), ('dança'), ('arte'), ('natureza'), ('lego'),
('cosplay'), ('karaoke'), ('poesia'), ('outros');  


select id, nome, email, genero, cidade, estado, status from usuarios;
select id, nome, email, senha from usuarios;

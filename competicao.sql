create table federacao(
    id serial primary key,
    nome varchar(64) not null,
    email varchar(100) not null unique,
    rua varchar(100) not null,
    numero integer not null,
    cidade varchar(100) not null,
    bairro varchar(100) not null,
    estado varchar(100) not null
);

create table competicao(
    id serial primary key,
    id_federacao integer not null,
    nome varchar(64) not null,
    data_competicao date not null,
    rua varchar(100) not null,
    numero integer not null,
    cidade varchar(100) not null,
    bairro varchar(100) not null,
    foreign key (id_federacao) references federacao(id)
);

create table academia(
    id serial primary key,
    id_federacao integer not null,
    nome varchar(64) not null,
    rua varchar(100) not null,
    numero integer not null,
    cidade varchar(100) not null,
    bairro varchar(100) not null,
    foreign key (id_federacao) references federacao(id)
);

create table tecnico(
    id serial primary key,
    nome varchar(64) not null,
    cpf varchar(11) not null unique,
    graduacao varchar(20) not null
);

create table arbitro(
    id serial primary key,
    nome varchar(64) not null,
    cpf varchar(11) not null unique
);

create table atleta(
    id serial primary key,
    nome varchar(64) not null,
    graduacao varchar(20) not null,
    peso float not null,
    id_competicao integer not null,
    id_arbitro integer not null,
    foreign key (id_competicao) references competicao(id),
    foreign key (id_arbitro) references arbitro(id)
);

create table luta(
    id serial primary key,
    id_arbitro integer not null,
    pontuacao integer not null,
    resultado varchar(100) not null,
    foreign key (id_arbitro) references arbitro(id)
);

create table competicao_arbitro(
    id_arbitro integer not null,
    id_competicao integer not null,
    foreign key (id_arbitro) references arbitro(id),
    foreign key (id_competicao) references competicao(id),
    primary key (id_arbitro, id_competicao)
);

create table atleta_luta(
    id_atleta integer not null,
    id_luta integer not null,
    colocacao integer not null,
    foreign key (id_atleta) references atleta(id),
    foreign key (id_luta) references luta(id),
    primary key (id_atleta, id_luta)
);

create table competicao_atleta(
    id_competicao integer not null,
    id_atleta integer not null,
    categoria varchar(100) not null,
    foreign key (id_competicao) references competicao(id),
    foreign key (id_atleta) references atleta(id),
    primary key (id_competicao, id_atleta)
);

insert into competicao_arbitro (id_arbitro, id_competicao) 
values (1, 1);
select * from competicao_arbitro;

alter table atleta_luta drop column colocacao;
alter table atleta_luta add column colocacao varchar (50);

insert into atleta_luta(id_atleta, id_luta, colocacao) 
values (1, 1, '1° Lugar');

select * from atleta_luta;

insert into competicao_atleta (id_competicao, id_atleta, categoria) 
values (1, 1, 'SUB 21- 54KG');

select * from competicao_atleta;


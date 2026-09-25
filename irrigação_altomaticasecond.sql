create database irrigador_automaticosecond;

use irrigador_automaticosecond;

create table plantas (
    id_planta int auto_increment primary key,
    nome varchar(100) not null,
    especie varchar(100),
    umidade_minima decimal(5,2) not null,
    umidade_maxima decimal(5,2) not null,
    localizacao varchar(100)
);

create table sensores (
    id_sensor int auto_increment primary key,
    nome varchar(100) not null,
    modelo varchar(100),
    id_planta int not null,
    foreign key (id_planta) references plantas(id_planta)
);

create table leituras_umidade (
    id_leitura int auto_increment primary key,
    id_sensor int not null,
    umidade decimal(5,2) not null,
    data_hora datetime default current_timestamp,
    foreign key (id_sensor) references sensores(id_sensor)
);

create table irrigacao (
    id_irrigacao int auto_increment primary key,
    id_planta int not null,
    data_hora datetime default current_timestamp,
    duracao_segundos int not null,
    quantidade_agua_ml int,
    status varchar(30),
    foreign key (id_planta) references plantas(id_planta)
);

insert into plantas
(nome, especie, umidade_minima, umidade_maxima, localizacao)
values
('manjericao', 'ocimum basilicum', 40.00, 70.00, 'vaso 1'),
('tomate', 'solanum lycopersicum', 45.00, 75.00, 'vaso 2'),
('alecrim', 'salvia rosmarinus', 25.00, 50.00, 'vaso 3'),
('hortela', 'mentha spicata', 50.00, 80.00, 'vaso 4'),
('cacto', 'cactaceae', 10.00, 30.00, 'vaso 5'),
('lavanda', 'lavandula angustifolia', 25.00, 45.00, 'vaso 6'),
('morango', 'fragaria x ananassa', 45.00, 75.00, 'vaso 7'),
('alface', 'lactuca sativa', 50.00, 80.00, 'vaso 8');

insert into sensores
(nome, modelo, id_planta)
values
('sensor 01', 'sensor de umidade', 1),
('sensor 02', 'sensor de umidade', 2),
('sensor 03', 'sensor de umidade', 3),
('sensor 04', 'sensor de umidade', 4),
('sensor 05', 'sensor de umidade', 5),
('sensor 06', 'sensor de umidade', 6),
('sensor 07', 'sensor de umidade', 7),
('sensor 08', 'sensor de umidade', 8);

insert into leituras_umidade
(id_sensor, umidade)
values
(1, 35.50),
(2, 42.00),
(3, 31.70),
(4, 45.20),
(5, 18.40),
(6, 38.50),
(7, 40.10),
(8, 55.30);

insert into irrigacao
(id_planta, duracao_segundos, quantidade_agua_ml, status)
values
(1, 30, 250, 'concluida'),
(2, 45, 400, 'concluida'),
(4, 35, 300, 'concluida'),
(7, 40, 350, 'concluida');

select
    p.nome as planta,
    s.nome as sensor,
    l.umidade,
    p.umidade_minima,
    case
        when l.umidade < p.umidade_minima then 'precisa irrigar'
        else 'umidade ok'
    end as situacao
from plantas p
inner join sensores s
    on p.id_planta = s.id_planta
inner join leituras_umidade l
    on s.id_sensor = l.id_sensor;
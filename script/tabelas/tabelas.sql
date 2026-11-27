    CREATE TABLE produtor_rural (
        id_produtor INT NOT NULL AUTO_INCREMENT,
        nome_comp VARCHAR(120) NOT NULL,
        cpf CHAR(11) NOT NULL,
        telefone VARCHAR(15) NOT NULL,
        CONSTRAINT pk_produtor_rural PRIMARY KEY (id_produtor),
        CONSTRAINT uq_produtor_cpf UNIQUE (cpf),
        CONSTRAINT ck_produtor_cpf CHECK (cpf REGEXP '^[0-9]{11}$')
    );

    CREATE TABLE propriedades_rurais (
        id_pro_rurais INT NOT NULL AUTO_INCREMENT,
        nome VARCHAR(100) NOT NULL,
        municipio VARCHAR(80) NOT NULL,
        estado CHAR(2) NOT NULL,
        area_total DECIMAL(12,2) NOT NULL,
        id_produtor INT NOT NULL,
        CONSTRAINT pk_propriedades_rurais PRIMARY KEY (id_pro_rurais),
        CONSTRAINT fk_propriedade_produtor
            FOREIGN KEY (id_produtor) REFERENCES produtor_rural (id_produtor)
            ON DELETE RESTRICT ON UPDATE CASCADE,
        CONSTRAINT ck_propriedade_area CHECK (area_total > 0)
    );

    CREATE TABLE cultura_agricola (
        id_cult INT NOT NULL AUTO_INCREMENT,
        nome VARCHAR(60) NOT NULL,
        descricao VARCHAR(255),
        temp_cult_dias INT NOT NULL,
        CONSTRAINT pk_cultura_agricola PRIMARY KEY (id_cult),
        CONSTRAINT uq_cultura_nome UNIQUE (nome),
        CONSTRAINT ck_cultura_dias CHECK (temp_cult_dias > 0)
    );

    CREATE TABLE safra (
        id_safra INT NOT NULL AUTO_INCREMENT,
        ano_ref INT NOT NULL,
        data_inicio DATE NOT NULL,
        data_fim DATE NOT NULL,
        id_pro_rurais INT NOT NULL,
        id_cult INT NOT NULL,
        CONSTRAINT pk_safra PRIMARY KEY (id_safra),
        CONSTRAINT fk_safra_propriedade
            FOREIGN KEY (id_pro_rurais) REFERENCES propriedades_rurais (id_pro_rurais)
            ON DELETE RESTRICT ON UPDATE CASCADE,
        CONSTRAINT fk_safra_cultura
            FOREIGN KEY (id_cult) REFERENCES cultura_agricola (id_cult)
            ON DELETE RESTRICT ON UPDATE CASCADE,
        CONSTRAINT ck_safra_datas CHECK (data_fim >= data_inicio),
        CONSTRAINT ck_safra_ano CHECK (ano_ref BETWEEN 1900 AND 2100)
    );

    CREATE TABLE producao (
        id_producao INT NOT NULL AUTO_INCREMENT,
        area_cultivada_ha DECIMAL(12,2) NOT NULL,
        quantidade_produzida_t DECIMAL(12,2) NOT NULL,
        data_colheita DATE NULL,
        id_safra INT NOT NULL,
        CONSTRAINT pk_producao PRIMARY KEY (id_producao),
        CONSTRAINT uq_producao_safra UNIQUE (id_safra),
        CONSTRAINT fk_producao_safra
            FOREIGN KEY (id_safra) REFERENCES safra (id_safra)
            ON DELETE CASCADE ON UPDATE CASCADE,
        CONSTRAINT ck_producao_area CHECK (area_cultivada_ha > 0),
        CONSTRAINT ck_producao_qtd  CHECK (quantidade_produzida_t >= 0)
    );

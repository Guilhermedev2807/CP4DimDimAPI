-- ======================================================
-- 1. APAGAR TABELAS (DROP) - Útil para resetar o banco
-- ======================================================
DROP TABLE TB_PC_HISTORICO_VACINA CASCADE CONSTRAINTS;
DROP TABLE T_PC_PET CASCADE CONSTRAINTS;
DROP TABLE T_PC_TUTOR CASCADE CONSTRAINTS;
DROP TABLE T_PC_VACINA CASCADE CONSTRAINTS;
DROP TABLE TB_PC_LOG_ERRO CASCADE CONSTRAINTS;

-- ======================================================
-- 2. CRIAÇÃO DAS TABELAS
-- ======================================================

-- Tabela de Tutores (Donos)
CREATE TABLE T_PC_TUTOR (
    id_tutor    NUMBER(10) NOT NULL,
    nm_tutor    VARCHAR2(100) NOT NULL,
    nr_cpf      VARCHAR2(11) NOT NULL,
    ds_email    VARCHAR2(100),
    dt_cadastro DATE NOT NULL,
    CONSTRAINT pk_pc_tutor PRIMARY KEY (id_tutor),
    CONSTRAINT uk_pc_tutor_cpf UNIQUE (nr_cpf)
);

-- Tabela de Pets
CREATE TABLE T_PC_PET (
    id_pet        NUMBER(10) NOT NULL,
    id_tutor      NUMBER(10) NOT NULL,
    nm_pet        VARCHAR2(50) NOT NULL,
    ds_especie    VARCHAR2(30) NOT NULL,
    ds_raca       VARCHAR2(50),
    dt_nascimento DATE NOT NULL,
    CONSTRAINT pk_pc_pet PRIMARY KEY (id_pet),
    CONSTRAINT fk_pc_pet_tutor FOREIGN KEY (id_tutor) 
        REFERENCES T_PC_TUTOR (id_tutor)
);

-- Tabela de Vacinas (Catálogo)
CREATE TABLE T_PC_VACINA (
    id_vacina     NUMBER(10) NOT NULL,
    nm_vacina     VARCHAR2(50) NOT NULL,
    ds_fabricante VARCHAR2(50),
    CONSTRAINT pk_pc_vacina PRIMARY KEY (id_vacina)
);

-- Tabela de Histórico de Vacinação (Junção Pet x Vacina)
CREATE TABLE TB_PC_HISTORICO_VACINA (
    id_historico    NUMBER(10) NOT NULL,
    id_pet          NUMBER(10) NOT NULL,
    id_vacina       NUMBER(10) NOT NULL,
    dt_aplicacao    DATE NOT NULL,
    dt_proxima_dose DATE,
    CONSTRAINT pk_pc_historico PRIMARY KEY (id_historico),
    CONSTRAINT fk_pc_hist_pet FOREIGN KEY (id_pet) 
        REFERENCES T_PC_PET (id_pet),
    CONSTRAINT fk_pc_hist_vacina FOREIGN KEY (id_vacina) 
        REFERENCES T_PC_VACINA (id_vacina)
);

-- Tabela de Log de Erros (Exigência Técnica)
CREATE TABLE TB_PC_LOG_ERRO (
    id_log       NUMBER(10) NOT NULL,
    nm_procedure VARCHAR2(100) NOT NULL,
    nm_usuario   VARCHAR2(100) NOT NULL,
    dt_erro      DATE NOT NULL,
    cd_erro      NUMBER(10) NOT NULL,
    msg_erro     VARCHAR2(4000) NOT NULL,
    CONSTRAINT pk_pc_log_erro PRIMARY KEY (id_log)
);

-- ======================================================
-- 3. CRIAÇÃO DE SEQUENCES (Para IDs automáticos)
-- ======================================================
CREATE SEQUENCE SQ_PC_TUTOR START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SQ_PC_PET START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SQ_PC_VACINA START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SQ_PC_HISTORICO START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SQ_PC_LOG START WITH 1 INCREMENT BY 1;
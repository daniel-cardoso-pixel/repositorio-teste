-- Banco da Clinica Medica
-- Rode este arquivo inteiro em um banco NOVO. Se voce ja criou o banco com a
-- versao antiga, use o arquivo migracao.sql em vez deste.
CREATE DATABASE IF NOT EXISTS clinica CHARACTER SET utf8mb4;
USE clinica;

CREATE TABLE funcionarios (
  Codigo_Funcionario INT AUTO_INCREMENT PRIMARY KEY,
  Nome_Completo VARCHAR(50) NOT NULL,
  Numero_RG VARCHAR(12),
  Orgao_Emissor VARCHAR(6),
  Numero_CPF VARCHAR(14) UNIQUE,
  Endereco VARCHAR(50),
  Numero VARCHAR(10),
  Complemento VARCHAR(30),
  Bairro VARCHAR(40),
  Cidade VARCHAR(40),
  Estado VARCHAR(2),
  Telefone VARCHAR(20),
  Celular VARCHAR(20),
  Numero_CTPS VARCHAR(20),
  Numero_PIS VARCHAR(20),
  Data_Nascimento DATE
);

-- Senha_Acesso guarda o hash SHA-256 (64 caracteres), nunca a senha pura.
-- Permissoes: 'S' = permitido, 'N' = negado.
CREATE TABLE usuarios (
  Registro_Usuario INT AUTO_INCREMENT PRIMARY KEY,
  Codigo_Funcionario INT NOT NULL,
  Identificacao_Usuario VARCHAR(20) NOT NULL UNIQUE,
  Senha_Acesso VARCHAR(64) NOT NULL,
  Cadastro_Funcionario CHAR(1) NOT NULL DEFAULT 'N',
  Cadastro_Usuario CHAR(1) NOT NULL DEFAULT 'N',
  Cadastro_Paciente CHAR(1) NOT NULL DEFAULT 'N',
  Cadastro_Especialidade CHAR(1) NOT NULL DEFAULT 'N',
  Cadastro_Medico CHAR(1) NOT NULL DEFAULT 'N',
  Cadastro_Convenio CHAR(1) NOT NULL DEFAULT 'N',
  Agendamento_Consulta CHAR(1) NOT NULL DEFAULT 'N',
  Cancelamento_Consulta CHAR(1) NOT NULL DEFAULT 'N',
  Modulo_Administrativo CHAR(1) NOT NULL DEFAULT 'N',
  Modulo_Agendamento CHAR(1) NOT NULL DEFAULT 'N',
  Modulo_Atendimento CHAR(1) NOT NULL DEFAULT 'N',
  FOREIGN KEY (Codigo_Funcionario) REFERENCES funcionarios(Codigo_Funcionario)
);

CREATE TABLE especialidades (
  Codigo_Especialidade INT AUTO_INCREMENT PRIMARY KEY,
  Descricao_Especialidade VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE medicos (
  Codigo_Medico INT AUTO_INCREMENT PRIMARY KEY,
  Nome_Medico VARCHAR(50) NOT NULL,
  Codigo_Especialidade INT NOT NULL,
  CRM VARCHAR(20) NOT NULL UNIQUE,
  FOREIGN KEY (Codigo_Especialidade) REFERENCES especialidades(Codigo_Especialidade)
);

CREATE TABLE convenios (
  Codigo_Convenio INT AUTO_INCREMENT PRIMARY KEY,
  Empresa_Convenio VARCHAR(40) NOT NULL UNIQUE,
  CNPJ VARCHAR(18),
  Telefone VARCHAR(20)
);

CREATE TABLE pacientes (
  Codigo_Paciente INT AUTO_INCREMENT PRIMARY KEY,
  Nome VARCHAR(50) NOT NULL,
  Numero_RG VARCHAR(12),
  Orgao_Emissor VARCHAR(6),
  Numero_CPF VARCHAR(14) UNIQUE,
  Endereco VARCHAR(50),
  Numero VARCHAR(10),
  Complemento VARCHAR(30),
  Bairro VARCHAR(40),
  Cidade VARCHAR(40),
  Estado VARCHAR(2),
  Telefone VARCHAR(20),
  Celular VARCHAR(20),
  Data_Nascimento DATE,
  Sexo CHAR(1),
  Tem_Convenio CHAR(1) NOT NULL DEFAULT 'N',
  Codigo_Convenio INT NULL,
  Senha_Acesso VARCHAR(64),  -- reservada (confirmacao de cancelamento); ainda nao usada pelo programa
  FOREIGN KEY (Codigo_Convenio) REFERENCES convenios(Codigo_Convenio)
);

CREATE TABLE agenda_consulta (
  Registro_Agenda INT AUTO_INCREMENT PRIMARY KEY,
  Codigo_Usuario INT NOT NULL,   -- atendente que agendou
  Codigo_Paciente INT NOT NULL,
  Codigo_Medico INT NOT NULL,
  Data DATE NOT NULL,
  Hora VARCHAR(5) NOT NULL,      -- formato HH:mm
  Retorno CHAR(1) NOT NULL DEFAULT 'N',
  Observacao VARCHAR(100) NULL,
  Cancelado CHAR(1) NOT NULL DEFAULT 'N',
  Atendido CHAR(1) NOT NULL DEFAULT 'N',
  Motivo_Cancelamento TEXT,
  FOREIGN KEY (Codigo_Usuario) REFERENCES usuarios(Registro_Usuario),
  FOREIGN KEY (Codigo_Paciente) REFERENCES pacientes(Codigo_Paciente),
  FOREIGN KEY (Codigo_Medico) REFERENCES medicos(Codigo_Medico)
);

CREATE TABLE prontuario_paciente (
  Registro INT AUTO_INCREMENT PRIMARY KEY,
  Registro_Agenda INT NOT NULL,
  Historico TEXT,
  Diagnostico TEXT,
  Receituario TEXT,
  Exames TEXT,
  FOREIGN KEY (Registro_Agenda) REFERENCES agenda_consulta(Registro_Agenda)
);

-- Usuario inicial: login admin / senha admin123 (TROQUE depois do primeiro acesso)
INSERT INTO funcionarios (Nome_Completo) VALUES ('Administrador');
INSERT INTO usuarios (Codigo_Funcionario, Identificacao_Usuario, Senha_Acesso,
  Cadastro_Funcionario, Cadastro_Usuario, Cadastro_Paciente, Cadastro_Especialidade,
  Cadastro_Medico, Cadastro_Convenio, Agendamento_Consulta, Cancelamento_Consulta,
  Modulo_Administrativo, Modulo_Agendamento, Modulo_Atendimento)
VALUES (1, 'admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'S','S','S','S','S','S','S','S','S','S','S');

-- Para quem JA criou o banco com o schema antigo: ajusta as tabelas sem perder dados.
-- Se algum comando de UNIQUE falhar com "Duplicate entry", ha dados repetidos:
-- apague/corrija os repetidos e rode o comando de novo.
USE clinica;

ALTER TABLE agenda_consulta
  ADD COLUMN Observacao VARCHAR(100) NULL AFTER Retorno,
  ADD COLUMN Atendido CHAR(1) NOT NULL DEFAULT 'N' AFTER Cancelado;

ALTER TABLE prontuario_paciente
  ADD COLUMN Diagnostico TEXT AFTER Historico;

ALTER TABLE funcionarios   ADD UNIQUE (Numero_CPF);
ALTER TABLE pacientes      ADD UNIQUE (Numero_CPF);
ALTER TABLE medicos        ADD UNIQUE (CRM);
ALTER TABLE convenios      ADD UNIQUE (Empresa_Convenio);
ALTER TABLE especialidades ADD UNIQUE (Descricao_Especialidade);

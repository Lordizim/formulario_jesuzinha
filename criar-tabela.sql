CREATE TABLE equipes (
  id BIGSERIAL PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT now(),
  nome TEXT NOT NULL,
  idade INT NOT NULL,
  turma TEXT NOT NULL,
  turno TEXT NOT NULL,
  materia_fav TEXT NOT NULL,
  materia_define TEXT NOT NULL,
  materia_importante TEXT NOT NULL,
  estuda_casa TEXT NOT NULL,
  profissao TEXT NOT NULL
);

ALTER TABLE equipes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "insert_anon" ON equipes
  FOR INSERT
  WITH CHECK (true);

CREATE POLICY "select_anon" ON equipes
  FOR SELECT
  USING (true);

CREATE POLICY "delete_anon" ON equipes
  FOR DELETE
  USING (true);

CREATE POLICY "delete_anon" ON equipes
  FOR DELETE
  USING (true);

DO $$
BEGIN
  -- Cria a tabela se não existir
  CREATE TABLE IF NOT EXISTS equipes (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    created_at TIMESTAMPTZ DEFAULT now(),
    nome TEXT NOT NULL,
    idade INT NOT NULL,
    turma TEXT NOT NULL,
    turno TEXT NOT NULL,
    materia_fav TEXT NOT NULL,
    materia_define TEXT NOT NULL,
    materia_importante TEXT NOT NULL,
    estuda_casa TEXT NOT NULL
  );

  -- Habilita RLS
  ALTER TABLE equipes ENABLE ROW LEVEL SECURITY;

  -- Remove política antiga se existir e cria novamente
  DROP POLICY IF EXISTS "insert_anon" ON equipes;
  CREATE POLICY "insert_anon" ON equipes
    FOR INSERT
    TO anon
    WITH CHECK (true);

  DROP POLICY IF EXISTS "select_anon" ON equipes;
  CREATE POLICY "select_anon" ON equipes
    FOR SELECT
    TO anon
    USING (true);
END $$;

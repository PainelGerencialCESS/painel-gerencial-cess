BEGIN;
ALTER TABLE public.manutencoes_corretivas_cess
 ADD COLUMN IF NOT EXISTS condicao_operacional text,
 ADD COLUMN IF NOT EXISTS parada_prevista date,
 ADD COLUMN IF NOT EXISTS retorno_previsto date,
 ADD COLUMN IF NOT EXISTS historico_paradas jsonb NOT NULL DEFAULT '[]'::jsonb;
ALTER TABLE public.manutencoes_corretivas_cess ALTER COLUMN data_parada DROP NOT NULL;
NOTIFY pgrst, 'reload schema';
COMMIT;

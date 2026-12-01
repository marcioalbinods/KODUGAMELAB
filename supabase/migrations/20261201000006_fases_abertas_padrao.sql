-- =====================================================================
-- Todas as fases abertas por padrão: turmas existentes e novas ficam em "trilha livre".
-- O professor ainda pode voltar à ordem das fases por turma no painel.
-- =====================================================================
alter table public.classes alter column free_mode set default true;
update public.classes set free_mode = true where not free_mode;

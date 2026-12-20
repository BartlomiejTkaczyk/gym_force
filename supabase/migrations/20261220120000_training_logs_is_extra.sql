-- Extra trainings: a training log done on a day the plan of its week has
-- no training on (local schema version 17). Empty for a deleted row, like
-- every column here.
alter table public.training_logs add column is_extra boolean;

create role rol_dt_conductor;
create role rol_dt_funcionario;
create role rol_dt_gerente;
create role rol_dt_usuario;

grant execute on pc_actor_conductor to rol_dt_conductor;
grant execute on pc_actor_funcionario to rol_dt_funcionario;
grant execute on pc_actor_usuario to rol_dt_usuario;
grant execute on pc_actor_gerente to rol_dt_gerente;
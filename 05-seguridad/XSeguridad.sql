revoke execute on pc_actor_conductor from rol_dt_conductor;
revoke execute on pc_actor_funcionario from rol_dt_funcionario;
revoke execute on pc_actor_usuario from rol_dt_usuario;
revoke execute on pc_actor_gerente from rol_dt_gerente;

drop role rol_dt_conductor;
drop role rol_dt_funcionario;
drop role rol_dt_gerente;
drop role rol_dt_usuario;
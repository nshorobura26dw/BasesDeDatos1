#3.1
select DNI as 'DNI', nombre as 'Nombre'
from participante
where part_ID in (select piloto_ID
					from piloto
                    where piloto_ID in (select piloto_ID
										from es_miembro
                                        where temporada = '2012' or temporada = '2013'));

#3.2
select *
from participante
where part_ID in (select organizador_ID
					from organizador
                    where organizador_ID in (select organizador_ID
												from carrera
                                                where coste > 5000000));

#3.3
update carrera
set coste = coste * 0.8
where nombre = 'Monza' and descripcion = 'Italy';

#3.4

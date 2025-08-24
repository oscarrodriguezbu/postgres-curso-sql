
-- es para cuando se crean registros nuevos y queremos que el id sea secuencial pero que se eliminaron camopos y queremos que vuelva
-- y muestre desde un punto en concreto

-- es muy raro manipular la secuencia, en caso tal, en pgAdmin se puede trabajar con eso mejor

ALTER SEQUENCE continent_code_seq
	RESTART WITH 8;

  
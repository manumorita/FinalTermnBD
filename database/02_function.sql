---4.  Función: calcular crecimiento poblacional anual

-- Descripción: calcula la tasa anual de crecimiento poblacional (porcentaje).
-- Fórmula: r = (P_final / P_inicial)^(1/years) - 1

CREATE  FUNCTION calcular_crecimiento_poblacional_anual(poblacion_inicial numeric,poblacion_final numeric, años integer) RETURNS numeric
LANGUAGE plpgsql
AS $$
DECLARE
	tasa numeric;
BEGIN
	IF poblacion_inicial IS NULL OR poblacion_final IS NULL OR años IS NULL THEN
		RAISE EXCEPTION 'Los parámetros no pueden ser NULL';
	END IF;
	IF poblacion_inicial <= 0 OR poblacion_final <= 0 OR años <= 0 THEN
		RAISE EXCEPTION 'Los parámetros deben ser mayores que 0';
	END IF;

	tasa := power(poblacion_final / poblacion_inicial, 1.0 / años) - 1;
	RETURN round(tasa * 100::numeric, 6); -- devuelve porcentaje con 6 decimales
END;
$$;


---5.  Función: distancia aproximada entre dos ciudades  

CREATE OR REPLACE FUNCTION calc_distance(city1_name VARCHAR(50), city2_name VARCHAR(50), country VARCHAR(4))
RETURNS DECIMAL AS
$$
DECLARE
    lat1 DECIMAL;
    lon1 DECIMAL;
    lat2 DECIMAL;
    lon2 DECIMAL;
    distance DECIMAL;
    R DECIMAL := 6371;  -- Radio de la Tierra en kilómetros
BEGIN
    -- Obtener las coordenadas de la primera ciudad
    SELECT Latitude, Longitude
    INTO lat1, lon1
    FROM City
    WHERE Name = city1_name AND Country = country;

    -- Obtener las coordenadas de la segunda ciudad
    SELECT Latitude, Longitude
    INTO lat2, lon2
    FROM City
    WHERE Name = city2_name AND Country = country;

    -- Aplicar la fórmula de Haversine para calcular la distancia
    distance := R * 2 * ATAN2(
                    SQRT(SIN(RADIANS(lat2 - lat1)) / 2 + COS(RADIANS(lat1)) * COS(RADIANS(lat2)) * SIN(RADIANS(lon2 - lon1)) / 2),
                    SQRT(1 - SIN(RADIANS(lat2 - lat1)) / 2 + COS(RADIANS(lat1)) * COS(RADIANS(lat2)) * SIN(RADIANS(lon2 - lon1)) / 2)
                );

    -- Retornar la distancia calculada
    RETURN distance;
END;
$$ LANGUAGE plpgsql;





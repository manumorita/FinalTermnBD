---6.  Procedimiento: insertar una ciudad con validación  
CREATE OR REPLACE PROCEDURE insertar_ciudad_con_validacion(
    ciudad_nombre VARCHAR(50),
    pais_codigo VARCHAR(4),
    provincia_nombre VARCHAR(50),
    poblacion DECIMAL,
    latitud DECIMAL,
    longitud DECIMAL,
    elevacion DECIMAL
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Country WHERE Code = pais_codigo) THEN
        SELECT 'El país con código ' || pais_codigo || ' no existe. La ciudad no será insertada.' AS mensaje;
        RETURN; 
    END IF;

    IF latitud < -90 OR latitud > 90 THEN
        SELECT 'La latitud ' || latitud || ' no es válida. Debe estar entre -90 y 90. La ciudad no será insertada.' AS mensaje;
        RETURN;  
    END IF;

    IF longitud < -180 OR longitud > 180 THEN
        SELECT 'La longitud ' || longitud || ' no es válida. Debe estar entre -180 y 180. La ciudad no será insertada.' AS mensaje;
        RETURN;  
    END IF;

    IF poblacion <= 0 THEN
        SELECT 'La población debe ser mayor que 0. La ciudad no será insertada.' AS mensaje;
        RETURN;  
    END IF;

    INSERT INTO City(Name, Country, Province, Population, Latitude, Longitude, Elevation)
    VALUES (ciudad_nombre, pais_codigo, provincia_nombre, poblacion, latitud, longitud, elevacion);

    SELECT 'Ciudad ' || ciudad_nombre || ' insertada correctamente.' AS mensaje;

END;
$$;

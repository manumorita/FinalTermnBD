---7.  Trigger: prevenir población negativa  

---City 
CREATE OR REPLACE FUNCTION prevent_negative_population_city()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.Population < 0 THEN
        RETURN NULL;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_population_negative_city
BEFORE INSERT OR UPDATE ON City
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_population_city();


----Providence 
CREATE OR REPLACE FUNCTION prevent_negative_population_province()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.Population < 0 THEN
        RETURN NULL;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_population_negative_province
BEFORE INSERT OR UPDATE ON Province
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_population_province();


----Country
CREATE OR REPLACE FUNCTION prevent_negative_population_country()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.Population < 0 THEN
        RETURN NULL;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_population_negative_country
BEFORE INSERT OR UPDATE ON Country
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_population_country();

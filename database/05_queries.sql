---Realice las siguientes actividades:  
---1.  Vista de países con alto PIB per cápita 
SELECT c.Name, e.GDP / c.Population AS GDP_per_capita
FROM Country c
JOIN Economy e ON c.Code = e.Country
WHERE e.GDP / c.Population > 30000;



---2.  Vista de ciudades costeras 
SELECT City.Name, City.Country, City.Province
FROM City
JOIN located ON City.Name = located.City AND City.Country = located.Country AND City.Province = located.Province
WHERE located.Sea IS NOT NULL;  

---3.  Vista de países con múltiples continentes  
SELECT Country, COUNT(DISTINCT Continent) AS Continent_Count
FROM Encompasses
GROUP BY Country
HAVING COUNT(DISTINCT Continent) > 1;


---Realice las siguientes consultas  
---1.  Países que NO tienen litoral  
SELECT Name
FROM Country
WHERE Code NOT IN (SELECT DISTINCT CAST(Country AS VARCHAR) FROM Sea);

---2.  Ríos que pasan por más de un país  
SELECT rt.River, COUNT(DISTINCT gr.Country) AS Country_Count
FROM RiverThrough rt
JOIN River r ON rt.River = r.River
JOIN geo_River gr ON r.River = gr.River
GROUP BY rt.River
HAVING COUNT(DISTINCT gr.Country) > 1;



---3.  Continentes con mayor densidad poblacional 
SELECT e.Continent, SUM(c.Population)/SUM(c.Area) AS Population_Density
FROM Encompasses e
JOIN Country c ON e.Country = c.Code  -- Unir Encompasses con Country
GROUP BY e.Continent
ORDER BY Population_Density DESC;

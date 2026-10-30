set SQLPASSWORD=Password12!
set SERVER=(local)\SQL2019
set MSSQLSPATIAL_USE_BCP=FALSE

sqlcmd -S "%SERVER%" -Q "USE [master]; CREATE DATABASE msautotest;"

ogr2ogr -a_srs epsg:26915 -f MSSQLSpatial "MSSQL:server=%SERVER%;database=msautotest;UID=sa;PWD=%SQLPASSWORD%;" "query/data/bdry_counpy2.shp" -nln "bdry_counpy2"
ogr2ogr -a_srs epsg:3857 -f MSSQLSpatial "MSSQL:server=%SERVER%;database=msautotest;UID=sa;PWD=%SQLPASSWORD%;" "renderers/data/cities.shp" -nln "cities"
sqlcmd -S "%SERVER%" -d msautotest -Q "CREATE TABLE special_names (id INT PRIMARY KEY, [na]]me] VARCHAR(20), label VARCHAR(20), geom geometry); INSERT INTO special_names VALUES (1, 'Apple', 'apple', geometry::STGeomFromText('POINT(400000 5000000)', 26915));"

/* Routes of RZD company */

CREATE OR REPLACE VIEW rsystem.routes_of_cmp AS
    SELECT cmpr.route_id  
    FROM rsystem.company_routes AS cmpr  
    JOIN
        rsystem.companies AS c ON cmpr.company_id = c.id  
    WHERE c.name = 'RZD';



/* Passengers of train with id=5 */

CREATE OR REPLACE VIEW rsystem.pass_of_train AS
    SELECT DISTINCT p.id  
    FROM rsystem.passengers AS p  
    JOIN  
        rsystem.routes AS r ON r.id = p.route_id  
    JOIN  
        rsystem.trains as t ON t.id = r.train_id  
    WHERE r.train_id = 5;  

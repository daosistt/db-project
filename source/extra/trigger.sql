/* Check time interval validity */

CREATE OR REPLACE FUNCTION rsystem.validate_time()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.arrival_time <= NEW.departure_time THEN
        RAISE EXCEPTION 'Incorrect time: departure must be earlier than arrival';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER time_validation_trigger
BEFORE INSERT OR UPDATE ON rsystem.routes
FOR EACH ROW EXECUTE FUNCTION rsystem.validate_time();



/* Check date of company registration */

CREATE OR REPLACE FUNCTION rsystem.validate_company_dates()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.regestr_date > CURRENT_DATE THEN
        RAISE EXCEPTION 'Incorrect date: registration can`t be in future';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER company_date_trigger
BEFORE INSERT OR UPDATE ON rsystem.companies
FOR EACH ROW EXECUTE FUNCTION rsystem.validate_company_dates();

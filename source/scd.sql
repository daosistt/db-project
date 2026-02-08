CREATE OR REPLACE FUNCTION rsystem.routes_versioning() RETURNS TRIGGER AS 
$$
BEGIN

    IF TG_OP = 'UPDATE' THEN
        INSERT INTO rsystem.routes_history (
            id, 
            start_id, 
            destination_id, 
            departure_time, 
            arrival_time, 
            train_id, 
            valid_from, 
            valid_to
        ) VALUES (
            OLD.id,
            OLD.start_id,
            OLD.destination_id,
            OLD.departure_time,
            OLD.arrival_time,
            OLD.train_id,
            OLD.valid_from,
            CURRENT_TIMESTAMP
        );
        NEW.valid_from := CURRENT_TIMESTAMP;
        RETURN NEW;
    
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO rsystem.routes_history (
            id, 
            start_id, 
            destination_id, 
            departure_time, 
            arrival_time, 
            train_id, 
            valid_from, 
            valid_to
        ) VALUES (
            OLD.id,
            OLD.start_id,
            OLD.destination_id,
            OLD.departure_time,
            OLD.arrival_time,
            OLD.train_id,
            OLD.valid_from,
            CURRENT_TIMESTAMP
        );
        RETURN OLD;

    END IF;
    
    RETURN NEW;

END;
$$ LANGUAGE 'plpgsql';

CREATE TRIGGER routes_versioning_trigger
BEFORE UPDATE OR DELETE ON rsystem.routes
FOR EACH ROW
EXECUTE FUNCTION rsystem.routes_versioning();

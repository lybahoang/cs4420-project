-- create database interfaculty_competition_registration;
-- use interfaculty_competition_registration;

-- DDL
create table organizer (
	organizer_id	varchar(10),
    name			varchar(100) not null,
    phone_number	varchar(15) not null unique,
    primary key (organizer_id)
);

create table venue (
	venue_id			varchar(10),
    name				varchar(100) not null,
    seating_capacity	int not null check (seating_capacity > 0),
    primary key (venue_id)
);

create table event (
	event_id		varchar(10),
    organizer_id	varchar(10) not null,
    venue_id		varchar(10) not null,
    title			varchar(150) not null,
    division		varchar(10) not null check (division in ('novice', 'open', 'advanced')),
    start_time		timestamp not null,
    registration_capacity	int not null check (registration_capacity > 0),
    primary key (event_id),
    foreign key (organizer_id) references organizer(organizer_id)
		on delete restrict
        on update cascade,
	foreign key (venue_id) references venue(venue_id)
		on delete restrict
        on update cascade
);


create table student (
	ID			int,
    name		varchar(100) not null,
    email		varchar(100) not null unique,
    dept_name	varchar(100) not null,
    primary key (ID)
);


create table registers (
	ID			int,
    event_id	varchar(10),
    registration_timestamp	timestamp not null,
    status		varchar(10) not null check (status in ('cancelled', 'registered')),
    primary key (ID, event_id),
    foreign key (ID) references student(ID)
		on delete restrict
        on update cascade,
	foreign key (event_id) references event(event_id)
		on delete restrict
        on update cascade
);


/*
    Triggers on: The number of registration records (status: registered) for
    an event must not exceed the event’s registration capacity.
*/

DELIMITER //
-- Function: A function to count the registration records of an event
CREATE FUNCTION registration_count(target_event_id VARCHAR(10))
RETURNS INTEGER
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE reg_count INTEGER;
    SET reg_count = (SELECT count(*)
                     FROM registers
                     WHERE event_id = target_event_id
                           AND status = 'registered');
    RETURN reg_count;
END //
DELIMITER ;


-- Trigger 1: Insert a new event - the event's registration capacity must be less
-- than or equal to the venue's seating capacity:
DELIMITER //
create trigger capacity_check1 before insert on event
for each row
begin
	if new.registration_capacity > (
		select v.seating_capacity
        from venue v
        where v.venue_id = new.venue_id
	) then
		signal sqlstate '45000'
			set message_text = 'Event registration_capacity exceeds venue seating_capacity.';
	end if;
end //
DELIMITER ;


-- Trigger 2: Update an event's registration_capacity must not exceed the venue's seating_capacity.
DELIMITER //
create trigger capacity_check2 before update on event
for each row
begin
	if new.registration_capacity <> old.registration_capacity
		and new.registration_capacity > (
		select v.seating_capacity
        from venue v
        where v.venue_id = new.venue_id
	) then
		signal sqlstate '45000'
			set message_text = 'Event registration_capacity exceeds venue seating_capacity.';
	end if;
end //
DELIMITER ;


-- Trigger 3: Update an event's venue - the new venue's seating capacity must be enough
-- for the event's registration capacity.
DELIMITER //
create trigger capacity_check3 before update on event
for each row
begin
	if new.venue_id <> old.venue_id
		and new.registration_capacity > (
		select v.seating_capacity
        from venue v
        where v.venue_id = new.venue_id
	) then
		signal sqlstate '45000'
			set message_text = 'Event registration_capacity exceeds venue seating_capacity.';
	end if;
end //
DELIMITER ;


-- Trigger 4: Update the seating capacity of a venue
-- must satisfy the registration capacity of existing events
DELIMITER //
CREATE TRIGGER capacity_check4
BEFORE UPDATE ON venue
FOR EACH ROW
BEGIN
    IF NEW.seating_capacity < OLD.seating_capacity
        AND EXISTS (
            SELECT 1
            FROM event
            WHERE venue_id = OLD.venue_id
                AND registration_capacity > NEW.seating_capacity
        ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot reduce seating capacity: An existing event requires more seats.';
    END IF;
END //
DELIMITER ;


-- Trigger 5: Insert a new registration record
-- must satisfy the event's registration capacity
DELIMITER //
CREATE TRIGGER register_check1
BEFORE INSERT ON registers
FOR EACH ROW
BEGIN
    IF NEW.status = 'registered'
        AND registration_count(NEW.event_id) >= (
            SELECT registration_capacity
            FROM event
            WHERE event_id = NEW.event_id
        ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot register student: Event has reached maximum capacity.';
    END IF;
END //
DELIMITER ;


-- Trigger 6: Update the event_id of a registration
-- must satisfy the new event's registration capacity
DELIMITER //
CREATE TRIGGER register_check2
BEFORE UPDATE ON registers
FOR EACH ROW
BEGIN
    IF NEW.event_id <> OLD.event_id
        AND NEW.status = 'registered'
        AND registration_count(NEW.event_id) >= (
            SELECT registration_capacity
            FROM event
            WHERE event_id = NEW.event_id
        ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot transfer registration: Destination event is full.';
    END IF;
END //
DELIMITER ;


-- Trigger 7: Update the registration capacity of an event must be enough for the current
-- number of registration records
DELIMITER //
CREATE TRIGGER register_check3
BEFORE UPDATE ON event
FOR EACH ROW
BEGIN
    IF  NEW.registration_capacity <> OLD.registration_capacity
        AND NEW.registration_capacity < registration_count(NEW.event_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot change event''s registration capacity: New capacity is less than current registrations.';
    END IF;
END //
DELIMITER ;


-- Trigger 8: Update the status of a registration record must satisfy the event's
-- registration capacity
DELIMITER //
CREATE TRIGGER register_check4
BEFORE UPDATE ON registers
FOR EACH ROW
BEGIN
    IF  OLD.status = 'cancelled' AND NEW.status = 'registered'
        AND  (SELECT registration_capacity
              FROM event
              WHERE event.event_id = NEW.event_id) <= registration_count(NEW.event_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot change registration status: Event has reached maximum capacity.';
    END IF;
END //
DELIMITER ;

-- List all functions in the current database
-- SHOW FUNCTION STATUS WHERE Db = 'interfaculty_competition_registration';

-- List all triggers in the current database
-- SHOW TRIGGERS;
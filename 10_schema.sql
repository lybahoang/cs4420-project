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

CREATE TRIGGER after_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_logs (emp_id, old_salary, new_salary, changed_at)
        VALUES (OLD.id, OLD.salary, NEW.salary, NOW());
    END IF;
END //

DELIMITER ;


DELIMITER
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
END


-- Trigger 8: Update the registration capacity of an event must be enough for the current
-- number of registration records
CREATE TRIGGER register_check3
BEFORE UPDATE ON event
FOR EACH ROW
BEGIN
    IF  NEW.registration_capacity <> OLD.registration_capacity
        AND NEW.registration_capacity < registration_count(NEW.event_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot change event''s registration capacity: New capacity is less than current registrations.';
    END IF;
END


-- Trigger 9: Update the status of a registration record must satisfy the event's
-- registration capacity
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
END


DELIMITER;
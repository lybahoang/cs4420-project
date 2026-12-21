-- use interfaculty_competition_registration;

-- Fail 1: Update the registration status from 'cancelled' to 'registered'
update registers
set status = 'registered'
where ID = 2006 and event_id = 'E001';

-- Succeed 1: Update the registratoin status from 'cancelled' to 'registered'
update registers
set status = 'registered'
where ID = 2012 and event_id = 'E002';

-- Fail 2: Update the event's registration capacity such that there are
-- more registration records
update event
set registration_capacity = 4
where event_id = 'E001';

-- Succeed 2: Update the event's registration capacity such that it is still
-- larger than the current number of registration records
update event
set registration_capacity = 6
where event_id = 'E001';

-- Test capacity_check4

-- Fail 3: Reduce the seating capacity below
-- the registration capacity of an existing event

update venue
set seating_capacity = 19
where venue_id = 'V002';


-- Succeed 3: Reduce the seating capacity while
-- satisfying all existing events

update venue
set seating_capacity = 20
where venue_id = 'V002';

-- Test register_check1

-- Fail 4: Insert a new registration into a full event

insert into registers
(ID, event_id, registration_timestamp, status)
values
(2021, 'E005', '2026-12-10 09:00:00', 'registered');


-- Succeed 4: Insert a new registration into an event
-- with available capacity

insert into registers
(ID, event_id, registration_timestamp, status)
values
(2021, 'E006', '2026-12-10 09:00:00', 'registered');

-- Test register_check2

-- Fail 5: Transfer a registration to a full event

update registers
set event_id = 'E005'
where ID = 2007 and event_id = 'E002';


-- Succeed 5: Transfer a registration to an event
-- with available capacity

update registers
set event_id = 'E008'
where ID = 2007 and event_id = 'E002';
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
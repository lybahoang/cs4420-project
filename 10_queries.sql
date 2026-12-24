use interfaculty_competition_registration;

-- Q1
-- Expected results: Events with their ID, title, organizer name, 
-- venue name, division, and start_time, ordered by start_time.
select	event_id, title, organizer.name as organizer_name, venue.name as venue_name, division, start_time
from	event, organizer, venue
where	event.organizer_id = organizer.organizer_id
		and event.venue_id = venue.venue_id
order by start_time asc;


-- Q2
-- Expected results: Students with their ID, name, dept_name, and the number of
-- non-cancelled (registered) registrations, including students with zero
select 	student.ID, name, dept_name, count(event_id) as registration_count
from	student left outer join registers on (
			student.ID = registers.ID
            and registers.status <> 'cancelled'	-- FIX
        )
group by student.ID, name, dept_name;


-- Q3
-- Expected results: Events with zero registered registrations (no status = registered)
select	*
from	event
where	not exists (
			select	*
            from 	registers
            where	event.event_id = registers.event_id
					and registers.status <> 'cancelled' -- FIX
        );


-- Q4
-- Expected results: events with their ID, title, division, and the number
-- of non-cancelled (registered) registrations.
select 	event_id, title, division, count(ID) as registration_count
from	event join registers using (event_id)
where	registers.status <> 'registered' -- FIX
group by event_id, title, division
having	count(ID) > 3;


-- Q5
-- Expected results: student's ID, name, email, and dept_name,
-- who registered at least one event organized by O001
with	event_organized_by_O001(event_id) as
			(select	event_id
            from	event
            where	organizer_id = 'O001')
select 	student.*
from	student, registers, event_organized_by_O001 as e
where	student.ID = registers.ID
		and e.event_id = registers.event_id
        and registers.status = 'registered';
        
        
-- Q6
with student_registration_count as
		(select student.ID, name, dept_name, count(event_id) as registration_count
		from	student left outer join registers on (
					student.ID = registers.ID
					and registers.status <> 'cancelled' -- FIX
				)
		group by student.ID, name, dept_name)
select	s.*, (select avg(registration_count)
			  from student_registration_count) as avg_value
from	student_registration_count as s
where	registration_count > (
						select avg(registration_count)
						from student_registration_count);


-- Q7
select	event.division, count(distinct registers.ID) as student_count
from	event left outer join registers on (
			event.event_id = registers.event_id
            and registers.status <> 'cancelled'		-- FIX
        )
group by event.division;


-- Q8
start transaction;

select  *
from	registers
where	ID = 2001 and event_id = 'E001';

update	registers
set		status = 'registered'
where	ID = 2001 and event_id = 'E001';

select	*
from	registers
where	ID = 2001 and event_id = 'E001';

rollback;
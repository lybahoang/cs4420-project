delimiter $$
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
end$$
delimiter ;
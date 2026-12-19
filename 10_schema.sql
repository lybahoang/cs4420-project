create database interfaculty_competition_registration;
use interfaculty_competition_registration;
-- DLL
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




# MySQL version: 8.0.46
# Running order
1. 10_schema.sql: To create the database and relations.
2. 10_seed.sql: To populate the database with sample data.
3. 10_queries.sql: To view results on the required queries.

# Team members and responsibilities
1. Ly Ba Hoang (1695172): Participated in designing E-R model, deriving relational schemas, normalization, implementing and testing two triggers, and writing queries and report.
2. Nguyen Hung (1695200): Participated in designing E-R model, deriving relational schemas, normalization, implementing and testing three triggers, and writing queries and report.
3. Nguyen Dinh Toan Thang (1694559): Participated in designing E-R model, deriving relational schemas, normalization, implementing and testing three triggers, and writing queries and report.

# Design assumptions
Assumptions on mapping cardinalities:
1. One student can register for many (zero or more) events.
2. One organizer can be associated with many (zero or more) events.
3. One venue can be associated with many (zero or more) events.
4. One event can be registered by many (zero or more) students.
5. One event must be associated with exactly one venue and exactly one organizer.

Assumptions for functional dependencies and normalization:
1. Each student has a unique identifier and a unique email address.
2. Each event has a unique identifier.
3. Each organizer has a unique identifier.
4. Each venue has a unique identifier.
5. Each student can have only one registration record for an event.

Assumptions on operations:
1. Two events cannot occupy the same venue during overlapping time periods.

# AI Assistance
1. Claude
    - Use: To generate sample data
    - Prompt 1: "For the schemal.sql I have implemented two triggers. I want to have sample data containing at least 20 students, 8 events, 4 organizers, 4 venues and 35 registrations. Include zero-registration events, unregistered students, cancelled registrations, and at least one event at capacity. Could you give me a sql file with insertion statement to create those sample data"
    - Prompt 2: "Could you update the sample data such that distinguishes correct answers from empty or accidentally correct queries: 1. All events with organizer and venue names and their division, ordered by start time. 2. Each student with the number of non-cancelled registrations, including students with zero. 3. Events with zero non-cancelled registrations. 4. Events with more than three non-cancelled registrations (use GROUP BY/HAVING). 5. Students registered for at least one event organized by a specified organizer. 6. Students whose number of non-cancelled registrations exceeds the average count per student (include zero-registration students in the average). 7. For each division represented in the data, list the number of distinct students with at least one non-cancelled entry in that division, including divisions with zero active entrants."

# MySQL version: 8.0.46
# Running order
# Team members and responsibilities
# Design assumptions
1. One student can register for many (zero or more) events.
2. One organizer can be associated with many (zero or more) events.
3. One venue can be associated with many (zero or more) events.
4. One event can be registered by many (zero or more) students.
5. One event must be associated with exactly one venue and exactly one organizer.
# AI Assistance
1. Claude
    - Use: To generate sample data
    - Prompt 1: "For the schemal.sql I have implemented two triggers. I want to have sample data containing at least 20 students, 8 events, 4 organizers, 4 venues and 35 registrations. Include zero-registration events, unregistered students, cancelled registrations, and at least one event at capacity. Could you give me a sql file with insertion statement to create those sample data"
    - Prompt 2: "Could you update the sample data such that distinguishes correct answers from empty or accidentally correct queries: 1. All events with organizer and venue names and their division, ordered by start time. 2. Each student with the number of non-cancelled registrations, including students with zero. 3. Events with zero non-cancelled registrations. 4. Events with more than three non-cancelled registrations (use GROUP BY/HAVING). 5. Students registered for at least one event organized by a specified organizer. 6. Students whose number of non-cancelled registrations exceeds the average count per student (include zero-registration students in the average). 7. For each division represented in the data, list the number of distinct students with at least one non-cancelled entry in that division, including divisions with zero active entrants."
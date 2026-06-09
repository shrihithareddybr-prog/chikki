-- Useful Queries for College Event Management System

-- 1. Get all upcoming events
SELECT event_id, event_name, event_date, event_time, location, category, current_registrations, max_capacity
FROM events
WHERE status = 'upcoming'
ORDER BY event_date ASC;

-- 2. Get events by category
SELECT event_id, event_name, event_date, category
FROM events
WHERE category = 'workshop' AND status = 'upcoming'
ORDER BY event_date;

-- 3. Get registration count for each event
SELECT e.event_id, e.event_name, COUNT(r.registration_id) AS total_registrations, e.max_capacity
FROM events e
LEFT JOIN registrations r ON e.event_id = r.event_id
GROUP BY e.event_id, e.event_name, e.max_capacity
ORDER BY total_registrations DESC;

-- 4. Get all registered students for a specific event
SELECT u.user_id, u.full_name, u.email, r.registration_date, r.status
FROM registrations r
JOIN users u ON r.user_id = u.user_id
WHERE r.event_id = 1
ORDER BY r.registration_date;

-- 5. Get events organized by a specific user
SELECT event_id, event_name, event_date, location, status, current_registrations
FROM events
WHERE organizer_id = 2
ORDER BY event_date DESC;

-- 6. Get average rating for each event
SELECT e.event_id, e.event_name, COUNT(f.feedback_id) AS feedback_count, ROUND(AVG(f.rating), 2) AS avg_rating
FROM events e
LEFT JOIN feedback f ON e.event_id = f.event_id
GROUP BY e.event_id, e.event_name
HAVING feedback_count > 0
ORDER BY avg_rating DESC;

-- 7. Get students who attended vs registered
SELECT e.event_id, e.event_name,
    SUM(CASE WHEN r.status = 'registered' THEN 1 ELSE 0 END) AS registered_count,
    SUM(CASE WHEN r.status = 'attended' THEN 1 ELSE 0 END) AS attended_count,
    SUM(CASE WHEN r.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_count
FROM events e
LEFT JOIN registrations r ON e.event_id = r.event_id
GROUP BY e.event_id, e.event_name;

-- 8. Get student event history
SELECT u.full_name, e.event_name, e.event_date, r.status, r.registration_date
FROM registrations r
JOIN users u ON r.user_id = u.user_id
JOIN events e ON r.event_id = e.event_id
WHERE u.user_id = 3
ORDER BY e.event_date DESC;

-- 9. Get events with capacity remaining
SELECT event_id, event_name, event_date, max_capacity, current_registrations,
    (max_capacity - current_registrations) AS available_seats
FROM events
WHERE status = 'upcoming' AND (max_capacity - current_registrations) > 0
ORDER BY available_seats DESC;

-- 10. Get announcements for a specific event
SELECT announcement_id, title, content, u.full_name, created_at
FROM announcements a
JOIN users u ON a.created_by = u.user_id
WHERE a.event_id = 1
ORDER BY created_at DESC;

-- 11. Get event statistics dashboard
SELECT 
    COUNT(DISTINCT event_id) AS total_events,
    SUM(CASE WHEN status = 'upcoming' THEN 1 ELSE 0 END) AS upcoming_events,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_events,
    SUM(current_registrations) AS total_registrations
FROM events;

-- 12. Get most popular events by registrations
SELECT event_id, event_name, category, current_registrations, max_capacity,
    ROUND((current_registrations / max_capacity) * 100, 2) AS capacity_percentage
FROM events
ORDER BY current_registrations DESC
LIMIT 10;

-- 13. Get user registration history with feedback
SELECT u.full_name, e.event_name, e.event_date, r.status, f.rating, f.comments
FROM registrations r
JOIN users u ON r.user_id = u.user_id
JOIN events e ON r.event_id = e.event_id
LEFT JOIN feedback f ON e.event_id = f.event_id AND r.user_id = f.user_id
WHERE u.role = 'student'
ORDER BY e.event_date DESC;

-- 14. Get events in date range
SELECT event_id, event_name, event_date, event_time, location, status
FROM events
WHERE event_date BETWEEN '2026-06-20' AND '2026-07-31'
ORDER BY event_date;

-- 15. Get students with most event registrations
SELECT u.user_id, u.full_name, COUNT(r.registration_id) AS event_count
FROM users u
LEFT JOIN registrations r ON u.user_id = r.user_id
WHERE u.role = 'student'
GROUP BY u.user_id, u.full_name
ORDER BY event_count DESC;
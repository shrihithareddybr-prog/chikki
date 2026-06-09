// College Event Management System - JavaScript

// Sample events data (would come from backend in real application)
const eventsData = [
    {
        id: 1,
        name: 'Technical Workshop: Web Development',
        date: 'June 20, 2026',
        time: '10:00 AM',
        location: 'Auditorium A',
        category: 'workshop',
        description: 'Learn modern web development practices and frameworks including HTML5, CSS3, JavaScript, and React.',
        capacity: 100,
        registered: 45
    },
    {
        id: 2,
        name: 'Annual Sports Day',
        date: 'July 5, 2026',
        time: '08:00 AM',
        location: 'Sports Ground',
        category: 'sports',
        description: 'Inter-college sports competition featuring cricket, badminton, football, and track events.',
        capacity: 500,
        registered: 120
    },
    {
        id: 3,
        name: 'Cultural Fest 2026',
        date: 'July 15, 2026',
        time: '06:00 PM',
        location: 'Main Campus',
        category: 'cultural',
        description: 'Celebration of diverse cultures with music, dance performances, food, and art exhibitions.',
        capacity: 300,
        registered: 89
    },
    {
        id: 4,
        name: 'Data Science Seminar',
        date: 'June 25, 2026',
        time: '02:00 PM',
        location: 'Room 201',
        category: 'seminar',
        description: 'Introduction to AI and Machine Learning with practical demonstrations by industry experts.',
        capacity: 80,
        registered: 35
    },
    {
        id: 5,
        name: 'Career Orientation Program',
        date: 'July 1, 2026',
        time: '10:00 AM',
        location: 'Auditorium B',
        category: 'career',
        description: 'Interaction with industry professionals for career guidance and recruitment opportunities.',
        capacity: 200,
        registered: 67
    }
];

// DOM Elements
const searchInput = document.getElementById('searchInput');
const categoryFilter = document.getElementById('categoryFilter');
const eventsContainer = document.getElementById('eventsContainer');

// Initialize
document.addEventListener('DOMContentLoaded', () => {
    loadEvents(eventsData);
    setupEventListeners();
});

// Setup Event Listeners
function setupEventListeners() {
    if (searchInput) {
        searchInput.addEventListener('input', filterEvents);
    }
    if (categoryFilter) {
        categoryFilter.addEventListener('change', filterEvents);
    }
    
    // Register button listeners
    document.addEventListener('click', (e) => {
        if (e.target.classList.contains('btn-register')) {
            handleRegistration(e.target);
        }
    });
}

// Load Events
function loadEvents(events) {
    eventsContainer.innerHTML = '';
    
    events.forEach(event => {
        const eventCard = createEventCard(event);
        eventsContainer.appendChild(eventCard);
    });
}

// Create Event Card
function createEventCard(event) {
    const div = document.createElement('div');
    div.className = 'event-card';
    div.innerHTML = `
        <div class="event-header">
            <h3>${event.name}</h3>
            <span class="category-badge ${event.category}">${event.category.charAt(0).toUpperCase() + event.category.slice(1)}</span>
        </div>
        <div class="event-details">
            <p><strong>📅 Date:</strong> ${event.date}</p>
            <p><strong>🕐 Time:</strong> ${event.time}</p>
            <p><strong>📍 Location:</strong> ${event.location}</p>
            <p><strong>👥 Capacity:</strong> ${event.registered}/${event.capacity} registered</p>
        </div>
        <p class="event-description">${event.description}</p>
        <button class="btn btn-register" data-event-id="${event.id}">Register Now</button>
    `;
    return div;
}

// Filter Events
function filterEvents() {
    const searchTerm = searchInput.value.toLowerCase();
    const selectedCategory = categoryFilter.value;
    
    const filteredEvents = eventsData.filter(event => {
        const matchesSearch = event.name.toLowerCase().includes(searchTerm) || 
                            event.description.toLowerCase().includes(searchTerm);
        const matchesCategory = !selectedCategory || event.category === selectedCategory;
        return matchesSearch && matchesCategory;
    });
    
    loadEvents(filteredEvents);
}

// Handle Registration
function handleRegistration(button) {
    const eventId = button.getAttribute('data-event-id');
    const event = eventsData.find(e => e.id == eventId);
    
    if (!event) return;
    
    // Check if user is logged in (in real app, this would be done server-side)
    const isLoggedIn = checkLoginStatus();
    
    if (!isLoggedIn) {
        redirectToLogin();
        return;
    }
    
    // Check capacity
    if (event.registered >= event.capacity) {
        showAlert('Event is full! No more registrations available.', 'error');
        return;
    }
    
    // Update registration count
    event.registered += 1;
    button.textContent = 'Registered ✓';
    button.disabled = true;
    button.style.backgroundColor = '#27ae60';
    
    showAlert(`Successfully registered for "${event.name}"!`, 'success');
    
    // Here you would send the registration data to the backend
    console.log(`User registered for event ${eventId}`);
}

// Check Login Status
function checkLoginStatus() {
    // In real app, check if user session exists
    const userSession = localStorage.getItem('userSession');
    return userSession !== null;
}

// Redirect to Login
function redirectToLogin() {
    showAlert('Please login to register for events!', 'info');
    setTimeout(() => {
        window.location.href = 'login.html';
    }, 1500);
}

// Show Alert
function showAlert(message, type = 'info') {
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type}`;
    alertDiv.textContent = message;
    alertDiv.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 1rem 1.5rem;
        border-radius: 4px;
        z-index: 1000;
        animation: slideIn 0.3s ease;
    `;
    
    if (type === 'success') {
        alertDiv.style.backgroundColor = '#27ae60';
    } else if (type === 'error') {
        alertDiv.style.backgroundColor = '#e74c3c';
    } else {
        alertDiv.style.backgroundColor = '#3498db';
    }
    alertDiv.style.color = 'white';
    
    document.body.appendChild(alertDiv);
    
    setTimeout(() => {
        alertDiv.remove();
    }, 3000);
}

// Smooth scroll for navigation
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }
    });
});

// Add animation keyframes
const style = document.createElement('style');
style.textContent = `
    @keyframes slideIn {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }
`;
document.head.appendChild(style);
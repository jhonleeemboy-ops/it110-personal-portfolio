# Personal Portfolio with Admin Dashboard

**Live Demo:** https://it110-personal-portfolio.onrender.com  
*(Note: Hosted on Render's free tier—first load may take ~50 seconds if the server is asleep.)*

**IT 110 – Web Systems and Technologies (Final Project)**  
**Student:** Jhon Lee Angeles Emboy  
**Institution:** Caraga State University – Main Campus  
**Location:** Butuan City, Philippines  

A full-stack personal portfolio web application with a private admin dashboard built using the **Laravel Vue Starter Kit** (Laravel, Vue 3, Inertia.js, Tailwind CSS, FormKit, and Lucide icons). Visitors can view my profile, skills, and published projects, or send a message through the contact form. The portfolio owner can sign in to manage projects and view incoming messages in a private inbox.

---

## Features

### Public Portfolio (`/`)
- Responsive hero section with profile badge and short bio
- Skills & Technologies badges
- Dynamic Featured Projects grid pulled from the database
- Light & Dark mode toggle powered by `useAppearance()`
- Subtle animated emerald/teal ambient glow over a dot-grid background

### Admin Dashboard (Owner Only)
- **Manage Projects:** Create, edit, search, and delete portfolio projects using **FormKit** with server-side validation via Laravel Form Requests. Changes immediately reflect on the public portfolio after refreshing.
- **Owner Access Control:** Restricted to the authenticated portfolio owner account; signed-out visitors are redirected to login, and signed-in non-owners are denied access.
- **Full Light & Dark Mode Sync:** Consistent theming across both the public site and administrative views (`ManageProjects.vue`, `Inbox.vue`).

### Bonus Modules
- **Contact & Inbox:** Visitors can submit their name, email, and message via the public portfolio contact form. Submissions are saved to the database and appear in the owner's private **Inbox**, where messages can be filtered (All / Unread / Read), searched, marked as read, replied to via email, or deleted.

---

## Tech Stack
- **Backend:** Laravel (PHP) & Inertia.js
- **Frontend:** Vue 3, TypeScript, Tailwind CSS
- **Forms & Validation:** FormKit (frontend) & Laravel Form Requests (server-side)
- **Icons:** Lucide Vue Next
- **Local Environment:** Laravel Herd (Windows)
- **Database:** SQLite
- **Deployment:** Docker on Render (Free Tier)

---

## Setup & Installation

### 1. Clone the repository
```bash
git clone [https://github.com/jhonleeemboy-ops/it110-personal-portfolio.git](https://github.com/jhonleeemboy-ops/it110-personal-portfolio.git)
cd it110-personal-portfolio

2. Install dependencies
Bash
composer install
npm install

3. Configure environment
Bash

cp .env.example .env
php artisan key:generate
4. Database Setup

This project uses SQLite with two main custom tables:

projects (id, title, description, category, project_url, timestamps)

messages (id, name, email, message, is_read, timestamps)

Plus the starter kit's users table for authentication.

To run the migrations and seed the demo account:

Bash
# Make sure the SQLite database file exists:
touch database/database.sqlite

php artisan migrate --seed
5. Build frontend assets & run the app
Bash
npm run build
# Or for local development:
composer run dev
Live Demo Owner Login
Login URL: /login (or click Admin Login in the navbar)

Email: admin@portfolio.test

Password: DemoPass123!

Note: Run php artisan migrate --seed during local setup so this demo account is created and email-verified automatically. To grant this account access to Manage Projects and Inbox, set PORTFOLIO_OWNER_EMAIL=admin@portfolio.test in your .env file (this is already configured on the live Render deployment).

Screenshots
Public Portfolio
Manage Projects (Admin Dashboard)
Inbox (Bonus Module)
Browser Checks
Add, edit, and delete a project: Added, updated, and deleted projects in Manage Projects; confirmed every change persisted and appeared on the public portfolio after refreshing.

Submit an invalid project: Submitted the form without a title; confirmed a validation error message appeared and no record was saved to the database.

Check owner access: Confirmed signed-out visitors are redirected to /login, and signed-in non-owners receive a 403 Access Denied response when attempting to access /projects or /inbox.

Check the layout: Tested both the public portfolio and admin dashboard at mobile (~375px) and desktop widths in both Light and Dark mode; layouts stack cleanly with no overlapping or cut-off buttons.
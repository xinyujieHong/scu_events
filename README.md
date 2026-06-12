# SCU Events

A campus event planner web app for Santa Clara University students. Built with Ruby on Rails for CSEN 164.

## Description

SCU Events lets SCU students discover, create, and register for campus events. Only @scu.edu email addresses can sign up.

## Main Features

- Browse and search upcoming campus events
- Filter by category (Social, Academic, Sports, Arts, Career, Community) or date
- Create, edit, and delete your own events
- Register / cancel registration for events
- See who else is attending
- Comment on events
- Admin users can manage categories and all content

## Models and Associations

- **User** — has_many events, registrations, comments
- **Event** — belongs_to user, category; has_many registrations, comments
- **Category** — has_many events
- **Registration** — belongs_to user, event (join table)
- **Comment** — belongs_to user, event

## How to Run

```bash
git clone <your-repo-url>
cd scu_events
bundle install
rails db:create db:migrate db:seed
rails server
```

Visit `http://localhost:3000`

## Sample Logins

**Admin:** admin@scu.edu / password123  
**User:** achen@scu.edu / password123

## Known Limitations

- No image uploads for events
- No email notifications
- Search is basic (LIKE query, not full-text)

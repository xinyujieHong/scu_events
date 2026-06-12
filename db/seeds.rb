# db/seeds.rb

# Clear existing data
Comment.destroy_all
Registration.destroy_all
Event.destroy_all
Category.destroy_all
User.destroy_all

# Categories
categories = ["Social", "Academic", "Sports", "Arts", "Career", "Community"].map do |name|
  Category.create!(name: name)
end

# Admin user
admin = User.create!(
  name: "Admin User",
  email: "admin@scu.edu",
  password: "password123",
  admin: true
)

# Regular users
users = [
  { name: "Alice Chen", email: "achen@scu.edu" },
  { name: "Bob Kim", email: "bkim@scu.edu" },
  { name: "Carmen Lopez", email: "clopez@scu.edu" },
  { name: "David Park", email: "dpark@scu.edu" },
  { name: "Emma Nguyen", email: "anguyen@scu.edu" }
].map do |attrs|
  User.create!(attrs.merge(password: "password123"))
end

# Events
events_data = [
  {
    title: "Spring Club Fair",
    description: "Check out all the clubs SCU has to offer! Come meet club leaders and sign up for the ones you're interested in.",
    location: "Benson Memorial Center",
    start_time: 2.days.from_now.change(hour: 11),
    end_time: 2.days.from_now.change(hour: 14),
    capacity: 200,
    category: categories[0],
    user: users[0]
  },
  {
    title: "Tech Talk: Intro to Machine Learning",
    description: "A beginner-friendly talk on machine learning basics hosted by the SCU CS Department.",
    location: "Sobrato Hall 203",
    start_time: 3.days.from_now.change(hour: 18),
    end_time: 3.days.from_now.change(hour: 19, min: 30),
    capacity: 60,
    category: categories[1],
    user: users[1]
  },
  {
    title: "Intramural Soccer Sign-Ups",
    description: "Form a team and join the intramural soccer league this semester!",
    location: "Steven's Soccer Field",
    start_time: 5.days.from_now.change(hour: 15),
    end_time: 5.days.from_now.change(hour: 16),
    capacity: 100,
    category: categories[2],
    user: users[2]
  },
  {
    title: "Acapella Showcase",
    description: "Come watch SCU's best acapella groups perform. Free admission!",
    location: "Louis B. Mayer Theatre",
    start_time: 7.days.from_now.change(hour: 19),
    end_time: 7.days.from_now.change(hour: 21),
    capacity: 150,
    category: categories[3],
    user: users[3]
  },
  {
    title: "Career Fair Prep Workshop",
    description: "Get your resume reviewed and practice your elevator pitch before the big career fair.",
    location: "Lucas Hall 210",
    start_time: 1.day.from_now.change(hour: 16),
    end_time: 1.day.from_now.change(hour: 17, min: 30),
    capacity: 30,
    category: categories[4],
    user: users[4]
  },
  {
    title: "Community Garden Workday",
    description: "Help maintain the campus community garden. Gloves and tools provided!",
    location: "SCU Community Garden",
    start_time: 4.days.from_now.change(hour: 9),
    end_time: 4.days.from_now.change(hour: 11),
    capacity: 20,
    category: categories[5],
    user: users[0]
  },
  {
    title: "End of Year Party",
    description: "Celebrate the end of the school year with food, games, and music!",
    location: "Mission Gardens",
    start_time: 14.days.from_now.change(hour: 17),
    end_time: 14.days.from_now.change(hour: 21),
    capacity: 300,
    category: categories[0],
    user: users[1]
  },
  {
    title: "Finals Study Session",
    description: "Group study session for all majors. Coffee provided.",
    location: "Orradre Library, 3rd Floor",
    start_time: 10.days.from_now.change(hour: 13),
    end_time: 10.days.from_now.change(hour: 18),
    capacity: 50,
    category: categories[1],
    user: users[2]
  }
]

events = events_data.map { |attrs| Event.create!(attrs) }

# Registrations
events.first(5).each do |event|
  users.sample(3).each do |user|
    Registration.find_or_create_by!(user: user, event: event)
  end
end

# Comments
comments_data = [
  { body: "So excited for this!", event: events[0], user: users[1] },
  { body: "Will there be food?", event: events[0], user: users[2] },
  { body: "I've been waiting for this all semester!", event: events[3], user: users[0] },
  { body: "Great event last year, can't wait!", event: events[6], user: users[3] },
  { body: "How many spots are left?", event: events[4], user: users[4] },
  { body: "Is this open to freshmen?", event: events[1], user: users[0] },
]

comments_data.each { |attrs| Comment.create!(attrs) }

puts "Seeded #{User.count} users, #{Event.count} events, #{Category.count} categories"
puts "Admin login: admin@scu.edu / password123"
puts "User login: achen@scu.edu / password123"

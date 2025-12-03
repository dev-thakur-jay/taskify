# frozen_string_literal: true
# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
# db/seeds.rb

puts "Clearing existing data..."
Comment.destroy_all
Task.destroy_all
Project.destroy_all
User.destroy_all

puts "Creating users..."
users = [
  User.create!(email: "alice@example.com", password: "password"),
  User.create!(email: "bob@example.com",   password: "password"),
  User.create!(email: "charlie@example.com", password: "password")
]

puts "Creating projects..."
projects = users.map do |user|
  Project.create!(
    title: "#{user.email.split('@').first.capitalize}'s Project",
    description: "A demo project for #{user.email}",
    start_date: Date.today,
    end_date: Date.today + 7.days,
    status: 0,
    user_id: user.id
  )
end

puts "Creating tasks..."
tasks = []
projects.each do |project|
  3.times do |i|
    tasks << Task.create!(
      title: "Task #{i + 1} for #{project.title}",
      content: "This is task #{i + 1} in #{project.title}.",
      status: 0,
      reporters_id: project.user_id,
      assignee_id: users.sample.id,
      project_id: project.id
    )
  end
end

puts "Creating comments..."
projects.each do |project|
  Comment.create!(
    body: "This is a comment on project #{project.title}.",
    commentable: project,
    user_id: users.sample.id
  )
end

tasks.each do |task|
  Comment.create!(
    body: "This is a comment on #{task.title}.",
    commentable: task,
    user_id: users.sample.id
  )
end

puts "Seeding finished!"
puts "Users: #{User.count}, Projects: #{Project.count}, Tasks: #{Task.count}, Comments: #{Comment.count}"


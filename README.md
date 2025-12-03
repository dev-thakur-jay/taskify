# Taskify

Taskify is a small project management app built with Ruby on Rails.
Users can create projects, add tasks inside those projects, and leave comments on both projects and tasks.

---

## Features

* User login and authentication (Devise)
* Create and manage projects
* Add tasks with assignee and reporter
* Comment on projects and tasks
* Basic status fields for projects and tasks

---

## Setup

```bash
git clone https://github.com/dev-thakur-jay/taskify.git
cd taskify
bundle install
rails db:create
rails db:migrate
rails db:seed
rails s
```

Open in browser:

```
http://localhost:3000
```

---

## Seed Data

The seed file creates:

* 3 sample users
* 1 project per user
* A few tasks inside each project
* A comment on each project and task

Run seeds with:

```
rails db:seed
```

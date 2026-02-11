# TaskFlow – AI Todo App with Priority Feature

Name: Rachel Thav
UMID: 32534607

---

## Overview

TaskFlow is a multi-user todo application built with Jac.
The application includes:

- Todo CRUD functionality
- AI-based category detection using an LLM
- AI meal planner with generated shopping lists
- User authentication
- Custom feature: Priority levels for todos

---

## Custom Feature: Priority Levels

I implemented priority levels (HIGH, MEDIUM, LOW) for each todo item.

### What the Feature Does

- Each new todo defaults to MEDIUM priority
- Priority is stored in the backend Todo node
- Priority is returned in ListTodos responses
- Priority persists across refresh
- Priority is displayed in the UI next to each task

---

## How the Feature Works

### Backend (main.jac)

1. Added a Priority enum:

enum Priority { HIGH, MEDIUM, LOW }

2. Updated the Todo node to include:

priority: Priority = Priority.MEDIUM;

3. Modified AddTodo walker to initialize priority when creating a new Todo.

4. Modified ListTodos walker to return priority in API responses so the frontend can display it.

---

## How to Install and Run

1. Install Jac (if not already installed).
2. Navigate to the project directory.
3. Run:

jac start main.jac

4. Open:

http://localhost:8000

---

## Repository Contents

- main.jac (backend logic + priority feature)
- frontend.cl.jac (UI structure)
- frontend.impl.jac (frontend logic)
- components/ (TodoItem, AuthForm, IngredientItem)
- styles.css

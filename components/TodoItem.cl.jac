"""Todo item component."""

def:pub TodoItem(todo: dict, onToggle: any, onDelete: any, onSetPriority: any) -> any {
    return
        <div className="todo-item">
            <input
                type="checkbox"
                checked={todo.completed}
                onChange={lambda -> None { onToggle(todo.id); }}
                className="todo-checkbox"
            />
            <span className={("todo-title-completed" if todo.completed else "todo-title")}>
                {todo.title}
            </span>

            {(
                <span className="category-badge">{todo.category}</span>
            ) if todo.category and todo.category != "other" else None}

            <select
                className="priority-select"
                value={todo.priority if todo.priority else "MEDIUM"}
                onChange={lambda e: any -> None { onSetPriority(todo.id, e.target.value); }}
                title="Priority"
            >
                <option value="HIGH">High</option>
                <option value="MEDIUM">Medium</option>
                <option value="LOW">Low</option>
            </select>

            <button
                onClick={lambda -> None { onDelete(todo.id); }}
                className="todo-delete-btn"
            >
                ×
            </button>
        </div>;
}

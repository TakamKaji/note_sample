from dataclasses import dataclass


@dataclass(frozen=True)
class TaskSummary:
    total: int
    done: int
    todo: int

    @property
    def completion_rate(self) -> float:
        """Return completion rate in percentage (0.0 to 100.0), rounded to 1 decimal place."""
        if self.total <= 0:
            return 0.0
        return round((self.done / self.total) * 100, 1)


def count_tasks(text: str) -> TaskSummary:
    """Count basic Markdown checklist items (`- [ ] ` and `- [x] `)."""
    done = 0
    todo = 0
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("- [x] "):
            done += 1
        elif stripped.startswith("- [ ] "):
            todo += 1
    return TaskSummary(total=done + todo, done=done, todo=todo)

from mdtodo import TaskSummary, count_tasks


def test_count_tasks_basic() -> None:
    sample = """# Sprint Tasks
- [x] Setup repository
- [ ] Add completion rate
- [x] Configure CI
"""
    assert count_tasks(sample) == TaskSummary(total=3, done=2, todo=1)


def test_count_tasks_empty() -> None:
    assert count_tasks("") == TaskSummary(total=0, done=0, todo=0)

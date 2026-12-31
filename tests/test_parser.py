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


def test_completion_rate_normal() -> None:
    summary = TaskSummary(total=3, done=2, todo=1)
    assert summary.completion_rate == 66.7


def test_completion_rate_zero_tasks() -> None:
    summary = TaskSummary(total=0, done=0, todo=0)
    assert summary.completion_rate == 0.0


def test_completion_rate_zero_done() -> None:
    summary = TaskSummary(total=4, done=0, todo=4)
    assert summary.completion_rate == 0.0


def test_completion_rate_full() -> None:
    summary = TaskSummary(total=3, done=3, todo=0)
    assert summary.completion_rate == 100.0

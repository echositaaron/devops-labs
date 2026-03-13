package com.devops.demo.service;

import com.devops.demo.model.Task;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicLong;

@Service
public class TaskService {
    private final List<Task> tasks = new ArrayList<>();
    private final AtomicLong idCounter = new AtomicLong(1);

    public TaskService() {
        tasks.add(new Task(idCounter.getAndIncrement(), "Setup CI/CD", "Configure CodePipeline", false, "HIGH"));
        tasks.add(new Task(idCounter.getAndIncrement(), "Create Tests", "Write unit tests", false, "MEDIUM"));
        tasks.add(new Task(idCounter.getAndIncrement(), "Documentation", "Update README", true, "LOW"));
    }

    public List<Task> getAllTasks() { return new ArrayList<>(tasks); }

    public Optional<Task> getTaskById(Long id) {
        return tasks.stream().filter(t -> t.getId().equals(id)).findFirst();
    }

    public Task createTask(Task task) {
        task.setId(idCounter.getAndIncrement());
        tasks.add(task);
        return task;
    }

    public boolean deleteTask(Long id) {
        return tasks.removeIf(t -> t.getId().equals(id));
    }
}

package mpovl.engine;

import java.util.ArrayList;
import java.util.List;

/** Virtual clock: delayed tasks run in timestamp order when runAll() is called. */
public final class SimScheduler implements WorkflowScheduler {
    private long now;
    private final List<Task> tasks = new ArrayList<Task>();

    public void postDelayed(Runnable runnable, long delayMs) {
        tasks.add(new Task(now + Math.max(0, delayMs), runnable));
    }

    public long now() {
        return now;
    }

    public void runAll() {
        int guard = 0;
        while (!tasks.isEmpty() && guard++ < 10000) {
            int best = 0;
            for (int i = 1; i < tasks.size(); i++) {
                if (tasks.get(i).at < tasks.get(best).at) best = i;
            }
            Task task = tasks.remove(best);
            now = Math.max(now, task.at);
            task.runnable.run();
        }
    }

    private static final class Task {
        final long at;
        final Runnable runnable;

        Task(long at, Runnable runnable) {
            this.at = at;
            this.runnable = runnable;
        }
    }
}

package mpovl.engine;

/** Abstraction over Handler/virtual time so the runner is testable on the JVM. */
public interface WorkflowScheduler {
    void postDelayed(Runnable runnable, long delayMs);

    long now();
}

package mpovl.engine;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

public final class HandlerScheduler implements WorkflowScheduler {
    private final Handler handler = new Handler(Looper.getMainLooper());

    public void postDelayed(Runnable runnable, long delayMs) {
        handler.postDelayed(runnable, Math.max(0, delayMs));
    }

    public long now() {
        return SystemClock.uptimeMillis();
    }
}

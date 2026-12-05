package mpovl.engine;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class WorkflowRunnerTest {

    private static Map<String, Object> json(String text) {
        return MpJson.obj(MpJson.parse(text));
    }

    private static WorkflowRunner runner(SimHost host, SimScheduler scheduler,
                                         Map<String, Object> vars) {
        return new WorkflowRunner(host, scheduler, vars);
    }

    private static int count(List<String> events, String prefix) {
        int n = 0;
        for (String event : events) {
            if (event.startsWith(prefix)) n++;
        }
        return n;
    }

    @Test
    public void jsonRoundTripAndHelpers() {
        Map<String, Object> value = json("{\"a\":[1,2,true,null,\"x\\n\\\"y\\\"\"],"
                + "\"b\":{\"c\":-3.5}}");
        assertEquals(1L, MpJson.arr(value.get("a")).get(0));
        assertEquals("x\n\"y\"", MpJson.arr(value.get("a")).get(4));
        assertEquals(-3.5, (Double) MpJson.obj(value.get("b")).get("c"), 0.0001);
        assertEquals(7L, MpJson.num(value, "missing", 7));
        assertTrue(MpJson.bool(value, "missing", true));
        String text = MpJson.stringify(value);
        assertEquals(1L, MpJson.arr(json(text).get("a")).get(0));
    }

    @Test
    public void variablesConditionsAndInterpolation() {
        SimHost host = new SimHost();
        SimScheduler scheduler = new SimScheduler();
        Map<String, Object> vars = new LinkedHashMap<String, Object>();
        WorkflowRunner runner = runner(host, scheduler, vars);
        runner.run(json("{\"guard\":{\"autoDismiss\":false},\"steps\":["
                + "{\"action\":\"set_var\",\"name\":\"n\",\"value\":\"1\"},"
                + "{\"action\":\"inc_var\",\"name\":\"n\",\"by\":\"1\"},"
                + "{\"action\":\"if\",\"condition\":{\"var\":\"n\",\"op\":\"eq\",\"value\":\"2\"},"
                + "\"then\":[{\"action\":\"toast\",\"text\":\"ok ${n}\"}],"
                + "\"else\":[{\"action\":\"toast\",\"text\":\"bad\"}]}]}"), "positive");
        scheduler.runAll();
        assertTrue(host.events.contains("toast: ok 2"));
        assertFalse(host.dismissed);
        assertEquals("2", String.valueOf(vars.get("n")));
    }

    @Test
    public void delaysRetryAndStop() {
        SimHost host = new SimHost();
        SimScheduler scheduler = new SimScheduler();
        Map<String, Object> vars = new LinkedHashMap<String, Object>();
        WorkflowRunner runner = runner(host, scheduler, vars);
        host.failNext = true;
        runner.run(json("{\"guard\":{\"autoDismiss\":false},\"steps\":["
                + "{\"action\":\"open_url\",\"target\":\"https://example.com\",\"retry\":1,"
                + "\"retryDelay\":50},"
                + "{\"action\":\"wait\",\"delay\":100},"
                + "{\"action\":\"toast\",\"text\":\"after\"},"
                + "{\"action\":\"stop\"},"
                + "{\"action\":\"toast\",\"text\":\"never\"}]}"), "positive");
        scheduler.runAll();
        assertEquals(2, count(host.events, "open_url:"));
        assertTrue(host.events.contains("toast: after"));
        assertFalse(host.events.contains("toast: never"));
        assertTrue(host.events.toString().contains("finish stopped"));
    }

    @Test
    public void debounceMaxRunsAndCooldown() {
        SimHost host = new SimHost();
        SimScheduler scheduler = new SimScheduler();
        Map<String, Object> vars = new LinkedHashMap<String, Object>();
        WorkflowRunner runner = runner(host, scheduler, vars);
        Map<String, Object> workflow = json("{\"guard\":{\"autoDismiss\":false,"
                + "\"debounce\":1000,\"maxRuns\":2},\"steps\":["
                + "{\"action\":\"toast\",\"text\":\"tap\"}]}");
        runner.run(workflow, "positive");
        runner.run(workflow, "positive");
        scheduler.runAll();
        assertEquals(1, count(host.events, "toast:"));
        scheduler.postDelayed(new Runnable() {
            public void run() {
            }
        }, 1500);
        scheduler.runAll();
        runner.run(workflow, "positive");
        scheduler.runAll();
        assertEquals(2, count(host.events, "toast:"));
        runner.run(workflow, "positive");
        scheduler.runAll();
        assertEquals(2, count(host.events, "toast:"));
    }

    @Test
    public void autoDismissAndQueue() {
        SimHost host = new SimHost();
        SimScheduler scheduler = new SimScheduler();
        Map<String, Object> vars = new LinkedHashMap<String, Object>();
        WorkflowRunner runner = runner(host, scheduler, vars);
        runner.run(json("{\"steps\":[{\"action\":\"toast\",\"text\":\"one\"}]}"), "positive");
        scheduler.runAll();
        assertTrue(host.dismissed);

        SimHost host2 = new SimHost();
        SimScheduler scheduler2 = new SimScheduler();
        WorkflowRunner runner2 = runner(host2, scheduler2, new LinkedHashMap<String, Object>());
        runner2.run(json("{\"guard\":{\"autoDismiss\":false},\"steps\":["
                + "{\"action\":\"wait\",\"delay\":100},{\"action\":\"toast\",\"text\":\"first\"}]}"),
                "positive");
        runner2.run(json("{\"guard\":{\"autoDismiss\":false,\"queue\":true},\"steps\":["
                + "{\"action\":\"toast\",\"text\":\"second\"}]}"), "negative");
        scheduler2.runAll();
        assertTrue(host2.events.contains("toast: first"));
        assertTrue(host2.events.contains("toast: second"));
    }

    @Test
    public void timeoutStopsLongWorkflow() {
        SimHost host = new SimHost();
        SimScheduler scheduler = new SimScheduler();
        WorkflowRunner runner = runner(host, scheduler, new LinkedHashMap<String, Object>());
        runner.run(json("{\"guard\":{\"autoDismiss\":false,\"timeout\":100},\"steps\":["
                + "{\"action\":\"wait\",\"delay\":1000},"
                + "{\"action\":\"toast\",\"text\":\"late\"}]}"), "positive");
        scheduler.runAll();
        assertFalse(host.events.contains("toast: late"));
        assertTrue(host.events.toString().contains("finish timeout"));
    }
}

package mpovl.engine;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import java.util.HashMap;
import java.util.Map;

import org.junit.Test;

public class ContentExprTest {

    private static Map<String, Object> vars() {
        Map<String, Object> vars = new HashMap<>();
        vars.put("price", 12.5);
        vars.put("qty", "4");
        vars.put("name", "Ada");
        vars.put("active", true);
        vars.put("empty", "");
        return vars;
    }

    @Test
    public void arithmeticAndVariables() {
        assertEquals("50", ContentExpr.text(ContentExpr.eval("price * qty", vars())));
        assertEquals("16.5", ContentExpr.text(ContentExpr.eval("price + qty", vars())));
        assertEquals("3.125", ContentExpr.text(ContentExpr.eval("price / qty", vars())));
        assertEquals("0.5", ContentExpr.text(ContentExpr.eval("price % 6", vars())));
        assertEquals("-12.5", ContentExpr.text(ContentExpr.eval("-price", vars())));
    }

    @Test
    public void logicAndComparison() {
        assertTrue(ContentExpr.truth(ContentExpr.eval("active && qty >= 4", vars())));
        assertFalse(ContentExpr.truth(ContentExpr.eval("active && qty > 10", vars())));
        assertTrue(ContentExpr.truth(ContentExpr.eval("!empty", vars())));
        assertTrue(ContentExpr.truth(ContentExpr.eval("name == 'Ada'", vars())));
        assertTrue(ContentExpr.truth(ContentExpr.eval("name != 'Bob'", vars())));
        assertTrue(ContentExpr.truth(ContentExpr.eval("active ? true : false", vars())));
    }

    @Test
    public void functionsAndStrings() {
        assertEquals("ADA", ContentExpr.text(ContentExpr.eval("upper(name)", vars())));
        assertEquals("5", ContentExpr.text(ContentExpr.eval("len(name) + 2", vars())));
        assertEquals("Ada!", ContentExpr.text(ContentExpr.eval("concat(name, '!')", vars())));
        assertEquals("yes", ContentExpr.text(ContentExpr.eval("if(active, 'yes', 'no')", vars())));
        assertEquals("4", ContentExpr.text(ContentExpr.eval("max(1, 4, 2)", vars())));
        assertEquals("2", ContentExpr.text(ContentExpr.eval("round(2.4)", vars())));
        assertTrue(ContentExpr.truth(ContentExpr.eval("contains(name, 'd')", vars())));
    }

    @Test
    public void malformedExpressionsFailClosed() {
        assertEquals("", ContentExpr.text(ContentExpr.eval("price *", vars())));
        assertEquals("", ContentExpr.text(ContentExpr.eval("unknown(", vars())));
        assertEquals("0", ContentExpr.text(ContentExpr.eval("1 / 0", vars())));
    }
}

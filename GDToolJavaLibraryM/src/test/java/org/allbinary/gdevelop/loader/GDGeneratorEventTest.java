package org.allbinary.gdevelop.loader;

import junit.framework.TestCase;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDGeneratorEventTest extends TestCase {
    public void testDisabledBranchesAreExcludedBeforeNumbering() throws Exception {
        final JSONObject first = new JSONObject().put("name","start");
        final JSONObject disabled = new JSONObject().put("disabled",true)
                .put("events",new JSONArray().put(new JSONObject().put("name","not reachable")));
        final JSONObject omitted = new JSONObject().put("disabled","true");
        final JSONObject last = new JSONObject().put("name","finish").put("disabled",false);
        final JSONObject group = new JSONObject().put("events",new JSONArray().put(omitted).put(last));
        final JSONObject owner = new JSONObject().put("events",new JSONArray().put(first).put(disabled).put(group));
        final JSONArray owners = new JSONArray().put(owner).put(new JSONObject());
        GDToAllBinaryGenerationTool.filterEventTrees(owners);
        assertEquals(2,owner.getJSONArray("events").length());
        assertSame(first,owner.getJSONArray("events").getJSONObject(0));
        assertSame(group,owner.getJSONArray("events").getJSONObject(1));
        assertEquals(1,group.getJSONArray("events").length());
        assertSame(last,group.getJSONArray("events").getJSONObject(0));
        GDToAllBinaryGenerationTool.filterEventTrees(owners);
        assertEquals(2,owner.getJSONArray("events").length());
    }
}

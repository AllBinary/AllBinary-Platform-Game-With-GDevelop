package org.allbinary.gdevelop.loader;

import junit.framework.TestCase;
import java.nio.charset.StandardCharsets;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDGeneratorEventTest extends TestCase {
    public void testOfflineExportRejectsUnreviewedBytesAndLeavesNormalInputAlone() throws Exception {
        GDPaths.init();
        final byte[] bytes = "{\"actions\":[{\"type\":{\"value\":\"LaunchFile\"}}]}".getBytes(StandardCharsets.UTF_8);
        final JSONObject normal = GDJSONPersistence.parse(bytes, "");
        assertEquals("LaunchFile", normal.getJSONArray("actions").getJSONObject(0).getJSONObject("type").getString("value"));
        try {
            GDJSONPersistence.parse(bytes, "0b942f5483a2dce2a7caf934758b33aa01bda79aaf7abcf383169e9a3725cf2b");
            fail("A known hash must never authorize a different input");
        } catch (final IllegalArgumentException expected) {
            assertEquals("Unreviewed offline project", expected.getMessage());
        }
    }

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

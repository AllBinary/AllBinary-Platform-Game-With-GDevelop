package org.allbinary.gdevelop.loader;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import junit.framework.TestCase;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDDialogueAssetsTest extends TestCase {
    private static JSONObject event(final String type, final String parameter) throws Exception {
        final JSONObject action = new JSONObject().put("type", new JSONObject().put("value", type))
                .put("parameters", new JSONArray().put("").put(parameter));
        final JSONObject key = new JSONObject().put("type", new JSONObject().put("value", "KeyReleased"));
        final JSONObject row = new JSONObject().put("conditions", new JSONArray().put(key))
                .put("actions", new JSONArray().put(action));
        final JSONObject layout = new JSONObject().put("events", new JSONArray().put(row));
        final JSONObject resource = new JSONObject().put("kind","json").put("file",parameter);
        return new JSONObject().put("layouts", new JSONArray().put(layout))
                .put("resources", new JSONObject().put("resources", new JSONArray().put(resource)));
    }

    public void testNoDialogueLeavesGameUnchanged() throws Exception {
        final JSONObject game = GDDialogueAssetsTest.event("PlaySound","sample.wav");
        final String before = game.toString();
        GDDialogueAssets.prepare(game, Paths.get("missing-resource-directory"));
        assertEquals(before,game.toString());
    }

    public void testOnlyNormalizedLocalFilenames() throws Exception {
        for (final String name : new String[]{"../outside.json","data:file.json","x\".json","folder/file.json"}) {
            final JSONObject game = GDDialogueAssetsTest.event("DialogueTree::LoadDialogueFromJsonFile",name);
            try {
                GDDialogueAssets.prepare(game,Paths.get("."));
                fail("Invalid resource was accepted");
            } catch (final IOException expected) {
                assertTrue(expected.getMessage().contains("normalized Yarn"));
            }
        }
    }

    public void testRejectPreexistingPayload() throws Exception {
        final JSONObject game = GDDialogueAssetsTest.event("DialogueTree::LoadDialogueFromJsonFile","a.json");
        game.put("gdLocalDialogue",new JSONArray());
        try {
            GDDialogueAssets.prepare(game,Paths.get("."));
            fail("Unexpected template data accepted");
        } catch (final IOException expected) {
            assertTrue(expected.getMessage().contains("Reserved"));
        }
    }
}

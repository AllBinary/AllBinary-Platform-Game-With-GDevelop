package org.allbinary.gdevelop.loader;

import junit.framework.TestCase;
import org.allbinary.util.BasicArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDOptionalLibrarySelectionTest extends TestCase {
    public void testNamedAdaptersAreOptionalAndIdempotent() throws Exception {
        final JSONObject properties = new JSONObject();
        final JSONObject game = new JSONObject().put("properties", properties);
        final GDOptionalLibrarySelection selection = GDOptionalLibrarySelection.getInstance();
        assertEquals(0,selection.process(game).size());
        final JSONArray names = new JSONArray();
        properties.put("gdGameLibraries",names);
        for (final String name : new String[]{"Jolt","PartialFromJolt","JBox2D","PartialFromBox2D",
                "Recast4j","PartialFromRecast","Spine","PartialFromSpine"}) {
            names.put(name);
        }
        names.put("Jolt");
        final BasicArrayList list = selection.process(game);
        assertEquals(8,list.size());
        for (int i = 0; i < list.size(); i++) {
            final GDOptionalLibrary library = (GDOptionalLibrary) list.get(i);
            assertEquals("GDGame" + names.getString(i) + "JavaLibrary",library.artifactId);
            assertEquals(library.artifactId + "M",library.folder);
        }
    }

    public void testProjectEditorIsNextToTheRootFolder() throws Exception {
        final JSONObject properties = new JSONObject().put("gdGameLibraries",new JSONArray().put("ProjectEditor"));
        final BasicArrayList list = GDOptionalLibrarySelection.getInstance().process(new JSONObject().put("properties",properties));
        assertEquals(1,list.size());
        final GDOptionalLibrary library = (GDOptionalLibrary) list.get(0);
        assertEquals("GDProjectEditorJavaLibrary",library.artifactId);
        assertEquals("../abgdeditor/GDProjectEditorJavaLibraryM",library.folder);
    }

    public void testUnrecognizedLibraryIsRejected() throws Exception {
        final JSONArray names = new JSONArray().put("../other");
        final JSONObject properties = new JSONObject().put("gdGameLibraries",names);
        try {
            GDOptionalLibrarySelection.getInstance().process(new JSONObject().put("properties",properties));
            fail("Unrecognized library accepted");
        } catch (final IllegalArgumentException expected) {
            assertTrue(expected.getMessage().contains("../other"));
        }
    }
}

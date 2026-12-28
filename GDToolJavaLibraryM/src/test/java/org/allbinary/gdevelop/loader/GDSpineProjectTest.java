package org.allbinary.gdevelop.loader;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import junit.framework.TestCase;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDSpineProjectTest extends TestCase {
    private static JSONObject resource(final String type, final String file) throws Exception {
        return new JSONObject().put("kind", type).put("file", file);
    }

    public void testMultiPageAndBinaryTransport() throws Exception {
        final Path directory = Files.createTempDirectory("atlas-test-");
        final byte[] data = new byte[20000];
        for (int i = 0; i < data.length; i++) { data[i] = (byte) i; }
        Files.write(directory.resolve("actor.skel"), data);
        final String atlas = "Hero Page.png\r\nsize: 128, 128\r\nbody\r\nbounds: 0,0,50,50\r\n\r\nHat.png\r\nsize: 16,16\r\n";
        Files.write(directory.resolve("actor.atlas"), atlas.getBytes(StandardCharsets.UTF_8));
        final JSONArray assets = new JSONArray();
        assets.put(GDSpineProjectTest.resource("spine","actor.skel"));
        assets.put(GDSpineProjectTest.resource("atlas","actor.atlas"));
        assets.put(GDSpineProjectTest.resource("image","hero_page.png"));
        assets.put(GDSpineProjectTest.resource("image","cap.png"));
        final JSONObject binding = new JSONObject().put("origin","skeleton")
                .put("pages",new JSONObject().put("Hat.png","cap.png"));
        final JSONObject actor = new JSONObject().put("name","Hero").put("type","Sprite")
                .put("gdSpine",binding).put("animations",new JSONArray());
        final JSONObject scene = new JSONObject().put("objects",new JSONArray().put(actor));
        final JSONObject game = new JSONObject().put("layouts",new JSONArray().put(scene))
                .put("properties",new JSONObject().put("gdGameLibraries",new JSONArray().put("Spine")))
                .put("resources",new JSONObject().put("resources",assets));
        GDSpineProject.prepare(game,directory);
        final JSONObject result = actor.getJSONObject("gdSkeleton");
        TestCase.assertTrue(result.getBoolean("binary"));
        TestCase.assertTrue(result.getBoolean("skeletonOrigin"));
        final JSONArray pages = result.getJSONArray("pages");
        TestCase.assertEquals(2,pages.length());
        TestCase.assertEquals("Hero\\040Page.png",pages.getJSONObject(0).getString("name"));
        TestCase.assertEquals("hero_page.png",pages.getJSONObject(0).getString("file"));
        TestCase.assertEquals("cap.png",pages.getJSONObject(1).getString("file"));
        final JSONArray chunks = result.getJSONArray("json");
        TestCase.assertTrue(chunks.length() > 1);
        final StringBuilder encoded = new StringBuilder();
        for (int i = 0; i < chunks.length(); i++) {
            final String part = chunks.getString(i);
            TestCase.assertTrue(part.length() < 65535);
            encoded.append(part);
        }
        int offset = 0;
        for (final byte value : data) {
            int decoded = encoded.charAt(offset++);
            if (decoded == '\\') {
                final boolean unicode = encoded.charAt(offset) == 'u';
                if (unicode) { offset++; }
                final int end = offset + (unicode ? 4 : 3);
                decoded = Integer.parseInt(encoded.substring(offset,end), unicode ? 16 : 8);
                offset = end;
            }
            TestCase.assertEquals(value & 255, decoded);
        }
        TestCase.assertEquals(encoded.length(), offset);
    }
}

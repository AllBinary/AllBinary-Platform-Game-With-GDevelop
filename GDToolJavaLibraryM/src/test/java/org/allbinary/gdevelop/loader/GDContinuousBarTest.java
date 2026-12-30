package org.allbinary.gdevelop.loader;

import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.charset.StandardCharsets;
import junit.framework.TestCase;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDContinuousBarTest extends TestCase {
    private static JSONObject find(final JSONArray objects, final String name) throws Exception {
        for (int index = 0; index < objects.length(); index++) {
            final JSONObject item = objects.getJSONObject(index);
            if (name.equals(item.getString("name"))) { return item; }
        }
        throw new IllegalArgumentException(name);
    }

    public void testDynamicMeterInSecondScene() throws Exception {
        final JSONObject style = new JSONObject().put("name", "Red Flat Bar")
                .put("areaMaxX", 224).put("areaMaxY", 34);
        final JSONObject extension = new JSONObject().put("name", "PanelSpriteContinuousBar")
                .put("eventsBasedObjects", new JSONArray().put(new JSONObject()
                        .put("name", "PanelSpriteContinuousBar").put("variants", new JSONArray().put(style))));
        final JSONObject settings = new JSONObject().put("MaxValue", 10).put("InitialValue", 0);
        final JSONObject bar = new JSONObject().put("name", "RedFlatBar").put("variant", "Red Flat Bar")
                .put("type", "PanelSpriteContinuousBar::PanelSpriteContinuousBar").put("content", settings);
        final JSONObject instance = new JSONObject().put("name", "RedFlatBar").put("width", 768).put("height", 28);
        final JSONObject fixture = new JSONObject().put("eventsFunctionsExtensions", new JSONArray().put(extension))
                .put("layouts", new JSONArray().put(new JSONObject()).put(new JSONObject()
                        .put("objects", new JSONArray().put(bar)).put("instances", new JSONArray().put(instance))));
        final String project = System.getProperty("gd.test.wave", "");
        final JSONObject game = project.isEmpty() ? fixture : new JSONObject(new String(Files.readAllBytes(Paths.get(project)), StandardCharsets.UTF_8));
        final JSONArray layouts = game.getJSONArray("layouts");
        final JSONObject scene = layouts.getJSONObject(1);
        final JSONObject meter = GDContinuousBarTest.find(scene.getJSONArray("objects"), "RedFlatBar");
        assertEquals("PanelSpriteContinuousBar::PanelSpriteContinuousBar", meter.getString("type"));
        final JSONObject owner = GDContinuousBarTest.find(game.getJSONArray("eventsFunctionsExtensions"), "PanelSpriteContinuousBar");
        final JSONObject definition = GDContinuousBarTest.find(owner.getJSONArray("eventsBasedObjects"), "PanelSpriteContinuousBar");
        final JSONObject skin = GDContinuousBarTest.find(definition.getJSONArray("variants"), meter.getString("variant"));
        assertEquals(224, skin.getInt("areaMaxX"));
        assertEquals("Red Flat Bar", meter.optString("variant"));
        final GDSliderVariants variants = new GDSliderVariants();
        variants.prepare(game);
        assertTrue(meter.getBoolean("gdContinuousBar"));
        assertEquals("PrimitiveDrawing::Drawer", meter.getString("type"));
        assertEquals(224, meter.getInt("gdBarWidth"));
        assertEquals(34, meter.getInt("gdBarHeight"));
        assertEquals(10, meter.getInt("gdBarMaximum"));
        assertEquals(0, meter.getInt("gdBarInitial"));
        assertFalse(meter.has("barMaximum"));
        final JSONObject placed = GDContinuousBarTest.find(scene.getJSONArray("instances"), "RedFlatBar");
        assertEquals(768, placed.getInt("width"));
        assertEquals(28, placed.getInt("height"));
        if (!project.isEmpty()) {
            final JSONArray menu = layouts.getJSONObject(0).getJSONArray("objects");
            for (final String name : new String[]{"Play", "SettingsLabel", "Quit", "Back"}) {
                final JSONObject label = GDContinuousBarTest.find(menu, name).getJSONObject("gdBitmap");
                assertFalse(label.getString("initial").isEmpty());
                assertTrue(label.getString("metrics").length() > 100);
            }
        }
    }
}

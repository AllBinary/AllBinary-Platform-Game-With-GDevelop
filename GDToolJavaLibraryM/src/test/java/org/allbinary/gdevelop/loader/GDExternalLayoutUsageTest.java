package org.allbinary.gdevelop.loader;

import junit.framework.TestCase;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDExternalLayoutUsageTest extends TestCase {
    public void testLinkedNumberedLevelsWithCycle() {
        final JSONObject game = new JSONObject();
        final JSONArray levels = new JSONArray();
        levels.put(this.placement("Level 1", "Cup").put("associatedLayout", "Play"));
        levels.put(this.placement("Level 2", "Cup").put("associatedLayout", "Level 2"));
        levels.put(this.placement("Level 3", "Unavailable"));
        levels.put(this.placement("Unrelated", "Cup"));
        game.put("externalLayouts", levels);
        game.put("objects", new JSONArray().put(new JSONObject().put("name", "Cup")));
        final JSONObject link = new JSONObject().put("type", "BuiltinCommonInstructions::Link").put("target", "Logic");
        final JSONObject nested = new JSONObject().put("type", "BuiltinCommonInstructions::Link").put("target", "Levels");
        final JSONObject load = new JSONObject().put("actions", new JSONArray().put(this.action("\"Level \" + CurrentLevel")));
        game.put("layouts", new JSONArray().put(new JSONObject().put("name", "Play").put("events", new JSONArray().put(link)))
                .put(new JSONObject().put("name", "Menu")));
        game.put("externalEvents", new JSONArray()
                .put(new JSONObject().put("name", "Logic").put("events", new JSONArray().put(nested)))
                .put(new JSONObject().put("name", "Levels").put("events", new JSONArray().put(link).put(load))));
        GDExternalLayoutUsage.prepare(game);
        GDExternalLayoutUsage.prepare(game);
        assertEquals(5, levels.length());
        assertEquals("Level 2", levels.getJSONObject(4).getString("name"));
        assertEquals("Play", levels.getJSONObject(4).getString("associatedLayout"));
    }

    private JSONObject placement(final String name, final String object) {
        final JSONObject external=new JSONObject();
        external.put("name",name);
        external.put("associatedLayout","Original");
        external.put("instances",new JSONArray().put(new JSONObject().put("name",object)));
        return external;
    }

    private JSONObject action(final String expression) {
        final JSONObject action=new JSONObject();
        action.put("type",new JSONObject().put("value","BuiltinExternalLayouts::CreateObjectsFromExternalLayout"));
        action.put("parameters",new JSONArray().put("").put(expression));
        return action;
    }

    public void testSceneLocalBindings() {
        final JSONObject game=new JSONObject();
        final JSONArray placements=new JSONArray();
        placements.put(this.placement("Bricks1","Block"));
        placements.put(this.placement("Bricks2","Missing"));
        placements.put(this.placement("Bonus","Coin"));
        placements.put(this.placement("Bonus2","Coin"));
        game.put("externalLayouts",placements);
        game.put("objects",new JSONArray().put(new JSONObject().put("name","Coin")));
        final JSONObject scene=new JSONObject().put("name","Physics");
        scene.put("objects",new JSONArray().put(new JSONObject().put("name","Block")));
        final JSONArray actions=new JSONArray().put(this.action("\"Bricks\" + ToString(Index)")).put(this.action("\"Bonus\""));
        final JSONObject group=new JSONObject().put("events",new JSONArray().put(new JSONObject().put("actions",actions)));
        scene.put("events",new JSONArray().put(group));
        game.put("layouts",new JSONArray().put(scene).put(new JSONObject().put("name","Menu")));
        GDExternalLayoutUsage.prepare(game);
        GDExternalLayoutUsage.prepare(game);
        assertEquals(6,placements.length());
        assertEquals("Original",placements.getJSONObject(0).getString("associatedLayout"));
        assertEquals("Physics",placements.getJSONObject(4).getString("associatedLayout"));
        assertEquals("Bricks1",placements.getJSONObject(4).getString("name"));
        assertEquals("Bonus",placements.getJSONObject(5).getString("name"));
        assertSame(placements.getJSONObject(0).getJSONArray("instances"),placements.getJSONObject(4).getJSONArray("instances"));
    }
}

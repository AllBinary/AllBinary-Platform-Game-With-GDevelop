package org.allbinary.gdevelop.loader;

import junit.framework.TestCase;
import org.allbinary.gdevelop.json.event.GDEvent;
import org.allbinary.gdevelop.json.event.builtin.GDEventFactory;
import org.json.JSONArray;
import org.json.JSONObject;

public final class GDForeignLinkTest extends TestCase {
    public void testInlineScriptIsMetadataOnly() {
        final String type = "BuiltinCommonInstructions::JsCode";
        final GDEvent event = GDEventFactory.getInstance().create(new JSONObject().put("type",type));
        TestCase.assertEquals(type,event.type);
        TestCase.assertEquals(GDEvent.class,event.getClass());
    }

    public void testLayoutLinksWhenNoExternalSheetExists() {
        final JSONObject standard = new JSONObject().put("type","BuiltinCommonInstructions::Standard");
        final JSONObject source = new JSONObject().put("name","Level 1").put("events",new JSONArray().put(standard));
        final JSONObject link = GDForeignLinkTest.link("Level 1",0);
        final JSONObject caller = new JSONObject().put("name","Level 2").put("events",new JSONArray().put(link));
        GDToAllBinaryGenerationTool.prepareExternalEventUsage(new JSONObject().put("layouts",new JSONArray().put(source).put(caller)));
        TestCase.assertEquals("BuiltinCommonInstructions::Group",link.getString("type"));
        TestCase.assertNotSame(standard,link.getJSONArray("events").getJSONObject(0));
    }

    public void testOnlyUnambiguousSceneGroupsMove() {
        final JSONObject enemy = new JSONObject().put("name","Enemy");
        final JSONObject hero = new JSONObject().put("name","Hero");
        final JSONObject common = new JSONObject().put("name","Common");
        final JSONObject menu = new JSONObject().put("objects",new JSONArray().put(hero));
        final JSONObject stage = new JSONObject().put("objects",new JSONArray().put(hero).put(enemy).put(common));
        final JSONArray groups = new JSONArray()
                .put(new JSONObject().put("name","Hazards").put("objects",new JSONArray().put(enemy)))
                .put(new JSONObject().put("name","Players").put("objects",new JSONArray().put(hero)))
                .put(new JSONObject().put("name","Mixed").put("objects",new JSONArray().put(common).put(enemy)));
        final JSONObject project = new JSONObject().put("layouts",new JSONArray().put(menu).put(stage))
                .put("objects",new JSONArray().put(common)).put("objectsGroups",groups);
        GDToAllBinaryGenerationTool.placeSceneGroups(project);
        TestCase.assertEquals("Hazards",stage.getJSONArray("objectsGroups").getJSONObject(0).getString("name"));
        TestCase.assertEquals(2,project.getJSONArray("objectsGroups").length());
        TestCase.assertFalse(menu.has("objectsGroups"));
    }

    private static JSONObject link(final String name, final int config) {
        return new JSONObject().put("type","BuiltinCommonInstructions::Link").put("target",name)
                .put("include",new JSONObject().put("includeConfig",config));
    }

    public void testOnlyCrossLayoutFullLinksExpandAndNestedTargetsUseCaller() throws Exception {
        final JSONObject standard=new JSONObject().put("type","BuiltinCommonInstructions::Standard");
        final JSONObject nested=new JSONObject().put("name","Inner").put("associatedLayout","Game")
                .put("events",new JSONArray().put(standard));
        final JSONObject sheet=new JSONObject().put("name","Shared").put("associatedLayout","Menu")
                .put("events",new JSONArray().put(GDForeignLinkTest.link("Inner",0)));
        final JSONObject local=GDForeignLinkTest.link("Shared",0);
        final JSONObject linked=GDForeignLinkTest.link("Shared",0);
        final JSONObject range=GDForeignLinkTest.link("Shared",2);
        final JSONObject menu=new JSONObject().put("name","Menu").put("events",new JSONArray().put(local));
        final JSONObject game=new JSONObject().put("name","Game").put("events",new JSONArray().put(linked).put(range));
        final JSONObject project=new JSONObject().put("layouts",new JSONArray().put(menu).put(game))
                .put("externalEvents",new JSONArray().put(sheet).put(nested));
        final JSONObject parsed = new JSONObject(project.toString());
        GDToAllBinaryGenerationTool.filterEventTrees(parsed.getJSONArray("layouts"));
        GDToAllBinaryGenerationTool.filterEventTrees(parsed.getJSONArray("externalEvents"));
        final JSONObject call = parsed.optJSONArray("layouts").getJSONObject(1).optJSONArray("events").getJSONObject(0);
        TestCase.assertEquals("BuiltinCommonInstructions::Link",call.optString("type"));
        TestCase.assertEquals("Shared",call.optString("target"));
        TestCase.assertEquals("0",call.getJSONObject("include").optString("includeConfig"));
        TestCase.assertEquals("Menu",parsed.optJSONArray("externalEvents").getJSONObject(0).optString("associatedLayout"));
        GDToAllBinaryGenerationTool.prepareExternalEventUsage(parsed);
        TestCase.assertEquals(parsed.toString(),"BuiltinCommonInstructions::Group",parsed.getJSONArray("layouts")
                .getJSONObject(1).getJSONArray("events").getJSONObject(0).getString("type"));
        GDToAllBinaryGenerationTool.prepareExternalEventUsage(project);
        TestCase.assertEquals("BuiltinCommonInstructions::Link",local.getString("type"));
        TestCase.assertEquals("BuiltinCommonInstructions::Group",linked.getString("type"));
        TestCase.assertEquals("Inner",linked.getJSONArray("events").getJSONObject(0).getString("target"));
        TestCase.assertEquals("BuiltinCommonInstructions::Group",sheet.getJSONArray("events").getJSONObject(0).getString("type"));
        TestCase.assertEquals("BuiltinCommonInstructions::Link",range.getString("type"));
    }
}

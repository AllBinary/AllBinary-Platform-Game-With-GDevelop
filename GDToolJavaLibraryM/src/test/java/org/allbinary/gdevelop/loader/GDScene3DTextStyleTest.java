package org.allbinary.gdevelop.loader;

import org.json.JSONArray;
import java.util.HashMap;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;
import junit.framework.Assert;
import junit.framework.TestCase;

public final class GDScene3DTextStyleTest extends TestCase {
    public void testWallSlidingOfflineSettingRejectsAnotherSingleActionProject() throws Exception {
        GDPaths.init();
        final byte[] different="{\"actions\":[{\"type\":{\"value\":\"LaunchFile\"}}]}".getBytes(StandardCharsets.UTF_8);
        try {
            GDJSONPersistence.parse(different,"c77e3b93af4c7701b43be541e3429f9c580ce867a55d2c6dd60fac7c66702f97");
            Assert.fail("An action count alone cannot authorize the offline export");
        } catch (final IllegalArgumentException expected) {
            Assert.assertEquals("Unreviewed offline project",expected.getMessage());
        }
    }

    public void testProjectedPhysicsSpriteRetainsInstanceDepthAndBehavior() {
        final JSONObject sprite=new JSONObject().put("image","wall.png");
        final JSONObject direction=new JSONObject().put("sprites",new JSONArray().put(sprite));
        final JSONObject animation=new JSONObject().put("directions",new JSONArray().put(direction));
        final JSONArray behaviors=new JSONArray().put(new JSONObject().put("type","Physics3D::Physics3DBehavior"));
        final JSONObject wall=new JSONObject().put("type","Sprite").put("name","Wall")
                .put("animations",new JSONArray().put(animation)).put("behaviors",behaviors);
        final HashMap<String,int[]> sizes=new HashMap<>();
        sizes.put("wall.png",new int[]{12,18});
        Assert.assertSame(wall,GDScene3DJavaGenerator.projectedBox(wall,new JSONObject(),sizes));
        wall.put("variables",new JSONArray().put(new JSONObject().put("name","ProjectionZ").put("value",-7))
                .put(new JSONObject().put("name","ProjectionDepth").put("value",100)));
        final JSONObject placement=new JSONObject().put("initialVariables",
                new JSONArray().put(new JSONObject().put("name","ProjectionDepth").put("value",300)));
        final JSONObject box=GDScene3DJavaGenerator.projectedBox(wall,placement,sizes);
        Assert.assertEquals("Scene3D::Cube3DObject",box.getString("type"));
        Assert.assertSame(behaviors,box.getJSONArray("behaviors"));
        Assert.assertEquals(300,box.getJSONObject("content").getInt("depth"));
        Assert.assertEquals(12,box.getJSONObject("content").getInt("width"));
        Assert.assertEquals(-7,placement.getInt("z"));
        Assert.assertEquals("Sprite",wall.getString("type"));
    }

    public void testNestedLegacyEventsKeepParametersAndExtensionNames() {
        final JSONObject begins = new JSONObject().put("value","DepartScene").put("inverted",true);
        final JSONObject camera = new JSONObject().put("value","CentreCamera");
        final JSONObject external = new JSONObject().put("value","Custom::MettreX");
        final JSONArray parameters = new JSONArray().put("").put("Crosshair");
        final JSONArray actions = new JSONArray().put(new JSONObject().put("type",camera).put("parameters",parameters))
                .put(new JSONObject().put("type",external));
        final JSONObject child = new JSONObject().put("actions",actions);
        final JSONObject root = new JSONObject().put("conditions",new JSONArray().put(new JSONObject().put("type",begins)))
                .put("events",new JSONArray().put(child));
        GDScene3DJavaGenerator.readLegacyInstructions(new JSONArray().put(root));
        Assert.assertTrue(begins.getBoolean("inverted"));
        Assert.assertEquals("SceneJustBegins",begins.getString("value"));
        Assert.assertEquals("CenterCameraOnObject",camera.getString("value"));
        Assert.assertEquals("Custom::MettreX",external.getString("value"));
        Assert.assertSame(parameters,actions.getJSONObject(0).getJSONArray("parameters"));
    }

    public void testLegacyLabelPreservesTextColorAndFontWithoutMutatingSource() {
        final JSONObject rgb = new JSONObject().put("r",15).put("g",40).put("b",255);
        final JSONObject label = new JSONObject().put("string","Targets Hit: 0")
                .put("color",rgb).put("characterSize",40).put("font","score.ttf").put("textAlignment","center");
        final JSONObject style = GDScene3DJavaGenerator.textStyle(label);
        Assert.assertEquals("Targets Hit: 0",style.getString("text"));
        Assert.assertEquals("15;40;255",style.getString("color"));
        Assert.assertEquals(40,style.getDouble("characterSize"),0);
        Assert.assertEquals("score.ttf",style.getString("font"));
        Assert.assertEquals("center",style.getString("textAlignment"));
        Assert.assertFalse(label.has("content"));
        Assert.assertSame(rgb,label.getJSONObject("color"));
    }

    public void testLegacyTimeLimitDefaultsToTheSystemFontAndLeftAlignment() {
        final JSONObject label = new JSONObject().put("string","00").put("characterSize",80)
                .put("color",new JSONObject().put("r",255).put("g",255).put("b",255));
        final JSONObject style = GDScene3DJavaGenerator.textStyle(label);
        Assert.assertEquals("00",style.getString("text"));
        Assert.assertEquals("",style.getString("font"));
        Assert.assertEquals("left",style.getString("textAlignment"));
    }

    public void testCurrentTextUsesContentEvenWhenOldPropertiesRemain() {
        final JSONObject content = new JSONObject().put("text","Current").put("color","0;5;6");
        final JSONObject label = new JSONObject().put("string","Old").put("content",content);
        Assert.assertSame(content,GDScene3DJavaGenerator.textStyle(label));
    }
}

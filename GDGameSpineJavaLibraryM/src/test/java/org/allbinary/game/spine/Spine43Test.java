package org.allbinary.game.spine;

import com.esotericsoftware.spine.Bone;
import junit.framework.TestCase;

public final class Spine43Test extends TestCase {
    private static final String HEADER = "{\"skeleton\":{\"spine\":\"4.3.0\"},";

    public void testPhysicsTranslationAndReset() {
        final String json = "{\"skeleton\":{\"spine\":\"4.3.0\",\"referenceScale\":8},"
                + "\"bones\":[{\"name\":\"root\"},{\"name\":\"tip\",\"parent\":\"root\",\"y\":5}],"
                + "\"constraints\":[{\"type\":\"physics\",\"name\":\"spring\",\"bone\":\"root\","
                + "\"x\":1,\"y\":1,\"fps\":8,\"strength\":0,\"damping\":1,\"wind\":1,\"gravity\":2}],"
                + "\"animations\":{\"play\":{\"physics\":{\"spring\":{\"reset\":[{\"time\":0.5},{\"time\":2}]}}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJson(json);
        animation.setAnimation("play", false);
        final Bone root = animation.getSkeleton().getRootBone();
        final Bone child = animation.getSkeleton().findBone("tip");
        // At each fixed-step boundary Spine renders the previous integrated offset.
        animation.advanceMillis(125);
        assertEquals(0f, root.getWorldX(), 0.00001f);
        animation.advanceMillis(125);
        assertEquals(0.125f, root.getWorldX(), 0.00001f);
        assertEquals(-0.25f, root.getWorldY(), 0.00001f);
        assertEquals(4.75f, child.getWorldY(), 0.00001f);
        animation.refreshPose();
        assertEquals(-0.25f, root.getWorldY(), 0.00001f);
        animation.advanceMillis(250);
        assertEquals(0f, root.getWorldY(), 0.00001f);
        animation.advanceMillis(125);
        animation.advanceMillis(125);
        assertEquals(-0.25f, root.getWorldY(), 0.00001f);
    }

    public void testGlobalPhysicsAndRotation() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"base\",\"length\":100}],"
                + "\"constraints\":[{\"type\":\"physics\",\"name\":\"swing\",\"bone\":\"base\","
                + "\"rotate\":1,\"gravityGlobal\":true,\"strength\":0,\"damping\":1}],"
                + "\"animations\":{\"move\":{\"physics\":{\"\":{\"gravity\":[{\"value\":1},{\"time\":1,\"value\":3}]}}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJson(json);
        animation.setAnimation("move", false);
        animation.advanceMillis(500);
        assertEquals(2f, animation.getSkeleton().getPhysicsConstraint(0).getGravity(), 0.0001f);
        assertTrue(animation.getSkeleton().getRootBone().getWorldRotationX() < -5f);
    }

    public void testAnimatedInheritance() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\",\"rotation\":90,\"scaleX\":3},"
                + "{\"name\":\"child\",\"parent\":\"root\",\"x\":5}],"
                + "\"animations\":{\"move\":{\"bones\":{\"child\":{\"inherit\":[{\"inherit\":\"noScale\"},"
                + "{\"time\":0.5,\"inherit\":\"onlyTranslation\"},{\"time\":1,\"inherit\":\"normal\"}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJson(json);
        player.setAnimation("move", false);
        final Bone child = player.getSkeleton().findBone("child");
        assertEquals(1f, child.getC(), 0.0001f);
        player.advanceMillis(500);
        assertEquals(1f, child.getA(), 0.0001f);
        assertEquals(15f, child.getWorldY(), 0.0001f);
        player.advanceMillis(500);
        assertEquals(3f, child.getC(), 0.0001f);
        assertEquals(3f, child.getWorldScaleX(), 0.0001f);
        assertEquals(1f, child.getWorldScaleY(), 0.0001f);
    }

    public void testStretchAndSoftness() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"},"
                + "{\"name\":\"upper\",\"parent\":\"root\",\"length\":5},"
                + "{\"name\":\"lower\",\"parent\":\"upper\",\"x\":5,\"length\":5},"
                + "{\"name\":\"target\",\"parent\":\"root\",\"x\":15}],"
                + "\"constraints\":[{\"name\":\"aim\",\"type\":\"ik\",\"bones\":[\"upper\",\"lower\"],"
                + "\"stretch\":true,\"scaleY\":\"uniform\",\"target\":\"target\"}],"
                + "\"animations\":{\"move\":{\"ik\":{\"aim\":[{\"stretch\":true},{\"time\":1,\"softness\":2}]}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJson(json);
        final Bone upper = animation.getSkeleton().findBone("upper");
        assertEquals(1.5f, upper.getA(), 0.00001f);
        assertEquals(1.5f, upper.getD(), 0.00001f);
        animation.setAnimation("move", false);
        animation.advanceMillis(1000);
        assertEquals(1f, upper.getA(), 0.00001f);
    }

    public void testFolderOrderPreservesOutsideSlots() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"base\"}],"
                + "\"slots\":[{\"name\":\"a\",\"bone\":\"base\",\"attachment\":\"a\"},"
                + "{\"name\":\"external\",\"bone\":\"base\",\"attachment\":\"e\"},"
                + "{\"name\":\"b\",\"bone\":\"base\",\"attachment\":\"b\"}],"
                + "\"skins\":[{\"name\":\"default\",\"attachments\":{\"a\":{\"a\":{}},"
                + "\"external\":{\"e\":{}},\"b\":{\"b\":{}}}}],"
                + "\"animations\":{\"swap\":{\"drawOrderFolder\":[{\"slots\":[\"a\",\"b\"],\"keys\":["
                + "{\"time\":0.2,\"offsets\":[{\"slot\":\"a\",\"offset\":1}]},{\"time\":1}]}]}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJson(json);
        player.setAnimation("swap", false);
        assertEquals("a", player.getDraw(0).getName());
        player.update(0.5f);
        assertEquals("b", player.getDraw(0).getName());
        assertEquals("external", player.getDraw(1).getSlotName());
        assertEquals("a", player.getDraw(2).getName());
        player.update(0.5f);
        assertEquals("a", player.getDraw(0).getName());
        assertEquals("external", player.getDraw(1).getSlotName());
    }

    public void testSliderTimeAndMix() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"}],"
                + "\"constraints\":[{\"name\":\"slide\",\"type\":\"slider\",\"animation\":\"move\"}],"
                + "\"animations\":{\"move\":{\"bones\":{\"root\":{\"translatex\":[{},"
                + "{\"time\":1,\"value\":20}]}}},\"master\":{\"slider\":{\"slide\":{"
                + "\"time\":[{\"value\":0},{\"time\":1,\"value\":1}],"
                + "\"mix\":[{\"value\":0},{\"time\":1,\"value\":1}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJson(json);
        assertTrue(player.setAnimation("master", false));
        player.advanceMillis(500);
        assertEquals(5f, player.getSkeleton().getRootBone().getWorldX(), 0.001f);
        player.advanceMillis(250);
        assertEquals(11.25f, player.getSkeleton().getRootBone().getWorldX(), 0.001f);
        player.advanceMillis(250);
        assertEquals(20f, player.getSkeleton().getRootBone().getWorldX(), 0.001f);
    }

    public void testBoneDrivenSliderAndShear() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"source\",\"x\":2},{\"name\":\"child\","
                + "\"parent\":\"source\",\"shearY\":5}],\"constraints\":[{\"name\":\"bend\",\"type\":\"slider\","
                + "\"animation\":\"pose\",\"bone\":\"source\",\"property\":\"x\",\"local\":true,\"from\":2,\"scale\":0.1}],"
                + "\"animations\":{\"pose\":{\"bones\":{\"child\":{\"sheary\":[{},{\"time\":1,\"value\":50}]}}},"
                + "\"master\":{\"bones\":{\"source\":{\"translatex\":[{},{\"time\":1,\"value\":10}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJson(json);
        player.setAnimation("master", false);
        player.update(0.5f);
        final Bone child = player.getSkeleton().findBone("child");
        assertEquals(30f, child.getShearY(), 0.001f);
        assertEquals(-0.5f, child.getB(), 0.001f);
        assertEquals(0.8660254f, child.getD(), 0.001f);
    }

    public void testIkAnimatedMixWithLateTarget() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"},"
                + "{\"name\":\"arm\",\"parent\":\"root\",\"length\":10},"
                + "{\"name\":\"target\",\"parent\":\"root\",\"y\":10}],"
                + "\"constraints\":[{\"name\":\"point\",\"type\":\"ik\",\"bones\":[\"arm\"],\"target\":\"target\"}],"
                + "\"animations\":{\"reach\":{\"ik\":{\"point\":[{\"mix\":0},{\"time\":1,\"mix\":1}]}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJson(json);
        final Bone arm = player.getSkeleton().findBone("arm");
        assertEquals(90f, arm.getWorldRotationX(), 0.001f);
        player.setAnimation("reach", false);
        assertEquals(0f, arm.getWorldRotationX(), 0.001f);
        player.advanceMillis(500);
        assertEquals(45f, arm.getWorldRotationX(), 0.001f);
        player.advanceMillis(500);
        assertEquals(90f, arm.getWorldRotationX(), 0.001f);
    }
}

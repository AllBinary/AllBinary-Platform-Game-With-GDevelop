package org.allbinary.game.spine;

import com.esotericsoftware.spine.Bone;
import com.esotericsoftware.spine.AnimationState;
import com.esotericsoftware.spine.Event;
import junit.framework.TestCase;

public final class Spine43Test extends TestCase {
    private static final String HEADER = "{\"skeleton\":{\"spine\":\"4.3.0\"},";

    private static GDSpineAnimation layers() {
        return GDSpineAnimation.readJsonWithoutAtlas(Spine43Test.HEADER
                + "\"bones\":[{\"name\":\"root\",\"x\":2},{\"name\":\"child\",\"parent\":\"root\"}],"
                + "\"animations\":{\"base\":{\"bones\":{\"root\":{\"translate\":[{\"x\":4,\"y\":6},{\"time\":1,\"x\":8,\"y\":10}]}}},"
                + "\"wave\":{\"bones\":{\"root\":{\"translatex\":[{\"value\":20},{\"time\":1,\"value\":20}]},"
                + "\"child\":{\"rotate\":[{\"value\":90},{\"time\":1,\"value\":90}]}}},"
                + "\"idle\":{\"bones\":{\"root\":{\"translatey\":[{\"value\":16},{\"time\":1,\"value\":16}]}}}}}");
    }

    public void testSparseLayerAndAdditivePlayback() {
        final GDSpineAnimation player = Spine43Test.layers();
        final Bone root = player.getSkeleton().getRootBone();
        assertTrue(player.setAnimationLooping("base", false));
        assertTrue(player.setTrack(3, "wave", true, 0.5f, false));
        assertEquals(14f, root.getX(), 0.001f);
        assertEquals(6f, root.getY(), 0.001f);
        player.advanceMillis(500);
        assertEquals(15f, root.getX(), 0.001f);
        assertEquals(45f, player.getSkeleton().findBone("child").getRotation(), 0.001f);
        assertTrue(player.setTrack(3, "wave", true, 0.5f, true));
        assertEquals(18f, root.getX(), 0.001f);
        assertEquals(0.5f, player.getTrackTime(3), 0f);
        player.getState().getCurrent(3).setTimeScale(0.5f);
        player.advanceMillis(500);
        assertEquals(20f, root.getX(), 0.001f);
        assertEquals(0.75f, player.getTrackTime(3), 0.001f);
        player.advanceMillis(500);
        assertEquals(20f, root.getX(), 0.001f);
        assertTrue(player.isPlaying());
        player.clearTrack(3);
        assertFalse(player.isPlaying());
        assertEquals(10f, root.getX(), 0.001f);
        assertEquals(0f, player.getSkeleton().findBone("child").getRotation(), 0.001f);
    }

    public void testMixReleasesUnkeyedChannels() {
        final GDSpineAnimation player = Spine43Test.layers();
        player.setAnimationLooping("base", true);
        player.setTrack(1, "wave", true, 0.5f, false);
        player.setMix("wave", "idle", 1f);
        player.setTrack(1, "idle", true, 0.75f, false);
        final Bone root = player.getSkeleton().getRootBone();
        final Bone child = player.getSkeleton().findBone("child");
        assertEquals(14f, root.getX(), 0.001f);
        player.advanceMillis(500);
        assertEquals(11.5f, root.getX(), 0.001f);
        assertEquals(11f, root.getY(), 0.001f);
        assertEquals(22.5f, child.getRotation(), 0.001f);
        player.advanceMillis(500);
        assertEquals(6f, root.getX(), 0.001f);
        assertEquals(13.5f, root.getY(), 0.001f);
        assertEquals(0f, child.getRotation(), 0.001f);
    }

    public void testQueueKeepsOvershootAndMixProgress() {
        final GDSpineAnimation player = Spine43Test.layers();
        player.setAnimationLooping("base", false);
        player.setMix("base", "wave", 0.5f);
        final AnimationState.TrackEntry next = player.addAnimation(0, "wave", false, 0f);
        assertEquals(0.5f, next.getDelay(), 0f);
        player.advanceMillis(750);
        assertEquals("wave", player.getAnimationName());
        assertEquals(0.25f, player.getTime(), 0.001f);
        assertEquals(0.25f, next.getMixTime(), 0.001f);
        assertEquals(15.5f, player.getSkeleton().getRootBone().getX(), 0.001f);
        player.advanceMillis(250);
        assertEquals(22f, player.getSkeleton().getRootBone().getX(), 0.001f);
        player.restart();
        assertEquals(0f, player.getTime(), 0f);
    }

    public void testQueueCrossesMultipleBoundariesWithEvents() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"}],\"events\":{\"cue\":{}},"
                + "\"animations\":{\"first\":{\"events\":[{\"time\":0.5,\"name\":\"cue\",\"int\":1}]},"
                + "\"second\":{\"events\":[{\"time\":0.5,\"name\":\"cue\",\"int\":2}]},"
                + "\"last\":{\"events\":[{\"time\":0.25,\"name\":\"cue\",\"int\":3}]}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        final StringBuilder notifications = new StringBuilder();
        player.getState().addListener(new AnimationState.AnimationStateAdapter() {
            @Override
            public void event(final int index, final Event value) { notifications.append(value.getInt()); }
            @Override
            public void start(final int index) { notifications.append('S'); }
            @Override
            public void complete(final int index, final int count) { notifications.append('C'); }
            @Override
            public void end(final int index) { notifications.append('E'); }
        });
        player.setAnimationLooping("first", false);
        player.addAnimation(0, "second", false, 0f);
        player.addAnimation(0, "last", false, 0f);
        player.advanceMillis(1250);
        assertEquals("last", player.getAnimationName());
        assertEquals(3, player.getEvents().size());
        assertEquals("S1CES2CES3C", notifications.toString());
        assertFalse(player.isPlaying());
    }

    public void testMixColorsAndPhysicsWhileSwitchingAttachment() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"}],"
                + "\"slots\":[{\"name\":\"badge\",\"bone\":\"root\",\"attachment\":\"a\"}],"
                + "\"skins\":[{\"name\":\"default\",\"attachments\":{\"badge\":{\"a\":{\"width\":2,\"height\":2},"
                + "\"b\":{\"width\":4,\"height\":4}}}}],"
                + "\"constraints\":[{\"name\":\"swing\",\"type\":\"physics\",\"bone\":\"root\"}],"
                + "\"animations\":{\"red\":{\"slots\":{\"badge\":{\"rgba\":[{\"color\":\"ff0000ff\"}]}},"
                + "\"physics\":{\"swing\":{\"gravity\":[{\"value\":2}]}}},"
                + "\"blue\":{\"slots\":{\"badge\":{\"rgba\":[{\"color\":\"0000ffff\"}],\"attachment\":[{\"name\":\"b\"}]}},"
                + "\"physics\":{\"swing\":{\"gravity\":[{\"value\":6}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setMix("red", "blue", 1f);
        player.setAnimationLooping("red", false);
        player.setAnimationLooping("blue", false);
        assertEquals("a", player.getDraw(0).getName());
        player.advanceMillis(500);
        assertEquals("b", player.getDraw(0).getName());
        assertEquals(0xff800080, player.getDraw(0).getTint());
        assertEquals(4f, player.getSkeleton().getPhysicsConstraint(0).getGravity(), 0.001f);
        player.advanceMillis(500);
        assertEquals(0xff0000ff, player.getDraw(0).getTint());
        assertEquals(6f, player.getSkeleton().getPhysicsConstraint(0).getGravity(), 0.001f);
        assertFalse(player.isPlaying());
    }

    public void testNestedSliderChainAndFeedbackDoNotRecurse() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"}],"
                + "\"constraints\":[{\"name\":\"outer\",\"type\":\"slider\",\"animation\":\"middle\"},"
                + "{\"name\":\"inner\",\"type\":\"slider\",\"animation\":\"pose\",\"mix\":0}],"
                + "\"animations\":{\"master\":{\"slider\":{\"outer\":{\"time\":[{\"value\":0},{\"time\":1,\"value\":1}]}}},"
                + "\"middle\":{\"slider\":{\"inner\":{\"time\":[{\"value\":0},{\"time\":1,\"value\":1}],"
                + "\"mix\":[{\"value\":0},{\"time\":1,\"value\":1}]}}},"
                + "\"pose\":{\"bones\":{\"root\":{\"translatex\":[{},{\"time\":1,\"value\":20}]}},"
                + "\"slider\":{\"outer\":{\"time\":[{\"value\":1}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setAnimationLooping("master", false);
        player.advanceMillis(500);
        assertEquals(5f, player.getSkeleton().getRootBone().getWorldX(), 0.001f);
        player.refreshPose();
        assertEquals(5f, player.getSkeleton().getRootBone().getWorldX(), 0.001f);
        player.advanceMillis(500);
        assertEquals(20f, player.getSkeleton().getRootBone().getWorldX(), 0.001f);
    }

    public void testSkippedLoopEvents() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"base\"}],"
                + "\"events\":{\"cue\":{\"audio\":\"cue.wav\",\"volume\":0.75,\"balance\":-0.5}},"
                + "\"animations\":{\"play\":{\"events\":[{\"name\":\"cue\",\"int\":0},{\"time\":0.5,\"name\":\"cue\",\"int\":1},"
                + "{\"time\":0.5,\"name\":\"cue\",\"int\":2,\"balance\":0.25},{\"time\":1,\"name\":\"cue\",\"int\":3}]}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setAnimation("play");
        assertEquals(1, player.getEvents().size());
        player.advanceMillis(3500);
        assertEquals(14, player.getEvents().size());
        for (int i = 0; i < player.getEvents().size(); i++) {
            final Event cue = (Event) player.getEvents().get(i);
            assertEquals((i + 1) % 4, cue.getInt());
            assertEquals("cue.wav", cue.getData().getAudioPath());
            assertEquals(0.75f, cue.getVolume(), 0.00001f);
            assertEquals(cue.getInt() == 2 ? 0.25f : -0.5f, cue.getBalance(), 0.00001f);
        }
        assertFalse(player.wereEventsTruncated());
        player.advanceMillis(500);
        assertEquals(2, player.getEvents().size());
        assertEquals(3, ((Event) player.getEvents().get(0)).getInt());
        assertEquals(0, ((Event) player.getEvents().get(1)).getInt());
        player.advanceMillis(0);
        assertEquals(0, player.getEvents().size());
    }

    public void testSkinRequiredBonesAndConstraints() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"},{\"name\":\"upper\",\"parent\":\"root\",\"skin\":true},"
                + "{\"name\":\"lower\",\"parent\":\"upper\",\"skin\":true},{\"name\":\"source\",\"parent\":\"root\",\"x\":6}],"
                + "\"slots\":[{\"name\":\"face\",\"bone\":\"lower\",\"attachment\":\"badge\"}],"
                + "\"constraints\":[{\"name\":\"follow\",\"type\":\"transform\",\"skin\":true,\"source\":\"source\","
                + "\"bones\":[\"upper\"],\"properties\":{\"x\":{\"to\":{\"x\":{}}}}}],"
                + "\"skins\":[{\"name\":\"default\",\"attachments\":{\"face\":{\"badge\":{\"width\":1,\"height\":1}}}},"
                + "{\"name\":\"worn\",\"bones\":[\"lower\"],\"transform\":[\"follow\"]},{\"name\":\"loose\",\"bones\":[\"lower\"]}]}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        final Bone lower = player.getSkeleton().findBone("lower");
        assertFalse(lower.isActive());
        assertEquals(0, player.getDrawCount());
        assertTrue(player.setSkin("worn"));
        assertTrue(lower.getParent().isActive());
        assertTrue(lower.isActive());
        assertEquals(1, player.getDrawCount());
        assertEquals(6f, lower.getWorldX(), 0.001f);
        assertTrue(player.setSkin("loose"));
        assertEquals(0f, lower.getWorldX(), 0.001f);
        assertTrue(player.setSkin("default"));
        assertFalse(lower.isActive());
        assertEquals(0, player.getDrawCount());
    }

    public void testSkinEnabledPhysicsAndInactiveSource() {
        final String json = "{\"skeleton\":{\"spine\":\"4.3.0\",\"referenceScale\":8},"
                + "\"bones\":[{\"name\":\"root\"},{\"name\":\"arm\",\"parent\":\"root\"},"
                + "{\"name\":\"goal\",\"parent\":\"root\",\"skin\":true,\"y\":4}],"
                + "\"constraints\":[{\"type\":\"physics\",\"skin\":true,\"name\":\"spring\",\"bone\":\"root\","
                + "\"x\":1,\"fps\":8,\"strength\":0,\"wind\":1,\"damping\":1},"
                + "{\"name\":\"aim\",\"type\":\"ik\",\"target\":\"goal\",\"bones\":[\"arm\"]}],"
                + "\"skins\":[{\"name\":\"on\",\"physics\":[\"spring\"],\"bones\":[\"goal\"]},{\"name\":\"off\"}],"
                + "\"animations\":{\"play\":{\"bones\":{\"root\":{\"rotate\":[{},{\"time\":2}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setAnimationLooping("play", false);
        final Bone arm = player.getSkeleton().findBone("arm");
        player.advanceMillis(250);
        assertEquals(0f, arm.getWorldRotationX(), 0.001f);
        player.setSkin("on");
        player.advanceMillis(125);
        player.advanceMillis(125);
        assertEquals(90f, arm.getWorldRotationX(), 0.001f);
        assertEquals(0.125f, arm.getWorldX(), 0.001f);
        player.setSkin("off");
        assertEquals(0f, arm.getWorldX(), 0.001f);
        assertEquals(0f, arm.getWorldRotationX(), 0.001f);
    }

    public void testSliderUsesPrecedingTransformAndSkin() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"},{\"name\":\"control\",\"parent\":\"root\",\"x\":5},"
                + "{\"name\":\"handle\",\"parent\":\"root\"},{\"name\":\"output\",\"parent\":\"root\"}],"
                + "\"constraints\":[{\"name\":\"position\",\"type\":\"transform\",\"source\":\"control\","
                + "\"bones\":[\"handle\"],\"properties\":{\"x\":{\"to\":{\"x\":{}}}}},"
                + "{\"name\":\"slide\",\"type\":\"slider\",\"animation\":\"sample\",\"skin\":true,"
                + "\"bone\":\"handle\",\"property\":\"x\",\"scale\":0.1,\"additive\":true}],"
                + "\"skins\":[{\"name\":\"on\",\"slider\":[\"slide\"]},{\"name\":\"off\"}],"
                + "\"animations\":{\"sample\":{\"bones\":{\"output\":{\"translatey\":[{},{\"time\":1,\"value\":8}]}}},"
                + "\"master\":{\"bones\":{\"control\":{\"translatex\":[{},{\"time\":1,\"value\":4}]}}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJsonWithoutAtlas(json);
        final Bone output = animation.getSkeleton().findBone("output");
        animation.setAnimationLooping("master", false);
        assertEquals(0f, output.getWorldY(), 0.001f);
        animation.setSkin("on");
        assertEquals(4f, output.getWorldY(), 0.001f);
        animation.advanceMillis(500);
        assertEquals(5.6f, output.getWorldY(), 0.001f);
        animation.refreshPose();
        assertEquals(5.6f, output.getWorldY(), 0.001f);
        animation.setSkin("off");
        assertEquals(0f, output.getWorldY(), 0.001f);
    }

    public void testTransformBeforeIk() {
        final String prefix = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\"},{\"name\":\"arm\",\"parent\":\"root\"},"
                + "{\"name\":\"tip\",\"parent\":\"arm\",\"x\":3},{\"name\":\"goal\",\"parent\":\"root\",\"x\":5},"
                + "{\"name\":\"control\",\"parent\":\"root\",\"y\":5}],\"constraints\":[";
        final String move = "{\"name\":\"move\",\"type\":\"transform\",\"source\":\"control\",\"bones\":[\"goal\"],"
                + "\"properties\":{\"x\":{\"to\":{\"x\":{}}},\"y\":{\"to\":{\"y\":{}}}}}";
        final String ik = "{\"name\":\"arm-ik\",\"type\":\"ik\",\"target\":\"goal\",\"bones\":[\"arm\"]}";
        final GDSpineAnimation moved = GDSpineAnimation.readJsonWithoutAtlas(prefix + move + "," + ik + "]}");
        final GDSpineAnimation original = GDSpineAnimation.readJsonWithoutAtlas(prefix + ik + "," + move + "]}");
        assertEquals(3f, moved.getSkeleton().findBone("tip").getWorldY(), 0.001f);
        assertEquals(0f, original.getSkeleton().findBone("tip").getWorldY(), 0.001f);
    }

    public void testPhysicsTranslationAndReset() {
        final String json = "{\"skeleton\":{\"spine\":\"4.3.0\",\"referenceScale\":8},"
                + "\"bones\":[{\"name\":\"root\"},{\"name\":\"tip\",\"parent\":\"root\",\"y\":5}],"
                + "\"constraints\":[{\"type\":\"physics\",\"name\":\"spring\",\"bone\":\"root\","
                + "\"x\":1,\"y\":1,\"fps\":8,\"strength\":0,\"damping\":1,\"wind\":1,\"gravity\":2}],"
                + "\"animations\":{\"play\":{\"physics\":{\"spring\":{\"reset\":[{\"time\":0.5},{\"time\":2}]}}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJsonWithoutAtlas(json);
        animation.setAnimationLooping("play", false);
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
        final GDSpineAnimation animation = GDSpineAnimation.readJsonWithoutAtlas(json);
        animation.setAnimationLooping("move", false);
        animation.advanceMillis(500);
        assertEquals(2f, animation.getSkeleton().getPhysicsConstraint(0).getGravity(), 0.0001f);
        assertTrue(animation.getSkeleton().getRootBone().getWorldRotationX() < -5f);
    }

    public void testAnimatedInheritance() {
        final String json = Spine43Test.HEADER + "\"bones\":[{\"name\":\"root\",\"rotation\":90,\"scaleX\":3},"
                + "{\"name\":\"child\",\"parent\":\"root\",\"x\":5}],"
                + "\"animations\":{\"move\":{\"bones\":{\"child\":{\"inherit\":[{\"inherit\":\"noScale\"},"
                + "{\"time\":0.5,\"inherit\":\"onlyTranslation\"},{\"time\":1,\"inherit\":\"normal\"}]}}}}}";
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setAnimationLooping("move", false);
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
        final GDSpineAnimation animation = GDSpineAnimation.readJsonWithoutAtlas(json);
        final Bone upper = animation.getSkeleton().findBone("upper");
        assertEquals(1.5f, upper.getA(), 0.00001f);
        assertEquals(1.5f, upper.getD(), 0.00001f);
        animation.setAnimationLooping("move", false);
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
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setAnimationLooping("swap", false);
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
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        assertTrue(player.setAnimationLooping("master", false));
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
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        player.setAnimationLooping("master", false);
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
        final GDSpineAnimation player = GDSpineAnimation.readJsonWithoutAtlas(json);
        final Bone arm = player.getSkeleton().findBone("arm");
        assertEquals(90f, arm.getWorldRotationX(), 0.001f);
        player.setAnimationLooping("reach", false);
        assertEquals(0f, arm.getWorldRotationX(), 0.001f);
        player.advanceMillis(500);
        assertEquals(45f, arm.getWorldRotationX(), 0.001f);
        player.advanceMillis(500);
        assertEquals(90f, arm.getWorldRotationX(), 0.001f);
    }
}

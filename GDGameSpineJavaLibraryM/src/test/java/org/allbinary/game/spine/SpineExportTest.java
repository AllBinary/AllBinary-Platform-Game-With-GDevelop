package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import com.esotericsoftware.spine.Event;
import com.esotericsoftware.spine.SpineDrawPart;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import junit.framework.TestCase;
import junit.framework.TestSuite;

/** Synthetic edge cases always run. Point gd.spine.examples at the sanitized examples to run real exports too. */
public final class SpineExportTest extends TestCase {
    public SpineExportTest(final String name) { super(name); }

    public static TestSuite suite() {
        final TestSuite suite = new TestSuite();
        suite.addTest(new SpineExportTest("testSequence"));
        suite.addTest(new SpineExportTest("testDeformAndRotation"));
        suite.addTest(new SpineExportTest("testMalformedExport"));
        if (!System.getProperty("gd.spine.examples", "").isEmpty()) {
            suite.addTest(new SpineExportTest("testMusicJukebox"));
            suite.addTest(new SpineExportTest("testCalcopus"));
            suite.addTest(new SpineExportTest("testCalcopusLayers"));
        }
        if (!System.getProperty("gd.spine.upstream", "").isEmpty()) {
            suite.addTest(new SpineExportTest("testSpineboy"));
            suite.addTest(new SpineExportTest("testGoblins"));
            suite.addTest(new SpineExportTest("testRaptor"));
            suite.addTest(new SpineExportTest("testCloudPotPhysics"));
        }
        return suite;
    }

    private static GDSpineAnimation upstream(final String name, final String edition) throws Exception {
        final Path folder = Paths.get(System.getProperty("gd.spine.upstream")).resolve(name);
        final String suffix = edition.isEmpty() ? "" : "-" + edition;
        try (final InputStream json = Files.newInputStream(folder.resolve(name + suffix + ".json"));
                final InputStream atlas = Files.newInputStream(folder.resolve(name + "-pma.atlas"))) {
            return GDSpineAnimation.readJsonStreams(json, atlas);
        }
    }

    private static void smoke(final GDSpineAnimation animation, final String name) {
        assertTrue(animation.getSkeleton().getData().getVersion().startsWith("4.3"));
        for (int i = 0; i < animation.getSkeleton().getData().getAnimations().size(); i++) {
            final Animation clip = (Animation) animation.getSkeleton().getData().getAnimations().get(i);
            animation.setAnimationLooping(clip.getName(), false);
            animation.restart();
            for (int step = 0; step < 16; step++) {
                animation.update(clip.getDuration() / 16f);
                SpineExportTest.inspect(animation, name + "-pma.png");
            }
        }
    }

    public void testSpineboy() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.upstream("spineboy", "ess");
        animation.setAnimationLooping("run", false);
        animation.advanceMillis(300);
        assertEquals(1, animation.getEvents().size());
        final Event event = (Event) animation.getEvents().get(0);
        assertEquals("footstep", event.getData().getName());
        animation.advanceMillis(100);
        assertEquals(0, animation.getEvents().size());
        SpineExportTest.smoke(animation, "spineboy");
    }

    public void testGoblins() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.upstream("goblins", "pro");
        assertTrue(animation.setSkin("goblin"));
        SpineExportTest.smoke(animation, "goblins");
        assertTrue(animation.setSkin("goblingirl"));
        assertTrue(SpineExportTest.part(animation, "left-foot").getName().contains("goblingirl"));
        SpineExportTest.smoke(animation, "goblins");
    }

    public void testRaptor() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.upstream("raptor", "pro");
        assertEquals(9, animation.getSkeleton().getIkConstraints().size());
        SpineExportTest.smoke(animation, "raptor");
    }

    public void testCloudPotPhysics() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.upstream("cloud-pot", "");
        assertEquals(26, animation.getSkeleton().getPhysicsConstraintCount());
        assertTrue(animation.setAnimationLooping("rain", true));
        final float start = animation.getSkeleton().findBone("rain-white").getWorldY();
        for (int i = 0; i < 10; i++) { animation.advanceMillis(16); }
        final float moved = animation.getSkeleton().findBone("rain-white").getWorldY();
        assertTrue(Math.abs(start - moved) > 1);
        SpineExportTest.smoke(animation, "cloud-pot");
    }

    private static GDSpineAnimation read(final String path) throws Exception {
        final Path examples = Paths.get(System.getProperty("gd.spine.examples"));
        try (final InputStream json = Files.newInputStream(examples.resolve(path + ".json"));
                final InputStream atlas = Files.newInputStream(examples.resolve(path + ".atlas"))) {
            return GDSpineAnimation.readJsonStreams(json, atlas);
        }
    }

    private static SpineDrawPart part(final GDSpineAnimation animation, final String name) {
        for (int i = 0; i < animation.getDrawCount(); i++) {
            if (animation.getDraw(i).getSlotName().equals(name)) { return animation.getDraw(i); }
        }
        throw new AssertionError("Missing draw part " + name);
    }

    private static void inspect(final GDSpineAnimation animation, final String image) {
        assertTrue(animation.getDrawCount() > 0);
        for (int i = 0; i < animation.getDrawCount(); i++) {
            final SpineDrawPart part = animation.getDraw(i);
            assertEquals(image, part.getTexture());
            assertEquals(part.getVertices().length, part.getUVs().length);
            for (final float xy : part.getVertices()) { assertTrue(Float.isFinite(xy)); }
            for (final float uv : part.getUVs()) { assertTrue(uv >= 0f && uv <= 1f); }
            for (final int index : part.getTriangles()) { assertTrue(index >= 0 && index < part.getVertices().length / 2); }
        }
    }

    public void testMusicJukebox() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.read("music jukebox/Spine/PSX Disk");
        assertEquals("4.1-from-4.2.35", animation.getSkeleton().getData().getVersion());
        assertEquals(3, animation.getDrawCount());
        assertEquals(2, animation.getSkeleton().getData().getAnimations().size());
        assertTrue(animation.setAnimation("Disk Front"));
        final SpineDrawPart art = SpineExportTest.part(animation, "Disc Art");
        assertTrue(art.isPremultipliedAlpha());
        assertEquals("Disc Base", animation.getDraw(0).getName());
        final float[] start = art.getVertices().clone();
        animation.advanceMillis(500);
        assertEquals(-90f, animation.getSkeleton().findBone("ArtBone").getRotation(), 0.001f);
        assertFalse(Arrays.equals(start, art.getVertices()));
        animation.advanceMillis(500);
        assertEquals(-180f, animation.getSkeleton().findBone("ArtBone").getRotation(), 0.001f);
        assertEquals(-41.32f, animation.getSkeleton().findBone("DiskBone").getRotation(), 0.001f);
        SpineExportTest.inspect(animation, "PSX Disk.png");
        animation.advanceMillis(1000);
        assertEquals(0f, animation.getSkeleton().findBone("ArtBone").getRotation(), 0.001f);
        assertTrue(animation.setAnimationLooping("Disk Back", false));
        assertEquals("Disc Art", animation.getDraw(0).getSlotName());
        animation.advanceMillis(500);
        assertEquals(3.925f, animation.getSkeleton().findBone("DiskBone").getRotation(), 0.002f);
        animation.advanceMillis(1500);
        assertFalse(animation.isPlaying());
        SpineExportTest.inspect(animation, "PSX Disk.png");
    }

    public void testCalcopusLayers() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.read("calcopus-spine-demo/assets/Octopus");
        animation.setAnimation("idle");
        final SpineDrawPart body = SpineExportTest.part(animation, "body");
        final float[] initial = body.getVertices().clone();
        animation.setTrack(1, "facepalm1", false, 1f, false);
        animation.advanceMillis(200);
        assertEquals("mouth_sad", SpineExportTest.part(animation, "mouth_sad").getName());
        animation.getState().getData().setDefaultMix(0.25f);
        for (int i = 0; i < animation.getSkeleton().getData().getAnimations().size(); i++) {
            final Animation clip = (Animation) animation.getSkeleton().getData().getAnimations().get(i);
            animation.setTrack(1, clip.getName(), false, 0.75f, false);
            for (int tick = 0; tick < 16; tick++) {
                animation.advanceMillis(16);
                SpineExportTest.inspect(animation, "Octopus.png");
            }
            assertEquals("idle", animation.getAnimationName());
            assertEquals(clip.getName(), animation.getTrackAnimationName(1));
        }
        animation.clearTrack(1);
        assertFalse(Arrays.equals(initial, body.getVertices()));
        assertTrue(animation.isPlaying());
    }

    public void testCalcopus() throws Exception {
        final GDSpineAnimation animation = SpineExportTest.read("calcopus-spine-demo/assets/Octopus");
        assertEquals("4.0.64", animation.getSkeleton().getData().getVersion());
        assertEquals(130, animation.getSkeleton().getBones().size());
        assertEquals(26, animation.getSkeleton().getSlots().size());
        assertEquals(12, animation.getSkeleton().getData().getAnimations().size());
        assertTrue(animation.setAnimation("idle"));
        final SpineDrawPart body = SpineExportTest.part(animation, "body");
        assertTrue(body.isWeighted());
        assertEquals(118, body.getVertices().length);
        assertEquals(-34.59f, animation.getSkeleton().findBone("body").getY(), 0.001f);
        final float[] first = body.getVertices().clone();
        animation.advanceMillis(800);
        assertFalse(Arrays.equals(first, body.getVertices()));
        assertTrue(animation.setAnimation("facepalm1"));
        animation.advanceMillis(200);
        assertEquals("mouth_sad", SpineExportTest.part(animation, "mouth_sad").getName());
        animation.advanceMillis(550);
        assertEquals("mouth_idle", SpineExportTest.part(animation, "mouth_idle").getName());
        assertTrue(animation.setAnimationLooping("bubble_7", false));
        animation.advanceMillis(300);
        assertEquals(0x231500, SpineExportTest.part(animation, "tentacle_05").getDarkTint());
        for (int i = 0; i < animation.getSkeleton().getData().getAnimations().size(); i++) {
            final Animation clip = (Animation) animation.getSkeleton().getData().getAnimations().get(i);
            animation.setAnimationLooping(clip.getName(), false);
            animation.restart();
            for (int tick = 0; tick < 40; tick++) {
                animation.update(clip.getDuration() / 40f);
                SpineExportTest.inspect(animation, "Octopus.png");
            }
        }
    }

    public void testSequence() {
        final String json = "{\"skeleton\":{\"spine\":\"4.3.0\"},\"bones\":[{\"name\":\"root\"}],"
                + "\"slots\":[{\"name\":\"slot\",\"bone\":\"root\",\"attachment\":\"leaf\"}],"
                + "\"skins\":[{\"name\":\"default\",\"attachments\":{\"slot\":{\"leaf\":{\"width\":4,\"height\":4,"
                + "\"sequence\":{\"count\":3,\"digits\":2,\"start\":1}}}}}],"
                + "\"animations\":{\"blink\":{\"attachments\":{\"default\":{\"slot\":{\"leaf\":{\"sequence\":["
                + "{\"mode\":\"pingpong\",\"delay\":0.1},{\"time\":1,\"mode\":\"loopReverse\"}]}}}}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJsonWithoutAtlas(json);
        assertEquals("leaf01", animation.getDraw(0).getTexture());
        animation.setAnimationLooping("blink", false);
        animation.advanceMillis(200);
        assertEquals("leaf03", animation.getDraw(0).getTexture());
        animation.advanceMillis(100);
        assertEquals("leaf02", animation.getDraw(0).getTexture());
        animation.advanceMillis(700);
        assertEquals("leaf03", animation.getDraw(0).getTexture());
    }

    public void testDeformAndRotation() {
        final String json = "{\"bones\":[{\"name\":\"root\"}],"
                + "\"slots\":[{\"name\":\"slot\",\"bone\":\"root\",\"attachment\":\"face\"}],"
                + "\"skins\":[{\"name\":\"default\",\"attachments\":{\"slot\":{\"face\":{\"type\":\"mesh\","
                + "\"vertices\":[0,0,2,0,1,2],\"uvs\":[0,0,1,0,0.5,1],\"triangles\":[0,1,2]}}}}],"
                + "\"animations\":{\"stretch\":{\"attachments\":{\"default\":{\"slot\":{\"face\":{\"deform\":["
                + "{},{\"time\":1,\"offset\":4,\"vertices\":[4,6]}]}}}}}}}";
        final GDSpineAnimation animation = GDSpineAnimation.readJson(json, "atlas.png\nsize:20,20\nface\nbounds:1,2,4,6\nrotate:90");
        animation.setAnimationLooping("stretch", false);
        animation.advanceMillis(500);
        final SpineDrawPart part = animation.getDraw(0);
        assertEquals(3f, part.getVertices()[4], 0.0001f);
        assertEquals(5f, part.getVertices()[5], 0.0001f);
        assertEquals(0.05f, part.getUVs()[0], 0.0001f);
        assertEquals(0.3f, part.getUVs()[1], 0.0001f);
    }

    public void testMalformedExport() {
        try {
            GDSpineAnimation.readJsonWithoutAtlas("{\"bones\":[{\"name\":\"child\",\"parent\":\"absent\"}]}");
            fail("Missing parent accepted");
        } catch (final IllegalArgumentException expected) {
            assertTrue(expected.getMessage().contains("absent"));
        }
    }
}

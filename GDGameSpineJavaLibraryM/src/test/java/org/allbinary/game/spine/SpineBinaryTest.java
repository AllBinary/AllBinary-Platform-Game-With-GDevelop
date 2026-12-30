package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import com.esotericsoftware.spine.Bone;
import com.esotericsoftware.spine.Event;
import com.esotericsoftware.spine.SkeletonData;
import com.esotericsoftware.spine.SpineDrawPart;
import com.esotericsoftware.spine.SpinePoint;
import com.esotericsoftware.spine.attachments.BoundingBoxAttachment;
import com.esotericsoftware.spine.attachments.PointAttachment;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.HashSet;
import junit.framework.TestCase;
import junit.framework.TestSuite;

/** Source assets remain in the user's local checkout. */
public final class SpineBinaryTest extends TestCase {
    private static final String[] EXPORTS = {
        "celestial-circus/celestial-circus-pro", "cloud-pot/cloud-pot", "coin/coin-pro", "dragon/dragon-ess",
        "goblins/goblins-ess", "goblins/goblins-pro", "mix-and-match/mix-and-match-pro", "raptor/raptor-pro",
        "sack/sack-pro", "snowglobe/snowglobe-pro", "spineboy/spineboy-ess", "spineboy/spineboy-pro"
    };

    public SpineBinaryTest(final String name) { super(name); }

    public static TestSuite suite() {
        final TestSuite suite = new TestSuite();
        suite.addTest(new SpineBinaryTest("testMinimal"));
        suite.addTest(new SpineBinaryTest("testInvalidData"));
        suite.addTest(new SpineBinaryTest("testPointWeightedBoundsAndSequence"));
        suite.addTest(new SpineBinaryTest("testNestedSliderAndEvent"));
        if (!System.getProperty("gd.spine.upstream", "").isEmpty()) {
            for (final String path : SpineBinaryTest.EXPORTS) { suite.addTest(new SpineBinaryTest(path)); }
        }
        return suite;
    }

    private static void string(final DataOutputStream out, final String value) throws Exception {
        final byte[] text = value.getBytes(StandardCharsets.UTF_8);
        out.writeByte(text.length + 1);
        out.write(text);
    }

    private static void header(final DataOutputStream out, final String... dictionary) throws Exception {
        out.writeLong(0);
        SpineBinaryTest.string(out, "4.3.75-beta");
        for (final float v : new float[]{0, 0, 16, 12, 100}) { out.writeFloat(v); }
        out.writeBoolean(false);
        out.writeByte(dictionary.length);
        for (final String name : dictionary) { SpineBinaryTest.string(out, name); }
        out.writeByte(1);
        SpineBinaryTest.string(out, "r\u00f8\u00f8t");
        for (final float v : new float[]{0, -2.5f, 3, 1, 1, 0, 0}) { out.writeFloat(v); }
        out.writeByte(0);
        out.writeFloat(0);
        out.writeBoolean(false);
    }

    private static byte[] tiny() throws Exception {
        final ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        final DataOutputStream out = new DataOutputStream(bytes);
        SpineBinaryTest.header(out);
        // No slots, constraints, default skin, custom skins, events or animations.
        for (int i = 0; i < 6; i++) { out.writeByte(0); }
        return bytes.toByteArray();
    }

    private static void bytes(final DataOutputStream out, final int... values) throws Exception {
        for (final int value : values) { out.writeByte(value); }
    }

    private static void floats(final DataOutputStream out, final float... values) throws Exception {
        for (final float value : values) { out.writeFloat(value); }
    }

    public void testPointWeightedBoundsAndSequence() throws Exception {
        final ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        final DataOutputStream out = new DataOutputStream(bytes);
        final String[] names = {"marker", "hit", "spark"};
        SpineBinaryTest.header(out, names);
        out.writeByte(names.length);
        for (int i = 0; i < names.length; i++) {
            SpineBinaryTest.string(out, names[i]);
            out.writeByte(0);
            out.writeInt(-1);
            out.writeInt(-1);
            SpineBinaryTest.bytes(out, i + 1, 0);
        }
        SpineBinaryTest.bytes(out, 0, 3); // Constraints, default skin slots.
        SpineBinaryTest.bytes(out, 0, 1, 1, 5); // Point.
        SpineBinaryTest.floats(out, 30, 2, 1);
        SpineBinaryTest.bytes(out, 1, 1, 2, 17, 3, 6); // Weighted bounding box, three vertices.
        for (int i = 0; i < 3; i++) {
            SpineBinaryTest.bytes(out, 1, 0);
            SpineBinaryTest.floats(out, i == 1 ? 2f : 0f, i == 2 ? 1f : 0f, 1f);
        }
        SpineBinaryTest.bytes(out, 2, 1, 3, 64, 3, 1, 2, 0); // Sequence with padded frame names.
        SpineBinaryTest.floats(out, 0, 0, 1, 1, 2, 4);
        SpineBinaryTest.bytes(out, 0, 0, 1); // Other skins, event definitions, animations.
        SpineBinaryTest.string(out, "move");
        SpineBinaryTest.bytes(out, 2, 0, 0, 0, 0, 0, 0, 0); // Two timelines, both attachments.
        SpineBinaryTest.bytes(out, 1, 0, 2, 1, 1, 2, 0, 2, 0);
        out.writeFloat(0);
        out.writeByte(0);
        out.writeFloat(1);
        SpineBinaryTest.bytes(out, 0, 2, 0);
        SpineBinaryTest.floats(out, 4, 2);
        SpineBinaryTest.bytes(out, 2, 1, 3, 1, 1);
        out.writeFloat(0);
        out.writeInt(2);
        out.writeFloat(0.2f);
        SpineBinaryTest.bytes(out, 0, 0, 0);
        final GDSpineAnimation player = GDSpineAnimation.readBinary(bytes.toByteArray(), "");
        player.setAnimationLooping("move", false);
        player.advanceMillis(500);
        final Bone bone = player.getSkeleton().getRootBone();
        final PointAttachment marker = (PointAttachment) player.getSkeleton().findSlot("marker").getAttachment();
        final SpinePoint world = marker.computeWorldPosition(bone, new SpinePoint());
        assertEquals(-0.5f, world.x, 0.0001f);
        assertEquals(4f, world.y, 0.0001f);
        assertEquals(30f, marker.computeWorldRotation(bone), 0.0001f);
        final BoundingBoxAttachment box = (BoundingBoxAttachment) player.getSkeleton().findSlot("hit").getAttachment();
        final float[] polygon = new float[6];
        box.computeWorldVertices(bone, polygon);
        assertEquals(-0.5f, polygon[0], 0.0001f);
        assertEquals(4f, polygon[1], 0.0001f);
        assertEquals(1, player.getDrawCount());
        assertEquals("spark03", player.getDraw(0).getTexture());
    }

    private static void scalar(final DataOutputStream out, final int type, final float end) throws Exception {
        SpineBinaryTest.bytes(out, type, 2, 0);
        SpineBinaryTest.floats(out, 0f, 0f, 1f, end);
        out.writeByte(0);
    }

    public void testNestedSliderAndEvent() throws Exception {
        final ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        final DataOutputStream out = new DataOutputStream(bytes);
        SpineBinaryTest.header(out);
        SpineBinaryTest.bytes(out, 0, 2); // No slots, two slider constraints.
        SpineBinaryTest.string(out, "outer");
        SpineBinaryTest.bytes(out, 4, 16);
        SpineBinaryTest.string(out, "inner");
        SpineBinaryTest.bytes(out, 4, 0, 0, 0, 1);
        SpineBinaryTest.string(out, "cue");
        out.writeByte(3);
        out.writeFloat(2.25f);
        SpineBinaryTest.string(out, "hi");
        SpineBinaryTest.string(out, "symbolic.ogg");
        SpineBinaryTest.floats(out, 0.5f, -0.75f);
        out.writeByte(3);
        SpineBinaryTest.string(out, "master");
        SpineBinaryTest.bytes(out, 2, 0, 0, 0, 0, 0, 0, 1, 0, 1);
        SpineBinaryTest.scalar(out, 0, 1);
        SpineBinaryTest.bytes(out, 0, 0, 0, 1);
        out.writeFloat(0.5f);
        SpineBinaryTest.bytes(out, 0, 11);
        out.writeFloat(-0.5f);
        out.writeByte(0);
        SpineBinaryTest.floats(out, 0.75f, 0.25f);
        SpineBinaryTest.string(out, "middle");
        SpineBinaryTest.bytes(out, 2, 0, 0, 0, 0, 0, 0, 1, 1, 2);
        SpineBinaryTest.scalar(out, 0, 1);
        SpineBinaryTest.scalar(out, 1, 1);
        SpineBinaryTest.bytes(out, 0, 0, 0, 0);
        SpineBinaryTest.string(out, "pose");
        SpineBinaryTest.bytes(out, 1, 0, 1, 0, 1);
        SpineBinaryTest.scalar(out, 2, 20);
        SpineBinaryTest.bytes(out, 0, 0, 0, 0, 0, 0, 0, 0, 0);
        SpineBinaryTest.bytes(out, 1, 2); // Slider source animation indices.
        final GDSpineAnimation player = GDSpineAnimation.readBinary(bytes.toByteArray(), "");
        player.setAnimationLooping("master", false);
        player.advanceMillis(500);
        assertEquals(2.5f, player.getSkeleton().getRootBone().getWorldX(), 0.0001f);
        assertEquals(1, player.getEvents().size());
        final Event event = (Event) player.getEvents().get(0);
        assertEquals(-6, event.getInt());
        assertEquals("hi", event.getString());
        assertEquals(-0.5f, event.getFloat(), 0f);
        assertEquals(0.75f, event.getVolume(), 0f);
        assertEquals(0.25f, event.getBalance(), 0f);
        assertEquals("symbolic.ogg", event.getData().getAudioPath());
    }

    public void testMinimal() throws Exception {
        final GDSpineAnimation animation = GDSpineAnimation.readBinary(SpineBinaryTest.tiny(), "");
        assertEquals(16f, animation.getBoundsWidth(), 0f);
        assertEquals(-2.5f, animation.getSkeleton().findBone("r\u00f8\u00f8t").getWorldX(), 0f);
        assertEquals(3f, animation.getSkeleton().getRootBone().getWorldY(), 0f);
    }

    private static void reject(final byte[] bytes) {
        try {
            GDSpineAnimation.readBinary(bytes, "");
            fail("Accepted malformed Spine data");
        } catch (final IllegalArgumentException expected) {
            assertTrue(expected.getMessage().contains("Spine binary"));
        }
    }

    public void testInvalidData() throws Exception {
        final byte[] source = SpineBinaryTest.tiny();
        for (int i = 0; i < source.length; i++) { SpineBinaryTest.reject(Arrays.copyOf(source, i)); }
        SpineBinaryTest.reject(Arrays.copyOf(source, source.length + 1));
        final byte[] oversized = source.clone();
        Arrays.fill(oversized, 8, 13, (byte) 255);
        SpineBinaryTest.reject(oversized);
        final byte[] old = source.clone();
        old[11] = '2';
        SpineBinaryTest.reject(old);
    }

    @Override
    protected void runTest() throws Throwable {
        if (!this.getName().contains("/")) {
            super.runTest();
            return;
        }
        final String name = this.getName();
        final Path root = Paths.get(System.getProperty("gd.spine.upstream"));
        final String base = name.substring(0, name.indexOf('/'));
        final Path atlasPath = root.resolve(base).resolve(base + "-pma.atlas");
        final GDSpineAnimation actual;
        try (final InputStream data = Files.newInputStream(root.resolve(name + ".skel"));
                final InputStream atlas = Files.newInputStream(atlasPath)) {
            actual = GDSpineAnimation.readBinaryStreams(data, atlas);
        }
        if ("dragon".equals(base)) {
            SpineBinaryTest.dragon(actual);
            return;
        }
        final GDSpineAnimation expected;
        try (final InputStream data = Files.newInputStream(root.resolve(name + ".json"));
                final InputStream atlas = Files.newInputStream(atlasPath)) {
            expected = GDSpineAnimation.readJsonStreams(data, atlas);
        }
        if ("goblins".equals(base)) {
            assertTrue(expected.setSkin("goblin"));
            assertTrue(actual.setSkin("goblin"));
        } else if ("mix-and-match".equals(base)) {
            assertTrue(expected.setSkin("skin-base"));
            assertTrue(actual.setSkin("skin-base"));
        }
        this.compare(expected, actual);
    }

    private static void dragon(final GDSpineAnimation animation) {
        assertTrue(animation.getDrawCount() > 0);
        final HashSet<String> textures = new HashSet<String>();
        final float[] start = animation.getDraw(0).getVertices().clone();
        boolean changed = false;
        final SkeletonData data = animation.getSkeleton().getData();
        for (int i = 0; i < data.getAnimations().size(); i++) {
            final Animation clip = (Animation) data.getAnimations().get(i);
            animation.setAnimationLooping(clip.getName(), false);
            for (int step = 0; step < 16; step++) {
                animation.update(clip.getDuration() / 16f);
                changed |= !Arrays.equals(start, animation.getDraw(0).getVertices());
                for (int j = 0; j < animation.getDrawCount(); j++) {
                    final SpineDrawPart part = animation.getDraw(j);
                    textures.add(part.getTexture());
                    for (final float v : part.getVertices()) { assertTrue(Float.isFinite(v)); }
                }
            }
        }
        assertTrue(changed);
        assertEquals("Dragon atlas pages", 6, textures.size());
    }

    private void compare(final GDSpineAnimation expected, final GDSpineAnimation actual) {
        final SkeletonData reference = expected.getSkeleton().getData();
        final SkeletonData result = actual.getSkeleton().getData();
        assertEquals(reference.getVersion(), result.getVersion());
        assertEquals(reference.getBones().size(), result.getBones().size());
        assertEquals(reference.getSlots().size(), result.getSlots().size());
        assertEquals(reference.getSkins().size(), result.getSkins().size());
        assertEquals(reference.getEvents().size(), result.getEvents().size());
        assertEquals(reference.getAnimations().size(), result.getAnimations().size());
        assertEquals(expected.getBoundsWidth(), actual.getBoundsWidth(), 0.002f);
        assertEquals(expected.getBoundsHeight(), actual.getBoundsHeight(), 0.002f);
        assertEquals(expected.getBoundsX(), actual.getBoundsX(), 0.002f);
        assertEquals(expected.getBoundsY(), actual.getBoundsY(), 0.002f);
        this.pose("setup", expected, actual);
        for (int i = 0; i < reference.getAnimations().size(); i++) {
            final Animation clip = (Animation) reference.getAnimations().get(i);
            assertTrue(expected.setAnimationLooping(clip.getName(), false));
            assertTrue(actual.setAnimationLooping(clip.getName(), false));
            assertEquals(clip.getName(), expected.getDuration(), actual.getDuration(), 0.0002f);
            for (int step = 0; step < 6; step++) {
                if (step != 0) {
                    final float elapsed = clip.getDuration() * 0.153f;
                    expected.update(elapsed);
                    actual.update(elapsed);
                }
                this.pose(clip.getName() + " " + step, expected, actual);
            }
        }
    }

    private void pose(final String tag, final GDSpineAnimation expected, final GDSpineAnimation actual) {
        assertEquals(tag, expected.getDrawCount(), actual.getDrawCount());
        assertEquals(tag, expected.getEvents().size(), actual.getEvents().size());
        for (int i = 0; i < expected.getEvents().size(); i++) {
            final Event a = (Event) expected.getEvents().get(i);
            final Event b = (Event) actual.getEvents().get(i);
            assertEquals(tag, a.getData().getName(), b.getData().getName());
            assertEquals(tag, a.getInt(), b.getInt());
            assertEquals(tag, a.getString(), b.getString());
            assertEquals(tag, a.getFloat(), b.getFloat(), 0.0001f);
            assertEquals(tag, a.getVolume(), b.getVolume(), 0.0001f);
            assertEquals(tag, a.getBalance(), b.getBalance(), 0.0001f);
        }
        for (int i = 0; i < expected.getSkeleton().getBones().size(); i++) {
            final Bone a = (Bone) expected.getSkeleton().getBones().get(i);
            final Bone b = (Bone) actual.getSkeleton().getBones().get(i);
            final String bone = tag + " " + a.getData().getName();
            assertEquals(tag, a.getData().getName(), b.getData().getName());
            assertEquals(bone, a.getWorldX(), b.getWorldX(), 0.1f);
            assertEquals(bone, a.getWorldY(), b.getWorldY(), 0.1f);
            assertEquals(bone, a.getA(), b.getA(), 0.002f);
            assertEquals(bone, a.getB(), b.getB(), 0.002f);
            assertEquals(bone, a.getC(), b.getC(), 0.002f);
            assertEquals(bone, a.getD(), b.getD(), 0.002f);
        }
        for (int i = 0; i < expected.getDrawCount(); i++) {
            final SpineDrawPart a = expected.getDraw(i);
            final SpineDrawPart b = actual.getDraw(i);
            final String label = tag + " " + a.getName();
            assertEquals(label, a.getName(), b.getName());
            assertEquals(label, a.getSlotName(), b.getSlotName());
            assertEquals(label, a.getTexture(), b.getTexture());
            assertEquals(label, a.getBlendMode(), b.getBlendMode());
            assertEquals(label, a.getSequenceIndex(), b.getSequenceIndex());
            assertEquals(label, a.getClipStartIndex(), b.getClipStartIndex());
            assertEquals(label, a.getClipEndIndex(), b.getClipEndIndex());
            assertEquals(label, a.isClipInverse(), b.isClipInverse());
            assertEquals(label, a.getClipVertices().length, b.getClipVertices().length);
            for (int j = 0; j < a.getClipVertices().length; j++) {
                assertEquals(label, a.getClipVertices()[j], b.getClipVertices()[j], 0.2f);
            }
            for (int shift = 0; shift < 32; shift += 8) {
                assertEquals(label, a.getTint() >>> shift & 255, b.getTint() >>> shift & 255, 1f);
                assertEquals(label, a.getDarkTint() >>> shift & 255, b.getDarkTint() >>> shift & 255, 1f);
            }
            assertTrue(label, Arrays.equals(a.getTriangles(), b.getTriangles()));
            assertEquals(label, a.getVertices().length, b.getVertices().length);
            for (int j = 0; j < a.getVertices().length; j++) {
                assertEquals(label, a.getVertices()[j], b.getVertices()[j], 0.2f);
                assertEquals(label, a.getUVs()[j], b.getUVs()[j], 0.0001f);
            }
        }
    }
}

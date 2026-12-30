package org.allbinary.game.spine;

import com.esotericsoftware.spine.Animation;
import com.esotericsoftware.spine.AttachmentFactory;
import com.esotericsoftware.spine.Bone;
import com.esotericsoftware.spine.BoneData;
import com.esotericsoftware.spine.Skeleton;
import com.esotericsoftware.spine.SkeletonData;
import com.esotericsoftware.spine.Slot;
import com.esotericsoftware.spine.SlotData;
import junit.framework.TestCase;
import org.allbinary.util.BasicArrayListD;

public final class GDSpineAnimationTest extends TestCase {
    private static Skeleton fixture() {
        final SkeletonData data = new SkeletonData();
        // The Spine API requires a parentless bone to identify the root.
        final BoneData root = new BoneData("root", null);
        root.setPosition(2f, 3f);
        final BoneData child = new BoneData("hand", root);
        child.setPosition(5f, 1f);
        data.getBones().add(root);
        data.getBones().add(child);
        data.getSlots().add(new SlotData("tool", child));
        final Animation.TranslateTimeline move = new Animation.TranslateTimeline(2);
        move.setBoneIndex(0);
        move.setFrame(0, 0f, 0f, 0f);
        move.setFrame(1, 1f, 10f, 4f);
        final BasicArrayListD timelines = new BasicArrayListD();
        timelines.add(move);
        data.getAnimations().add(new Animation("Walk", timelines, 1f));
        data.getAnimations().add(new Animation("Idle", new BasicArrayListD(), 1f));
        return Skeleton.fromData(data, new AttachmentFactory());
    }

    public void testNamesTimingAndBoneMotion() {
        final Skeleton skeleton = GDSpineAnimationTest.fixture();
        final GDSpineAnimation adapter = new GDSpineAnimation(skeleton);
        final Bone hand = skeleton.findBone("hand");
        assertSame(hand, ((Slot) skeleton.getSlots().get(0)).getBone());
        assertEquals(7f, hand.getWorldX(), 0.001f);
        assertTrue(adapter.setAnimation("Walk"));
        adapter.advanceMillis(500);
        assertEquals(12f, hand.getWorldX(), 0.001f);
        assertEquals(6f, hand.getWorldY(), 0.001f);
        assertFalse(adapter.setAnimation("Walk"));
        assertFalse(adapter.setAnimation("Missing"));
        assertEquals("Walk", adapter.getAnimationName());
        assertEquals(0.5f, adapter.getTime(), 0f);
        adapter.advanceMillis(750);
        assertEquals(9.5f, hand.getWorldX(), 0.001f);
        assertTrue(adapter.setAnimation("Idle"));
        assertEquals(7f, hand.getWorldX(), 0.001f);
    }

    public void testOneShotAndIndependentCopy() {
        final Skeleton original = GDSpineAnimationTest.fixture();
        final Skeleton copy = Skeleton.copyOf(original, new AttachmentFactory());
        final GDSpineAnimation adapter = new GDSpineAnimation(copy);
        assertTrue(adapter.setAnimationLooping("Walk", false));
        adapter.update(1.5f);
        assertFalse(adapter.isPlaying());
        assertEquals(17f, copy.findBone("hand").getWorldX(), 0.001f);
        assertEquals(2f, original.getRootBone().getX(), 0.001f);
        assertSame(copy.findBone("hand"), ((Slot) copy.getSlots().get(0)).getBone());
        adapter.restart();
        assertTrue(adapter.isPlaying());
        assertEquals(7f, copy.findBone("hand").getWorldX(), 0.001f);
    }
}

package org.allbinary.game.layer;

import junit.framework.TestCase;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.IndexedAnimationBehavior;
import org.allbinary.game.layout.GDObject;

public final class GDIndividualAnimationBehaviorTest extends TestCase {
    private static final class LastFrame extends IndexedAnimation {
        LastFrame(final int loops) {
            super(new IndexedAnimationBehavior(loops, 100));
        }

        @Override
        public boolean isLastFrame() {
            return true;
        }
    }

    public void testNonLoopingFinalFrame() {
        final GDObject object = new GDObject(1, 1, "Test", "Sprite");
        final IndexedAnimation[] frames = {new LastFrame(1)};
        final GDIndividualAnimationBehavior behavior = GDIndividualAnimationBehavior.getInstance();
        assertFalse(GDIndividualAnimationBehavior.hasAnimationEnded(frames[0]));
        behavior.animate(object, frames, 99);
        assertFalse(GDIndividualAnimationBehavior.hasAnimationEnded(frames[0]));
        object.timeScale = 0;
        behavior.animate(object, frames, 100);
        assertFalse(GDIndividualAnimationBehavior.hasAnimationEnded(frames[0]));
        object.timeScale = 1;
        behavior.animate(object, frames, 1);
        assertTrue(GDIndividualAnimationBehavior.hasAnimationEnded(frames[0]));
        final LastFrame looping = new LastFrame(-1);
        ((IndexedAnimationBehavior) looping.getAnimationBehavior()).elapsedTime = 100;
        assertFalse(GDIndividualAnimationBehavior.hasAnimationEnded(looping));
    }

    // Balloon Smasher, Pop animation. The renderer advances one sprite per nextFrame call.
    public static final class PopAnimation extends IndexedAnimation {
        private int frame;

        public PopAnimation(final boolean looping) {
            super(new IndexedAnimationBehavior(looping ? -1 : 1, 150));
        }

        @Override
        public void nextFrame() {
            this.frame = (this.frame + 1) % 3;
        }

        @Override
        public int getFrame() {
            return this.frame;
        }

        @Override
        public int getSize() {
            return 3;
        }

        @Override
        public boolean isLastFrame() {
            return this.frame == 2;
        }
    }

    private static void checkPop(final GDObject object, final IndexedAnimation[] frames,
            final long delta, final int frame, final boolean ended) {
        GDIndividualAnimationBehavior.getInstance().animate(object, frames, delta);
        assertEquals(frame, frames[0].getFrame());
        assertEquals(ended, GDIndividualAnimationBehavior.hasAnimationEnded(frames[0]));
    }

    public void testPopExactBoundaries() {
        final GDObject object = new GDObject(1, 1, "Balloon", "Sprite");
        final IndexedAnimation[] frames = {new PopAnimation(false)};
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 0, 0, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 150, 1, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 150, 2, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 149, 2, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 1, 2, true);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 300, 2, true);
    }

    public void testPopUnevenStepsAndPause() {
        final GDObject object = new GDObject(1, 1, "Balloon", "Sprite");
        final IndexedAnimation[] frames = {new PopAnimation(false)};
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 101, 0, false);
        object.timeScale = 0;
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 450, 0, false);
        object.timeScale = 1;
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 48, 0, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 200, 2, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 100, 2, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 1, 2, true);
    }

    public void testPopLooping() {
        final GDObject object = new GDObject(1, 1, "Balloon", "Sprite");
        final IndexedAnimation[] frames = {new PopAnimation(true)};
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 300, 2, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 149, 2, false);
        GDIndividualAnimationBehaviorTest.checkPop(object, frames, 1, 0, false);
    }


    public void testDirection() {
        final GDObject object = new GDObject(1, 1, "Test", "Sprite") {
            @Override
            public boolean usesMultipleDirections() {
                return this.animation == 1;
            }
        };
        object.angleP = 90;
        assertEquals(90, object.directionOrAngle());
        object.animation = 1;
        assertEquals(2, object.directionOrAngle());
        object.angleP = -45;
        assertEquals(7, object.directionOrAngle());
        object.angleP = 359;
        assertEquals(0, object.directionOrAngle());
    }
}

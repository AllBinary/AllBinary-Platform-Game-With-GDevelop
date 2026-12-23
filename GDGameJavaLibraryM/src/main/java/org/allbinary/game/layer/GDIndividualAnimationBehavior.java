/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */
package org.allbinary.game.layer;

import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.IndexedAnimationBehavior;
import org.allbinary.game.layout.GDObject;
import org.allbinary.string.CommonStrings;


/**
 *
 * @author User
 */
public class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {
    
    private static final GDIndividualAnimationBehavior instance = new GDIndividualAnimationBehavior();

    /**
     * @return the instance
     */
    public static GDIndividualAnimationBehavior getInstance() {
        return GDIndividualAnimationBehavior.instance;
    }
    
    static boolean hasAnimationEnded(final IndexedAnimation current) {
        if (!current.isLastFrame() || !(current.getAnimationBehavior() instanceof IndexedAnimationBehavior)) {
            return false;
        }
        final IndexedAnimationBehavior behavior = (IndexedAnimationBehavior) current.getAnimationBehavior();
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    }

    @Override
    public void animate(final GDObject gdObject, final IndexedAnimation[] initIndexedAnimationInterfaceArray, final long timeDelta) {
        try {
            if (timeDelta <= 0 || gdObject.timeScale == 0) {
                return;
            }
            final IndexedAnimation indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            // A lazy sprite initially exposes a four-angle animation. Advancing it can copy
            // an out-of-range frame into the real image once loading finishes.
            final int expected = gdObject.animationFrameCount();
            if (expected > 0 && expected != indexedAnimation.getSize()) { return; }
            final IndexedAnimationBehavior timing = (IndexedAnimationBehavior) indexedAnimation.getAnimationBehavior();
            final boolean forward = gdObject.timeScale > 0;
            final boolean looping = timing.loopTotal < 0;
            final long delay = timing.frameDelayTime;
            final long scaledDelta = Math.round(timeDelta * Math.abs((double) gdObject.timeScale));
            final long elapsed = Math.min(timing.elapsedTime, Long.MAX_VALUE - scaledDelta) + scaledDelta;
            // Consume every full interval and preserve the partial interval across updates.
            // A zero-delay animation advances once per update.
            long steps = delay > 0 ? elapsed / delay : 1;
            timing.elapsedTime = delay > 0 ? elapsed % delay : 0;
            final int size = indexedAnimation.getSize();
            if (looping && size > 0) {
                steps %= size;
            } else {
                steps = Math.min(steps, Math.max(1, size));
            }
            while (steps > 0) {
                if (!looping && forward && indexedAnimation.isLastFrame()) {
                    // AnimationEnded2 waits until the entire last frame has elapsed.
                    timing.elapsedTime = delay;
                    break;
                }
                if (forward) {
                    indexedAnimation.nextFrame();
                } else {
                    indexedAnimation.previousFrame();
                }
                steps--;
            }
        } catch (Exception e) {
            final CommonStrings commonStrings = CommonStrings.getInstance();
            //logUtil.put(new StringMaker().append(this.getName()).append(" GDObject name: ").append(this.gdObject.name).toString(), this, "animate");
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }
}

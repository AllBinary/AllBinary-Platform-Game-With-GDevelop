package org.allbinary.game.spine;

import junit.framework.TestCase;
import org.allbinary.game.layout.GDObject;

public final class GDPartialFromSpineAnimationTest extends TestCase {
    public void testDelegatesToTheGeneratedSprite() {
        final GDObject sprite = new GDObject(16, 16, "Actor", "Sprite") {
            @Override
            public String getAnimationFromIndex(final int index) {
                return index == 0 ? "Idle" : "Jump";
            }

            @Override
            public String getAnimation(final String name) {
                return "jump".equals(name) ? "Jump" : name;
            }

            @Override
            public boolean setAnimation(final String name) {
                if (!"Jump".equals(name) || this.animation == 1) { return false; }
                this.animation = 1;
                return true;
            }
        };
        final GDPartialFromSpineAnimation adapter = new GDPartialFromSpineAnimation(sprite);
        assertEquals("Idle", adapter.getAnimationName());
        assertTrue(adapter.setAnimation("jump"));
        assertEquals(1, sprite.Animation());
        assertFalse(adapter.setAnimation("Jump"));
        assertFalse(adapter.setAnimation("Missing"));
        assertEquals("Jump", adapter.getAnimationName());
    }
}

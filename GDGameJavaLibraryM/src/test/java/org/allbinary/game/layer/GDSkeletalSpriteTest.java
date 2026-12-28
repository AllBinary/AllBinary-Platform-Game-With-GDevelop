package org.allbinary.game.layer;

import junit.framework.TestCase;

public final class GDSkeletalSpriteTest extends TestCase {
    public void testFractionalSpeedAndPause() {
        final GDSkeletalSprite sprite = new GDSkeletalSprite();
        TestCase.assertEquals(0L, sprite.scaledMillis(1, 0.5f));
        TestCase.assertEquals(0L, sprite.scaledMillis(100, 0f));
        TestCase.assertEquals(1L, sprite.scaledMillis(1, 0.5f));
        TestCase.assertEquals(32L, sprite.scaledMillis(16, 2f));
    }

    public void testDefaultSpriteCoordinatesAndResizing() {
        final GDSkeletalSprite sprite = new GDSkeletalSprite();
        TestCase.assertEquals(0, sprite.offsetX(100));
        TestCase.assertEquals(0, sprite.offsetY(100));
        sprite.horizontalAnchor = 0.5f;
        sprite.verticalAnchor = 0.75f;
        TestCase.assertEquals(50, sprite.offsetX(100));
        TestCase.assertEquals(75, sprite.offsetY(100));
        TestCase.assertEquals(0, sprite.offsetX(0));
        TestCase.assertEquals(20, sprite.offsetX(40));
    }
}

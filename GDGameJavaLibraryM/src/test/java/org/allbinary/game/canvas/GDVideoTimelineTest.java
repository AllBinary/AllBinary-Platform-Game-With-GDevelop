package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layout.GDVideoTimeline;

public final class GDVideoTimelineTest extends TestCase {
    public void testFrameAndSeek() {
        final GDVideoTimeline clip = new GDVideoTimeline(263,16,24,false,100);
        TestCase.assertTrue(clip.toggleRequested(true));
        TestCase.assertFalse(clip.toggleRequested(true));
        TestCase.assertFalse(clip.toggleRequested(false));
        TestCase.assertTrue(clip.toggleRequested(true));
        clip.advance(750);
        TestCase.assertEquals(0,clip.offset());
        clip.play();
        clip.advance(1000);
        TestCase.assertEquals(1,clip.strip());
        TestCase.assertEquals(8,clip.offset());
        clip.pause();
        clip.advance(500);
        TestCase.assertEquals(1.0,clip.time(),0.001);
        clip.seek(200);
        TestCase.assertEquals(16,clip.strip());
        TestCase.assertEquals(6,clip.offset());
        clip.play();
        TestCase.assertEquals(0,clip.strip());
        clip.advance(11000);
        TestCase.assertFalse(clip.playing());
        TestCase.assertEquals(6,clip.offset());
    }

    public void testLoop() {
        final GDVideoTimeline clip = new GDVideoTimeline(30,10,10,true,40);
        clip.play();
        clip.advance(7500);
        TestCase.assertEquals(1.5,clip.time(),0.001);
        TestCase.assertTrue(clip.playing());
        clip.seek(-1);
        TestCase.assertEquals(0.0,clip.time(),0.001);
        clip.mute(true);
        TestCase.assertTrue(clip.muted());
        clip.volume(110);
        TestCase.assertEquals(100.0,clip.volume(),0.001);
        clip.loop(false);
        clip.advance(3000);
        TestCase.assertFalse(clip.playing());
    }
}

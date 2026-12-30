package org.allbinary.game.canvas;

import java.util.ArrayList;
import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDStackAndTouchTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();

    public void testMoveInclusiveRangePreservesOrder() throws Exception {
        final ArrayList<GDGameLayer> source = new ArrayList<>();
        final ArrayList<GDGameLayer> target = new ArrayList<>();
        final GDGameLayer first = this.fixture.layer(0);
        final GDGameLayer second = this.fixture.layer(16);
        final GDGameLayer third = this.fixture.layer(32);
        source.add(first);
        source.add(second);
        source.add(third);
        target.add(this.fixture.layer(48));
        GDInstruction.moveStackRange(target, 0, source, 1, 9);
        TestCase.assertEquals(1, source.size());
        TestCase.assertSame(first, source.get(0));
        TestCase.assertSame(second, target.get(0));
        TestCase.assertSame(third, target.get(1));
        GDInstruction.moveStackRange(target, 1, source, 1, 0);
        TestCase.assertEquals(3, target.size());
        GDInstruction.moveStackRange(target, 1, source, -1, 0);
        TestCase.assertSame(first, target.get(1));
        TestCase.assertTrue(source.isEmpty());
    }

    public void testEntryIgnoresActivationKeyAndSupportsBackspace() throws Exception {
        final GDGameLayer layer = this.fixture.layer(0);
        final GDInstructionState state = this.fixture.scene.instructions;
        final BasicArrayList entries = this.fixture.scene.TargetGDGameLayerList;
        state.key('n', true);
        state.updateTextEntries(entries);
        TestCase.assertEquals("", layer.Text());
        state.key('n', false);
        state.finishFrame();
        state.key('g', true);
        state.updateTextEntries(entries);
        TestCase.assertEquals("g", layer.Text());
        state.key('g', false);
        state.finishFrame();
        state.key(8, true);
        state.updateTextEntries(entries);
        TestCase.assertEquals("", layer.Text());
    }

    public void testPausedTimerAndInversion() throws Exception {
        final GDGlobals game = new GDGlobals();
        final BasicArrayList[] sounds = new BasicArrayList[0];
        final String[] parameters = {"", "PlayTimer"};
        final GDInstruction paused = new GDInstruction(this.fixture.scene, game, sounds, "TimerPaused", false, parameters);
        final GDInstruction running = new GDInstruction(this.fixture.scene, game, sounds, "TimerPaused", true, parameters);
        final GDInstructionState state = this.fixture.scene.instructions;
        state.resetTimer("PlayTimer");
        TestCase.assertTrue(running.execute());
        state.pauseTimer("PlayTimer", true);
        TestCase.assertTrue(paused.execute());
        TestCase.assertFalse(running.execute());
        state.pauseTimer("PlayTimer", false);
        TestCase.assertFalse(paused.execute());
        state.pauseTimer("PlayTimer", true);
        state.removeTimer("PlayTimer");
        TestCase.assertFalse(paused.execute());
    }

    public void testSecondaryStickRequiresMatchingTouch() throws Exception {
        final GDGameLayer layer = this.fixture.layer(0);
        layer.setVisible(true);
        layer.gdObject.width = 32;
        layer.gdObject.height = 32;
        final GDInstructionState state = this.fixture.scene.instructions;
        state.registerTouchStick(1, "Secondary", this.fixture.scene.TargetGDGameLayerList);
        final GDInstruction force = new GDInstruction(this.fixture.scene, new GDGlobals(), new BasicArrayList[0],
                "SpriteMultitouchJoystick::StickForce", false, new String[]{"", ">", "0", "1", "Secondary"});
        TestCase.assertFalse(force.execute());
        final PointFactory points = PointFactory.getInstance();
        state.startTouch(7, points.createXY(4, 4));
        state.moveTouch(7, points.createXY(16, 48), false);
        TestCase.assertEquals(1.0, state.touchStick(1, "Secondary", false), 0.001);
        TestCase.assertEquals(90.0, state.touchStick(1, "Secondary", true), 0.001);
        TestCase.assertEquals(0.0, state.touchStick(1, "Primary", false), 0.001);
        TestCase.assertEquals(0.0, state.touchStick(2, "Secondary", false), 0.001);
        TestCase.assertTrue(force.execute());
        state.moveTouch(7, points.createXY(16, 48), true);
        TestCase.assertFalse(force.execute());
    }
}

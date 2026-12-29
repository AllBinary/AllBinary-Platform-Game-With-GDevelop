package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDUpgradePickerTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDGlobals game = new GDGlobals();
    private final GDInstructionState input = this.fixture.scene.instructions;

    private GDInstruction instruction(final String name, final String... args) {
        return new GDInstruction(this.fixture.scene, this.game, new BasicArrayList[0],
                "UpgradePicker::UpgradePicker::" + name, false, args);
    }

    private GDGameLayer openPicker() throws Exception {
        final GDGameLayer layer = this.fixture.layer(0);
        layer.gdObject.width = 900;
        layer.gdObject.height = 565;
        layer.setVisible(true);
        layer.configureUpgradePicker("Choose", "Upgrades", "Reroll", 1, 22, true, true, false);
        this.input.timeScale = 0.75;
        this.input.beginFrame(16);
        this.instruction("AddCard", "Target", "\"boots\"", "\"Swift Boots\"", "\"Run faster\"", "\"Boots\"",
                "\"Rare\"", "\"LV 1\"", "\"+25% Speed\"").execute();
        this.instruction("AddCard", "Target", "\"heart\"", "\"Heart\"", "\"More health\"", "\"Heart\"",
                "\"Epic\"", "\"LV 2\"", "\"+40 HP\"").execute();
        this.instruction("Open", "Target").execute();
        assertTrue(this.instruction("IsOpen", "Target").execute());
        assertEquals(0, this.input.timeScale, 0.0001);
        assertEquals(2, layer.upgradePicker.count());
        this.input.finishFrame();
        this.input.beginFrame(16);
        return layer;
    }

    public void testKeyboardAndOneFrameSelection() throws Exception {
        final GDGameLayer layer = this.openPicker();
        this.input.key('2', true);
        assertFalse(this.instruction("IsCardPicked", "Target", "\"boots\"").execute());
        assertTrue(this.instruction("IsCardPicked", "Target", "\"heart\"").execute());
        assertFalse(this.instruction("IsOpen", "Target").execute());
        assertEquals(0.75, this.input.timeScale, 0.0001);
        this.input.finishFrame();
        this.input.beginFrame(16);
        assertFalse(this.instruction("WasCardPicked", "Target").execute());
        layer.upgradePicker.reset();
        assertEquals(0, layer.upgradePicker.count());
    }

    public void testPointerRerollAndChoice() throws Exception {
        final GDGameLayer layer = this.openPicker();
        this.tap(450, 500);
        assertTrue(this.instruction("WasRerolled", "Target").execute());
        assertEquals(0, layer.upgradePicker.rerolls);
        assertTrue(this.instruction("IsOpen", "Target").execute());
        this.instruction("SetRerollCount", "Target", "Target.RerollCount() + 2").execute();
        assertEquals(2, layer.upgradePicker.rerolls);
        this.input.finishFrame();
        this.input.beginFrame(16);
        this.tap(200, 260);
        assertTrue(this.instruction("IsCardPicked", "Target", "\"boots\"").execute());
        assertFalse(this.instruction("WasRerolled", "Target").execute());
        assertEquals(0.75, this.input.timeScale, 0.0001);
    }

    private void tap(final int x, final int y) throws Exception {
        final PointFactory points = PointFactory.getInstance();
        this.input.startTouch(1, points.createXY(x, y));
        this.input.moveTouch(1, points.createXY(x, y), true);
    }
}

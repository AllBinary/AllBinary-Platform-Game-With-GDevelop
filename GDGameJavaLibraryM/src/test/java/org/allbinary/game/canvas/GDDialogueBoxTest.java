package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDDialogueBoxTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDGlobals game = new GDGlobals();
    private final GDInstructionState state = this.fixture.scene.instructions;

    private GDInstruction node(final String operation, final String... args) {
        return new GDInstruction(this.fixture.scene, this.game, new BasicArrayList[0],
                "DialogueBox::DialogueBox::" + operation, false, args);
    }

    private GDDialogueBox setupBox(final boolean closeAtEnd) throws Exception {
        final GDGameLayer layer = this.fixture.layer(190);
        layer.setPosition(190, 440, layer.getZP());
        layer.setVisible(true);
        layer.gdObject.width = 900;
        layer.gdObject.height = 264;
        layer.dialogueBox = new GDDialogueBox(50, true, true, false, true, true, closeAtEnd, true,
                "Same as the variant", 10, new int[]{900, 264, 202, 90, 622, 54, 320, 57, 54, 240, 12});
        this.state.beginFrame(16);
        return layer.dialogueBox;
    }

    private void nextFrame() {
        this.state.finishFrame();
        this.state.beginFrame(100);
    }

    private void tap(final int x, final int y) throws Exception {
        final PointFactory point = PointFactory.getInstance();
        this.state.startTouch(1, point.createXY(x, y));
        this.state.moveTouch(1, point.createXY(x, y), true);
    }

    public void testQueueSkipAndPause() throws Exception {
        final GDDialogueBox box = this.setupBox(true);
        this.state.timeScale = 0.75;
        this.node("SetShouldPauseGame", "Target", "yes").execute();
        this.node("AddLine", "Target", "\"Elder\"", "\"A sufficiently long line to skip.\"", "\"Hat\"").execute();
        this.node("AddLine", "Target", "\"\"", "\"OK\"", "\"\"").execute();
        assertTrue(this.node("IsOpen", "Target").execute());
        assertEquals(0, this.state.timeScale, 0.0001);
        assertEquals(2, box.lineCount());
        this.nextFrame();
        assertTrue(this.node("WasTypedCharacter", "Target").execute());
        this.nextFrame();
        this.tap(120, 120);
        assertFalse(this.node("IsTyping", "Target").execute());
        assertEquals(0, box.lineIndex());
        this.nextFrame();
        this.tap(120, 120);
        assertTrue(this.node("HasJustAdvanced", "Target").execute());
        assertEquals(1, box.lineIndex());
        this.nextFrame();
        assertFalse(this.node("IsTyping", "Target").execute());
        this.node("Advance", "Target").execute();
        assertTrue(this.node("WasFinished", "Target").execute());
        assertFalse(box.isOpen());
        assertEquals(0.75, this.state.timeScale, 0.0001);
        this.nextFrame();
        assertFalse(this.node("WasFinished", "Target").execute());
    }

    public void testMerchantChoiceAndBranch() throws Exception {
        final GDDialogueBox box = this.setupBox(true);
        this.node("AddLine", "Target", "\"Merchant\"", "\"Shop?\"", "\"Coins\"").execute();
        this.node("AddChoice", "Target", "\"buy\"", "\"Buy\"").execute();
        this.node("AddChoice", "Target", "\"sell\"", "\"Sell\"").execute();
        this.node("AddChoice", "Target", "\"leave\"", "\"Leave\"").execute();
        this.nextFrame();
        assertTrue(this.node("IsWaitingForChoice", "Target").execute());
        this.nextFrame();
        this.tap(876, 331);
        assertFalse(this.node("IsChoicePicked", "Target", "\"buy\"").execute());
        assertTrue(this.node("IsChoicePicked", "Target", "\"sell\"").execute());
        assertEquals("sell", this.node("WasChoicePicked", "Target").text("Target.PickedChoice()"));
        this.node("AddLine", "Target", "\"Merchant\"", "\"Sold!\"", "\"Coins\"").execute();
        this.nextFrame();
        assertFalse(this.node("WasChoicePicked", "Target").execute());
        assertTrue(box.isOpen());
        assertEquals(1, box.lineCount());
        assertFalse(box.waiting());
    }

    public void testYarnKeepsBoxOpen() throws Exception {
        final GDDialogueBox box = this.setupBox(false);
        this.node("ShowLine", "Target", "\"Oracle\"", "\"First\"", "\"\"").execute();
        this.node("SkipTyping", "Target").execute();
        this.node("Advance", "Target").execute();
        assertTrue(this.node("WasFinished", "Target").execute());
        assertTrue(box.isOpen());
        this.node("ShowLine", "Target", "\"Oracle\"", "\"Next\"", "\"\"").execute();
        assertEquals(1, box.lineCount());
        assertTrue(box.typing());
        this.node("Close", "Target").execute();
        assertFalse(box.isOpen());
    }
}

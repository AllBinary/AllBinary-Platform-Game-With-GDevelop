package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

public final class GDGamepadTesterTest extends TestCase {
    private final GDGridCopiesTest.GridScene scene = new GDGridCopiesTest.GridScene();
    private final GDGlobals game = new GDGlobals();
    private final GDInstructionState state = this.scene.instructions;

    private GDInstruction node(final String type, final String... parameters) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0], type, false, parameters);
    }

    public void testPlayerLoopAndSelection() throws Exception {
        final GDExtensionObjectList factory = new GDGridCopiesTest().factory("Tile", this.scene.TileGDGameLayerList);
        final GDInstruction increase = this.node("SetNumberVariable", "PlayerId", "+", "1");
        final GDInstruction assign = this.node("GamepadTester::GamepadTester::SetPlayerId", "Tile", "=", "PlayerId", "")
                .withGamepadTester(new String[0][], 840, 200, 840, 860);
        final GDInstruction filter = this.node("GamepadTester::GamepadTester::PlayerId", "Tile", "=", "PlayerId", "")
                .withInstanceFilters(12, new int[0]);
        final GDInstruction dim = this.node("OpacityCapability::OpacityBehavior::SetValue", "Tile", "Opacity", "=", "63")
                .withInstanceFilters(-1, new int[]{12});
        final GDInstruction brighten = this.node("OpacityCapability::OpacityBehavior::SetValue", "Tile", "Opacity", "=", "255")
                .withInstanceFilters(-1, new int[]{12});
        final GDInstruction connected = this.node("Gamepads::C_Controller_X_is_connected", "", "PlayerId", "");
        assertFalse(this.state.sceneStarted);
        this.state.open();
        this.state.gamepadStick(2, "Test controller", false, -0.5f, 1);
        for (int i = 0; i < 4; i++) {
            assertTrue(increase.execute());
            assertTrue(this.state.sceneStarted);
            final int y = (int)this.state.readDecimal(this.scene, this.game, "220 * (PlayerId - 1)");
            assertEquals(i * 220, y);
            final GDGameLayer tile = factory.create(this.state, 0, y, "");
            assertTrue(assign.executePicked(new GDGameLayer[]{tile}));
            assertTrue(filter.execute());
            assertTrue(dim.execute());
            if (connected.execute()) { assertTrue(brighten.execute()); }
        }
        this.state.finishFrame();
        assertFalse(this.state.sceneStarted);
        assertEquals(0, this.state.eventNumber("PlayerId"));
        assertEquals(4, this.scene.TileGDGameLayerList.size());
        for (int i = 0; i < 4; i++) {
            final GDGameLayer tile = (GDGameLayer)this.scene.TileGDGameLayerList.get(i);
            assertEquals(840, tile.gdObject.width);
            assertEquals(i + 1, tile.gamepadTester[0].player);
            assertEquals(i == 1, tile.gamepadTester[0].connected());
            assertEquals(i == 1 ? 255 : 63, (int)tile.gdObject.opacity);
        }
    }

    public void testReleaseAndDisconnectClearState() throws Exception {
        final GDGamepadTester display = new GDGamepadTester(this.state, 3, new String[0][], 840, 200, 840, 860);
        assertFalse(display.connected());
        this.state.gamepadStick(3, "Test controller", true, 0.5f, -1);
        this.state.gamepadButtonState(3, "Test controller", "Xbox", "Up", 12, true);
        assertTrue(display.connected());
        assertEquals("Up", display.direction());
        assertEquals(0, display.offset(false, false));
        assertEquals(17, display.offset(true, false));
        assertEquals(-34, display.offset(true, true));
        this.state.gamepadButtonState(3, "Test controller", "Xbox", "Up", 12, false);
        assertEquals("Default", display.direction());
        this.state.gamepadButtonState(3, "Test controller", "Xbox", "Left", 14, true);
        this.state.disconnectGamepad(3);
        assertFalse(display.connected());
        assertEquals("Default", display.direction());
        assertEquals(0, display.offset(true, false));
    }
}

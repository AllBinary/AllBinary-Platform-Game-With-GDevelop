package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

public final class GDLocalPlayerTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDGlobals game = new GDGlobals();
    private final GDInstructionState state = this.fixture.scene.instructions;

    public void testBehaviorSetterAndResetReceiveEachPlayer() throws Exception {
        final GDGameLayer first = this.fixture.layer(0);
        final GDGameLayer second = this.fixture.layer(48);
        this.state.initializeBombPlayer(first, "PlayerBehavior", 1, 2, 2, "RShift");
        this.state.initializeBombPlayer(second, "PlayerBehavior", 2, 2, 2, "LShift");
        this.state.variables.set(this.game, "BombCapacity", 3);
        this.fixture.scene.activate();
        try {
            final GDExtensionExpression reset = new GDExtensionExpression(-1, this.game, this,
                    new String[]{"", "Object", "Behavior"}) {
                @Override
                protected void evaluate(final Frame frame) throws Exception {
                    frame.extension = "Player";
                    frame.behaviorType = "PlayerBehavior";
                    frame.action("Player::PlayerBehavior::SetPropertyBombCapacity", false,
                            new String[]{"Object", "Behavior", "=", "InitialBombCapacity"});
                }
            };
            this.game.registerExtensionNode("Player__PlayerBehavior__ResetPowersGDNode", reset);
            final GDExtensionExpression setter = new GDExtensionExpression(-2, this.game, this,
                    new String[]{"", "Object", "Behavior", "Value"}) {
                @Override
                protected void evaluate(final Frame frame) throws Exception {
                    frame.extension = "Player";
                    frame.behaviorType = "PlayerBehavior";
                    frame.defaultValue("Id", "Number", "1");
                    frame.action("Player::PlayerBehavior::SetPropertyInitialBombCapacity", false,
                            new String[]{"Object", "Behavior", "=", "Value"});
                    frame.action("Player::PlayerBehavior::ResetPowers", false,
                            new String[]{"Object", "Behavior", ""});
                }
            };
            final String[] parameters = {"Target", "PlayerBehavior", "=", "BombCapacity", ""};
            final String[] types = {"object", "behavior"};
            setter.processBehavior(this.fixture.scene, parameters, types, -1, new GDGameLayer[0]);
            assertEquals(3.0, this.state.variables.get(first.gdObject, "__behavior.PlayerBehavior.BombCapacity"));
            assertEquals(3.0, this.state.variables.get(second.gdObject, "__behavior.PlayerBehavior.BombCapacity"));
            assertEquals(2.0, this.state.variables.get(second.gdObject, "__behavior.PlayerBehavior.Id"));
            assertEquals("LShift", this.state.variables.get(second.gdObject, "Keys.Bomb"));
            parameters[3] = "4";
            setter.processBehavior(this.fixture.scene, parameters, types, -1, new GDGameLayer[]{second});
            assertEquals(3.0, this.state.variables.get(first.gdObject, "__behavior.PlayerBehavior.BombCapacity"));
            assertEquals(4.0, this.state.variables.get(second.gdObject, "__behavior.PlayerBehavior.BombCapacity"));
        } finally {
            this.fixture.scene.deactivate();
        }
    }

    public void testLocalPlacementUsesOnlyThePickedPlayer() throws Exception {
        final GDGridCopiesTest factory = new GDGridCopiesTest();
        final GDGridCopiesTest.GridScene scene = new GDGridCopiesTest.GridScene();
        final GDInstructionState controls = scene.instructions;
        final GDExtensionObjectList players = factory.factory("Tile", scene.TileGDGameLayerList);
        final GDGameLayer first = players.create(controls, 48, 48, "");
        final GDGameLayer second = players.create(controls, 105, 97, "");
        controls.initializeBombPlayer(first, "PlayerBehavior", 1, 2, 2, "RShift");
        controls.initializeBombPlayer(second, "PlayerBehavior", 2, 1, 4, "LShift");
        final String[] parameters = {"Tile", "PlayerBehavior", "Mine", "BombBehavior", ""};
        final GDInstruction allowed = new GDInstruction(scene, this.game, new BasicArrayList[0],
                "Player::PlayerBehavior::CanPutBomb", false, parameters).withObjectSlot(0);
        final GDInstruction place = new GDInstruction(scene, this.game, new BasicArrayList[0],
                "Player::PlayerBehavior::PutBomb", false, parameters).withObjectSlot(0)
                .withNamedObject("Mine", factory.factory("Mine", scene.MineGDGameLayerList));
        final GDGameLayer[] pick = {second};
        assertTrue(allowed.executePicked(pick));
        assertTrue(place.executePicked(pick));
        assertEquals(1, scene.MineGDGameLayerList.size());
        final GDGameLayer bomb = (GDGameLayer) scene.MineGDGameLayerList.get(0);
        assertEquals(96, bomb.getXP());
        assertEquals(96, bomb.getYP());
        assertEquals(2, controls.variables.get(bomb.gdObject, "__behavior.BombBehavior.PlayerId"));
        assertEquals(4, controls.variables.get(bomb.gdObject, "__behavior.BombBehavior.ExplosionRange"));
        second.setPosition(200, 200, 0);
        second.updateGDObject(0);
        assertFalse(allowed.executePicked(pick));
        pick[0] = first;
        assertTrue(allowed.executePicked(pick));
        assertTrue(place.executePicked(pick));
        assertFalse(allowed.executePicked(pick));
        assertEquals(2, scene.MineGDGameLayerList.size());
    }

    public void testRemappedPlayersMoveIndependently() throws Exception {
        final GDGameLayer first = this.fixture.layer(40);
        final GDGameLayer fourth = this.fixture.layer(100);
        this.state.key(Canvas.LEFT, true);
        this.state.key('6', true);
        this.state.topDown.remappedControls(first, this.state, "RemapForTopdown", "Up", "Left", "Down", "Right");
        this.state.topDown.remappedControls(fourth, this.state, "RemapForTopdown", "Numpad8", "Numpad4", "Numpad5", "Numpad6");
        this.state.topDown.step(first, this.state, 50, false, true, 200, 16000, 16000, false, 180, 0, 0);
        this.state.topDown.step(fourth, this.state, 50, false, true, 200, 16000, 16000, false, 180, 0, 0);
        assertEquals(30, first.getXP());
        assertEquals(110, fourth.getXP());
    }
}

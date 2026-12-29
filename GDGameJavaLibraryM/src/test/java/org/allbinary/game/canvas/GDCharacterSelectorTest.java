package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDCharacterSelectorTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction node(final String operation, final String... parameters) {
        return new GDInstruction(this.fixture.scene, this.game, new BasicArrayList[0], operation, false, parameters);
    }

    public void testHeroFocusConfirmationAndGlobalChoice() throws Exception {
        final GDGameLayer selector = this.fixture.layer(0);
        selector.configureCharacterSelector(new String[]{"Choose your hero", "Speed", "Power", "Defense", "Select", "Selected", "Unlock"},
                new int[]{900,640,88,277,64,64,748,277,64,64,340,508,220,66}, new String[0][]);
        final GDInstructionState state = this.fixture.scene.instructions;
        state.variables.set(this.game, "Hero", "knight");
        final String prefix = "CharacterSelector::CharacterSelector::";
        for (final String id : new String[]{"knight", "elf", "wizard"}) {
            TestCase.assertTrue(this.node(prefix + "AddItem", "Target", "\"" + id + "\"", "\"" + id + "\"", "\"\"", "\"\"").execute());
        }
        TestCase.assertTrue(this.node(prefix + "SelectItem", "Target", "Hero").execute());
        final GDInstruction selected = this.node(prefix + "WasItemSelected", "Target", "");
        TestCase.assertFalse(selected.execute());
        state.finishFrame();
        state.beginFrame(20);
        state.key('D', true);
        TestCase.assertFalse(selected.execute());
        TestCase.assertEquals("elf", selected.text("Target.FocusedItem()"));
        TestCase.assertEquals("knight", selected.text("Target.SelectedItem()"));
        state.key('D', false);
        state.finishFrame();
        state.beginFrame(20);
        state.key(32, true);
        TestCase.assertTrue(selected.execute());
        TestCase.assertTrue(this.node("SetStringVariable", "Hero", "=", "Target.SelectedItem()").execute());
        TestCase.assertEquals("elf", state.variables.get(this.game, "Hero"));
        TestCase.assertEquals("elfIdle", selected.text("Hero + \"Idle\""));
        state.key(32, false);
        state.finishFrame();
        state.beginFrame(20);
        TestCase.assertFalse(selected.execute());
        selector.setPosition(190, 40, 0);
        selector.updateGDObject(0);
        final PointFactory points = PointFactory.getInstance();
        state.finishFrame();
        state.beginFrame(20);
        state.startTouch(7, points.createXY(970, 349));
        state.moveTouch(7, points.createXY(970, 349), true);
        TestCase.assertFalse(selected.execute());
        TestCase.assertEquals("wizard", selected.text("Target.FocusedItem()"));
        state.finishFrame();
        state.beginFrame(20);
        state.startTouch(7, points.createXY(640, 581));
        state.moveTouch(7, points.createXY(640, 581), true);
        TestCase.assertTrue(selected.execute());
        TestCase.assertEquals("wizard", selected.text("Target.SelectedItem()"));
    }

    public void testQuestEntryAndInventory() throws Exception {
        final GDGameLayer panel = this.fixture.layer(0);
        final GDInstructionState state = this.fixture.scene.instructions;
        panel.questPanel = state.quests.panel("ObjectiveTracker", "Objectives", "", 380, 118);
        TestCase.assertTrue(this.node("Objectives::ObjectiveTracker::AddObjective", "Target", "\"key\"", "\"Find the key\"", "0").execute());
        TestCase.assertTrue(this.node("InventoryUI::DefineItem", "", "\"key\"", "\"Golden key\"", "\"\"", "\"Key\"", "\"Item\"").execute());
        TestCase.assertTrue(this.node("Inventories::SetItemCount", "", "=", "0", "\"Inventory\"", "\"key\"").execute());
        final GDInstruction hasKey = this.node("Inventories::HasItem", "", "\"Inventory\"", "\"key\"");
        TestCase.assertFalse(hasKey.execute());
        TestCase.assertTrue(this.node("InventoryUI::AddItems", "", "\"Inventory\"", "\"key\"", "1").execute());
        TestCase.assertTrue(hasKey.execute());
        TestCase.assertTrue(this.node("Objectives::ObjectiveTracker::CompleteObjective", "Target", "\"key\"").execute());
        TestCase.assertTrue(this.node("Inventories::RemoveItem", "", "\"Inventory\"", "\"key\"").execute());
        TestCase.assertFalse(hasKey.execute());
    }
}

package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

public final class GDLinkedGridTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction node(final String type, final String... parameters) {
        return new GDInstruction(this.fixture.scene, this.game, new BasicArrayList[0], type, false, parameters);
    }

    private GDGameLayer seed(final int x) throws Exception {
        final GDGameLayer layer = this.fixture.layer(x);
        this.fixture.scene.TargetGDGameLayerList.remove(layer);
        this.fixture.scene.LabelGDGameLayerList.add(layer);
        return layer;
    }

    public void testExternalLabelsStayBoundToTheirCreatingCell() throws Exception {
        final GDInstruction link = this.node("LinkedObjects::LinkObjects", "", "Target", "Label");
        final GDGameLayer[] cells = new GDGameLayer[170];
        for (int i = 0; i < cells.length; i++) {
            cells[i] = this.seed(i);
            for (int j = 0; j < 3; j++) {
                final GDGameLayer label = this.fixture.layer(i);
                TestCase.assertTrue(link.linkCreated(label, cells[i]));
                TestCase.assertEquals(1, label.linkedGDGameLayerList.size());
                TestCase.assertSame(cells[i], label.linkedGDGameLayerList.get(0));
            }
        }
        for (final GDGameLayer cell : cells) {
            TestCase.assertEquals(3, cell.linkedGDGameLayerList.size());
        }
    }

    public void testMovingSelectionBetweenTerrainAndUnitLayerPreservesLogicalZ() throws Exception {
        final GDGameLayer unit = this.seed(50);
        final GDGameLayer selection = this.fixture.layer(0);
        final GDInstructionState state = this.fixture.scene.instructions;
        unit.gdObject.gdLayerName = "Units";
        unit.gdObject.zOrder = 574;
        state.registerPlacementDepth(unit.gdObject, 174, false);
        selection.gdObject.gdLayerName = "";
        selection.gdObject.zOrder = 381;
        state.registerPlacementDepth(selection.gdObject, 181, false);
        selection.setPosition(0, 0, 381);
        TestCase.assertTrue(this.node("ChangeLayer", "Target", "\"Units\"").execute());
        TestCase.assertEquals("Units", selection.gdObject.gdLayerName);
        TestCase.assertEquals(581, selection.getZP());
        TestCase.assertEquals(181, selection.gdObject.zOrder - selection.gdObject.placementDepthBase);
        TestCase.assertTrue(this.node("ChangeLayer", "Target", "\"\"").execute());
        TestCase.assertEquals(381, selection.getZP());
        TestCase.assertEquals(200, selection.gdObject.placementDepthBase);
    }

    public void testClickSelectsOneUnitAndUsesItsOwnTravelBudget() throws Exception {
        final GDGameLayer boat = this.seed(20);
        final GDGameLayer car = this.seed(80);
        final GDGameLayer start = this.fixture.layer(80);
        final GDGameLayer road = this.fixture.layer(136);
        final GDGameLayer[] slots = {boat, car};
        final GDInstructionState state = this.fixture.scene.instructions;
        state.variables.set(boat.gdObject, "costClass", "Naval");
        state.variables.set(car.gdObject, "costClass", "Ground");
        state.variables.set(car.gdObject, "speed", 2);
        state.variables.set(start.gdObject, "linktools_Cost.Ground", 1);
        state.variables.set(road.gdObject, "linktools_Cost.Ground", 2);
        final GDInstruction cell = this.node("CollisionPoint", "Target", "Label.X()", "Label.Y()")
                .withInstanceFilters(500, new int[0]);
        TestCase.assertTrue(cell.executeLinkSource(slots, 1));
        final GDInstruction link = this.node("LinkedObjects::LinkObjects", "", "Target", "Label")
                .withInstanceFilters(-1, new int[]{500});
        TestCase.assertTrue(link.executeLinkSource(slots, 1));
        TestCase.assertEquals(0, boat.linkedGDGameLayerList.size());
        TestCase.assertTrue(car.linkedGDGameLayerList.contains(start));
        GDInstruction.link(start, road);
        final GDInstruction click = this.node("CollisionPoint", "Label", "85", "5")
                .withInstanceFilters(501, new int[0]);
        TestCase.assertTrue(click.execute());
        TestCase.assertFalse(state.isPicked(501, boat));
        TestCase.assertTrue(state.isPicked(501, car));
        final GDInstruction previous = this.node("LinkedObjects::PickObjectsLinkedTo", "", "Marker", "Label")
                .withInstanceFilters(502, new int[]{501});
        TestCase.assertFalse(previous.execute());
        final GDInstruction reach = this.node("LinkTools::CanReachWithMaxWeight", "", "Target", "Label",
                "\"\"", "Label.Variable(speed)", "Label.VariableString(costClass)", "100", "yes")
                .withInstanceFilters(503, new int[]{501});
        TestCase.assertTrue(reach.execute());
        TestCase.assertTrue(state.isPicked(503, road));
    }

    public void testWeightedCostsAndMissingClass() throws Exception {
        final GDGameLayer unit = this.seed(0);
        final GDGameLayer start = this.fixture.layer(10);
        final GDGameLayer forest = this.fixture.layer(20);
        final GDGameLayer water = this.fixture.layer(30);
        final GDGameLayer beyond = this.fixture.layer(40);
        final GDInstructionState state = this.fixture.scene.instructions;
        state.variables.set(start.gdObject, "linktools_Cost.GroundUnit", "1");
        state.variables.set(unit.gdObject, "linktools_Cost.GroundUnit", "2");
        TestCase.assertTrue(this.node("ExtendedVariables::A_CopyAllObjectVariables").copyGridFields(unit, forest,
                new String[][]{{"Target", "linktools_Cost.GroundUnit", "1"}, {"Target", "terrain", "Forest"}}));
        TestCase.assertEquals("Forest", state.variables.get(forest.gdObject, "terrain"));
        state.variables.set(beyond.gdObject, "linktools_Cost.GroundUnit", "1");
        GDInstruction.link(unit, start);
        GDInstruction.link(start, forest);
        GDInstruction.link(start, water);
        GDInstruction.link(forest, beyond);
        final GDInstruction reach = this.node("LinkTools::CanReachWithMaxWeight", "", "Target", "Label",
                "\"\"", "2", "\"GroundUnit\"", "100", "yes").withInstanceFilters(101, new int[0]);
        TestCase.assertTrue(reach.execute());
        TestCase.assertTrue(state.isPicked(101, start));
        TestCase.assertTrue(state.isPicked(101, forest));
        TestCase.assertFalse(state.isPicked(101, water));
        TestCase.assertFalse(state.isPicked(101, beyond));
        TestCase.assertEquals(0.0, reach.numericVariable(start.gdObject, GDLinkedGrid.DISTANCE), 0.001);
        TestCase.assertEquals(2.0, reach.numericVariable(forest.gdObject, GDLinkedGrid.DISTANCE), 0.001);
    }

    public void testRemovingHighlightsOnlyClearsMarkersLinkedToSelectedUnit() throws Exception {
        final GDGameLayer unit = this.seed(0);
        final GDGameLayer first = this.fixture.layer(10);
        final GDGameLayer second = this.fixture.layer(20);
        final GDGameLayer unrelated = this.fixture.layer(30);
        GDInstruction.link(unit, first);
        GDInstruction.link(unit, second);
        final GDInstruction pick = this.node("LinkedObjects::PickObjectsLinkedTo", "", "Target", "Label")
                .withInstanceFilters(420, new int[0]);
        TestCase.assertTrue(pick.execute());
        TestCase.assertTrue(this.node("Delete", "Target", "").withUnlinkOnDelete()
                .withInstanceFilters(-1, new int[]{420}).execute());
        TestCase.assertFalse(pick.execute());
        TestCase.assertTrue(first.isDestroyed());
        TestCase.assertTrue(second.isDestroyed());
        TestCase.assertFalse(unrelated.isDestroyed());
        TestCase.assertEquals(0, unit.linkedGDGameLayerList.size());
        TestCase.assertEquals(0, first.linkedGDGameLayerList.size());
    }

    public void testStreetDistanceAndDepthBound() throws Exception {
        final GDGameLayer distant = this.seed(0);
        final GDGameLayer close = this.seed(10);
        final GDGameLayer first = this.fixture.layer(30);
        final GDGameLayer second = this.fixture.layer(40);
        final GDGameLayer third = this.fixture.layer(50);
        final GDInstructionState state = this.fixture.scene.instructions;
        state.variables.set(distant.gdObject, "wellDistance", 8);
        state.variables.set(close.gdObject, "wellDistance", 3);
        GDInstruction.link(distant, first);
        GDInstruction.link(close, first);
        GDInstruction.link(first, second);
        GDInstruction.link(second, third);
        final GDInstruction weighted = this.node("LinkTools::CanReachWithMaxWeight", "", "Target", "Label",
                "\"wellDistance\"", "12", "\"\"", "2", "").withInstanceFilters(102, new int[0]);
        TestCase.assertTrue(weighted.execute());
        TestCase.assertEquals(4.0, weighted.number("LinkTools::CostSum(Target)"), 0.001);
        TestCase.assertTrue(state.isPicked(102, second));
        TestCase.assertFalse(state.isPicked(102, third));
        final GDInstruction length = this.node("LinkTools::CanReachWithMaxLength", "", "Target", "Label", "1", "\"\"")
                .withInstanceFilters(103, new int[0]);
        TestCase.assertTrue(length.execute());
        TestCase.assertTrue(state.isPicked(103, first));
        TestCase.assertFalse(state.isPicked(103, second));
        TestCase.assertEquals(1.0, length.number("LinkTools::this.gdUtil.CostSum(Target)"), 0.001);
    }

    public void testWeightedMovementSkipsUncrossableShortcutAndSurvivesDeletingMarker() throws Exception {
        final GDGameLayer actor = this.seed(0);
        final GDGameLayer water = this.fixture.layer(10);
        final GDGameLayer grass = this.fixture.layer(20);
        final GDGameLayer marker = this.fixture.layer(40);
        this.fixture.scene.TargetGDGameLayerList.remove(marker);
        final GDInstructionState state = this.fixture.scene.instructions;
        final BasicArrayList markers = new BasicArrayListD();
        markers.add(marker);
        state.variables.set(this.fixture.scene, "MarkerGDGameLayerList", markers);
        state.variables.set(grass.gdObject, "linktools_Cost.Ground", 1);
        GDInstruction.link(actor, water);
        GDInstruction.link(water, marker);
        GDInstruction.link(actor, grass);
        GDInstruction.link(grass, marker);
        final String behavior = "LinkPathFinding";
        final String prefix = "LinkTools::LinkPathFinding::";
        TestCase.assertTrue(this.node(prefix + "MoveTo", "Label", behavior, "Target", "Marker", "\"Ground\"").execute());
        marker.setDestroyed(true);
        final GDInstruction moving = this.node(prefix + "IsMoving", "Label", behavior);
        final GDInstruction node = this.node(prefix + "HasReachedNode", "Label", behavior);
        final GDInstruction destination = this.node(prefix + "HasReachedDestination", "Label", behavior);
        TestCase.assertTrue(moving.execute());
        state.stepLinkedPaths(this.fixture.scene.LabelGDGameLayerList, behavior, 100, 400, 200, false, 180, 0);
        TestCase.assertEquals(4, actor.getXP());
        TestCase.assertFalse(node.execute());
        state.stepLinkedPaths(this.fixture.scene.LabelGDGameLayerList, behavior, 200, 400, 200, false, 180, 0);
        TestCase.assertTrue(node.execute());
        TestCase.assertEquals(20, actor.getXP());
        TestCase.assertFalse(destination.execute());
        state.stepLinkedPaths(this.fixture.scene.LabelGDGameLayerList, behavior, 200, 400, 200, false, 180, 0);
        TestCase.assertTrue(destination.execute());
        TestCase.assertFalse(moving.execute());
        TestCase.assertEquals(40, actor.getXP());
        TestCase.assertTrue(this.node(prefix + "ForgetPath", "Label", behavior).execute());
        TestCase.assertFalse(destination.execute());
    }

    public void testIsometricPlacementAndNeighbors() throws Exception {
        final GDGameLayer origin = this.fixture.layer(1);
        origin.setPosition(1, 31, 0);
        origin.updateGDObject(0);
        final GDGameLayer left = this.seed(-31);
        left.setPosition(-31, 47, 0);
        left.updateGDObject(0);
        final GDGameLayer diagonal = this.seed(62);
        diagonal.setPosition(62, 31, 0);
        diagonal.updateGDObject(0);
        TestCase.assertTrue(this.node("Isometry::SnapObjectToIsometricVirtualGrid", "", "Target", "62", "31", "0", "31").execute());
        TestCase.assertEquals(0, origin.getXP());
        TestCase.assertEquals(31, origin.getYP());
        TestCase.assertTrue(this.node("LinkTools::LinkIsometricRectangularNeighbors", "", "Target", "Label", "62", "31", "").execute());
        TestCase.assertTrue(left.linkedGDGameLayerList.contains(origin));
        TestCase.assertFalse(diagonal.linkedGDGameLayerList.contains(origin));
        TestCase.assertTrue(this.node("LinkTools::LinkIsometricRectangularNeighbors", "", "Target", "Label", "62", "31", "yes").execute());
        TestCase.assertEquals(2, origin.linkedGDGameLayerList.size());
    }
}

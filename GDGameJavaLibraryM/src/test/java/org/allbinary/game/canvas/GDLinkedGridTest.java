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

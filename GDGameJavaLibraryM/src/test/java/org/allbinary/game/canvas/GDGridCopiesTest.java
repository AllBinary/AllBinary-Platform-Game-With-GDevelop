package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

public final class GDGridCopiesTest extends TestCase {
    public static final class GridScene extends GDSceneGlobals {
        public final BasicArrayList TileGDGameLayerList = new BasicArrayListD();
        public final BasicArrayList MineGDGameLayerList = new BasicArrayListD();
        public int MapWidth = 5;
        public int MapHeight = 4;
        public int TotalMines = 20;
    }

    private final GridScene scene = new GridScene();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction node(final String type, final String... parameters) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0], type, false, parameters);
    }

    GDExtensionObjectList factory(final String name, final BasicArrayList list) {
        final GDObjectFactory objects = new GDObjectFactory() {
            @Override
            public GDObject get(final int width, final int height, final String objectName) {
                return new GDObject(width, height, objectName, "Sprite");
            }
        };
        final GDGameLayerFactory layers = new GDGameLayerFactory(list, new BasicArrayListD(), new Group[0],
                new BasicArrayListD(), new AnimationInterfaceFactoryInterface[]{NullRotationAnimationFactory.getFactoryInstance()},
                new BasicAnimationInterfaceFactoryInterface[0], new Rectangle(PointFactory.getInstance().ZERO_ZERO, 48, 48),
                new Rectangle[0][0], GDAnimationBehaviorBaseFactory.getInstance(), false);
        return new GDExtensionObjectList(0, name, objects, layers, list, 48, 48, 1);
    }

    public void testCollisionExaminesOnlyTheCurrentTile() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        final BasicArrayList cells = this.scene.TileGDGameLayerList;
        this.factory("Tile", cells).createGrid(state, 1, 2, 0, 0, 0, 0, "Tiles", "", 100);
        final GDGameLayer first = (GDGameLayer) cells.get(0);
        final GDGameLayer second = (GDGameLayer) cells.get(1);
        final GDGameLayer[] picked = new GDGameLayer[2];
        picked[0] = first;
        final GDInstruction empty = this.node("BooleanObjectVariable", "Tile", "HasMine", "False").withObjectSlot(0);
        final GDInstruction collision = this.node("CollisionNP", "Mine", "Tile", "", "", "yes")
                .withCollisionSlot(0).withObjectSlot(1).withIteratedCollisionTarget();
        assertTrue(empty.executePicked(picked));
        assertFalse(collision.executePicked(picked));
        final GDGameLayer mine = this.factory("Mine", this.scene.MineGDGameLayerList).create(state, 52, 0, "");
        // The headless factory has no platform collidable. Supply an explicit mask for the second tile.
        mine.gdObject.centeredParts = new double[][]{{0, 0, 8, 0, 8, 8, 0, 8}};
        assertTrue(GDInstruction.intersects(mine, second));
        assertFalse(collision.executePicked(picked));
        picked[0] = second;
        assertTrue(collision.executePicked(picked));
        assertSame(second, picked[0]);
        assertSame(mine, picked[1]);
    }

    public void testButtonPickFlowsIntoNestedChecksAndActions() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        final BasicArrayList cells = this.scene.TileGDGameLayerList;
        this.factory("Tile", cells).createGrid(state, 1, 2, 0, 0, 0, 0, "Tiles", "", 100);
        final GDGameLayer first = (GDGameLayer) cells.get(0);
        final GDGameLayer second = (GDGameLayer) cells.get(1);
        state.variables.set(first.gdObject, "HasMine", true);
        state.startTouch(4, PointFactory.getInstance().createXY(70, 20));
        state.moveTouch(4, PointFactory.getInstance().createXY(70, 20), true);
        final GDInstruction pick = this.node("ButtonStates::ButtonFSM::IsClicked", "Tile", "ButtonFSM", "")
                .withInstanceFilters(5, new int[0]);
        assertTrue(pick.execute());
        assertSame(second, state.pickedLayer(this.scene, "Tile", 5));
        assertTrue(this.node("BooleanObjectVariable", "Tile", "HasMine", "False")
                .withInstanceFilters(-1, new int[]{5}).execute());
        assertFalse(this.node("BooleanObjectVariable", "Tile", "HasMine", "True")
                .withInstanceFilters(-1, new int[]{5}).execute());
        this.node("SetBooleanObjectVariable", "Tile", "Revealed", "True", "")
                .withInstanceFilters(-1, new int[]{5}).execute();
        assertEquals(Boolean.TRUE, state.variables.get(second.gdObject, "Revealed"));
        assertFalse(state.variables.has(first.gdObject, "Revealed"));
    }

    public void testRightPressSelectsOnlyTheHitTile() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        final BasicArrayList cells = this.scene.TileGDGameLayerList;
        this.factory("Tile", cells).createGrid(state, 1, 2, 0, 0, 0, 0, "Tiles", "", 100);
        assertFalse(state.pickPressedGroup(this.scene, this.game, "Tile", "Right"));
        final GDPointer previous = GDPointer.getInstance();
        try {
            GDPointer.install(new GDPointer() {
                @Override
                public void watchButtons() { this.recordButton(3); }
            });
            GDPointer.getInstance().watchButtons();
            state.startTouch(2, PointFactory.getInstance().createXY(70, 20));
            assertFalse(state.pickPressedGroup(this.scene, this.game, "Tile", "Left"));
            assertTrue(state.pickPressedGroup(this.scene, this.game, "Tile", "Right"));
            final GDGameLayer selected = state.groupPick("Tile");
            assertSame(cells.get(1), selected);
            this.node("SetBooleanObjectVariable", "Tile", "HasFlag", "Toggle", "").withObjectSlot(0)
                    .executePicked(new GDGameLayer[]{selected});
            assertEquals(Boolean.TRUE, state.variables.get(selected.gdObject, "HasFlag"));
            assertFalse(state.variables.has(((GDGameLayer) cells.get(0)).gdObject, "HasFlag"));
            state.endGroupPick("Tile");
        } finally {
            GDPointer.install(previous);
        }
    }

    public void testPickedNeighborCountAndLabel() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        final BasicArrayList cells = this.scene.TileGDGameLayerList;
        this.factory("Tile", cells).createGrid(state, 4, 5, 415, 228, 0, 0, "Tiles", "", 100);
        final GDExtensionObjectList mines = this.factory("Mine", this.scene.MineGDGameLayerList);
        final GDInstruction calculate = this.node("MinesweeperFunctions::CalculateGridNeighbors", "", "Tile", "Mine", "")
                .withCollisionOrigin(17.5, 17.05);
        final GDInstruction hasNeighbors = this.node("BuiltinCommonInstructions::CompareNumbers",
                "MinesweeperFunctions::this.gdUtil.NeighborCount(Tile)", "!=", "0");
        final GDGameLayer rightEdge = (GDGameLayer) cells.get(9);
        final GDGameLayer between = (GDGameLayer) cells.get(8);
        final GDGameLayer below = (GDGameLayer) cells.get(13);
        assertTrue(calculate.execute());
        assertFalse(hasNeighbors.executePicked(new GDGameLayer[]{between}));
        for (final int index : new int[]{2, 4, 4}) {
            final GDObject tile = ((GDGameLayer) cells.get(index)).gdObject;
            // The sprite origin is inside the image, so a small offset must still cover the sampled center.
            mines.create(state, tile.CenterX() + 4, tile.CenterY() + 3, "");
        }
        assertTrue(calculate.execute());
        assertTrue(hasNeighbors.executePicked(new GDGameLayer[]{rightEdge}));
        assertEquals("1", hasNeighbors.text("ToString(MinesweeperFunctions::NeighborCount(Tile))"));
        assertTrue(hasNeighbors.executePicked(new GDGameLayer[]{between}));
        assertEquals("2", hasNeighbors.text("this.gdUtil.ToString(MinesweeperFunctions::this.gdUtil.NeighborCount(Tile))"));
        assertFalse(hasNeighbors.executePicked(new GDGameLayer[]{below}));
        this.scene.MineGDGameLayerList.clear();
        assertTrue(calculate.execute());
        assertFalse(hasNeighbors.executePicked(new GDGameLayer[]{between}));
    }

    public void testEmptyGridAndUniquePicks() throws Exception {
        final BasicArrayList tiles = this.scene.TileGDGameLayerList;
        final GDInstructionState state = this.scene.instructions;
        final GDInstruction grid = this.node("CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject",
                "", "Tile", "MapHeight", "MapWidth", "415", "228", "0", "0", "\"Tiles\"", "\"\"", "100", "")
                .withNamedObject("Tile", this.factory("Tile", tiles));
        assertTrue(grid.execute());
        assertEquals(20, tiles.size());
        final GDGameLayer last = (GDGameLayer) tiles.get(19);
        assertEquals(607, last.getXP());
        assertEquals(372, last.getYP());
        assertEquals(4, state.variables.get(last.gdObject, "RowID"));
        assertEquals(5, state.variables.get(last.gdObject, "ColumnID"));
        assertEquals(20, state.variables.get(last.gdObject, "CreationID"));
        assertEquals("Tiles", state.variables.get(last.gdObject, "BatchID"));
        final GDInstruction condition = this.node("BuiltinCommonInstructions::CompareNumbers",
                "this.gdUtil.Count(Mine)", "<", "this.gdUtil.Variable(this.globals.TotalMines)");
        final GDInstruction empty = this.node("BooleanObjectVariable", "Tile", "HasMine", "False")
                .withInstanceFilters(1, new int[0]);
        final GDInstruction random = this.node("PickRandomInstance", "", "Tile").withInstanceFilters(2, new int[]{1});
        final GDInstruction mark = this.node("SetBooleanObjectVariable", "Tile", "HasMine", "True", "")
                .withInstanceFilters(-1, new int[]{1, 2});
        final GDExtensionObjectList mines = this.factory("Mine", this.scene.MineGDGameLayerList);
        for (int i = 0; i < tiles.size(); i++) {
            assertTrue(condition.execute());
            assertTrue(empty.execute());
            assertTrue(random.execute());
            final GDGameLayer tile = state.pickedLayer(this.scene, "Tile", 2);
            assertFalse(Boolean.TRUE.equals(state.variables.get(tile.gdObject, "HasMine")));
            assertTrue(mark.execute());
            assertEquals(Boolean.TRUE, state.variables.get(tile.gdObject, "HasMine"));
            mines.create(state, tile.gdObject.CenterX(), tile.gdObject.CenterY(), "");
        }
        assertFalse(condition.execute());
        assertFalse(empty.execute());
    }
}

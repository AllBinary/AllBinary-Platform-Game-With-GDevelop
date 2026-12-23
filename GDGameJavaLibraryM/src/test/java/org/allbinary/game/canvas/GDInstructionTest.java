package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.json.me.JSONObject;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

public final class GDInstructionTest extends TestCase {
    public static final class Scene extends GDSceneGlobals {
        public boolean enabled;
        public int[] values = {2, 5};
        public String result = "";
        public int speed = 4;
    }

    private final Scene scene = new Scene();
    private final GDGlobals game = new GDGlobals();
    private final BasicArrayList[] channels = new BasicArrayList[0];

    private GDInstruction node(final String type, final String... params) {
        return new GDInstruction(this.scene, this.game, this.channels, type, false, params);
    }

    public void testReadNumber() throws Exception {
        final GDInstruction read = this.node("ReadNumberFromStorage", "file", "score", "", "speed");
        final JSONObject data = new JSONObject();
        data.put("score", 12);
        data.put("level", new JSONObject().put("score", new JSONObject().put("value", 0)));
        data.put("other", new JSONObject().put("str", "text"));
        assertTrue(read.readNumber(data, "score"));
        assertEquals(12, this.scene.speed);
        assertFalse(read.readNumber(data, "other"));
        assertFalse(read.readNumber(data, "level/noScore"));
        assertFalse(read.readNumber(data, "score/value"));
        assertEquals(12, this.scene.speed);
        assertTrue(read.readNumber(data, "level/score"));
        assertEquals(0, this.scene.speed);
    }

    public void testVariables() throws Exception {
        this.node("ToggleSceneVariableAsBoolean", "enabled").execute();
        assertTrue(this.scene.enabled);
        this.node("ToggleGlobalVariableAsBoolean", "enabled").execute();
        this.node("ToggleSceneVariableAsBoolean", "enabled").execute();
        assertFalse(this.scene.enabled);
        assertEquals(Boolean.TRUE, this.scene.instructions.variables.get(this.game, "enabled"));
        this.node("PushNumber", "values", "Variable(speed) * 2 + 1").execute();
        assertEquals(9, this.scene.values[2]);
        this.node("RemoveVariableAt", "values", "1").execute();
        assertTrue(this.node("VariableChildCount", "values", "=", "2").execute());
        assertEquals(9, this.scene.values[1]);
        this.node("SceneVariablePushNumber", "data.list", "Time(\"timestamp\")").execute();
        assertTrue(this.node("VariableChildExists2", "data", "\"list\"").execute());
        this.node("VariableRemoveChild", "data", "\"list\"").execute();
        assertFalse(this.node("VariableChildExists2", "data", "\"list\"").execute());
    }

    public void testScaledTicks() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        this.node("ChangeTimeScale", "", "0.5").execute();
        this.node("ChangeTimeScale", "", "-1").execute();
        this.node("ChangeLayerTimeScale", "", "\"World\"", "0.25").execute();
        assertTrue(this.node("TimeScale", "", "=", "0.5").execute());
        assertTrue(this.node("LayerTimeScale", "", "\"World\"", "=", "0.25").execute());
        final long first = state.beginFrame(11);
        assertEquals(5L, first);
        assertEquals(1L, state.layerDelta("World", first));
        assertEquals(1L, state.layerDelta("World", first));
        assertEquals(5L, state.layerDelta("HUD", first));
        final long second = state.beginFrame(11);
        assertEquals(6L, second);
        assertEquals(1L, state.layerDelta("World", second));
        this.node("ChangeTimeScale", "", "0").execute();
        assertEquals(0L, state.beginFrame(11));
        state.reset();
        assertEquals(11L, state.layerDelta("World", state.beginFrame(11)));
    }

    public void testScene() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        state.open();
        assertFalse(this.node("SceneJustResumed").execute());
        state.open();
        assertTrue(this.node("SceneJustResumed").execute());
        state.key(114, true);
        state.touchStarted = true;
        assertTrue(this.node("HasAnyTouchStarted").execute());
        assertTrue(this.node("KeyFromTextJustPressed", "", "\"r\"").execute());
        state.finishFrame();
        state.key(114, true);
        assertFalse(this.node("KeyFromTextJustPressed", "", "\"r\"").execute());
        assertFalse(this.node("HasAnyTouchStarted").execute());
        assertFalse(this.node("SceneJustResumed").execute());
        assertTrue(this.node("TimeScale", "", "=", "1").execute());
        state.layerTimeScale.put("World", 0.5);
        assertTrue(this.node("LayerTimeScale", "", "\"World\"", "<", "1").execute());
        assertTrue(this.node("PickedInstancesCount", "Absent", "=", "0").execute());
    }

    public void testGeometry() {
        final GDObject object = new GDObject(20, 10, "Actor", "Sprite");
        object.set("", 5, 6, 0);
        object.width = 20;
        object.height = 10;
        assertEquals(15.0, GDInstructionOperands.property(object, "CenterX"), 0.0);
        assertEquals(11.0, GDInstructionOperands.property(object, "BoundingBoxCenterY"), 0.0);
        assertEquals(25.0, GDInstructionOperands.property(object, "BoundingBoxRight"), 0.0);
        assertEquals(16.0, GDInstructionOperands.property(object, "BoundingBoxBottom"), 0.0);
        assertTrue(GDInstruction.around(359, 1, 3));
        assertFalse(GDInstruction.around(180, 1, 3));
        assertEquals(0.25, GDInstruction.hit(0, 5, 20, 0, 5, 0, 10, 10, false), 0.0);
        assertEquals(0.5, GDInstruction.hit(0, 5, 20, 0, 5, 0, 10, 10, true), 0.0);
        assertTrue(Double.isNaN(GDInstruction.hit(0, 5, 0, 20, 5, 0, 10, 10, false)));
        assertEquals(40, GDInstruction.clamp(80, 0, 140, 100));
    }

    public void testArguments() throws Exception {
        final String[] names = {"", "Value"};
        final boolean[] resolved = {false};
        final Runnable completion = new Runnable() {
            @Override
            public void run() {
                resolved[0] = true;
            }
        };
        final Object[] objects = {completion, "hello"};
        final int[] ints = {0, 3};
        final long[] longs = new long[0];
        final float[] floats = new float[0];
        assertTrue(this.node("CopyArgumentToVariable2", "\"Value\"", "result").executeExtension(names, objects, ints, longs, floats));
        assertEquals("hello", this.scene.result);
        assertFalse(resolved[0]);
        assertTrue(this.node("BuiltinAsync::ResolveAsyncEventsFunction").executeExtension(names, objects, ints, longs, floats));
        assertTrue(resolved[0]);
        final int[] payload = {4, 5};
        objects[1] = payload;
        assertTrue(this.node("CopyArgumentToVariable2", "\"Value\"", "values").executeExtension(names, objects, ints, longs, floats));
        payload[0] = 9;
        assertEquals(4, this.scene.values[0]);
        assertTrue(this.node("CompareArgumentAsNumber", "\"Value\"", ">", "1").executeExtension(names, new Object[0], ints, longs, floats));
        assertTrue(new GDInstruction(this.scene, this.game, this.channels, "TimeScale", true, new String[] {"", "=", "2"}).execute());
    }
}

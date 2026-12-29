package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;

public final class GDInstructionOperandsTest extends TestCase {
    private final GDInstructionOperands operands = new GDInstructionOperands(new GDSceneGlobals(), new GDGlobals());

    public void testNestedChildIteration() throws Exception {
        final GDSceneGlobals scene = this.operands.scene;
        final GDInstructionState state = scene.instructions;
        assertEquals(0,state.childKeys(scene,"Catalog.items").length);
        final ArrayList<String> entries = new ArrayList<>();
        entries.add("oak");
        entries.add("elm");
        final HashMap<String,Object> catalog = new HashMap<>();
        catalog.put("items",entries);
        this.operands.variables.set(scene,"Catalog",catalog);
        final String[] keys = state.childKeys(scene,"Catalog.items");
        assertEquals(2,keys.length);
        assertTrue(state.bindNestedChild(scene,"Catalog.items",keys[1],"index","item"));
        assertEquals("elm",this.operands.variables.get(scene,"item"));
        assertEquals("1",this.operands.variables.get(scene,"index"));
        catalog.put("items",new int[] {7,8});
        assertTrue(state.bindNestedChild(scene,"Catalog.items","0","index","item"));
        assertEquals(7,this.operands.variables.get(scene,"item"));
        catalog.put("items","");
        assertEquals(0,state.childKeys(scene,"Catalog.items").length);
    }

    public void testLocalClockFields() throws Exception {
        final double hour = this.operands.number("Time(\"hour\")");
        final double minute = this.operands.number("this.gdUtil.Time(\"min\")");
        assertTrue(hour >= 0 && hour < 24);
        assertTrue(minute >= 0 && minute < 60);
        assertTrue(this.operands.number("Time(\"timestamp\")") > 0);
        assertEquals(0L,this.operands.util.Time("unknown"));
    }

    public void testWaveIndexesAndNestedNumbers() throws Exception {
        this.operands.variables.set(this.operands.scene, "Wave", new int[] {5, 10, 15});
        this.operands.variables.set(this.operands.scene, "Index", 1);
        assertEquals(5.0, this.operands.number("Wave[0]"), 0.0);
        assertEquals(10.0, this.operands.number("Wave[Index]"), 0.0);
        assertEquals(0.0, this.operands.number("Wave[3]"), 0.0);
        assertEquals(9.0, this.operands.number("sqrt(pow(3,4))"), 0.0);
        assertEquals(1.0, this.operands.number("RandomInRange(1,1+round(clamp(0,0,4)))"), 0.0);
    }

    public void testAngleOffsetsAndCeiling() throws Exception {
        assertEquals(4.0, this.operands.number("ceil(3.01)"), 0.0);
        assertEquals(-3.0, this.operands.number("this.gdUtil.ceil(-3.1)"), 0.0);
        assertEquals(-64.0, this.operands.number("XFromAngleAndDistance(180,64)"), 0.0001);
        assertEquals(64.0, this.operands.number("this.gdUtil.YFromAngleAndDistance(90,32+32)"), 0.0001);
    }

    public void testGroupBoundsCardAndCurve() throws Exception {
        final GDInstructionPickingTest setup = new GDInstructionPickingTest();
        final GDInstructionOperands values = new GDInstructionOperands(setup.scene, new GDGlobals());
        assertEquals(0.0, values.number("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX(Target)"), 0.0);
        setup.layer(0);
        setup.layer(5);
        setup.layer(60);
        assertEquals(35.0, values.number("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX(Target)"), 0.0);
        assertEquals(5.0, values.number("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY(Target)"), 0.0);
        assertEquals(12.0, values.number("PlayingCard::this.gdUtil.Value(51)"), 0.0);
        setup.scene.instructions.curves.create("track", "M 0 0 C 1 2 3 4 22 30");
        setup.scene.instructions.curves.scale("track", 2, 3);
        assertEquals(44.0, values.number("CurvedMovement::this.gdUtil.PathEndX(\"track\")"), 0.0);
        assertEquals(90.0, values.number("CurvedMovement::PathEndY(\"track\")"), 0.0);
    }

    public void testOptionalNumericArgument() throws Exception {
        this.operands.arguments.put("duration", "");
        assertEquals(0.0, this.operands.number("GetArgumentAsNumber(\"duration\")"), 0.0);
    }

    public void testLastTopDownHeadingWhileStopped() throws Exception {
        final GDInstructionPickingTest setup = new GDInstructionPickingTest();
        final GDGameLayer actor = setup.layer(0);
        final GDInstructionState state = setup.scene.instructions;
        final GDInstructionOperands values = new GDInstructionOperands(setup.scene, new GDGlobals());
        state.topDown.control(actor, "Down");
        state.topDown.step(actor, state, 20L, false, true, 100, 1000, 1000, false, 0, 0, 0);
        state.topDown.step(actor, state, 100L, false, true, 100, 1000, 1000, false, 0, 0, 0);
        assertEquals(90.0, values.number("Target.TopDownMovement::Angle()"), 0.0001);
        assertEquals(actor.gdObject.CenterX(), values.number("Target.CenterX() + this.gdUtil.XFromAngleAndDistance(Target.TopDownMovement::this.gdUtil.Angle(),64)"), 0.0001);
        assertEquals(actor.gdObject.CenterY() + 64, values.number("Target.CenterY() + YFromAngleAndDistance(Target.TopDownMovement::Angle(),64)"), 0.0001);
    }

    public void testRaycastHeadingInDegrees() throws Exception {
        assertEquals(135.0,this.operands.number("this.gdUtil.ToDeg(this.gdUtil.atan2(2 - 1, 1 - 2))"),0.0001);
        assertEquals(-90.0,this.operands.number("ToDeg(ToRad(-90))"),0.0001);
    }

    public void testLengthOfTextExpressions() throws Exception {
        assertEquals(0.0, this.operands.number("StrLength(\"\")"), 0.0);
        assertEquals(4.0, this.operands.number("this.gdUtil.StrLength(\"a\" + NewLine() + \"bc\")"), 0.0);
    }

    public void testRandomWithStepKeepsGrid() {
        assertEquals(7,this.operands.util.RandomWithStep(7,1,2));
        assertEquals(-8,this.operands.util.RandomWithStep(-8,-7,3));
        for (int i = 0; i < 64; i++) {
            final int value = this.operands.util.RandomWithStep(-120,119,60);
            assertTrue(value >= -120 && value <= 119);
            assertEquals(0,value % 60);
        }
    }

    public void testControllerLabels() throws Exception {
        final String button = "Gamepads::this.gdUtil.LastButtonString(1, \"Xbox\")";
        assertEquals("",this.operands.text(button));
        this.operands.state.gamepadButton(1,"Controller 1","Xbox","A");
        assertEquals("Controller 1",this.operands.text("Gamepads::this.gdUtil.GamepadType(1)"));
        assertEquals("A",this.operands.text(button));
        assertEquals("",this.operands.text("Gamepads::this.gdUtil.LastButtonString(2, \"Xbox\")"));
        this.operands.state.disconnectGamepad(1);
        assertEquals("",this.operands.text(button));
    }

    public void testColor() throws Exception {
        this.operands.variables.set(this.operands.scene, "TreasureHue", -120);
        assertEquals("0;0;255", this.operands.text("ColorConversion::HslToRgb(Variable(TreasureHue),100,50)"));
        assertEquals("0;255;0", this.operands.text("ColorConversion::this.gdUtil.HslToRgb(this.gdUtil.Variable(this.globals.TreasureHue)*-1,200,50)"));
        assertEquals("128;128;128", this.operands.text("ColorConversion::HslToRgb(360,-1,50)"));
    }

    public void testText() throws Exception {
        this.operands.variables.set(this.operands.scene, "num", 5.0);
        assertEquals("https://swapi.info/api/people/5", this.operands.text("\"https://swapi.info/api/people/\" + num"));
        assertEquals("1) Mushrooms - Komiku", this.operands.text("\"1) Mushrooms - Komiku\""));
        assertEquals("a\"+b\\c6", this.operands.text("\"a\\\"+b\\\\c\" + ToString(num+1)"));
        assertEquals("this.gdUtil.TimeDelta()", this.operands.text("\"this.gdUtil.TimeDelta()\""));
    }

    public void testQualifiedVariables() throws Exception {
        this.operands.variables.set(this.operands.scene, "x", 3);
        this.operands.variables.set(this.operands.game, "x", 9);
        assertEquals(6.0, this.operands.number("this.gdUtil.GlobalVariable(this.gameGlobals.x) - this.gdUtil.Variable(globals.x)"), 0.0);
        assertEquals(0.003, this.operands.number("1e-3 * this.globals.x"), 1e-10);
        assertEquals(this.operands.util.globalsGameTickTimeDelayHelper.startTime, this.operands.number("gameTickTimeDelayHelper.startTime"), 0.0);
        assertEquals("9", this.operands.text("GlobalVariableString(this.gameGlobals.x)"));
        assertEquals("", this.operands.text("VariableString(this.globals.missing)"));
    }

    public void testCamera() throws Exception {
        this.operands.state.cameraX.put("A", 41);
        this.operands.state.cameraY.put("", -10);
        assertEquals(41.0, this.operands.number("CameraBorderLeft(\"A\", 0)"), 0.0);
        assertEquals(-10.0, this.operands.number("CameraBorderTop(EMPTY_STRING, 0)"), 0.0);
        assertEquals(41.0 + this.operands.util.SceneWindowWidth() / 2.0, this.operands.number("CameraCenterX(\"A\")"), 0.0);
    }

    public void testInvalidOperands() throws Exception {
        for (final String expression : new String[] {"Unknown()", "ColorConversion::HslToRgb(1,2)", "Variable(x", "\"open"}) {
            try {
                this.operands.text(expression);
                fail(expression);
            } catch (final IllegalArgumentException expected) {
                assertTrue(expected.getMessage().length() > 0);
            }
        }
    }
}

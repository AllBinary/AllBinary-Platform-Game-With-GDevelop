package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

/** End-to-end operand dispatch for the calls emitted by the shared action and creation templates. */
public final class GDReceiverDispatchTest extends TestCase {
    public void testImplicitSceneValuesAreLocalToCaller() throws Exception {
        final GDSceneGlobals first = new GDSceneGlobals();
        final GDSceneGlobals second = new GDSceneGlobals();
        final GDGlobals game = new GDGlobals();
        final BasicArrayList[] groups = new BasicArrayList[0];
        new GDInstruction(first,game,groups,"SetSceneVariableAsBoolean",false,new String[]{"Paused","False"}).execute();
        new GDInstruction(first,game,groups,"ToggleSceneVariableAsBoolean",false,new String[]{"Paused"}).execute();
        TestCase.assertTrue(new GDInstruction(first,game,groups,"SceneVariableAsBoolean",false,new String[]{"Paused","True"}).execute());
        TestCase.assertFalse(new GDInstruction(second,game,groups,"SceneVariableAsBoolean",false,new String[]{"Paused","True"}).execute());
        new GDInstruction(first,game,groups,"ModVarScene",false,new String[]{"ShootingDelay","=","0.1"}).execute();
        TestCase.assertEquals(0.1,first.instructions.readDecimal(first,game,"Variable(ShootingDelay)"),0.0001);
        TestCase.assertEquals(0,second.instructions.readDecimal(second,game,"Variable(ShootingDelay)"),0.0001);
    }

    public void testQuotedChangeAnimationUsesName() throws Exception {
        final GDInstructionPickingTest setup = new GDInstructionPickingTest();
        final GDGameLayer layer = setup.layer(0);
        final GDGlobals game = new GDGlobals();
        final BasicArrayList[] groups = new BasicArrayList[0];
        new GDInstruction(setup.scene,game,groups,"ChangeAnimation",false,new String[]{"Target","=","\"Pop\""}).execute();
        TestCase.assertEquals(1,layer.gdObject.animation);
        new GDInstruction(setup.scene,game,groups,"ChangeAnimation",false,new String[]{"Target","=","0"}).execute();
        TestCase.assertEquals(0,layer.gdObject.animation);
    }

    public void testDynamicModeAndGlobalScore() throws Exception {
        final GDSceneGlobals scene = new GDSceneGlobals();
        final GDGlobals game = new GDGlobals();
        final BasicArrayList[] groups = new BasicArrayList[0];
        new GDInstruction(scene,game,groups,"ModVarGlobalTxt",false,new String[]{"GameMode","=","\"Speedrun\""}).execute();
        TestCase.assertEquals("SpeedrunGame",scene.instructions.readText(scene,game,
                "this.gdUtil.GlobalVariableString(this.gameGlobals.GameMode)+\"Game\""));
        new GDInstruction(scene,game,groups,"ModVarGlobal",false,new String[]{"Score","=","7"}).execute();
        new GDInstruction(scene,game,groups,"ModVarGlobal",false,new String[]{"Score","+","3"}).execute();
        TestCase.assertEquals(10,scene.instructions.readDecimal(scene,game,"GlobalVariable(Score)"),0.0001);
    }

    public void testStructuredPointArray() throws Exception {
        final GDSceneGlobals scene = new GDSceneGlobals();
        final GDInstructionOperands values = new GDInstructionOperands(scene,new GDGlobals());
        values.variables.set(scene,"Pattern",new GDSceneGlobals.VariablePoint[] {
            new GDSceneGlobals.VariablePoint(0,0),new GDSceneGlobals.VariablePoint(-7.5,10)
        });
        values.variables.set(scene,"i",1);
        TestCase.assertEquals(-7.5,values.number("Variable(Pattern[Variable(i)].X)"),0.0001);
        TestCase.assertEquals(10,values.number("Variable(Pattern[Variable(i)].Y)"),0.0001);
    }

    public void testCustomDialogVariableAccessors() throws Exception {
        final GDInstructionPickingTest setup = new GDInstructionPickingTest();
        final GDGameLayer dialog = setup.layer(0);
        final GDInstructionOperands values = new GDInstructionOperands(setup.scene,new GDGlobals());
        values.variables.set(dialog.gdObject,"SelectedItemId","Knight");
        values.variables.set(dialog.gdObject,"ClaimedAmount",120);
        values.variables.set(dialog.gdObject,"ActiveSlotNum",3);
        TestCase.assertEquals("Knight",values.text("Target.SelectedItem()"));
        TestCase.assertEquals(120,values.number("Target.ClaimedReward()"),0.0001);
        TestCase.assertEquals(3,values.number("Target.ActiveSlot()"),0.0001);
    }

    public void testOffsetAndCameraOverloads() {
        final GDUtil util=GDUtil.getInstance();
        TestCase.assertEquals(util.CameraWidth("",0),util.CameraWidth());
        TestCase.assertEquals(util.CameraHeight("",0),util.CameraHeight());
        TestCase.assertEquals(5,util.DistanceBetweenPositions(2,4,5,8),0.0001);
        TestCase.assertEquals(64.0,util.XFromAngleAndDistance(0,64),0.0001);
        TestCase.assertEquals(-64.0,util.YFromAngleAndDistance(270,64),0.0001);
        TestCase.assertEquals(-2,util.floor(-1.1));
        TestCase.assertEquals(util.CameraBorderTop("LevelUp",0),util.CameraBorderTop("LevelUp"));
        TestCase.assertEquals(util.CameraBorderLeft("LevelUp",0),util.CameraBorderLeft("LevelUp"));
        TestCase.assertEquals(util.CameraBorderBottom("LevelUp",0),util.CameraBorderBottom("LevelUp"));
    }
    public void testSliderActivationGatesDragDetection() throws Exception {
        final GDInstructionPickingTest setup=new GDInstructionPickingTest();
        final GDGameLayer slider=setup.layer(0);
        final GDGlobals game=new GDGlobals();
        final GDInstructionState state=setup.scene.instructions;
        final String type="PanelSpriteSlider::PanelSpriteSlider::";
        final GDInstruction dragging=new GDInstruction(setup.scene,game,new BasicArrayList[0],
                type+"IsBeingDragged",false,new String[]{"Target",""});
        state.startTouch(5,PointFactory.getInstance().createXY(3,3));
        TestCase.assertTrue(dragging.execute());
        for (final String setting : new String[]{"","yes"}) {
            new GDInstruction(setup.scene,game,new BasicArrayList[0],type+"Activate",false,
                    new String[]{"Target",setting,""}).execute();
            TestCase.assertEquals("yes".equals(setting),state.enabled(slider,"PanelSpriteSlider"));
            TestCase.assertEquals("yes".equals(setting),dragging.execute());
        }
    }

    public void testComputedBackgroundKeepsQuotedChannelSeparators() throws Exception {
        final GDSceneGlobals scene=new GDSceneGlobals();
        final String expression="this.gdUtil.ToString(17) + \";\" + this.gdUtil.ToString(100+20) + \";\" + this.gdUtil.ToString(255)";
        TestCase.assertEquals(0xff1178ff,scene.instructions.readColor(scene,new GDGlobals(),expression));
    }

    public void testUnqualifiedJoystickAngleAndForce() throws Exception {
        final GDInstructionPickingTest setup=new GDInstructionPickingTest();
        final GDGameLayer stick=setup.layer(0);
        final GDInstructionOperands values=new GDInstructionOperands(setup.scene,new GDGlobals());
        setup.scene.instructions.startTouch(1,PointFactory.getInstance().createXY(5,9));
        TestCase.assertEquals(90,values.number("Target.JoystickAngle()"),0.0001);
        TestCase.assertEquals(0.8,values.number("Target.JoystickForce()"),0.0001);
        TestCase.assertEquals(90,setup.scene.instructions.joystick(stick,true),0.0001);
    }

    public void testCreateCoordinateWithParenthesizedEventLocal() throws Exception {
        final GDSceneGlobals scene=new GDSceneGlobals();
        final GDGlobals game=new GDGlobals();
        for (int index=1; index<=4; index++) {
            scene.instructions.setLoopIndex("PlayerId",index);
            TestCase.assertEquals(220.0*(index-1),
                    scene.instructions.readDecimal(scene,game,"220 * (PlayerId - 1)"),0.0001);
        }
    }

    public void testTopDownOffsetPositionsSelectedObject() throws Exception {
        final GDInstructionPickingTest setup=new GDInstructionPickingTest();
        final GDGameLayer player=setup.layer(20);
        final GDGameLayer marker=setup.layer(340);
        // The fixture creates both layers with the object name Target. Use the Label
        // group to read the player while the marker is the sole selected Target.
        setup.scene.TargetGDGameLayerList.remove(player);
        setup.scene.LabelGDGameLayerList.add(player);
        final GDInstructionState state=setup.scene.instructions;
        state.topDown.control(player,"Down");
        state.topDown.step(player,state,20L,false,true,100,1000,1000,false,0,0,0);
        final String angle="Label.TopDownMovement::this.gdUtil.Angle()";
        final String[] params={"Target","=","Label.CenterX() + this.gdUtil.XFromAngleAndDistance("+angle+", 64)",
                "=","Label.CenterY() + this.gdUtil.YFromAngleAndDistance("+angle+", 64)"};
        final GDInstruction node=new GDInstruction(setup.scene,new GDGlobals(),new BasicArrayList[0],"SetXY",false,params);
        final int original=player.gdObject.X();
        node.execute();
        TestCase.assertEquals((int)player.gdObject.CenterX(),marker.gdObject.X());
        TestCase.assertEquals((int)player.gdObject.CenterY()+64,marker.gdObject.Y());
        TestCase.assertEquals(original,player.gdObject.X());
    }
}

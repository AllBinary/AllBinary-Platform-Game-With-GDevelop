package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.IndexedAnimationBehavior;
import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.GDAnimationBehaviorBase;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.game.layer.GDParticleEmitter;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.GDIndividualAnimationBehavior;
import org.allbinary.game.layer.GDIndividualAnimationBehaviorTest.PopAnimation;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.multiplayer.layer.RemoteInfo;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.view.ViewPosition;

public final class GDInstructionPickingTest extends TestCase {
    public static final class Scene extends GDSceneGlobals {
        public final BasicArrayList TargetGDGameLayerList = new BasicArrayListD();
        public final BasicArrayList LabelGDGameLayerList = new BasicArrayListD();
        public int velocity;
        public double hitX = -1;
        public double hitY = -1;
    }

    final Scene scene = new Scene();
    private final GDGlobals game = new GDGlobals();

    GDGameLayer layer(final int x) throws Exception {
        return this.layer(x, new IndexedAnimation(new IndexedAnimationBehavior(1, 100)) {});
    }

    private int displayedAngle;

    public void testSpineMixingDurationLeavesTheClipAlone() throws Exception {
        final GDGameLayer selected = this.layer(0);
        final GDGameLayer other = this.layer(20);
        final GDGameLayer[] picked = {selected};
        final String setter = "SpineObject::SpineObject::SetAnimation";
        final String condition = "SpineObject::SpineObject::Animation";
        TestCase.assertTrue(this.node(setter,false,"Target","=","0.2").withObjectSlot(0).executePicked(picked));
        TestCase.assertEquals(0.2f,selected.gdObject.animationMixingDuration,0.00001f);
        TestCase.assertEquals(0f,other.gdObject.animationMixingDuration,0.00001f);
        TestCase.assertTrue(this.node(condition,false,"Target",">","0.1").withObjectSlot(0).executePicked(picked));
        TestCase.assertTrue(this.node(setter,false,"Target","+","0.3").withObjectSlot(0).executePicked(picked));
        TestCase.assertEquals(0.5f,selected.gdObject.animationMixingDuration,0.00001f);
        TestCase.assertTrue(this.node(setter,false,"Target","-","1").withObjectSlot(0).executePicked(picked));
        TestCase.assertEquals(0f,selected.gdObject.animationMixingDuration,0.00001f);
        TestCase.assertEquals(0,selected.gdObject.animation);
    }

    private GDGameLayer layer(final int x, final IndexedAnimation animation) throws Exception {
        final GDObject object = new GDObject(10, 10, "Target", "Sprite") {
            @Override
            public String getAnimationFromIndex(final int index) {
                return index == 0 ? "Flying" : "Pop";
            }

            @Override
            public String getAnimation(final String animationName) {
                return animationName;
            }

            @Override
            public boolean setAnimation(final String animationName) {
                this.animation = "Pop".equals(animationName) ? 1 : 0;
                return true;
            }

            @Override
            public boolean hasEffect(final String name) {
                return "Glow".equals(name);
            }
        };
        object.set("", x, 0, 0);
        final GDAnimationBehaviorBase behavior = new GDAnimationBehaviorBase() {
            @Override
            public void setRotation(final GDGameLayer target, final short change) {
                GDInstructionPickingTest.this.displayedAngle += change;
            }

            @Override
            public IndexedAnimation[] init(final GDObject target, final AnimationInterfaceFactoryInterface[] factories) {
                return new IndexedAnimation[] {animation, new PopAnimation(false)};
            }
        };
        final GDGameLayer layer = new GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0),
                this.scene.TargetGDGameLayerList, new BasicArrayListD(), new BasicArrayListD(), new VelocityProperties(100, 100),
                RemoteInfo.REMOTE_INFO, new Group[0], "Target", new AnimationInterfaceFactoryInterface[0],
                new BasicAnimationInterfaceFactoryInterface[0], new Rectangle(PointFactory.getInstance().ZERO_ZERO, 10, 10),
                new Rectangle[0][0], ViewPosition.getInstanceD(), object, behavior, false);
        this.scene.TargetGDGameLayerList.add(layer);
        return layer;
    }

    public void testAbsoluteHeadingDoesNotAccumulate() throws Exception {
        final GDGameLayer target = this.layer(0);
        for (final short angle : new short[]{90, 90, 180, -10, 5, 5, 0}) {
            target.gdObject.setAngle(angle, target);
            assertEquals((angle + 360) % 360, this.displayedAngle);
            assertEquals(this.displayedAngle, target.gdObject.Angle());
        }
    }

    public void testSelectedDeleteDecreasesCountUntilRequestedLimit() throws Exception {
        for (int index=0; index<5; index++) { this.layer(index*24); }
        final GDInstruction pick = this.node("PickRandomInstance",false,"","Target").withInstanceFilters(301,new int[0]);
        final GDInstruction remove = this.node("Delete",false,"Target","").withInstanceFilters(-1,new int[]{301});
        final GDInstruction above = this.node("NbObjet",false,"Target",">","2");
        for (int remaining=4; remaining>=2; remaining--) {
            assertTrue(above.execute());
            assertTrue(pick.execute());
            assertTrue(remove.execute());
            assertEquals(remaining,this.scene.TargetGDGameLayerList.size());
        }
        assertFalse(above.execute());
    }

    public void testReflectedEventForceRetainsSpeed() throws Exception {
        final GDGameLayer actor = this.layer(50);
        final GDEventForces forces = this.scene.instructions.eventForces;
        forces.add(actor,0,250);
        forces.step(this.scene.TargetGDGameLayerList,100);
        assertEquals(75,actor.getXP());
        forces.reflect(actor,true,-1);
        assertEquals(180.0,forces.angle(actor),0.01);
        assertEquals(250.0,forces.speed(actor),0.01);
        forces.step(this.scene.TargetGDGameLayerList,100);
        assertEquals(50,actor.getXP());
    }

    public void testExtensionTimerAndStringProperty() throws Exception {
        final GDGameLayer actor = this.layer(0);
        this.scene.activate();
        try {
            final GDExtensionExpression extension = new GDExtensionExpression(-1,this.game,this,
                    new String[]{"","Object","Behavior"}) {
                @Override
                protected void evaluate(final Frame frame) throws Exception {
                    frame.defaultValue("Form","Choice","Ship");
                    frame.action("ResetObjectTimer",false,new String[]{"Object","\"reload\""});
                    frame.action("SetReturnString",false,new String[]{"Object.Behavior::this.gdUtil.PropertyForm()"});
                }
            };
            final Object[] args = {"",actor,"Animator"};
            extension.processExtensionParams(args,new int[3],new long[3],new float[3]);
            assertEquals("Ship",extension.getReturnValue());
            this.scene.instructions.beginFrame(175);
            assertEquals(0.175,this.scene.instructions.readObjectTimer(actor,"reload"),0.0001);
            assertTrue(this.node("Example::Animator::Form",false,"Target","Animator","=","\"Ship\"")
                    .withBehaviorExpression("Example::Animator::Form",extension).execute());
        } finally {
            this.scene.deactivate();
        }
    }

    public void testJumpSustainExpiresAndStopsOnRelease() throws Exception {
        final GDGameLayer held = this.layer(0);
        final GDGameLayer tapped = this.layer(30);
        final GDPlatformMotion motion = this.scene.instructions.platforms;
        motion.setJumpSustain(held,0.2);
        motion.setJumpSustain(tapped,0.2);
        motion.control(tapped,"Jump");
        for (int frame=0; frame<3; frame++) {
            motion.control(held,"Jump");
            motion.step(held,100,100,700,100,200,800,800);
            motion.step(tapped,100,100,700,100,200,800,800);
        }
        assertEquals(-29,held.getYP());
        assertEquals(-27,tapped.getYP());
    }

    public void testGlobalProgressUsesComputedArrayIndex() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        state.variables.set(this.game,"Progress.Stars",new Object[]{0,0,0});
        state.variables.set(this.game,"CurrentLevel",2);
        assertTrue(this.node("SetNumberVariable",false,"Progress.Stars[CurrentLevel - 1]","=",
                "max(Progress.Stars[CurrentLevel - 1], 2)").execute());
        final Object[] stars = (Object[])state.variables.get(this.game,"Progress.Stars");
        assertEquals(0,((Number)stars[0]).intValue());
        assertEquals(2,((Number)stars[1]).intValue());
        assertEquals(0,((Number)stars[2]).intValue());
        assertTrue(this.node("SetNumberVariable",false,"Progress.Stars[CurrentLevel - 1]","=",
                "max(Progress.Stars[CurrentLevel - 1], 1)").execute());
        assertEquals(2,((Number)stars[1]).intValue());
    }

    public void testFractionalObjectCoordinates() throws Exception {
        final GDGameLayer target = this.layer(10);
        final GDInstructionState state = this.scene.instructions;
        state.variables.set(target.gdObject,"Distance",12.5);
        state.variables.set(target.gdObject,"Radians",Math.PI/2);
        assertEquals(17.5,state.readDecimal(this.scene,this.game,
                "Target.CenterY() + Target.Variable(Distance) * this.gdUtil.sin(Target.Variable(Radians))"),0.001);
        assertEquals(156.25,state.readDecimal(this.scene,this.game,"pow(Target.Variable(Distance),2)"),0.001);
        final double sample = state.readDecimal(this.scene,this.game,"RandomFloat(0.75)");
        assertTrue(sample>=0 && sample<=0.75);
    }

    public void testScaledDisjointPolygonsKeepTheGap() throws Exception {
        final GDGameLayer mask = this.layer(100);
        final GDGameLayer box = this.layer(95);
        mask.gdObject.centeredParts = new double[][] {
            {-23,-3,-17,-3,-17,3,-23,3},
            {17,-3,23,-3,23,3,17,3}
        };
        mask.gdObject.scaleX = 5;
        mask.gdObject.scaleY = 5;
        assertFalse(GDInstruction.intersects(box,mask));
        box.gdObject.setX(195);
        assertTrue(GDInstruction.intersects(box,mask));
        box.gdObject.setX(-5);
        assertTrue(GDInstruction.intersects(mask,box));
        box.gdObject.setY(20);
        assertFalse(GDInstruction.intersects(mask,box));
        mask.gdObject.scaleX = 0;
        assertFalse(GDInstruction.intersects(mask,box));
    }

    public void testOrbitStateBelongsToEmitter() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(50);
        final GDInstruction change = this.node("OrbitingObjects::OrbitingObjectEmitter::SetRadiusX",false,
                "Target","Orbit","+","25").withOrbit(10,45,300,50,-90,0,0,false);
        assertTrue(change.execute());
        final GDInstructionState state = this.scene.instructions;
        final GDInstructionState.Orbit one = state.orbits.get(first).get("Orbit");
        final GDInstructionState.Orbit two = state.orbits.get(second).get("Orbit");
        assertNotSame(one,two);
        assertEquals(325.0,one.radiusX,0.001);
        assertEquals(50.0,two.radiusY,0.001);
        assertEquals(10.0,two.quantity,0.001);
        assertTrue(this.node("OrbitingObjects::OrbitingObjectEmitter::SetRadiusY",false,
                "Target","Orbit","=","-120").withOrbit(10,45,300,50,-90,0,0,false).execute());
        assertEquals(325.0,two.radiusX,0.001);
        assertEquals(-120.0,one.radiusY,0.001);
        state.reset();
        assertTrue(state.orbits.isEmpty());
    }

    public void testVerticalSliderCoordinates() throws Exception {
        final GDGameLayer slider = this.layer(10);
        final GDCameraProjection previous = GDCameraProjection.getInstance();
        try {
            GDCameraProjection.install(new GDCameraProjection() {
                @Override
                public boolean supportsSliderRotation() { return true; }
            });
            slider.setSliderAngle(270);
            assertEquals(18,slider.sliderCoordinate(15,2,true));
            assertEquals(5,slider.sliderCoordinate(15,2,false));
            slider.setSliderAngle(0);
            assertEquals(15,slider.sliderCoordinate(15,2,true));
        } finally {
            GDCameraProjection.install(previous);
        }
    }

    public void testPersistentAndTransientLineFrames() throws Exception {
        for (int clear=0; clear<2; clear++) {
            final GDPrimitiveDrawingAnimationFactory factory = new GDPrimitiveDrawingAnimationFactory(true,true,0,0,0,clear==1);
            final GDPrimitiveDrawing drawing = (GDPrimitiveDrawing)factory.getInstance(0);
            drawing.draw(false,8,0,8,600,1);
            drawing.nextFrame();
            assertEquals(1,drawing.animationList.size());
            drawing.nextFrame();
            assertEquals(1-clear,drawing.animationList.size());
        }
    }

    public void testLinkedPressPicksTheTouchedSourceAndRestoresBothSlots() throws Exception {
        final GDGameLayer other = this.layer(12);
        final GDGameLayer source = this.layer(42);
        final GDGameLayer label = this.layer(100);
        this.scene.LabelGDGameLayerList.add(label);
        other.setVisible(true);
        source.setVisible(true);
        final GDInstructionState state = this.scene.instructions;
        final GDGameLayer[] slots = {other, other};
        final PointFactory points = PointFactory.getInstance();
        state.startTouch(7, points.createXY(45, 4));
        other.linkedGDGameLayerList.add(label);
        assertFalse(state.beginLinkedPress(this.scene, "Target", "Label", 7, slots, 0, 1));
        assertSame(other, slots[0]);
        label.linkedGDGameLayerList.add(source);
        assertTrue(state.beginLinkedPress(this.scene, "Target", "Label", 7, slots, 0, 1));
        try {
            assertSame(source, slots[0]);
            assertSame(label, slots[1]);
            assertSame(source, state.releasedGroups.get("Target"));
            assertSame(label, state.releasedGroups.get("Label"));
        } finally {
            state.endLinkedPress();
        }
        assertSame(other, slots[0]);
        assertSame(other, slots[1]);
        assertFalse(state.releasedGroups.containsKey("Label"));
        assertFalse(state.releasedGroups.containsKey("Target"));
        state.moveTouch(7, points.createXY(45, 4), true);
        assertFalse(state.beginLinkedPress(this.scene, "Target", "Label", 7, slots, 0, 1));
    }

    public void testReleaseAtLastPointerPreservesSnap() throws Exception {
        final GDGameLayer bubble = this.layer(32);
        bubble.setVisible(true);
        final GDInstructionState state = this.scene.instructions;
        final PointFactory points = PointFactory.getInstance();
        state.startTouch(7,points.createXY(36,4));
        state.beginDrag(7,this.scene.TargetGDGameLayerList,"Draggable",0,0);
        state.moveTouch(7,points.createXY(97,38),false);
        assertEquals(93,bubble.getXP());
        bubble.setPosition(96,32,bubble.getZP());
        state.moveTouch(7,points.createXY(97,38),true);
        assertEquals(96,bubble.getXP());
        assertEquals(32,bubble.getYP());
        assertTrue(state.dropped(bubble));
    }

    public void testRelativeSetXYKeepsBothFractions() throws Exception {
        final GDGameLayer actor = this.layer(20);
        final GDInstruction move = this.node("SetXY",false,"Target","+","-0.25","+","0.5");
        for (int tick=0; tick<8; tick++) {
            assertTrue(move.execute());
        }
        assertEquals(18,actor.getXP());
        assertEquals(4,actor.getYP());
    }

    public void testSceneVelocityCarriesUntilAssignment() throws Exception {
        final GDInstruction add = this.node("ModVarScene",false,"velocity","+","0.25 + TimeDelta() * 0");
        for (int tick=0; tick<7; tick++) {
            assertTrue(add.execute());
        }
        assertEquals(1,this.scene.velocity);
        assertTrue(this.node("ModVarScene",false,"velocity","=","0").execute());
        assertTrue(add.execute());
        assertEquals(0,this.scene.velocity);
    }

    public void testSubpixelEventForce() throws Exception {
        final GDGameLayer actor = this.layer(0);
        final GDEventForces forces = this.scene.instructions.eventForces;
        for (int tick = 0; tick < 10; tick++) {
            forces.impulseXY(actor, -25, 50, 8);
        }
        assertEquals(-2, actor.getXP());
        assertEquals(4, actor.getYP());
        assertEquals(actor.getXP(), actor.gdObject.X());
        assertEquals(actor.getYP(), actor.gdObject.Y());
    }

    public void testStructureChildBindings() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        final Object structure = new Object();
        state.variables.set(structure, "second", false);
        state.variables.set(structure, "first", true);
        state.variables.set(structure, "extra", true);
        final String[] keys = state.structureKeys(structure, new String[]{"first", "removed", "second"});
        assertEquals(3, keys.length);
        assertEquals("first", keys[0]);
        assertEquals("second", keys[1]);
        assertEquals("extra", keys[2]);
        assertFalse(state.bindChild(this.scene, structure, "removed", "childKey", "childValue"));
        assertTrue(state.bindChild(this.scene, structure, keys[0], "childKey", "childValue"));
        assertEquals("first", state.variables.get(this.scene, "childKey"));
        assertEquals(Boolean.TRUE, state.variables.get(this.scene, "childValue"));
    }

    public void testFlashDurationAndStopArePerInstance() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(15);
        final GDInstructionState state = this.scene.instructions;
        first.setVisible(true);
        second.setVisible(false);
        final GDFlash one = state.flash(first, "Blink", "Flash", 0.2);
        final GDFlash two = state.flash(second, "Blink", "Flash", 0.5);
        one.start(first, state, 1, first.gdObject.basicColor, 0, "");
        two.start(second, state, 0, second.gdObject.basicColor, 0, "");
        assertFalse(first.isVisible());
        assertTrue(second.isVisible());
        state.updateFlash(first, "Blink", "Flash", 0.2, 200);
        assertTrue(first.isVisible());
        state.updateFlash(first, "Blink", "Flash", 0.2, 200);
        assertFalse(first.isVisible());
        state.updateFlash(first, "Blink", "Flash", 0.2, 600);
        assertTrue(first.isVisible());
        assertFalse(one.running());
        assertTrue(two.running());
        two.stop(second, state);
        assertFalse(second.isVisible());
        assertFalse(two.running());
    }

    public void testPlatformDiveAndDash() throws Exception {
        final GDGameLayer player = this.layer(0);
        final GDGameLayer floor = this.layer(0);
        floor.setPosition(0,10,0);
        final BasicArrayListD surfaces = new BasicArrayListD();
        surfaces.add(floor);
        final GDPlatformMotion motion = this.scene.instructions.platforms;
        motion.addSurfaces(surfaces);
        motion.configureDash(player,500,1500,750,0,0.125,0.5);
        motion.configureDive(player,1000,8000,3000);
        motion.step(player,16,1000,700,600,250,5000,5000);
        assertTrue(motion.canJump(player));
        motion.control(player,"Jump");
        motion.step(player,100,1000,700,600,250,5000,5000);
        assertFalse(motion.canJump(player));
        assertTrue(motion.jumping(player));
        motion.dive(player);
        motion.step(player,50,1000,700,600,250,5000,5000);
        assertTrue(motion.grounded(player));
        assertEquals(0,player.getYP());
        motion.dash(player);
        motion.step(player,100,1000,700,600,250,5000,5000);
        assertEquals(650.0,motion.horizontalSpeed(player),0.01);
        motion.dash(player);
        motion.step(player,100,1000,700,600,250,5000,5000);
        assertEquals(750.0,motion.horizontalSpeed(player),0.01);
        motion.step(player,100,1000,700,600,250,5000,5000);
        assertTrue(motion.horizontalSpeed(player)<=250);
    }

    public void testCoyoteJumpWindow() throws Exception {
        final GDPlatformMotion motion = this.scene.instructions.platforms;
        final GDGameLayer floor = this.layer(0);
        floor.setPosition(0, 10, 0);
        final BasicArrayListD platforms = new BasicArrayListD();
        platforms.add(floor);
        motion.addSurfaces(platforms);
        for (final long delay : new long[] {499, 500}) {
            final GDGameLayer player = this.layer(0);
            motion.coyoteTime(player, 0.5);
            motion.step(player, 16, 200, 200, 400, 240, 1500, 1500);
            assertTrue(motion.grounded(player));
            assertFalse(motion.canCoyoteJump(player));
            player.setPosition(15, 0, 0);
            motion.step(player, 16, 200, 200, 400, 240, 1500, 1500);
            assertTrue(motion.canCoyoteJump(player));
            motion.control(player, "Jump");
            motion.step(player, delay, 200, 200, 400, 240, 1500, 1500);
            assertEquals(delay < 500, motion.jumping(player));
            assertFalse(motion.canCoyoteJump(player));
        }
    }

    public void testCustomRoomMaskKeepsInteriorAndDoorOpen() throws Exception {
        final GDGameLayer player = this.layer(110);
        final GDGameLayer room = this.layer(100);
        room.gdObject.updateSize(160,100);
        player.gdObject = new GDObject(10,10,"Player","Sprite");
        final GDTopDownMotion motion = this.scene.instructions.topDown;
        motion.registerBounds("Target",0,80,50,new double[][]{
            {0,0,10,0,10,100,0,100},
            {150,0,160,0,160,100,150,100}
        });
        motion.separate(player,room);
        assertEquals(110,player.getXP());
        player.setPosition(165,0,0);
        motion.separate(player,room);
        assertEquals(160,player.getXP());
        motion.registerBounds("Player",0,5,5,new double[][]{{3,5,7,5,7,10,3,10}});
        player.setPosition(165,0,0);
        motion.separate(player,room);
        assertEquals(165,player.getXP());
        player.setPosition(169,0,0);
        motion.separate(player,room);
        assertEquals(168,player.getXP());
        motion.registerBounds("Target",0,80,50,new double[][]{{0,0,0,0,0,0,0,0}});
        player.setPosition(165,0,0);
        motion.separate(player,room);
        assertEquals(165,player.getXP());
    }

    public void testPixelGridReleasesOnCellBoundaries() throws Exception {
        final GDGameLayer player = this.layer(3);
        final GDTopDownMotion motion = this.scene.instructions.topDown;
        motion.grid(player,16,3,0);
        for (int frame=0; frame<6; frame++) {
            motion.control(player,"Right");
            motion.step(player,this.scene.instructions,20,false,false,100,400,800,false,0,0,0);
        }
        assertTrue(this.node("TopDownMovementBehavior::XVelocity",false,"Target","TopDownMovement",">","0").execute());
        assertTrue(this.node("TopDownMovementBehavior::YVelocity",false,"Target","TopDownMovement","=","0").execute());
        for (int frame=0; frame<35; frame++) {
            motion.step(player,this.scene.instructions,20,false,false,100,400,800,false,0,0,0);
        }
        assertEquals(19,player.getXP());
        assertFalse(motion.moving(player));
        for (int frame=0; frame<6; frame++) {
            motion.control(player,"Up");
            motion.step(player,this.scene.instructions,20,false,false,100,400,800,false,0,0,0);
        }
        for (int frame=0; frame<35; frame++) {
            motion.step(player,this.scene.instructions,20,false,false,100,400,800,false,0,0,0);
        }
        assertEquals(-16,player.getYP());
        assertEquals(19,player.getXP());
        assertFalse(motion.moving(player));
    }

    public void testTopDownControlsAndSeparation() throws Exception {
        final GDGameLayer player = this.layer(0);
        final GDGameLayer obstacle = this.layer(12);
        final GDTopDownMotion motion = this.scene.instructions.topDown;
        motion.control(player,"Right");
        motion.separate(player,obstacle);
        motion.step(player,this.scene.instructions,50,false,true,100,2000,2000,false,0,0,0);
        assertEquals(2,player.getXP());
        assertEquals(2,player.gdObject.X());
        assertFalse(motion.moving(player));
        motion.control(player,"Down");
        motion.step(player,this.scene.instructions,50,false,true,100,2000,2000,false,0,0,0);
        assertEquals(5,player.getYP());
        assertTrue(motion.moving(player));
        motion.step(player,this.scene.instructions,50,false,true,100,2000,2000,false,0,0,0);
        assertFalse(motion.moving(player));
    }

    public void testDeleteOnlyObjectsPickedByHealth() throws Exception {
        final GDGameLayer alive = this.layer(5);
        final GDGameLayer defeated = this.layer(30);
        final GDInstructionState state = this.scene.instructions;
        state.variables.set(alive.gdObject,"Health",3);
        state.variables.set(defeated.gdObject,"Health",0);
        final GDInstruction dead = this.node("VarObjet",false,"Target","Health","<=","0")
                .withInstanceFilters(19,new int[0]);
        final GDInstruction remove = this.node("Delete",false,"Target","")
                .withInstanceFilters(-1,new int[]{19});
        assertTrue(dead.execute());
        assertTrue(remove.execute());
        assertFalse(alive.isDestroyed());
        assertTrue(defeated.isDestroyed());
        assertFalse(dead.execute());
        assertEquals(1,this.scene.TargetGDGameLayerList.size());
    }

    public void testFinishedTweenOnlyMatchesAfterCompletion() throws Exception {
        final GDGameLayer actor = this.layer(0);
        final GDPositionTweens tweens = this.scene.instructions.tweens;
        final GDInstruction finished = this.node("Tween::HasFinished",false,"Target","Tween","walk");
        assertFalse(finished.execute());
        tweens.start(actor,"walk",true,100,"linear",0,500,false);
        tweens.update(499);
        assertFalse(finished.execute());
        tweens.update(500);
        assertTrue(finished.execute());
        tweens.start(actor,"walk",true,0,"linear",500,500,false);
        assertFalse(finished.execute());
    }

    public void testRestorePlacementAfterSceneChange() throws Exception {
        final GDGameLayer first = this.layer(50);
        final GDGameLayer second = this.layer(100);
        first.gdObject.setX(50);
        first.gdObject.setY(-7);
        first.rememberPlacement();
        second.gdObject.setX(100);
        second.rememberPlacement();
        first.gdObject.setX(125);
        first.gdObject.setY(80);
        second.gdObject.setX(0);
        first.restorePlacement();
        second.restorePlacement();
        assertEquals(50, first.gdObject.xP);
        assertEquals(-7, first.getYP());
        assertEquals(100, second.getXP());
    }

    public void testMinimumFrameRateBoundsStallsAndKeepsFractions() {
        final GDInstructionState state = this.scene.instructions;
        assertEquals(50L, state.beginFrame(600, 20));
        assertEquals(12L, state.beginFrame(12, 20));
        assertEquals(200L, state.beginFrame(200, 0));
        assertEquals(125L, state.beginFrame(100, 16) + state.beginFrame(100, 16));
    }

    public void testRecycledLayerStartsWithFreshMotionAndTimers() throws Exception {
        final GDGameLayer reused = this.layer(0);
        final GDInstructionState state = this.scene.instructions;
        state.eventForces.add(reused,180,200);
        state.resetObjectTimer(reused,"attack");
        state.tweens.start(reused,"slide",true,50,"linear",0,500,false);
        state.tweens.start(reused,"previous",true,0,"linear",0,0,false);
        assertTrue(state.tweens.finished(reused,"previous"));
        state.beginFrame(200);
        reused.gdObject = new GDObject(10,10,"Target","Sprite");
        assertEquals(0.0,state.eventForces.speed(reused),0.001);
        assertEquals(0.0,state.objectSeconds(reused,"attack"),0.001);
        assertFalse(state.tweens.playing(reused,"slide"));
        assertFalse(state.tweens.finished(reused,"previous"));
        state.tweens.update(500);
        assertFalse(state.tweens.finished(reused,"slide"));
        state.eventForces.add(reused,0,200);
        state.eventForces.step(this.scene.TargetGDGameLayerList,100);
        assertEquals(20,reused.getXP());
    }

    public void testGameTimeForceStepAndReset() throws Exception {
        final GDGameLayer actor = this.layer(0);
        final GDEventForces forces = this.scene.instructions.eventForces;
        forces.setVelocity(actor,200,1000);
        forces.step(this.scene.TargetGDGameLayerList,37);
        forces.step(this.scene.TargetGDGameLayerList,63);
        assertEquals(20,actor.getXP());
        assertEquals(100,actor.getYP());
        forces.stop(actor);
        forces.step(this.scene.TargetGDGameLayerList,100);
        assertEquals(100,actor.getYP());
    }

    public void testPathfindingRejectsBlockedDestination() throws Exception {
        final GDGameLayer player = this.layer(0);
        final GDGameLayer block = this.layer(40);
        final BasicArrayListD obstacles = new BasicArrayListD();
        obstacles.add(block);
        final GDPathMotion motion = this.scene.instructions.paths;
        motion.obstacles(obstacles,true,1);
        motion.destination(player,40,0);
        motion.step(player,25,10,10,true,100,1000,false,0,0,0,0,0);
        assertFalse(motion.found(player));
        assertEquals(0,player.getXP());
        motion.destination(player,90,0);
        assertTrue(motion.found(player));
        motion.destination(player,40,0);
        assertFalse(motion.found(player));
        // The unsuccessful refresh leaves the previous detour active.
        int detour = 0;
        for (int step=0;step<80;step++) {
            motion.step(player,25,10,10,true,100,1000,false,0,0,0,0,0);
            detour = Math.max(detour,Math.abs(player.getYP()));
        }
        assertTrue(detour>=10);
        assertEquals(90,player.getXP());
        assertEquals(0,player.getYP());
        assertEquals(0.0,motion.speed(player),0.001);
    }

    private GDInstruction node(final String name, final boolean inverted, final String... args) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0], name, inverted, args).withObjectSlot(1);
    }

    private GDParticleEmitter emitter(final int capacity, final int tank, final double flow, final boolean destroy) throws Exception {
        return new GDParticleEmitter(capacity, tank, flow, destroy, 0, 0, 360, 10, 20,
                1, 1, 0, 0, new int[]{255,128,0,255}, new int[]{100,0,0,0},
                true, true, 3, 6, 100, 100, "");
    }

    public void testParticleBurstExpiresAfterLastParticle() throws Exception {
        final GDParticleEmitter burst = this.emitter(151,40,-1,true);
        assertFalse(burst.step(0));
        assertEquals(40,burst.size());
        assertFalse(burst.step(999));
        assertEquals(40,burst.size());
        assertTrue(burst.step(1));
        assertEquals(0,burst.size());
    }

    public void testParticleFlowTracksFractionalCreditAndCapacity() throws Exception {
        final GDParticleEmitter smoke = this.emitter(50,50,400,true);
        assertFalse(smoke.step(1));
        assertEquals(0,smoke.size());
        assertFalse(smoke.step(4));
        assertEquals(2,smoke.size());
        assertFalse(smoke.step(120));
        assertEquals(50,smoke.size());
        assertFalse(smoke.step(880));
        assertEquals(48,smoke.size());
        assertTrue(smoke.step(120));
        final GDParticleEmitter continuous = this.emitter(3,-1,10,true);
        assertFalse(continuous.step(1000));
        assertEquals(3,continuous.size());
        assertFalse(continuous.step(1000));
        assertEquals(3,continuous.size());
    }

    public void testSwitchEdgesAndVolumeComparisons() throws Exception {
        final GDGameLayer actor = this.layer(0);
        this.scene.instructions.updateSwitch(actor,false);
        final String prefix = "SpriteToggleSwitch::SpriteToggleSwitch::";
        final GDInstruction checked = this.node(prefix + "HasJustBeenChecked",false,"Target","");
        final GDInstruction unchecked = this.node(prefix + "HasJustBeenUnchecked",false,"Target","");
        assertFalse(checked.execute());
        assertFalse(unchecked.execute());
        this.node(prefix + "SetChecked",false,"Target","Switch","True").execute();
        assertTrue(checked.execute());
        assertFalse(unchecked.execute());
        this.scene.instructions.updateSwitch(actor,false);
        assertFalse(checked.execute());
        this.node(prefix + "SetChecked",false,"Target","Switch","False").execute();
        assertTrue(unchecked.execute());
        actor.setVisible(false);
        assertTrue(this.node(prefix + "IsHovered",true,"Target","").execute());
        this.game.setMasterVolume(35);
        assertTrue(this.node("GlobalVolume",false,"",">","0").execute());
        assertFalse(this.node("GlobalVolume",false,"","!=","35").execute());
    }

    public void testPermanentPolarForcesAndReset() throws Exception {
        final GDGameLayer actor = this.layer(0);
        final GDInstruction force = this.node("AddForceAL",false,"Target","180","30","1").withAccumulatedForce();
        force.execute();
        force.execute();
        this.scene.instructions.eventForces.step(this.scene.TargetGDGameLayerList,500);
        assertEquals(-30,actor.gdObject.X());
        assertTrue(this.node("AngleOfDisplacement",false,"Target","180","45").execute());
        this.node("ClearForces",false,"Target").execute();
        this.scene.instructions.eventForces.step(this.scene.TargetGDGameLayerList,500);
        assertEquals(-30,actor.gdObject.X());
    }

    public void testBehaviorActionBindsSelectedLayerAndDefaults() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(40);
        this.scene.activate();
        try {
            final GDExtensionExpression action = new GDExtensionExpression(-1,this.game,this,
                    new String[]{"", "Object", "Behavior", "Amount", "Enabled"}) {
                @Override
                protected boolean numericParameter(final int position) { return position == 3; }

                @Override
                protected void evaluate(final Frame frame) throws Exception {
                    frame.defaultValue("Counter","Number","0");
                    if (frame.condition("GetArgumentAsBoolean",false,new String[]{"\"Enabled\""})) {
                        frame.action("Example::Counter::SetPropertyCounter",false,
                                new String[]{"Object", "Behavior", "+", "GetArgumentAsNumber(\"Amount\")"});
                    }
                }
            };
            this.node("Example::Counter::Add",false,"Target","Counter","ceil(2.4)","")
                    .withBehaviorAction(action,"","","","yes").withObjectSlot(0)
                    .executePicked(new GDGameLayer[]{second});
            assertFalse(this.scene.instructions.variables.has(first.gdObject,"__behavior.Counter.Counter"));
            assertEquals(3.0, ((Number) this.scene.instructions.variables.get(second.gdObject,"__behavior.Counter.Counter")).doubleValue(), 0.0);
        } finally {
            this.scene.deactivate();
        }
    }

    public void testRenamedBehaviorPropertyUpdates() throws Exception {
        final GDGameLayer actor = this.layer(0);
        this.scene.activate();
        try {
            final GDExtensionExpression expression = new GDExtensionExpression(-1, this.game, this,
                    new String[]{"", "Object", "Behavior"}) {
                @Override
                protected void evaluate(final Frame frame) throws Exception {
                    frame.defaultValue("LoopDuration","Number","2");
                    frame.action("EllipseMovement::EllipseMovement::SetPropertyLoopDuration", false,
                            new String[]{"Object","Behavior","*","-1"});
                    frame.action("SetX", false, new String[]{"Object","=","10 + Object.Behavior::PropertyLoopDuration()"});
                }
            };
            final Object[] arguments = {"", actor, "SineMovement"};
            expression.processExtensionParams(arguments, new int[3], new long[3], new float[3]);
            assertEquals(8, actor.gdObject.X());
            expression.processExtensionParams(arguments, new int[3], new long[3], new float[3]);
            assertEquals(12, actor.gdObject.X());
        } finally {
            this.scene.deactivate();
        }
    }

    public void testSingleTriggerResetsOnRelease() {
        final GDInstructionState state = this.scene.instructions;
        assertTrue(state.firstMatch(42,true));
        assertFalse(state.firstMatch(42,true));
        assertFalse(state.firstMatch(42,false));
        assertTrue(state.firstMatch(42,true));
    }

    public void testFractionalMotionSurvivesIntegerFrames() throws Exception {
        final GDObject object = this.layer(-136).gdObject;
        for (int tick = 0; tick < 30; tick++) {
            object.addX(0.1);
            object.addY(-0.1);
        }
        assertEquals(-133,object.X());
        assertEquals(-3,object.Y());
        object.addX(0.4);
        object.set("",40,30,0);
        object.addX(0.2);
        assertEquals(40,object.X());
    }

    public void testDestroyOutsideMarginAndDimensions() throws Exception {
        final GDGameLayer layer = this.layer(0);
        layer.gdObject.updateSize(25, 10);
        final DestroyOutsideBehavior cleanup = new DestroyOutsideBehavior() {
            @Override
            public int SceneWindowWidth() { return 960; }
            @Override
            public int SceneWindowHeight() { return 540; }
        };
        final BasicArrayList targets = this.scene.TargetGDGameLayerList;
        layer.gdObject.set("", 1060, 100, 0);
        assertTrue(cleanup.process(targets, 0, null));
        assertFalse(cleanup.process(targets, 0, null, 1000));
        layer.gdObject.set("", -20, 100, 0);
        assertFalse(cleanup.process(targets, 0, null));
        layer.gdObject.set("", 50, -20, 0);
        assertTrue(cleanup.process(targets, 0, null));
        layer.gdObject.set("", 985, 100, 0);
        assertFalse(cleanup.process(targets, 0, null));
        layer.gdObject.set("", 986, 100, 0);
        assertTrue(cleanup.process(targets, 0, null));
        layer.gdObject.set("", 1985, 100, 0);
        assertFalse(cleanup.process(targets, 0, null, 1000));
        layer.gdObject.set("", 1986, 100, 0);
        assertTrue(cleanup.process(targets, 0, null, 1000));
        layer.gdObject.set("", 50, 1550, 0);
        assertFalse(cleanup.process(targets, 0, null, 1000));
        layer.gdObject.set("", 50, 1551, 0);
        assertTrue(cleanup.process(targets, 0, null, 1000));
    }

    public void testNamedPointsInInterpolatedExpression() throws Exception {
        final GDGameLayer layer = this.layer(20);
        final GDInstructionState state = this.scene.instructions;
        state.registerPoint("Target", 0, "Left", 5, 2);
        state.registerPoint("Target", 0, "Right", 5, 8);
        state.registerPoint("Target", 1, "Left", 2, 1);
        final GDInstructionOperands operands = new GDInstructionOperands(this.scene, this.game);
        assertEquals(25.0, operands.number("Target.PointX(\"Left\")"), 0.001);
        assertEquals(5.0, operands.number("lerp(Target.PointY(\"globals.Left\"),Target.PointY(\"Right\"),0.5)"), 0.001);
        layer.gdObject.animation = 1;
        assertEquals(22.0, operands.number("Target.PointX(\"Left\")"), 0.001);
    }

    public void testRandomPickReplacesPreviousIteration() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(15);
        final GDGameLayer[] picked = new GDGameLayer[2];
        final GDInstruction draw = this.node("PickRandomInstance", false, "", "Target")
                .withInstanceFilters(11, new int[0]);
        assertTrue(draw.executePicked(picked));
        final GDGameLayer chosen = picked[1];
        assertTrue(chosen == first || chosen == second);
        this.scene.TargetGDGameLayerList.remove(chosen);
        assertTrue(draw.executePicked(picked));
        assertSame(chosen == first ? second : first, picked[1]);
        this.scene.TargetGDGameLayerList.clear();
        assertFalse(draw.executePicked(picked));
    }

    private static boolean covered(final GDMarchingField field, final int x, final int y) {
        final int[] boxes = field.hitboxes();
        for (int i=0; i<boxes.length; i+=4) {
            if (boxes[i] <= x && x < boxes[i]+boxes[i+2] && boxes[i+1] <= y && y < boxes[i+1]+boxes[i+3]) {
                return true;
            }
        }
        return false;
    }

    public void testRaycastAgainstPolygonEdges() {
        final double[] triangle = {0,0, 80,40, 0,80};
        assertEquals(0.1, GDInstruction.hitPolygon(triangle,-10,20,100,0,false),0.0001);
        assertEquals(0.5, GDInstruction.hitPolygon(triangle,-10,20,100,0,true),0.0001);
        assertTrue(Double.isNaN(GDInstruction.hitPolygon(triangle,75,5,0,15,false)));
        assertTrue(Double.isNaN(GDInstruction.hitPolygon(triangle,20,20,0,0,true)));
    }

    public void testRaycastDoesNotReusePreviousHit() throws Exception {
        final GDGameLayer first = this.layer(20);
        final GDGameLayer second = this.layer(65);
        final GDGameLayer[] picked = {second};
        final GDInstruction ray = this.node("Raycast",false,"Target","0","5","0","100","hitX","hitY","")
                .withObjectSlot(0).withInstanceFilters(17,new int[0]);
        assertTrue(ray.executePicked(picked));
        assertSame(first,picked[0]);
        first.gdObject.setY(30);
        assertTrue(ray.executePicked(picked));
        assertSame(second,picked[0]);
    }

    public void testDestinationRefreshRetainsAcceleration() throws Exception {
        final GDGameLayer actor = this.layer(10);
        final GDPathMotion paths = this.scene.instructions.paths;
        for (int frame=0; frame<60; frame++) {
            paths.destination(actor,200+frame%2,0);
            paths.step(actor,16,30,30,true,50,50,true,180,0,0,0,0);
        }
        assertTrue(actor.gdObject.X()>25);
        assertTrue(paths.speed(actor)>40);
    }

    public void testPointSelectionReplacesAnEarlierTarget() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(40);
        first.updatePosition();
        second.updatePosition();
        final GDGameLayer[] picked = {first};
        final GDInstruction point = this.node("CollisionPoint",false,"Target","45","3")
                .withInstanceFilters(49,new int[0]).withObjectSlot(0);
        assertTrue(point.executePicked(picked));
        assertSame(second,picked[0]);
        final GDInstruction move = this.node("SetX",false,"Target","=","70")
                .withInstanceFilters(-1,new int[]{49}).withObjectSlot(0);
        assertTrue(move.executePicked(picked));
        assertEquals(0,first.gdObject.X());
        assertEquals(70,second.gdObject.X());
    }

    public void testRemoveIndexedValueOnlyOnSelectedObject() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(20);
        final GDInstructionVariables values = this.scene.instructions.variables;
        values.set(first.gdObject, "Route", new double[]{5,10,15});
        values.set(second.gdObject, "Route", new double[]{7,11,17});
        final GDInstruction remove = this.node("ObjectVariableRemoveAt",false,"Target","Route","0","").withObjectSlot(0);
        assertTrue(remove.executePicked(new GDGameLayer[]{second}));
        assertEquals(3, values.count(first.gdObject,"Route"));
        assertEquals(2, values.count(second.gdObject,"Route"));
        assertEquals(11.0,((double[])values.get(second.gdObject,"Route"))[0],0.0);
    }

    public void testAdditiveDropsAndClearing() {
        final GDMarchingField field = new GDMarchingField(120,80,2,2);
        field.stroke(36,40,36,40,20,5,false,true);
        field.updateHitboxes();
        assertFalse(GDInstructionPickingTest.covered(field,60,40));
        field.stroke(84,40,84,40,20,5,false,true);
        field.updateHitboxes();
        assertTrue(GDInstructionPickingTest.covered(field,60,40));
        field.clear();
        field.updateHitboxes();
        assertEquals(0, field.hitboxes().length);
    }

    public void testPaintedPlatformGapAndFieldEdges() {
        final GDMarchingField field = new GDMarchingField(801,601,20,20);
        field.stroke(200,300,600,300,32,2,false);
        field.updateHitboxes();
        assertTrue(GDInstructionPickingTest.covered(field,400,300));
        assertFalse(GDInstructionPickingTest.covered(field,400,250));
        field.stroke(400,300,400,300,48,200,true);
        field.updateHitboxes();
        assertFalse(GDInstructionPickingTest.covered(field,400,300));
        assertTrue(GDInstructionPickingTest.covered(field,500,300));
        field.stroke(800,600,800,600,48,2,false);
        field.updateHitboxes();
        assertTrue(GDInstructionPickingTest.covered(field,800,600));
        assertFalse(GDInstructionPickingTest.covered(field,801,600));
        assertFalse(GDInstructionPickingTest.covered(field,800,601));
    }

    public void testResourceBarValuesAndFrames() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(20);
        first.initResourceBar(1,1);
        second.initResourceBar(1,0);
        final GDInstruction increment = this.node("ResourceBar::ResourceBar::SetValue",false,"Target","+","1","");
        final GDInstruction decrement = this.node("ResourceBar::ResourceBar::SetValue",false,"Target","-","1","");
        assertTrue(increment.execute());
        assertEquals(1.0, first.barValue(), 0.0);
        assertEquals(1, second.gdObject.animation);
        assertTrue(decrement.execute());
        assertTrue(decrement.execute());
        assertEquals(0.0, second.barValue(), 0.0);
        assertEquals(0, first.gdObject.animation);
    }

    public void testStackRejectsDuplicatesAndRemovesOnlyPickedItems() throws Exception {
        final GDGameLayer first = this.layer(0);
        final GDGameLayer second = this.layer(20);
        final GDInstructionState state = this.scene.instructions;
        final GDInstruction add = this.node("ObjectStack::ObjectStack::AddOnTop",false,"Target","Stack","Target","");
        assertTrue(add.execute());
        assertTrue(add.execute());
        assertEquals(2, state.stack(first).size());
        assertSame(first, state.stack(first).get(0));
        assertSame(second, state.stack(first).get(1));
        final GDInstruction pick = this.node("ObjectStack::ContainsAt",false,"","Target","Stack","Target","0","")
                .withInstanceFilters(22, new int[0]);
        assertTrue(pick.execute());
        final GDInstruction remove = this.node("ObjectStack::ObjectStack::Remove",false,"Target","Stack","Target","")
                .withInstanceFilters(-1, new int[]{22});
        assertTrue(remove.execute());
        assertEquals(1, state.stack(first).size());
        assertSame(second, state.stack(first).get(0));
    }

    public void testStackBoundsAndFilteredIteration() throws Exception {
        final GDGameLayer owner = this.layer(0);
        final GDGameLayer first = this.layer(20);
        final GDGameLayer last = this.layer(40);
        final GDInstructionState state = this.scene.instructions;
        state.stack(owner).add(first);
        state.stack(owner).add(last);
        final GDInstruction top = this.node("ObjectStack::HasOnTop",false,"","Target","Stack","Target","")
                .withInstanceFilters(31, new int[0]);
        assertTrue(top.execute());
        assertSame(last, state.selectedLayers(this.scene,"Target",31)[0]);
        final GDInstruction range = this.node("ObjectStack::ContainsBetween",false,"","Target","Stack","Target","-1","0","")
                .withInstanceFilters(32, new int[0]);
        assertTrue(range.execute());
        assertSame(first, state.selectedLayers(this.scene,"Target",32)[0]);
        final GDInstruction move = this.node("SetX",false,"Target","=","73").withInstanceFilters(-1,new int[]{32}).withObjectSlot(0);
        assertFalse(move.executePicked(new GDGameLayer[]{last}));
        assertEquals(40, last.gdObject.X());
        assertTrue(move.executePicked(new GDGameLayer[]{first}));
        assertEquals(73, first.gdObject.X());
    }

    public void testStackSelectionSurvivesClear() throws Exception {
        final GDGameLayer owner = this.layer(0);
        final GDGameLayer first = this.layer(20);
        final GDGameLayer second = this.layer(40);
        final GDInstructionState state = this.scene.instructions;
        state.stack(owner).add(second);
        state.stack(owner).add(first);
        final GDInstruction select = this.node("ObjectStack::ContainsAt",false,"","Target","Stack","Target","0","")
                .withInstanceFilters(12, new int[0]);
        assertTrue(select.execute());
        state.stack(owner).clear();
        final GDGameLayer[] saved = state.selectedLayers(this.scene,"Target",12);
        assertEquals(1, saved.length);
        assertSame(second,saved[0]);
        assertFalse(select.execute());
    }

    public void testPositionTweenInSeconds() throws Exception {
        final GDGameLayer actor = this.layer(0);
        final GDInstruction tween = this.node("Tween::TweenBehavior::AddObjectPositionTween2",false,
                "Target","Tween","slide","100","50","easeOutSine","1","no");
        final long now = this.scene.instructions.sceneTime();
        assertTrue(tween.execute());
        this.scene.instructions.tweens.update(now + 500);
        assertEquals(71, actor.getXP());
        this.scene.instructions.tweens.update(now + 1000);
        assertEquals(100, actor.getXP());
        assertEquals(50, actor.getYP());
    }

    public void testAnimationEnded2OnPickedLayer() throws Exception {
        final PopAnimation pop = new PopAnimation(false);
        final GDGameLayer layer = this.layer(0, pop);
        final GDGameLayer[] picked = new GDGameLayer[2];
        picked[1] = layer;
        final GDInstruction ended = this.node("AnimationEnded2", false, "Target");
        final GDInstruction inverted = this.node("AnimationEnded2", true, "Target");
        final IndexedAnimation[] frames = {pop};
        final GDIndividualAnimationBehavior animation = GDIndividualAnimationBehavior.getInstance();
        animation.animate(layer.gdObject, frames, 300);
        assertEquals(2, pop.getFrame());
        assertFalse(ended.executePicked(picked));
        assertTrue(inverted.executePicked(picked));
        animation.animate(layer.gdObject, frames, 149);
        assertFalse(ended.execute());
        animation.animate(layer.gdObject, frames, 1);
        assertTrue(ended.executePicked(picked));
        assertFalse(inverted.executePicked(picked));
    }

    public void testViewRayClipsRangeAndDepth() {
        final GDInstructionState state = this.scene.instructions;
        state.setViewRay(0, 10, 12, 1, 0, 0);
        assertEquals(50.0,GDInstruction.boxHit(state,100,50,0,60,20,0,20),1e-9);
        assertTrue(Double.isNaN(GDInstruction.boxHit(state,49,50,0,60,20,0,20)));
        assertTrue(Double.isNaN(GDInstruction.boxHit(state,100,50,0,60,20,20,5)));
        state.setViewRay(0,10,70,1,0,-1);
        assertEquals(50.0 * Math.sqrt(2.0),GDInstruction.boxHit(state,100,50,0,60,20,0,20),1e-9);
    }

    public void testLinkPreplacedLayersOnlyOnce() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(40);
        final GDInstruction link = this.node("LinkedObjects::LinkObjects",false,"","Target","Target");
        assertTrue(link.execute());
        assertTrue(link.execute());
        assertEquals(1,first.linkedGDGameLayerList.size());
        assertSame(second,first.linkedGDGameLayerList.get(0));
        assertEquals(1,second.linkedGDGameLayerList.size());
        assertSame(first,second.linkedGDGameLayerList.get(0));
    }

    public void testReleasedPointerFiltersOverlappingEventBranches() throws Exception {
        this.layer(10);
        this.layer(50);
        this.scene.instructions.startTouch(7,PointFactory.getInstance().createXY(55,5));
        this.scene.instructions.moveTouch(7,PointFactory.getInstance().createXY(55,5),true);
        final GDInstruction selected = this.node("AnimationName",false,"Target","\"Flying\"").withPointerFilter();
        assertFalse(selected.executeIndex(0));
        assertTrue(selected.executeIndex(1));
        this.scene.instructions.finishFrame();
        assertFalse(this.scene.instructions.hasPointerInput());
    }

    public static class BaseField {
        public final String name = "item_apple";
    }

    public static final class ItemField extends BaseField {
        public String name = "apple";
    }

    public void testVariableLookupUsesMostSpecificField() throws Exception {
        final ItemField apple = new ItemField();
        final GDInstructionVariables variables = this.scene.instructions.variables;
        assertEquals("apple",variables.get(apple,"name"));
        variables.set(apple,"name","banana");
        assertEquals("banana",apple.name);
        final BaseField base = apple;
        assertEquals("item_apple",base.name);
    }

    public void testReleaseSelectionIsScopedToOneTarget() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(50);
        final GDInstructionState state = this.scene.instructions;
        assertFalse(state.pickGroupAt(this.scene,this.game,"Target",35,5));
        assertTrue(state.pickGroupAt(this.scene,this.game,"Target",55,5));
        try {
            assertTrue(state.deleteGroupPick("Target"));
            assertFalse(first.isDestroyed());
            assertTrue(second.isDestroyed());
        } finally {
            state.endGroupPick("Target");
        }
        assertFalse(state.deleteGroupPick("Target"));
        assertEquals(1,this.scene.TargetGDGameLayerList.size());
    }

    public void testPointCollisionUsesSpriteOrigin() throws Exception {
        this.layer(50);
        final GDInstruction point = this.node("CollisionPoint",false,"Target","47","2");
        assertFalse(point.execute());
        assertTrue(point.withCollisionOrigin(5,5).execute());
        assertFalse(this.node("CollisionPoint",false,"Target","57","2").withCollisionOrigin(5,5).execute());
    }

    public void testLinkedPickUsesTheSourceInstance() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(30);
        final GDGameLayer a = this.layer(60);
        final GDGameLayer b = this.layer(90);
        final BasicArrayList sources = new BasicArrayListD();
        sources.add(first);
        sources.add(second);
        final BasicArrayList labels = new BasicArrayListD();
        labels.add(a);
        labels.add(b);
        final GDInstructionState state = this.scene.instructions;
        state.variables.set(this.scene,"SlotGDGameLayerList",sources);
        state.variables.set(this.scene,"LabelGDGameLayerList",labels);
        a.linkedGDGameLayerList.add(first);
        b.linkedGDGameLayerList.add(second);
        final GDGameLayer[] picked = new GDGameLayer[3];
        picked[2] = second;
        final GDInstruction find = this.node("LinkedObjects::PickObjectsLinkedTo",false,"","Label","Slot")
                .withInstanceFilters(29,new int[0]);
        assertTrue(find.executePicked(picked));
        assertSame(b,picked[1]);
        assertEquals(1,state.selectedLayers(this.scene,"Label",29).length);
    }

    public void testRemoveAllLinksClearsOnlyPartners() throws Exception {
        final GDGameLayer owner = this.layer(0);
        final GDGameLayer partner = this.layer(20);
        final GDGameLayer other = this.layer(40);
        final BasicArrayList owners = new BasicArrayListD();
        owners.add(owner);
        this.scene.instructions.variables.set(this.scene,"CursorGDGameLayerList",owners);
        owner.linkedGDGameLayerList.add(partner);
        partner.linkedGDGameLayerList.add(owner);
        partner.linkedGDGameLayerList.add(other);
        assertTrue(this.node("LinkedObjects::RemoveAllLinksOf",false,"","Cursor").execute());
        assertEquals(0,owner.linkedGDGameLayerList.size());
        assertEquals(1,partner.linkedGDGameLayerList.size());
        assertSame(other,partner.linkedGDGameLayerList.get(0));
    }

    public void testReleaseHitsOnlyOneInstance() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(50);
        final GDGameLayer third = this.layer(90);
        final BasicArrayList targets = this.scene.TargetGDGameLayerList;
        final GDInstructionState state = this.scene.instructions;
        assertEquals(-1, state.pickAt(targets, 35, 5));
        final int hit = state.pickAt(targets, 55, 5);
        assertEquals(1, hit);
        final GDInstruction flying = this.node("AnimationName", false, "Target", "\"Flying\"");
        assertTrue(flying.executeIndex(hit));
        this.node("SetAnimationName", false, "Target", "\"Pop\"").executeIndex(hit);
        assertFalse(flying.executeIndex(hit));
        assertEquals(0, first.gdObject.animation);
        assertEquals(1, second.gdObject.animation);
        assertEquals(0, third.gdObject.animation);
        this.layer(50);
        assertEquals(3, state.pickAt(targets, 55, 5));
    }

    public void testEffectState() throws Exception {
        final GDGameLayer layer = this.layer(10);
        final Object original = layer.gdObject.basicColor;
        final GDInstruction enabled = this.node("IsEffectEnabled", false, "Target", "\"Glow\"");
        assertTrue(enabled.execute());
        assertFalse(this.node("IsEffectEnabled", false, "Target", "\"Unknown\"").execute());
        this.node("SetEffectStringParameter", false, "Target", "\"Glow\"", "\"color\"", "\"#00ff00\"").execute();
        assertNotSame(original, layer.gdObject.basicColor);
        this.node("EnableEffect", false, "Target", "\"Glow\"", "").execute();
        assertFalse(enabled.execute());
        assertSame(original, layer.gdObject.basicColor);
        this.node("EnableEffect", false, "Target", "\"Glow\"", "oui").execute();
        assertTrue(enabled.execute());
        assertNotSame(original, layer.gdObject.basicColor);
        this.scene.instructions.reset();
        assertSame(original, layer.gdObject.basicColor);
    }

    public void testDragRetainsGrabOffsetAndReleasesOnlyItsPointer() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(40);
        first.setVisible(true);
        second.setVisible(true);
        final GDInstructionState state = this.scene.instructions;
        final PointFactory points = PointFactory.getInstance();
        state.startTouch(7,points.createXY(39,4));
        state.beginDrag(7,this.scene.TargetGDGameLayerList,"Draggable",5,0);
        state.moveTouch(8,points.createXY(100,20),false);
        assertEquals(40,second.getXP());
        state.moveTouch(7,points.createXY(65,24),false);
        assertEquals(66,second.getXP());
        assertEquals(20,second.getYP());
        state.moveTouch(7,points.createXY(74,30),true);
        state.moveTouch(7,points.createXY(92,38),false);
        assertEquals(75,second.getXP());
        assertEquals(26,second.getYP());
        assertEquals(10,first.getXP());
    }

    public void testRaycastFiltersLinkedBlocksUsingSpriteOrigin() throws Exception {
        final GDGameLayer origin = this.layer(0);
        final GDGameLayer next = this.layer(14);
        final GDGameLayer marker = this.layer(40);
        final BasicArrayList blocks = new BasicArrayListD();
        blocks.add(origin);
        blocks.add(next);
        final BasicArrayList markers = new BasicArrayListD();
        markers.add(marker);
        this.scene.instructions.variables.set(this.scene,"BlockGDGameLayerList",blocks);
        this.scene.instructions.variables.set(this.scene,"MarkerGDGameLayerList",markers);
        final GDInstruction ray = this.node("Raycast",true,"Block","0","0","0","10","","","")
                .withCollisionOrigin(5,5).withInstanceFilters(21,new int[0]);
        final GDInstruction link = this.node("LinkedObjects::LinkObjects",false,"","Block","Marker")
                .withInstanceFilters(-1,new int[]{21});
        assertTrue(ray.execute());
        assertTrue(link.execute());
        assertEquals(1,marker.linkedGDGameLayerList.size());
        assertSame(next,marker.linkedGDGameLayerList.get(0));
        assertEquals(0,origin.linkedGDGameLayerList.size());
    }

    public void testRaycastSelection() throws Exception {
        final GDGameLayer far = this.layer(60);
        final GDGameLayer near = this.layer(20);
        final GDGameLayer[] picks = new GDGameLayer[2];
        assertTrue(this.node("RaycastToPosition", false, "Target", "0", "5", "100", "5", "hitX", "hitY", "").executePicked(picks));
        assertSame(near, picks[1]);
        assertEquals(20.0, this.scene.hitX, 0.0);
        assertEquals(5.0, this.scene.hitY, 0.0);
        final GDGameLayer[] other = new GDGameLayer[2];
        assertTrue(this.node("RaycastToPosition", true, "Target", "0", "5", "100", "5", "hitX", "hitY", "").executePicked(other));
        assertSame(far, other[1]);
        assertEquals(70.0, this.scene.hitX, 0.0);
        assertFalse(this.node("RaycastToPosition", true, "Target", "0", "40", "100", "40", "hitX", "hitY", "").executePicked(other));
        assertEquals(70.0, this.scene.hitX, 0.0);
    }

    public void testPickingSlotAndIndex() throws Exception {
        final GDGameLayer first = this.layer(10);
        final GDGameLayer second = this.layer(30);
        final GDGameLayer[] picks = {first, second};
        assertTrue(this.node("CenterX", false, "Target", "=", "35").executePicked(picks));
        assertSame(first, picks[0]);
        assertTrue(this.node("PickedInstancesCount", false, "Target", "=", "1").executePicked(picks));
        assertTrue(this.node("PickedInstancesCount", false, "Target", "=", "2").execute());
        assertTrue(this.node("RaycastToPosition", false, "Target", "0", "5", "50", "5", "hitX", "hitY", "").executeIndex(1));
        assertEquals(30.0, this.scene.hitX, 0.0);
    }
}

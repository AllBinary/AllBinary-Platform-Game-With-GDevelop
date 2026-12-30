package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layer.GDViewControl;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

public final class GDCameraInstructionTest extends TestCase {
    public void testCameraSlideInWithExternalLayout() throws Exception {
        this.scene.activate();
        final GDUtil util = GDUtil.getInstance();
        final GDInstructionState state = this.scene.instructions;
        try {
            this.action("SetGameResolutionSize", "", "720", "1280").execute();
            final GDGameLayer cup = new GDGridCopiesTest().factory("Cup", new BasicArrayListD()).create(state, 160, 672, "");
            state.variables.set(this.game, "CameraMoveDuration", 1.5);
            this.action("SetCameraCenterX", "", "-", "this.gdUtil.CameraWidth(EMPTY_STRING,0) + Cloud.Width(null)",
                    "\"\"", "0").withRoomView().execute();
            assertEquals(-720, state.cameraLeft(""));
            assertEquals(160, cup.getXP());
            assertEquals(-720, cup.viewOriginX);
            this.action("Tween::TweenCameraPosition", "", "\"SlideCameraIn\"",
                    "this.gdUtil.CameraCenterX(\"\",0) + this.gdUtil.CameraWidth(EMPTY_STRING,0)",
                    "this.gdUtil.CameraCenterY(\"\",0)", "\"\"",
                    "this.gdUtil.GlobalVariable(this.gameGlobals.CameraMoveDuration) * 1000", "\"easeOutBack\"").execute();
            state.beginFrame(750);
            state.tweens.update(state.sceneTime());
            assertTrue(state.cameraLeft("") > 0);
            assertEquals(0, state.cameraTop(""));
            assertEquals(0, state.cameraLeft("UI"));
            state.beginFrame(750);
            state.tweens.update(state.sceneTime());
            assertEquals(0, state.cameraLeft(""));
            assertEquals(0, cup.viewOriginX);
            assertEquals(160, cup.getXP());
            this.action("Tween::TweenCameraPosition", "", "\"Pan\"", "720", "840", "\"\"", "1000", "\"linear\"").execute();
            state.beginFrame(500);
            state.tweens.update(state.sceneTime());
            assertEquals(180, state.cameraLeft(""));
            assertEquals(100, state.cameraTop(""));
            this.action("Tween::TweenCameraPosition", "", "\"Pan\"", "360", "640", "\"\"", "0", "\"linear\"").execute();
            state.beginFrame(500);
            state.tweens.update(state.sceneTime());
            assertEquals(0, state.cameraLeft(""));
            assertEquals(0, state.cameraTop(""));
        } finally {
            this.scene.deactivate();
            util.resetResolution();
        }
    }

    private final GDSceneGlobals scene = new GDSceneGlobals();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction action(final String type, final String... parameters) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0], type, false, parameters);
    }

    public void testCopyCameraAndFractionalFollow() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        state.easeView("", 300, -80, 0.5, 0.25);
        assertEquals(75, state.cameraLeft(""));
        assertEquals(-20, state.cameraTop(""));
        assertEquals(0.875, state.cameraZoom(""), 0.00001);
        this.action("CopyCameraSettings::CopyCameraSettings","","\"\"","","\"Ocean\"","","","","","").execute();
        assertEquals(75, state.cameraLeft("Ocean"));
        assertEquals(-20, state.cameraTop("Ocean"));
        assertEquals(0.875, state.cameraZoom("Ocean"),0.00001);
        state.easeView("", 300, -80, 0.5, 1);
        this.action("CopyCameraSettings::CopyCameraSettings","","\"\"","","\"Ocean\"","","no","yes","no","").execute();
        assertEquals(75, state.cameraLeft("Ocean"));
        assertEquals(-80, state.cameraTop("Ocean"));
        assertEquals(0.875, state.cameraZoom("Ocean"),0.00001);
    }

    public void testZoomSliderTicksAndBounds() {
        final GDViewControl slider = new GDViewControl();
        slider.slider(200,4,20,0x1877d3,0,4,0.1,1);
        slider.input(24,true);
        assertEquals(0.5, slider.value(),0.0001);
        slider.input(-15,false);
        assertEquals(0.0, slider.value(),0.0001);
        slider.input(250,false);
        assertEquals(4.0, slider.value(),0.0001);
        final GDViewControl check = new GDViewControl();
        check.checkbox(24,0x1877d3,true);
        check.input(12,true);
        check.input(12,false);
        assertFalse(check.checked());
    }

    public void testLayerAngleAndBorders() throws Exception {
        this.scene.activate();
        final GDUtil util = GDUtil.getInstance();
        try {
            this.action("SetGameResolutionSize", "", "320", "240").execute();
            this.action("SetGameResolutionResizeMode", "", "\"adaptHeight\"").execute();
            this.action("SetAdaptGameResolutionAtRuntime", "", "no").execute();
            this.action("SetCameraAngle", "", "=", "20", "\"World\"", "0").execute();
            this.action("SetCameraAngle", "", "+", "12.5", "\"World\"", "0").execute();
            assertTrue(this.action("CameraAngle", "", "=", "32.5", "\"World\"", "0").execute());
            assertFalse(this.action("CameraAngle", "", "=", "32.5", "", "0").execute());
            assertTrue(this.action("CameraAngle", "", "=", "CameraAngle(\"World\",0)", "\"World\"", "0").execute());
            this.scene.instructions.cameraX.put("World", -20);
            this.scene.instructions.cameraY.put("World", 15);
            assertTrue(this.action("CameraBorderLeft", "", "\"World\"", "", "<", "0").execute());
            assertTrue(this.action("CameraBorderTop", "", "\"World\"", "", ">", "0").execute());
            assertTrue(this.action("CameraBorderRight", "", "\"World\"", "", "=", "300").execute());
            assertTrue(this.action("CameraBorderBottom", "", "\"World\"", "", "=", "255").execute());
            this.scene.instructions.reset();
            assertTrue(this.action("CameraAngle", "", "=", "0", "\"World\"", "0").execute());
        } finally {
            this.scene.deactivate();
            util.resetResolution();
        }
    }

    public void testCenterOperatorsAndClamp() throws Exception {
        this.scene.activate();
        final GDUtil util = GDUtil.getInstance();
        final int width = util.SceneWindowWidth();
        final int height = util.SceneWindowHeight();
        try {
            this.action("SetGameResolutionSize", "", "320", "240").execute();
            assertEquals(320, util.CameraWidth("", 0));
            assertEquals(240, util.CameraHeight("", 0));
            this.action("CameraX", "", "=", "650", "\"World\"", "0").moveCamera(true);
            this.action("CameraY", "", "+", "80", "\"World\"", "0").moveCamera(false);
            assertEquals(650, util.CameraX("World", 0));
            assertEquals(200, util.CameraY("World", 0));
            final GDInstruction clamp = this.action("ClampCamera", "", "0", "0", "640", "150", "\"World\"", "0");
            clamp.execute();
            clamp.execute();
            assertEquals(480, util.CameraX("World", 0));
            assertEquals(75, util.CameraY("World", 0));
            assertEquals(160, util.CameraX("", 0));
            assertEquals(120, util.CameraY("", 0));
            this.scene.instructions.reset();
            assertEquals(160, util.CameraX("World", 0));
        } finally {
            this.scene.deactivate();
            util.resetResolution();
            assertEquals(width, util.SceneWindowWidth());
            assertEquals(height, util.SceneWindowHeight());
        }
    }
}

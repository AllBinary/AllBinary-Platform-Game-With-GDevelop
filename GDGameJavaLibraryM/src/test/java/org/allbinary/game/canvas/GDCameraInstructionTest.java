package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.util.BasicArrayList;

public final class GDCameraInstructionTest extends TestCase {
    private final GDSceneGlobals scene = new GDSceneGlobals();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction action(final String type, final String... parameters) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0], type, false, parameters);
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

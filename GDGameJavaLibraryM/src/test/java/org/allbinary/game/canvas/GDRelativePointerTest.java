package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDRelativePointerTest extends TestCase {
    private final GDSceneGlobals scene = new GDSceneGlobals();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction action(final String operation, final String... parameters) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0],
                "MousePointerLock::" + operation, false, parameters);
    }

    public void testEmulatedMotionAndReleaseWithoutCapture() throws Exception {
        final GDInstructionState state = this.scene.instructions;
        final GDInstruction locked = this.action("isPointerLocked", "", "");
        TestCase.assertFalse(locked.execute());
        TestCase.assertTrue(this.action("isPointerLockUnavailable").execute());
        TestCase.assertTrue(this.action("RequestPointerLock", "", "").execute());
        TestCase.assertTrue(locked.execute());
        TestCase.assertFalse(this.action("isPointerActuallyLocked").execute());
        TestCase.assertTrue(this.action("isEmulatingPointerLock").execute());
        final PointFactory points = PointFactory.getInstance();
        state.startTouch(3, points.createXY(400, 300));
        state.moveTouch(3, points.createXY(405, 304), false);
        state.startTouch(4, points.createXY(80, 20));
        state.moveTouch(4, points.createXY(99, 55), false);
        state.moveTouch(3, points.createXY(416, 296), false);
        TestCase.assertTrue(this.action("IsMoving").execute());
        TestCase.assertEquals(32.0, locked.number("MousePointerLock::MovementX()"), 0.001);
        TestCase.assertEquals(-8.0, locked.number("MousePointerLock::this.gdUtil.MovementY()"), 0.001);
        TestCase.assertEquals(320.0, locked.number("MousePointerLock::MovementX() * 10"), 0.001);
        state.finishFrame();
        TestCase.assertFalse(this.action("IsMoving").execute());
        this.action("SetTouchSpeedFactor", "", "=", "1.5").execute();
        state.moveTouch(3, points.createXY(418, 302), true);
        TestCase.assertEquals(3.0, locked.number("MousePointerLock::MovementX()"), 0.001);
        TestCase.assertTrue(this.action("ExitPointerLock").execute());
        TestCase.assertFalse(locked.execute());
        TestCase.assertEquals(0.0, locked.number("MousePointerLock::MovementX()"), 0.001);
    }

    public void testHoverBaselineAndSceneReset() {
        final GDRelativePointer pointer = this.scene.instructions.relativePointer;
        pointer.request(400, 300);
        pointer.finishFrame();
        pointer.hover(470, 280);
        pointer.hover(470, 280);
        TestCase.assertEquals(70.0, pointer.dx, 0.001);
        TestCase.assertEquals(-20.0, pointer.dy, 0.001);
        pointer.finishFrame();
        pointer.hover(470, 280);
        TestCase.assertEquals(0.0, pointer.dx, 0.001);
        pointer.reset();
        TestCase.assertFalse(pointer.active());
    }
}

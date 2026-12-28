package org.allbinary.game.physics.box2d;

import org.allbinary.game.canvas.GDInstructionState;
import org.allbinary.game.canvas.GDPhysicsWorld;
import org.allbinary.util.BasicArrayListD;
import org.junit.Assert;
import org.junit.Test;

public final class GDPartialFromBox2DTest {
    @Test
    public void sharedSceneKeepsOneWorldAcrossFrames() throws Exception {
        final GDInstructionState state = new GDInstructionState();
        final GDPartialFromBox2D adapter = new GDPartialFromBox2D(state);
        final GDPhysicsWorld world = adapter.begin(100, 0, 9.8);
        Assert.assertSame(state.physics(), world);
        world.bind(new BasicArrayListD(), "Box", "Dynamic", "Box", 24, 20, 0, 0, 1, 0.3, 0, 1,
                0, 0, false, false, true, 1, 65535, false, "Left", 0, 0, 0);
        adapter.anchor("Box", "Center", 12, 10);
        adapter.step(16);
        final GDPartialFromBox2D second = new GDPartialFromBox2D(state);
        Assert.assertSame(world, second.begin(100, 0, 9.8));
        second.step(0);
        Assert.assertSame(world, second.getWorld());
    }

    @Test
    public void differentScenesOwnSeparateWorlds() {
        final GDPartialFromBox2D first = new GDPartialFromBox2D(new GDInstructionState());
        final GDPartialFromBox2D second = new GDPartialFromBox2D(new GDInstructionState());
        Assert.assertNotSame(first.getWorld(), second.getWorld());
    }
}

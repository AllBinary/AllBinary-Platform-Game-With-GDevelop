package org.allbinary.game.scene3d;

import jolt.math.FVec3;
import jolt.physics.collision.shape.HeightFieldShape;

/** Project on the live height cell, including newly sculpted terrain and moving procedural tiles. */
final class GDJoltBodiesTerrain extends GDSceneBody.ControllerShape {
    private final FVec3 result = FVec3.zero();
    private final float[] patch = new float[9];
    private HeightFieldShape field = HeightFieldShape.of(this.patch,FVec3.zero(),FVec3.splat(1),3);
    int projections;

    @Override
    double surface(final float[] samples, final int at, final int stride, final double x, final double y) {
        // The flipped row order maps GD's top-right to bottom-left diagonal to Jolt's 00 to 11 diagonal.
        if (this.patch[0] != samples[at+stride] || this.patch[1] != samples[at+stride+1]
                || this.patch[3] != samples[at] || this.patch[4] != samples[at+1]) {
            this.patch[0] = samples[at+stride];
            this.patch[1] = samples[at+stride+1];
            this.patch[3] = samples[at];
            this.patch[4] = samples[at+1];
            // Repeat the far row and column. Jolt's half-open grid now includes both edges
            // of the authored cell, including a stationary controller on an exact grid line.
            this.patch[2] = this.patch[1];
            this.patch[5] = this.patch[4];
            this.patch[6] = this.patch[3];
            this.patch[7] = this.patch[4];
            this.patch[8] = this.patch[4];
            this.field = HeightFieldShape.of(this.patch,FVec3.zero(),FVec3.splat(1),3);
        }
        if (!this.field.projectOntoSurface(FVec3.of((float) x,0,(float) (1-y)),this.result)) {
            return super.surface(samples,at,stride,x,y);
        }
        this.projections++;
        return this.result.getY();
    }
}

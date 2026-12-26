package org.allbinary.game.scene3d;

/**
 * Projects screen coordinates onto horizontal planes in a Z-up scene.
 * Keep one instance per pointer. Use the same units for viewport size and pointer
 * coordinates, with the screen origin at the top left.
 */
public final class GDScenePointer {
    private double eyeX;
    private double eyeY;
    private double eyeZ;
    private double cosYaw;
    private double sinYaw;
    private double cosPitch;
    private double sinPitch;
    private double centerX;
    private double centerY;
    private double focal;
    private double rayX;
    private double rayY;
    private double drop;
    private double hitX;
    private double hitY;
    private double floorX;
    private double floorY;
    private double offsetX;
    private double offsetY;
    private boolean hasRay;
    private boolean hasGround;

    private static boolean finite(final double value) {
        return value >= -Double.MAX_VALUE && value <= Double.MAX_VALUE;
    }

    /** Match the Android projection, preserving horizontal coverage on narrow screens. */
    public static double focalLength(final double screenWidth, final double screenHeight,
            final double logicalWidth, final double logicalHeight, final double verticalFovDegrees) {
        if (!(screenWidth > 0 && screenHeight > 0 && logicalWidth > 0 && logicalHeight > 0
                && verticalFovDegrees > 0 && verticalFovDegrees < 180)) {
            return 0;
        }
        final double scale = Math.min(1, screenWidth * logicalHeight / (screenHeight * logicalWidth));
        final double focal = screenHeight * scale / (2 * Math.tan(Math.toRadians(verticalFovDegrees / 2)));
        return GDScenePointer.finite(focal) ? focal : 0;
    }

    /** Yaw turns from +X toward +Y. Pitch is positive downward from horizontal. */
    public void camera(final double cameraX, final double cameraY, final double cameraZ,
            final double yawRadians, final double pitchRadians, final double screenWidth,
            final double screenHeight, final double focalLength) {
        this.eyeX = cameraX;
        this.eyeY = cameraY;
        this.eyeZ = cameraZ;
        this.cosYaw = Math.cos(yawRadians);
        this.sinYaw = Math.sin(yawRadians);
        this.cosPitch = Math.cos(pitchRadians);
        this.sinPitch = Math.sin(pitchRadians);
        this.centerX = screenWidth / 2;
        this.centerY = screenHeight / 2;
        this.focal = screenWidth > 0 && screenHeight > 0 && GDScenePointer.finite(focalLength) ? focalLength : 0;
        this.hasRay = false;
        this.hasGround = false;
    }

    /** Compute the ray once per pointer event. A false result means skip ground picking and movement. */
    public boolean point(final double screenX, final double screenY) {
        this.hasRay = false;
        this.hasGround = false;
        if (!(this.focal > 0)) { return false; }
        final double right = (screenX - this.centerX) / this.focal;
        final double down = (screenY - this.centerY) / this.focal;
        final double forward = this.cosPitch - down * this.sinPitch;
        this.drop = this.sinPitch + down * this.cosPitch;
        this.rayX = forward * this.cosYaw - right * this.sinYaw;
        this.rayY = forward * this.sinYaw + right * this.cosYaw;
        this.hasRay = Math.abs(this.drop) > 1e-12 && GDScenePointer.finite(this.drop)
                && GDScenePointer.finite(this.rayX) && GDScenePointer.finite(this.rayY);
        if (!this.plane(0)) { return false; }
        this.floorX = this.hitX;
        this.floorY = this.hitY;
        this.hasGround = true;
        return true;
    }

    /** Intersect the current ray with Z = z. Only forward intersections are accepted. */
    public boolean plane(final double z) {
        if (!this.hasRay) { return false; }
        final double scale = (this.eyeZ - z) / this.drop;
        if (!(scale >= 0)) { return false; }
        final double x = this.eyeX + scale * this.rayX;
        final double y = this.eyeY + scale * this.rayY;
        if (!GDScenePointer.finite(x) || !GDScenePointer.finite(y)) { return false; }
        this.hitX = x;
        this.hitY = y;
        return true;
    }

    /**
     * Test a piece centered at (x,y) with its base at z. Hit testing uses the
     * middle of the piece, while drag offsets refer to the ground at Z = 0.
     * Try draggable pieces in reverse draw order and stop at the first hit.
     */
    public boolean grab(final double x, final double y, final double z,
            final double width, final double height, final double depth) {
        if (!this.hasGround || !this.plane(z + depth / 2)) { return false; }
        if (!(Math.abs(this.hitX - x) <= width / 2 && Math.abs(this.hitY - y) <= height / 2)) {
            return false;
        }
        this.offsetX = x - this.floorX;
        this.offsetY = y - this.floorY;
        return true;
    }

    public double planeX() { return this.hitX; }
    public double planeY() { return this.hitY; }
    public double groundX() { return this.floorX; }
    public double groundY() { return this.floorY; }
    public double dragX() { return this.floorX + this.offsetX; }
    public double dragY() { return this.floorY + this.offsetY; }
}

package org.allbinary.game.scene3d;

import java.util.ArrayList;

/**
 * Flat, cell-based pathfinding using GDSceneGridPath. The grid and returned
 * coordinates use GDevelop X/Y with elevation Z fixed to zero.
 */
public final class GDPartialRecastNavigation {
    private final String cells;
    private final int columns;
    private final int rows;
    private final float tileSize;
    private final GDFlatTerrainCallbacks terrain = new GDFlatTerrainCallbacks(this);

    private GDPartialRecastNavigation(final String cells, final int columns, final int rows, final float tileSize) {
        this.cells = cells;
        this.columns = columns;
        this.rows = rows;
        this.tileSize = tileSize;
    }

    /** Row-major cells use '0' for open floor and '1' for a barrier. */
    public static GDPartialRecastNavigation fromGrid(final String cells, final int columns, final int rows,
                                                      final float tileSize) {
        if (columns <= 0 || rows <= 0 || (long) columns * rows != cells.length()
                || !GDSceneGridPath.isFinite(tileSize) || tileSize <= 0) {
            throw new IllegalArgumentException("Invalid grid dimensions");
        }
        for (int i = 0; i < cells.length(); i++) {
            if (cells.charAt(i) != '0' && cells.charAt(i) != '1') {
                throw new IllegalArgumentException("Unknown grid cell");
            }
        }
        return new GDPartialRecastNavigation(cells, columns, rows, tileSize);
    }

    double elevation(final double x, final double y) {
        if (!(x >= 0 && y >= 0 && x < (double) this.columns * this.tileSize && y < (double) this.rows * this.tileSize)) {
            return Double.NaN;
        }
        final int column = (int) (x / this.tileSize);
        final int row = (int) (y / this.tileSize);
        return this.cells.charAt(row * this.columns + column) == '0' ? 0 : Double.NaN;
    }

    /** Returns packed XYZ waypoints including both endpoints, or an empty array if unreachable. */
    public float[] findPath(final float startX, final float startY, final float goalX, final float goalY) {
        if (!GDSceneGridPath.isFinite(this.elevation(startX, startY)) || !GDSceneGridPath.isFinite(this.elevation(goalX, goalY))) {
            return new float[0];
        }
        final GDSceneBody actor = new GDSceneBody("Navigation", true, 0);
        actor.move(startX, startY);
        final GDSceneGridPath path = new GDSceneGridPath(new ArrayList<GDSceneBody>(), actor,
                this.terrain, this.terrain, this.terrain);
        final double stride = 4.0 * this.tileSize;
        path.configure(this.tileSize, this.tileSize, stride, stride, 0, true, false);
        path.surface(0, 0, 1);
        path.destination(goalX, goalY);
        if (!path.found) { return new float[0]; }

        final ArrayList<float[]> points = new ArrayList<float[]>();
        points.add(new float[]{startX, startY, 0});
        // Each move can consume at most one waypoint. The stride spans even a
        // diagonal from an off-center start to the opposite corner of the next tile.
        while (!path.arrived()) {
            path.move(1);
            points.add(new float[]{(float) actor.centerX(), (float) actor.centerY(), 0});
        }
        final float[] result = new float[3 * points.size()];
        for (int index = 0; index < points.size(); index++) {
            System.arraycopy(points.get(index), 0, result, 3 * index, 3);
        }
        return result;
    }
}

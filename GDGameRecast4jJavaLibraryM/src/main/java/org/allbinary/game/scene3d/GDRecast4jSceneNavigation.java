package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.Arrays;

/** A scene owns one reusable, single-tile Recast mesh. A changed layout invalidates the bake. */
public final class GDRecast4jSceneNavigation extends GDSceneGridPath.Navigation {
    private static float[] copyVertices(final float[] source, final int length) {
        final float[] result = new float[length];
        System.arraycopy(source, 0, result, 0, Math.min(source.length, length));
        return result;
    }

    private static int[] copyIndices(final int[] source, final int length) {
        final int[] result = new int[length];
        System.arraycopy(source, 0, result, 0, Math.min(source.length, length));
        return result;
    }

    private static final int[] SIDES = {
        0, 2, 3, 0, 3, 1, 0, 4, 6, 0, 6, 2, 1, 3, 7, 1, 7, 5,
        2, 6, 7, 2, 7, 3, 0, 1, 5, 0, 5, 4
    };

    private ArrayList<? extends GDSceneTerrainData> terrains = new ArrayList<GDSceneTerrainData>();
    private final ArrayList<GDRecast4jNavigation> navigation = new ArrayList<GDRecast4jNavigation>(1);
    private final Geometry geometry = new Geometry();
    private float[] vertices = new float[0];
    private int[] indices = new int[0];
    private float[] settings = new float[0];
    private int builds;

    @Override
    public String library() { return "Recast4j"; }

    @Override
    void terrain(final ArrayList<? extends GDSceneTerrainData> terrains) { this.terrains = terrains; }

    public int getBuildCount() { return this.builds; }

    private static final class Geometry {
        private float[] vertices = new float[96];
        private int[] indices = new int[144];
        private int coordinates;
        private int count;
        private boolean[] active = new boolean[0];

        boolean matches(final float[] previousVertices, final int[] previousIndices) {
            if (this.coordinates != previousVertices.length || this.count != previousIndices.length) { return false; }
            for (int i = 0; i < this.coordinates; i++) {
                if (this.vertices[i] != previousVertices[i]) { return false; }
            }
            for (int i = 0; i < this.count; i++) {
                if (this.indices[i] != previousIndices[i]) { return false; }
            }
            return true;
        }

        void vertex(final double x, final double y, final double z) {
            if (this.coordinates == this.vertices.length) {
                this.vertices = GDRecast4jSceneNavigation.copyVertices(this.vertices, this.vertices.length * 2);
            }
            this.vertices[this.coordinates++] = (float) x;
            this.vertices[this.coordinates++] = (float) y;
            this.vertices[this.coordinates++] = (float) z;
        }

        void face(final int a, final int b, final int c) {
            if (this.count == this.indices.length) {
                this.indices = GDRecast4jSceneNavigation.copyIndices(this.indices, this.indices.length * 2);
            }
            this.indices[this.count++] = a;
            this.indices[this.count++] = b;
            this.indices[this.count++] = c;
        }

        void terrain(final GDSceneTerrainData terrain) {
            final int base = this.coordinates / 3;
            final int total = terrain.vertices.limit() / 3;
            if (this.active.length < total) { this.active = new boolean[total]; }
            for (int i = 0; i < total; i++) {
                final float x = terrain.vertices.get(3 * i);
                final float y = -terrain.vertices.get(3 * i + 1);
                this.vertex(x, y, terrain.vertices.get(3 * i + 2));
                this.active[i] = GDSceneGridPath.isFinite(terrain.ground(x, y));
            }
            for (int i = 0; i < terrain.triangles.limit(); i += 3) {
                final int a = terrain.triangles.get(i);
                final int b = terrain.triangles.get(i + 1);
                final int c = terrain.triangles.get(i + 2);
                // The terrain renderer stores negated Y, so restore winding along with Y.
                if (this.active[a] && this.active[b] && this.active[c]) { this.face(base + a, base + c, base + b); }
            }
        }

        void box(final GDSceneBody box, final double agentHeight) {
            final int base = this.coordinates / 3;
            final double rx = Math.toRadians(box.rotationX);
            final double ry = Math.toRadians(box.rotationY);
            final double rz = Math.toRadians(box.angle);
            for (int i = 0; i < 8; i++) {
                final double x = (i % 2 == 0 ? -0.5 : 0.5) * box.width;
                final double y = ((i & 2) == 0 ? -0.5 : 0.5) * box.height;
                final double z = ((i & 4) == 0 ? -0.5 : 0.5) * box.depth;
                final double v = y * Math.cos(rx) - z * Math.sin(rx);
                final double w = y * Math.sin(rx) + z * Math.cos(rx);
                final double u = x * Math.cos(ry) + w * Math.sin(ry);
                this.vertex(box.centerX() + u * Math.cos(rz) - v * Math.sin(rz),
                        box.centerY() + u * Math.sin(rz) + v * Math.cos(rz),
                        box.centerZ() - x * Math.sin(ry) + w * Math.cos(ry));
            }
            for (int i = 0; i < GDRecast4jSceneNavigation.SIDES.length; i += 3) {
                this.face(base + GDRecast4jSceneNavigation.SIDES[i], base + GDRecast4jSceneNavigation.SIDES[i + 1],
                        base + GDRecast4jSceneNavigation.SIDES[i + 2]);
            }
            if (box.navObstacleOnly) {
                // Recast rasterizes down-facing triangles as non-walkable solid spans.
                this.face(base + 4, base + 7, base + 5);
                this.face(base + 4, base + 6, base + 7);
                // A tall closed box can leave an isolated floor polygon inside it when its
                // bottom face coincides with the ground. Block headroom just above the base
                // so Detour projects furniture targets onto reachable floor outside the box.
                if (box.depth >= agentHeight && agentHeight > 0) {
                    final double fraction = 0.5 * agentHeight / box.depth;
                    for (int corner = 0; corner < 4; corner++) {
                        final int index = (base + corner) * 3;
                        this.vertex(this.vertices[index] + fraction * (this.vertices[index + 12] - this.vertices[index]),
                                this.vertices[index + 1] + fraction * (this.vertices[index + 13] - this.vertices[index + 1]),
                                this.vertices[index + 2] + fraction * (this.vertices[index + 14] - this.vertices[index + 2]));
                    }
                    this.face(base + 8, base + 10, base + 11);
                    this.face(base + 8, base + 11, base + 9);
                }
            } else {
                this.face(base + 4, base + 5, base + 7);
                this.face(base + 4, base + 7, base + 6);
            }
        }
    }

    @Override
    float[] findPath(final ArrayList<? extends GDSceneBody> pieces, final GDSceneBody actor,
            final double x, final double y, final double z, final double step, final double cellHeight,
            final double height, final double radius, final double climb, final double slope) {
        final Geometry geometry = this.geometry;
        geometry.coordinates = 0;
        geometry.count = 0;
        for (final GDSceneTerrainData terrain : this.terrains) { geometry.terrain(terrain); }
        for (final GDSceneBody body : pieces) {
            if (body != actor && body.navSurface && body.width > 0 && body.height > 0) { geometry.box(body, height); }
        }
        if (geometry.count == 0) { return new float[0]; }
        final float[] config = {(float) step, (float) cellHeight, (float) height,
                (float) radius, (float) climb, (float) slope};
        if (!Arrays.equals(this.settings, config) || !geometry.matches(this.vertices, this.indices)) {
            this.vertices = GDRecast4jSceneNavigation.copyVertices(geometry.vertices, geometry.coordinates);
            this.indices = GDRecast4jSceneNavigation.copyIndices(geometry.indices, geometry.count);
            this.settings = config;
            this.navigation.clear();
            this.builds++;
            try {
                this.navigation.add(GDRecast4jNavigation.fromTriangles(this.vertices, this.indices,
                        config[0], config[1], config[2], config[3], config[4], config[5]));
            } catch (final GDRecast4jNavigation.NoWalkableSurfaceException unavailable) {
                // A closed area or a layout still being populated has no path. Keep the empty bake.
                return new float[0];
            }
        }
        if (this.navigation.isEmpty()) { return new float[0]; }
        return this.navigation.get(0).findPath3DWithSnap((float) actor.centerX(), (float) actor.centerY(), (float) actor.z,
                (float) x, (float) y, (float) z, 100f);
    }
}

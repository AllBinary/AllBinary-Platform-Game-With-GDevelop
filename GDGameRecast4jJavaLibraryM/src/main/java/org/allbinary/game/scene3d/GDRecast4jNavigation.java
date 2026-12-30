package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.List;
import org.recast4j.detour.DefaultQueryFilter;
import org.recast4j.detour.FindNearestPolyResult;
import org.recast4j.detour.MeshData;
import org.recast4j.detour.NavMesh;
import org.recast4j.detour.NavMeshBuilder;
import org.recast4j.detour.NavMeshDataCreateParams;
import org.recast4j.detour.NavMeshQuery;
import org.recast4j.detour.Result;
import org.recast4j.detour.StraightPathItem;
import org.recast4j.recast.AreaModification;
import org.recast4j.recast.PolyMesh;
import org.recast4j.recast.PolyMeshDetail;
import org.recast4j.recast.RecastBuilder;
import org.recast4j.recast.RecastBuilderConfig;
import org.recast4j.recast.RecastConfig;
import org.recast4j.recast.RecastConstants.PartitionType;
import org.recast4j.recast.geom.SimpleInputGeomProvider;

/** A single Recast mesh queried by Detour in GDevelop coordinates. Use one instance per scene thread. */
public final class GDRecast4jNavigation {
    static final class NoWalkableSurfaceException extends IllegalArgumentException {
        NoWalkableSurfaceException() { super("No walkable polygons"); }
    }
    private static final int POLYGON_VERTICES = 6;
    // Grid contours can contain hundreds of stair steps. Keep triangles to avoid
    // repeatedly scanning every pair of polygons for a merge on the browser thread.
    private static final int GRID_POLYGON_VERTICES = 3;
    private final NavMeshQuery query;
    private final DefaultQueryFilter filter = DefaultQueryFilter.defaults();
    private final float[] extent;
    private final boolean planar;
    private final float floor;

    private GDRecast4jNavigation(final NavMesh mesh, final float[] extent, final boolean planar, final float floor) {
        this.query = new NavMeshQuery(mesh);
        this.extent = extent;
        this.planar = planar;
        this.floor = floor;
    }

    /** Row-major cells use '0' for open floor and '1' for a barrier. Build one quad per horizontal run. */
    public static GDRecast4jNavigation fromGrid(final String cells, final int columns, final int rows,
                                               final float tileSize) {
        if (columns <= 0 || rows <= 0 || (long) columns * rows != cells.length()
                || !GDSceneGridPath.isFinite(tileSize) || tileSize <= 0) {
            throw new IllegalArgumentException("Invalid grid dimensions");
        }
        final ArrayList<Float> vertices = new ArrayList<Float>();
        final ArrayList<Integer> triangles = new ArrayList<Integer>();
        for (int row = 0; row < rows; row++) {
            int column = 0;
            while (column < columns) {
                final char cell = cells.charAt(row * columns + column);
                if (cell == '1') {
                    column++;
                    continue;
                }
                if (cell != '0') { throw new IllegalArgumentException("Unknown grid cell"); }
                final int left = column;
                while (column < columns && cells.charAt(row * columns + column) == '0') { column++; }
                final int index = vertices.size() / 3;
                GDRecast4jNavigation.corner(vertices, left, row, tileSize);
                GDRecast4jNavigation.corner(vertices, column, row, tileSize);
                GDRecast4jNavigation.corner(vertices, column, row + 1, tileSize);
                GDRecast4jNavigation.corner(vertices, left, row + 1, tileSize);
                for (final int vertex : new int[]{0, 1, 2, 0, 2, 3}) { triangles.add(index + vertex); }
            }
        }
        final float[] points = new float[vertices.size()];
        final int[] indices = new int[triangles.size()];
        for (int i = 0; i < points.length; i++) { points[i] = vertices.get(i); }
        for (int i = 0; i < indices.length; i++) { indices[i] = triangles.get(i); }
        // Four samples keep a two-voxel passage through a single open tile after ledge filtering.
        return GDRecast4jNavigation.fromTrianglesWithPolygonLimit(points, indices, tileSize / 4, tileSize / 16,
                tileSize, 0, tileSize / 4, 45, GDRecast4jNavigation.GRID_POLYGON_VERTICES);
    }

    private static void corner(final ArrayList<Float> vertices, final int x, final int y, final float size) {
        vertices.add(x * size);
        vertices.add(y * size);
        vertices.add(0f);
    }

    /**
     * Build from indexed XYZ triangles. Positive Z is up. A walkable face winds
     * counterclockwise from above. Dimensions use scene units and slope uses degrees.
     */
    public static GDRecast4jNavigation fromTriangles(final float[] vertices, final int[] triangles,
                                                     final float cellSize, final float cellHeight,
                                                     final float agentHeight, final float radius,
                                                     final float maxClimb, final float maxSlope) {
        return GDRecast4jNavigation.fromTrianglesWithPolygonLimit(vertices, triangles, cellSize, cellHeight,
                agentHeight, radius, maxClimb, maxSlope, GDRecast4jNavigation.POLYGON_VERTICES);
    }

    private static GDRecast4jNavigation fromTrianglesWithPolygonLimit(final float[] vertices, final int[] triangles,
            final float cellSize, final float cellHeight, final float agentHeight, final float radius,
            final float maxClimb, final float maxSlope, final int polygonVertices) {
        if (vertices.length < 9 || vertices.length % 3 != 0 || triangles.length < 3 || triangles.length % 3 != 0) {
            throw new IllegalArgumentException("Expected indexed triangles");
        }
        if (!(cellSize > 0 && cellHeight > 0 && agentHeight > 0 && radius >= 0 && maxClimb >= 0
                && maxSlope >= 0 && maxSlope < 90) || !GDSceneGridPath.isFinite(cellSize + cellHeight + agentHeight + radius + maxClimb)) {
            throw new IllegalArgumentException("Invalid navigation dimensions");
        }
        final float[] recast = new float[vertices.length];
        for (int i = 0; i < vertices.length; i += 3) {
            if (!GDSceneGridPath.isFinite(vertices[i]) || !GDSceneGridPath.isFinite(vertices[i + 1]) || !GDSceneGridPath.isFinite(vertices[i + 2])) {
                throw new IllegalArgumentException("Non-finite coordinate");
            }
            // A proper rotation from GD's Z-up to Recast's Y-up preserves face winding.
            recast[i] = vertices[i];
            recast[i + 1] = vertices[i + 2];
            recast[i + 2] = -vertices[i + 1];
        }
        for (final int index : triangles) {
            if (index < 0 || index >= vertices.length / 3) { throw new IllegalArgumentException("Triangle index outside mesh"); }
        }
        final SimpleInputGeomProvider geometry = new SimpleInputGeomProvider(recast, triangles);
        final float[] min = geometry.getMeshBoundsMin();
        final float[] max = geometry.getMeshBoundsMax();
        // Flat masks need no height samples. Detour triangulates the polygon surface directly.
        final boolean planar = min[1] == max[1];
        final RecastConfig config = RecastConfig.singleTileWithFilters(planar ? PartitionType.MONOTONE : PartitionType.WATERSHED,
                cellSize, cellHeight, maxSlope, true, true, true, agentHeight, radius, maxClimb, 0, 0,
                cellSize * 12, 0.5f, polygonVertices, 6, 1, AreaModification.forArea(1), !planar);
        final RecastBuilder.RecastBuilderResult built = RecastBuilder.withoutProgress().build(geometry,
                RecastBuilderConfig.forBounds(config, min, max));
        final PolyMesh polygons = built.getMesh();
        if (polygons.npolys == 0) { throw new NoWalkableSurfaceException(); }
        final NavMeshDataCreateParams data = new NavMeshDataCreateParams();
        data.verts = polygons.verts;
        data.vertCount = polygons.nverts;
        data.polys = polygons.polys;
        data.polyCount = polygons.npolys;
        data.nvp = polygons.nvp;
        data.polyAreas = polygons.areas;
        data.polyFlags = new int[polygons.npolys];
        for (int i = 0; i < data.polyCount; i++) { data.polyFlags[i] = 1; }
        if (!planar) {
            final PolyMeshDetail detail = built.getMeshDetail();
            data.detailMeshes = detail.meshes;
            data.detailVerts = detail.verts;
            data.detailVertsCount = detail.nverts;
            data.detailTris = detail.tris;
            data.detailTriCount = detail.ntris;
        }
        data.walkableHeight = agentHeight;
        data.walkableRadius = radius;
        data.walkableClimb = maxClimb;
        data.bmin = polygons.bmin;
        data.bmax = polygons.bmax;
        data.cs = cellSize;
        data.ch = cellHeight;
        data.buildBvTree = true;
        final MeshData mesh = NavMeshBuilder.createNavMeshData(data);
        if (mesh == null) { throw new IllegalArgumentException("Unable to build Detour mesh"); }
        final float[] extent = {cellSize, maxClimb + cellHeight * 2, cellSize};
        return new GDRecast4jNavigation(NavMesh.fromMeshData(mesh, data.nvp, 0), extent, planar, min[1]);
    }

    public float[] findPath(final float startX, final float startY, final float goalX, final float goalY) {
        return this.findPath3D(startX, startY, this.floor, goalX, goalY, this.floor);
    }

    /** Return packed XYZ waypoints including the endpoints. Never send an actor along a partial route. */
    public float[] findPath3D(final float startX, final float startY, final float startZ,
                            final float goalX, final float goalY, final float goalZ) {
        return this.findPath3DWithSnap(startX, startY, startZ, goalX, goalY, goalZ, 0);
    }

    float[] findPath3DWithSnap(final float startX, final float startY, final float startZ,
                     final float goalX, final float goalY, final float goalZ, final float snap) {
        final float[] search = snap > 0 ? new float[]{snap, snap, snap} : this.extent;
        final Result<FindNearestPolyResult> start = this.query.findNearestPoly(
                new float[]{startX, startZ, -startY}, search, this.filter);
        final Result<FindNearestPolyResult> goal = this.query.findNearestPoly(
                new float[]{goalX, goalZ, -goalY}, search, this.filter);
        if (start.failed() || goal.failed() || start.result.getNearestRef() == 0 || goal.result.getNearestRef() == 0
                || (snap == 0 && (!start.result.isOverPoly() || !goal.result.isOverPoly()))) { return new float[0]; }
        final float[] a = start.result.getNearestPos();
        final float[] b = goal.result.getNearestPos();
        // A single-tile Detour BV query can clamp its search box at the tile boundary.
        // Reject a distant floor even if the horizontal projection lies inside it.
        if (Math.abs(a[1] - startZ) > search[1] || Math.abs(b[1] - goalZ) > search[1]
                || Math.abs(a[0] - startX) > search[0] || Math.abs(b[0] - goalX) > search[0]
                || Math.abs(a[2] + startY) > search[2] || Math.abs(b[2] + goalY) > search[2]) {
            return new float[0];
        }
        final long end = goal.result.getNearestRef();
        final Result<List<Long>> corridor = this.query.findPath(start.result.getNearestRef(), end, a, b, this.filter);
        if (corridor.failed() || corridor.result.isEmpty() || corridor.result.get(corridor.result.size() - 1) != end) {
            return new float[0];
        }
        final Result<List<StraightPathItem>> straight = this.query.findStraightPath(a, b, corridor.result,
                corridor.result.size() + 2, 0);
        if (straight.failed()) { return new float[0]; }
        final float[] route = new float[straight.result.size() * 3];
        int index = 0;
        for (final StraightPathItem point : straight.result) {
            final float[] position = point.getPos();
            route[index++] = position[0];
            route[index++] = -position[2];
            route[index++] = this.planar ? this.floor : position[1];
        }
        return route;
    }
}

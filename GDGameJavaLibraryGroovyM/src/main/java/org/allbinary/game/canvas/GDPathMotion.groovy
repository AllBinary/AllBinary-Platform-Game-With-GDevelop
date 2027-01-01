/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import java.util.ArrayList;
import java.util.Collections;
import java.util.PriorityQueue;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

/** Cell paths with rectangular obstacle costs, in layer coordinates. */
@groovy.transform.CompileStatic
public final class GDPathMotion {
    /** Optional mesh providers work in grid units and return XYZ triples with both endpoints. */
    public interface Navigation {
        float[] findPath(final float startX, final float startY, final float endX, final float endY);

    }

    public interface NavigationFactory {
        Navigation bake(final String cells, final int columns, final int rows);

    }

    /** No mesh provider: the cells are searched here. */
    private static final class GridNavigation implements Navigation {
        @Override
        public float[] findPath(final float startX, final float startY, final float endX, final float endY) {
            return new float[0];
        }

    }

    private static final class GridNavigationFactory implements NavigationFactory {
        @Override
        public Navigation bake(final String cells, final int columns, final int rows) {
            return GDPathMotion.GRID;
        }

    }

    private static final Navigation GRID = new GridNavigation();

    private static NavigationFactory factory = new GridNavigationFactory();

    private Navigation provider = GDPathMotion.GRID;

    public static void registerNavigation(final NavigationFactory factory) {
        GDPathMotion.factory = factory;
    }

    private static final class Obstacle {
        @groovy.transform.PackageScope final BasicArrayList objects;

        @groovy.transform.PackageScope final double cost;

        Obstacle(final BasicArrayList objects, final double cost) {
            this.@objects = objects;
            this.@cost = cost;
        }

    }

    private static final class Node implements Comparable<Node> {
        @groovy.transform.PackageScope final int id;

        @groovy.transform.PackageScope final double score;

        Node(final int id, final double score) {
            this.@id = id;
            this.@score = score;
        }

        @Override
        public int compareTo(final Node other) {
            return Double.compare(this.score, other.@score);
        }

    }

    private static final class Route {
        @groovy.transform.PackageScope final ArrayList<int[]> points = new ArrayList<>();

        @groovy.transform.PackageScope double x;

        @groovy.transform.PackageScope double y;

        @groovy.transform.PackageScope double speed;

        @groovy.transform.PackageScope double angle;

        @groovy.transform.PackageScope double heading;

        @groovy.transform.PackageScope int targetX;

        @groovy.transform.PackageScope int targetY;

        @groovy.transform.PackageScope int next;

        @groovy.transform.PackageScope boolean pending = true;

        @groovy.transform.PackageScope boolean failedRefresh;

        Route(final GDObject anyType, final int x, final int y) {
            this.@x = anyType.X();
            this.@y = anyType.Y();
            this.@angle = anyType.Angle();
            this.@targetX = x;
            this.@targetY = y;
        }

    }

    public boolean movingAround(final GDGameLayer layer, final double angle, final double tolerance) {
        final Route route = this.routes.get(layer);
        return route != null && route.@speed > 0 && Math.abs(Math.IEEEremainder(route.@heading - angle, 360)) <= tolerance;
    }

    public double speed(final GDGameLayer layer) {
        final Route route = this.routes.get(layer);
        return route == null ? 0.0d : route.@speed;
    }

    public boolean found(final GDGameLayer layer) {
        final Route route = this.routes.get(layer);
        return route != null && !route.@pending && !route.@failedRefresh && !route.@points.isEmpty();
    }

    public void paint(final GDGameLayer layer, final Graphics graphics, final int x, final int y) {
        final Route route = this.routes.get(layer);
        if (route == null || route.@pending) {
            return;
        }
        final int previous = graphics.getColor();
        graphics.setColor(0x4a4a4a);
        int startX = x + Math.divideExact(layer.@gdObject.@width, 2);
        int startY = y + Math.divideExact(layer.@gdObject.@height, 2);
        for (int index = route.@next; index < route.@points.size(); index++) {
            final int[] node = route.@points.get(index);
            final int nextX = x + node[0] - layer.@gdObject.X() + Math.divideExact(layer.@gdObject.@width, 2);
            final int nextY = y + node[1] - layer.@gdObject.Y() + Math.divideExact(layer.@gdObject.@height, 2);
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, startY + 1, nextX, nextY + 1);
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }

    public static final GDPathMotion EMPTY = new GDPathMotion();

    private final ArrayList<Obstacle> obstacles = new ArrayList<>();

    private final WeakHashMap<GDGameLayer, Double> speedLimits = new WeakHashMap<>();

    public double limit(final GDGameLayer layer) {
        return this.speedLimits.getOrDefault(layer, 0.0d);
    }

    public void setSpeedLimit(final GDGameLayer layer, final double limit) {
        this.speedLimits.put(layer, Math.max(0, limit));
    }

    private final WeakHashMap<GDGameLayer, int[]> grids = new WeakHashMap<>();

    private final WeakHashMap<GDGameLayer, Route> routes = new WeakHashMap<>();

    private String navigationCells = '';

    private int originX;

    private int originY;

    private int columns;

    private int rows;

    private int cellWidth;

    private int cellHeight;

    private String navigationObstacles = '';

    @groovy.transform.PackageScope boolean containsObstacle(final GDGameLayer obstacle) {
        return !this.navigationCells.isEmpty() && this.navigationObstacles.contains('|' + obstacle.@gdObject.@name + '|');
    }

    @groovy.transform.PackageScope boolean traversable(final int x, final int y) throws Exception {
        return this.cost(x, y, 0, 0) > 0;
    }

    public void setNavigation(final String cells, final int x, final int y, final int width, final int height, final int cellWidth, final int cellHeight, final String obstacles) {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && this.navigationCells.equals(cells) && this.navigationObstacles.equals(obstacles)) {
            return;
        }
        if (cells.length() != width * height || cellWidth < 1 || cellHeight < 1) {
            throw new IllegalArgumentException('Invalid scene navigation dimensions');
        }
        this.@provider = GDPathMotion.factory.bake(cells, width, height);
        this.@navigationCells = cells;
        this.@navigationObstacles = obstacles;
        this.@originX = x;
        this.@originY = y;
        this.@columns = width;
        this.@rows = height;
        this.@cellWidth = cellWidth;
        this.@cellHeight = cellHeight;
    }

    public int distanceSquared(final GDGameLayer layer) {
        final Route route = this.routes.get(layer);
        if (route == null) {
            return 0;
        }
        final double dx = layer.@gdObject.X() - route.@targetX;
        final double dy = layer.@gdObject.Y() - route.@targetY;
        return ((int) (dx * dx + dy * dy));
    }

    public boolean moving(final GDGameLayer layer) {
        return this.found(layer) && this.speed(layer) > 0;
    }

    public boolean reached(final GDGameLayer layer) {
        return !this.routes.containsKey(layer);
    }

    public void stepNavigation(final GDGameLayer layer, final GDInstructionState state, final String behavior, final long elapsed, final double speed, final double acceleration, final boolean rotate, final double rotation, final double offset, final String prefix, final int directions, final double directionOffset) throws Exception {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer);
            return;
        }
        final int width = Math.max(1, this.cellWidth);
        final int height = Math.max(1, this.cellHeight);
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (!this.moving(layer) || directions <= 0 || prefix.isEmpty()) {
            return;
        }
        final Route route = this.routes.get(layer);
        final double angle = route.@heading - directionOffset;
        final int direction = Math.floorMod(((int) Math.round(angle * directions / 360.0d)), directions);
        final String animation = layer.@gdObject.getAnimation(prefix + direction);
        if (layer.@gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }

    public void clear() {
        this.@provider = GDPathMotion.GRID;
        this.@navigationCells = '';
        this.obstacles.clear();
        this.speedLimits.clear();
        this.grids.clear();
        this.routes.clear();
    }

    public void beginFrame() {
        this.obstacles.clear();
    }

    public void obstacles(final BasicArrayList objects, final boolean blocked, final double cost) {
        this.obstacles.add(new Obstacle(objects, blocked ? -1 : Math.max(1, cost)));
    }

    public void destination(final GDGameLayer layer, final int x, final int y) throws Exception {
        final Route previous = this.routes.get(layer);
        if (previous != null && previous.@targetX == x && previous.@targetY == y) {
            previous.@failedRefresh = false;
            return;
        }
        final Route route = new Route(layer.@gdObject, x, y);
        // without discarding acceleration, unless the actor was moved separately.
        if (previous != null && Math.round(previous.@x) == layer.@gdObject.X() && Math.round(previous.@y) == layer.@gdObject.Y()) {
            route.@x = previous.@x;
            route.@y = previous.@y;
            route.@speed = previous.@speed;
            route.@angle = previous.@angle;
            route.@heading = previous.@heading;
        }
        this.routes.put(layer, route);
        final int[] grid = this.grids.get(layer);
        if (grid != null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            // GDevelop reports a failed search but keeps following the last valid path.
            if (route.@points.isEmpty() && previous != null && previous.@next < previous.@points.size() && Math.round(previous.@x) == layer.@gdObject.X() && Math.round(previous.@y) == layer.@gdObject.Y()) {
                previous.@failedRefresh = true;
                this.routes.put(layer, previous);
            }
        }
    }

    // Costs are either blocked (-1) or at least one. Zero means this cell has not been sampled.
    private double cellCost(final double[] costs, final int index, final int x, final int y, final int borderX, final int borderY) throws Exception {
        if (costs[index] == 0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        return costs[index];
    }

    private double cost(final int x, final int y, final int borderX, final int borderY) throws Exception {
        if (!this.navigationCells.isEmpty()) {
            final int col = Math.floorDiv(x - this.originX, this.cellWidth);
            final int row = Math.floorDiv(y - this.originY, this.cellHeight);
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return -1;
            }
            return this.navigationCells.charAt(row * this.columns + col) == ('1' as char) ? -1 : 1;
        }
        double rate = 1;
        for (final Obstacle set : this.obstacles) {
            for (int i = 0; i < set.@objects.size(); i++) {
                final GDGameLayer obstacle = ((GDGameLayer) set.@objects.get(i));
                if (obstacle.isDestroyed()) {
                    continue;
                }
                final GDObject obj = obstacle.@gdObject;
                if (x >= obj.X() - borderX && x < obj.X() + obj.@width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.@height + borderY) {
                    if (set.@cost < 0) {
                        return -1;
                    }
                    rate = Math.max(rate, set.@cost);
                }
            }
        }
        return rate;
    }

    private void plan(final Route route, final GDGameLayer layer, final int width, final int height, final boolean diagonal, final int border, final int offsetX, final int offsetY) throws Exception {
        route.@pending = false;
        final GDObject obj = layer.@gdObject;
        if (this.provider !== GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route.@targetX, route.@targetY, route.@points);
            return;
        }
        // A sprite anchored at its feet follows the path at its origin.
        final int halfWidth = layer.hasPathOrigin() || !this.navigationCells.isEmpty() ? 0 : Math.divideExact(obj.@width, 2);
        final int halfHeight = layer.hasPathOrigin() || !this.navigationCells.isEmpty() ? 0 : Math.divideExact(obj.@height, 2);
        final int borderX = halfWidth + border;
        final int borderY = halfHeight + border;
        final int sx = Math.floorDiv(obj.X() + halfWidth - offsetX, width);
        final int sy = Math.floorDiv(obj.Y() + halfHeight - offsetY, height);
        final int tx = Math.floorDiv(route.@targetX + halfWidth - offsetX, width);
        final int ty = Math.floorDiv(route.@targetY + halfHeight - offsetY, height);
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + Math.divideExact(width, 2), offsetY + ty * height + Math.divideExact(height, 2), borderX, borderY) < 0) {
            return;
        }
        final int left = Math.min(sx, tx) - 32;
        final int top = Math.min(sy, ty) - 32;
        final int cols = Math.abs(tx - sx) + 65;
        final int rows = Math.abs(ty - sy) + 65;
        if (cols < 1 || rows < 1 || ((long) cols) * rows > 1000000) {
            return;
        }
        final int size = cols * rows;
        final int start = (sy - top) * cols + sx - left;
        final int end = (ty - top) * cols + tx - left;
        final double[] distances = new double[size];
        final double[] costs = new double[size];
        final int[] parent = new int[size];
        final boolean[] visited = new boolean[size];
        final PriorityQueue<Node> queue = new PriorityQueue<>();
        queue.add(new Node(start, 0));
        while (!queue.isEmpty()) {
            final int id = queue.remove().@id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            final int x = id % cols;
            final int y = Math.divideExact(id, cols);
            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {
                    if ((!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows) {
                        continue;
                    }
                    final int next = id + dx + dy * cols;
                    if (visited[next]) {
                        continue;
                    }
                    final int px = offsetX + (x + dx + left) * width + Math.divideExact(width, 2);
                    final int py = offsetY + (y + dy + top) * height + Math.divideExact(height, 2);
                    final double cost = this.cellCost(costs, next, px, py, borderX, borderY);
                    if (cost < 0 || (dx * dy != 0 && (this.cellCost(costs, next - dx, px - dx * width, py, borderX, borderY) < 0 || this.cellCost(costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0))) {
                        continue;
                    }
                    final double d = distances[id] + Math.hypot(dx * width, dy * height) * cost;
                    if (distances[next] != 0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(new Node(next, d + Math.hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.@points.add(new int[] {route.@targetX, route.@targetY});
        if (end != start) {
            for (int v = parent[end]; v != start; v = parent[v]) {
                route.@points.add(new int[] {offsetX + (v % cols + left) * width + Math.divideExact(width, 2) - halfWidth, offsetY + (Math.divideExact(v, cols) + top) * height + Math.divideExact(height, 2) - halfHeight});
            }
        }
        Collections.reverse(route.@points);
    }

    // Isometric maps have rectangular cells. Keep the authored origin and exact click position.
    @groovy.transform.PackageScope void findRoute(final int x, final int y, final int tx, final int ty, final ArrayList<int[]> points) throws Exception {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return;
        }
        final float[] path = this.provider.findPath(Math.floorDiv(x - this.originX, this.cellWidth) + 0.5f, Math.floorDiv(y - this.originY, this.cellHeight) + 0.5f, Math.floorDiv(tx - this.originX, this.cellWidth) + 0.5f, Math.floorDiv(ty - this.originY, this.cellHeight) + 0.5f);
        if (path.length == 0) {
            return;
        }
        for (int i = 3; i < path.length - 3; i += 3) {
            points.add(new int[] {this.originX + Math.round(((float) (path[i] * this.cellWidth))), this.originY + Math.round(((float) (path[i + 1] * this.cellHeight)))});
        }
        points.add(new int[] {tx, ty});
    }

    public void step(final GDGameLayer layer, final long milliseconds, final int cellWidth, final int cellHeight, final boolean diagonal, final double speed, final double acceleration, final boolean rotate, final double rotationSpeed, final double offset, final int border, final int offsetX, final int offsetY) throws Exception {
        final Route route = this.routes.get(layer);
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, new int[] {Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal ? 1 : 0, border, offsetX, offsetY});
        }
        if (route == null || milliseconds <= 0) {
            return;
        }
        final GDObject obj = layer.@gdObject;
        if (route.@pending) {
            this.plan(route, layer, Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        final double seconds = milliseconds * 0.001d;
        final double limitSpeed = this.speedLimits.getOrDefault(layer, speed);
        route.@speed = acceleration > 0 ? Math.min(limitSpeed, route.@speed + acceleration * seconds) : limitSpeed;
        double remaining = route.@speed * seconds;
        while (route.@next < route.@points.size() && remaining > 0) {
            final int[] point = route.@points.get(route.@next);
            final double dx = point[0] - route.@x;
            final double dy = point[1] - route.@y;
            final double distance = Math.hypot(dx, dy);
            if (distance > 0) {
                route.@heading = Math.toDegrees(Math.atan2(dy, dx));
            }
            if (rotate && distance > 0) {
                final double turn = Math.IEEEremainder(route.@heading + offset - route.@angle, 360);
                final double limit = rotationSpeed * seconds;
                route.@angle += Math.max(-limit, Math.min(turn, limit));
                obj.setAngle(((short) Math.round(route.@angle)), layer);
            }
            if (distance <= remaining) {
                route.@x = point[0];
                route.@y = point[1];
                remaining -= distance;
                route.@next++;
            } else {
                route.@x += dx * remaining / distance;
                route.@y += dy * remaining / distance;
                break;
            }
        }
        if (!route.@points.isEmpty()) {
            obj.setX(((int) Math.round(route.@x)));
            obj.setY(((int) Math.round(route.@y)));
            layer.updatePosition();
        }
        if (route.@next >= route.@points.size()) {
            this.routes.remove(layer);
        }
    }

}



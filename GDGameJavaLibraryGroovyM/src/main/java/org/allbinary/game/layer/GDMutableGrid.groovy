/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.Arrays;
import javax.microedition.lcdui.Image;

/** One editable square-tile layer, with shared visual and platform state. */
@groovy.transform.CompileStatic
public final class GDMutableGrid {
    public static final GDMutableGrid EMPTY = new GDMutableGrid();

    private int columns;

    private int rows;

    private int size;

    private int stride;

    private int[] ids = new int[0];

    private int[] source = new int[0];

    private int[] picture = new int[0];

    private boolean[] solid = new boolean[0];

    public int[] bounds = new int[0];

    private GDMutableGrid() {
    }

    public GDMutableGrid(final GDGameLayer map, final String resource, final int columns, final int rows, final int size, final String cells, final String collision) throws Exception {
        this.@columns = columns;
        this.@rows = rows;
        this.@size = size;
        final Image image = GDWorldImage.load(resource);
        this.@stride = image.getWidth();
        this.@source = new int[this.stride * image.getHeight()];
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight());
        this.@solid = new boolean[Math.divideExact(this.stride, size) * (Math.divideExact(image.getHeight(), size))];
        for (final String token : collision.split(',')) {
            if (!token.trim().isEmpty()) {
                this.solid[Integer.parseInt(token.trim())] = true;
            }
        }
        this.@picture = new int[columns * rows * size * size];
        final String[] tokens = cells.split(',');
        if (tokens.length != columns * rows) {
            throw new IllegalArgumentException('Bad grid length');
        }
        this.@ids = new int[tokens.length];
        for (int i = 0; i < this.ids.length; i++) {
            this.ids[i] = Integer.parseInt(tokens[i]);
            this.copyCell(i);
        }
        this.rebuild(map);
    }

    private void copyCell(final int at) {
        final int id = this.ids[at];
        final int across = Math.divideExact(this.stride, this.size);
        final int from = (Math.divideExact(id, across) * this.stride + id % across) * this.size;
        final int width = this.columns * this.size;
        final int to = (Math.divideExact(at, this.columns) * width + at % this.columns) * this.size;
        for (int y = 0; y < this.size; y++) {
            if (id < 0) {
                Arrays.fill(this.picture, to + y * width, to + y * width + this.size, 0);
            } else {
                System.arraycopy(this.source, from + y * this.stride, this.picture, to + y * width, this.size);
            }
        }
    }

    private void rebuild(final GDGameLayer map) {
        map.@worldImage[0].setFrame(this.picture);
        final int[] rectangles = new int[this.ids.length * 4];
        int used = 0;
        for (int i = 0; i < this.ids.length; i++) {
            final int id = this.ids[i];
            if (id < 0 || !this.solid[id]) {
                continue;
            }
            final int x = i % this.columns;
            final int y = Math.divideExact(i, this.columns);
            final int left = Math.divideExact(x * map.@gdObject.@width, this.columns);
            final int top = Math.divideExact(y * map.@gdObject.@height, this.rows);
            rectangles[used++] = left;
            rectangles[used++] = top;
            rectangles[used++] = Math.divideExact((x + 1) * map.@gdObject.@width, this.columns) - left;
            rectangles[used++] = Math.divideExact((y + 1) * map.@gdObject.@height, this.rows) - top;
        }
        this.@bounds = Arrays.copyOf(rectangles, used);
        map.@tileSurfaces = Arrays.copyOf(this.bounds, this.bounds.length);
        for (int r = 0; r < used; r += 4) {
            map.@tileSurfaces[r + 2] += map.@tileSurfaces[r];
            map.@tileSurfaces[r + 3] += map.@tileSurfaces[r + 1];
        }
    }

    public int at(final GDGameLayer map, final GDGameLayer cursor) {
        final int x = cursor.@gdObject.CenterX() - map.@gdObject.X();
        final int y = cursor.@gdObject.CenterY() - map.@gdObject.Y();
        if (x < 0 || y < 0 || x >= map.@gdObject.@width || y >= map.@gdObject.@height) {
            return -1;
        }
        return (Math.divideExact(y * this.rows, map.@gdObject.@height)) * this.columns + Math.divideExact(x * this.columns, map.@gdObject.@width);
    }

    public int id(final int cell) {
        return cell < 0 || cell >= this.ids.length ? -1 : this.ids[cell];
    }

    public void set(final GDGameLayer map, final int cell, final int value) {
        if (cell < 0 || cell >= this.ids.length || value < -1 || value >= this.solid.length || this.ids[cell] == value) {
            return;
        }
        this.ids[cell] = value;
        this.copyCell(cell);
        this.rebuild(map);
    }

    public void snap(final GDGameLayer map, final GDGameLayer cursor, final int cell) throws Exception {
        if (cell < 0) {
            return;
        }
        final int x = map.@gdObject.X() + Math.divideExact((2 * (cell % this.columns) + 1) * map.@gdObject.@width, (2 * this.columns));
        final int y = map.@gdObject.Y() + Math.divideExact((2 * (Math.divideExact(cell, this.columns)) + 1) * map.@gdObject.@height, (2 * this.rows));
        cursor.setPosition(x - Math.divideExact(cursor.@gdObject.@width, 2), y - Math.divideExact(cursor.@gdObject.@height, 2), cursor.getZP());
        cursor.updateGDObject(0);
    }

}



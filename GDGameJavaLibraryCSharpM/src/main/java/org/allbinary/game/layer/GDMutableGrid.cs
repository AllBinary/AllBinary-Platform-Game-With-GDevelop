// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// One editable square-tile layer, with shared visual and platform state. 
public class GDMutableGrid
{
    public static readonly GDMutableGrid EMPTY = new GDMutableGrid();
    private int columns;
    private int rows;
    private int size;
    private int stride;
    private int[] ids = new int[0];
    private int[] source = new int[0];
    private int[] picture = new int[0];
    private bool[] solid = new bool[0];
    public int[] bounds = new int[0];
    private GDMutableGrid()
    {
    }

    public GDMutableGrid(GDGameLayer map, string resource, int columns, int rows, int size, string cells, string collision)
    {
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        Image image = GDWorldImage.load(resource);
        this.stride = image.getWidth();
        this.source = new int[this.stride * image.getHeight()];
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight());
        this.solid = new bool[JavaOps.div(this.stride, size) * (JavaOps.div(image.getHeight(), size))];
        foreach (string token in collision.split(",")) {
            if (!(token.trim().Length == 0)) {
                this.solid[JavaOps.parseInt(token.trim())] = true;
            }
        }
        this.picture = new int[columns * rows * size * size];
        string[] tokens = cells.split(",");
        if (tokens.Length != columns * rows) {
            throw new ArgumentException("Bad grid length");
        }
        this.ids = new int[tokens.Length];
        for (int i = 0; i < this.ids.Length; i++) {
            this.ids[i] = JavaOps.parseInt(tokens[i]);
            this.copyCell(i);
        }
        this.rebuild(map);
    }

    private void copyCell(int at)
    {
        int id = this.ids[at];
        int across = JavaOps.div(this.stride, this.size);
        int from = (JavaOps.div(id, across) * this.stride + JavaOps.rem(id, across)) * this.size;
        int width = this.columns * this.size;
        int to = (JavaOps.div(at, this.columns) * width + JavaOps.rem(at, this.columns)) * this.size;
        for (int y = 0; y < this.size; y++) {
            if (id < 0) {
                Arrays.fill(this.picture, to + y * width, to + y * width + this.size, 0);
            } else {
                Array.Copy((Array) this.source, from + y * this.stride, (Array) this.picture, to + y * width, this.size);
            }
        }
    }

    private void rebuild(GDGameLayer map)
    {
        map.worldImage[0].setFrame(this.picture);
        int[] rectangles = new int[this.ids.Length * 4];
        int used = 0;
        for (int i = 0; i < this.ids.Length; i++) {
            int id = this.ids[i];
            if (id < 0 || !this.solid[id]) {
                continue;
            }
            int x = JavaOps.rem(i, this.columns);
            int y = JavaOps.div(i, this.columns);
            int left = JavaOps.div(x * map.gdObject.width, this.columns);
            int top = JavaOps.div(y * map.gdObject.height, this.rows);
            rectangles[used++] = left;
            rectangles[used++] = top;
            rectangles[used++] = JavaOps.div((x + 1) * map.gdObject.width, this.columns) - left;
            rectangles[used++] = JavaOps.div((y + 1) * map.gdObject.height, this.rows) - top;
        }
        this.bounds = Arrays.copyOf(rectangles, used);
        map.tileSurfaces = Arrays.copyOf(this.bounds, this.bounds.Length);
        for (int r = 0; r < used; r += 4) {
            map.tileSurfaces[r + 2] += map.tileSurfaces[r];
            map.tileSurfaces[r + 3] += map.tileSurfaces[r + 1];
        }
    }

    public virtual int at(GDGameLayer map, GDGameLayer cursor)
    {
        int x = cursor.gdObject.CenterX() - map.gdObject.X();
        int y = cursor.gdObject.CenterY() - map.gdObject.Y();
        if (x < 0 || y < 0 || x >= map.gdObject.width || y >= map.gdObject.height) {
            return -1;
        }
        return (JavaOps.div(y * this.rows, map.gdObject.height)) * this.columns + JavaOps.div(x * this.columns, map.gdObject.width);
    }

    public virtual int id(int cell)
    {
        return (cell < 0 || cell >= this.ids.Length ? -1 : this.ids[cell]);
    }

    public virtual void set(GDGameLayer map, int cell, int value)
    {
        if (cell < 0 || cell >= this.ids.Length || value < -1 || value >= this.solid.Length || this.ids[cell] == value) {
            return;
        }
        this.ids[cell] = value;
        this.copyCell(cell);
        this.rebuild(map);
    }

    // throws Exception
    public virtual void snap(GDGameLayer map, GDGameLayer cursor, int cell)
    {
        if (cell < 0) {
            return;
        }
        int x = map.gdObject.X() + JavaOps.div((2 * (JavaOps.rem(cell, this.columns)) + 1) * map.gdObject.width, (2 * this.columns));
        int y = map.gdObject.Y() + JavaOps.div((2 * (JavaOps.div(cell, this.columns)) + 1) * map.gdObject.height, (2 * this.rows));
        cursor.setPosition(x - cursor.gdObject.width / 2, y - cursor.gdObject.height / 2, cursor.getZP());
        cursor.updateGDObject(0);
    }

}


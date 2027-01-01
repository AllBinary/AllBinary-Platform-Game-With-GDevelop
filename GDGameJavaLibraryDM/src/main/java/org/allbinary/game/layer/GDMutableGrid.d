// Generated Code Do Not Modify
module org_allbinary_game_layer_GDMutableGrid;

import jall;
static import java_util_Arrays;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_layer_GDGameLayer;

//One editable square-tile layer, with shared visual and platform state.
final class GDMutableGrid : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private int columns; alias columns_jfield = columns;
    private int rows; alias rows_jfield = rows;
    private int size; alias size_jfield = size;
    private int stride; alias stride_jfield = stride;
    private int[] ids; alias ids_jfield = ids;
    private int[] source; alias source_jfield = source;
    private int[] picture; alias picture_jfield = picture;
    private bool[] solid; alias solid_jfield = solid;
    int[] bounds; alias bounds_jfield = bounds;
    private static __gshared GDMutableGrid jcell_EMPTY;
    static ref GDMutableGrid EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDMutableGrid();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDMutableGrid()
{
    this.ids = jnewArray!(int[])(0);
    this.source = jnewArray!(int[])(0);
    this.picture = jnewArray!(int[])(0);
    this.solid = jnewArray!(bool[])(0);
    this.bounds = jnewArray!(int[])(0);
}
    

    this()
    {
        this.jfields_GDMutableGrid();
    }
    

    this(GDGameLayer map, string resource, int columns, int rows, int size, string cells, string collision)
    {
        this.jfields_GDMutableGrid();
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        Image image = GDWorldImage.load(resource);
        this.stride = image.getWidth();
        this.source = jnewArray!(int[])(this.stride * image.getHeight());
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight());
        this.solid = jnewArray!(bool[])(jdiv(this.stride, size) * (jdiv(image.getHeight(), size)));
        foreach (string token; jiterableOf!(string)(jstring_split(collision, ","))) {
            if (!jstring_isEmpty(jstring_trim(token))) {
                this.solid[Integer.parseInt(jstring_trim(token))] = true;
            }
        }
        this.picture = jnewArray!(int[])(columns * rows * size * size);
        string[] tokens = jstring_split(cells, ",");
        if (cast(int) tokens.length != columns * rows) {
            throw jthrowable(new JIllegalArgumentException("Bad grid length"));
        }
        this.ids = jnewArray!(int[])(cast(int) tokens.length);
        for (int i = 0; i < cast(int) this.ids.length; i++) {
            this.ids[i] = Integer.parseInt(tokens[i]);
            this.copyCell(i);
        }
        this.rebuild(map);
    }
    

    private void copyCell(int at)
    {
        int id = this.ids[at];
        int across = jdiv(this.stride, this.size);
        int from = (jdiv(id, across) * this.stride + jrem(id, across)) * this.size;
        int width = this.columns * this.size;
        int to = (jdiv(at, this.columns) * width + jrem(at, this.columns)) * this.size;
        for (int y = 0; y < this.size; y++) {
            if (id < 0) {
                Arrays.fill(this.picture, to + y * width, to + y * width + this.size, 0);
            } else {
                System.arraycopy(this.source, from + y * this.stride, this.picture, to + y * width, this.size);
            }
        }
    }
    

    private void rebuild(GDGameLayer map)
    {
        map.worldImage[0].setFrame(this.picture);
        int[] rectangles = jnewArray!(int[])(cast(int) this.ids.length * 4);
        int used = 0;
        for (int i = 0; i < cast(int) this.ids.length; i++) {
            int id = this.ids[i];
            if (id < 0 || !this.solid[id]) {
                continue;
            }
            int x = jrem(i, this.columns);
            int y = jdiv(i, this.columns);
            int left = jdiv(x * map.gdObject.width_jfield, this.columns);
            int top = jdiv(y * map.gdObject.height_jfield, this.rows);
            rectangles[used++] = left;
            rectangles[used++] = top;
            rectangles[used++] = jdiv((x + 1) * map.gdObject.width_jfield, this.columns) - left;
            rectangles[used++] = jdiv((y + 1) * map.gdObject.height_jfield, this.rows) - top;
        }
        this.bounds = Arrays.copyOf(rectangles, used);
        map.tileSurfaces = Arrays.copyOf(this.bounds, cast(int) this.bounds.length);
        for (int r = 0; r < used; r += 4) {
            jop!"+"(map.tileSurfaces[r + 2], map.tileSurfaces[r]);
            jop!"+"(map.tileSurfaces[r + 3], map.tileSurfaces[r + 1]);
        }
    }
    

    int at(GDGameLayer map, GDGameLayer cursor)
    {
        int x = cursor.gdObject.CenterX() - map.gdObject.X();
        int y = cursor.gdObject.CenterY() - map.gdObject.Y();
        if (x < 0 || y < 0 || x >= map.gdObject.width_jfield || y >= map.gdObject.height_jfield) {
            return -1;
        }
        return (jdiv(y * this.rows, map.gdObject.height_jfield)) * this.columns + jdiv(x * this.columns, map.gdObject.width_jfield);
    }
    

    int id(int cell)
    {
        return (cell < 0 || cell >= cast(int) this.ids.length ? -1 : this.ids[cell]);
    }
    

    void set(GDGameLayer map, int cell, int value)
    {
        if (cell < 0 || cell >= cast(int) this.ids.length || value < -1 || value >= cast(int) this.solid.length || this.ids[cell] == value) {
            return;
        }
        this.ids[cell] = value;
        this.copyCell(cell);
        this.rebuild(map);
    }
    

    void snap(GDGameLayer map, GDGameLayer cursor, int cell)
    {
        if (cell < 0) {
            return;
        }
        int x = map.gdObject.X() + jdiv((2 * (jrem(cell, this.columns)) + 1) * map.gdObject.width_jfield, (2 * this.columns));
        int y = map.gdObject.Y() + jdiv((2 * (jdiv(cell, this.columns)) + 1) * map.gdObject.height_jfield, (2 * this.rows));
        cursor.setPosition(x - cursor.gdObject.width_jfield / 2, y - cursor.gdObject.height_jfield / 2, cursor.getZP());
        cursor.updateGDObject(0);
    }
}


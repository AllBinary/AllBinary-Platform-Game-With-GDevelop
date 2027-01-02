// Generated Code Do Not Modify
// package org.allbinary.game.layer

// One editable square-tile layer, with shared visual and platform state. 
class GDMutableGrid : JObjectBase
{
    int columns_GDMutableGrid;
    int rows_GDMutableGrid;
    int size_GDMutableGrid;
    int stride_GDMutableGrid;
    int[]@ ids_GDMutableGrid;
    int[]@ source_GDMutableGrid;
    int[]@ picture_GDMutableGrid;
    bool[]@ solid_GDMutableGrid;
    int[]@ bounds;

    // Java field initializers run after the super constructor
    void jfields_GDMutableGrid()
    {
    
    
    
    
    @this.ids_GDMutableGrid = array<int>(0);
    @this.source_GDMutableGrid = array<int>(0);
    @this.picture_GDMutableGrid = array<int>(0);
    @this.solid_GDMutableGrid = array<bool>(0);
    @this.bounds = array<int>(0);
    }
    

    GDMutableGrid@ jinit_GDMutableGrid()
    {
        this.jfields_GDMutableGrid();
        return this;
    }
    

    GDMutableGrid@ jinit_GDMutableGrid(GDGameLayer@ map, string resource, int columns, int rows, int size, string cells, string collision)
    {
        this.jfields_GDMutableGrid();
        this.columns_GDMutableGrid = columns;
        this.rows_GDMutableGrid = rows;
        this.size_GDMutableGrid = size;
        Image@ image = GDWorldImage::load(resource);
        this.stride_GDMutableGrid = image.getWidth();
        @this.source_GDMutableGrid = array<int>(this.stride_GDMutableGrid * image.getHeight());
        auto jo1 = this.source_GDMutableGrid; image.getRGB(jo1, 0, this.stride_GDMutableGrid, 0, 0, this.stride_GDMutableGrid, image.getHeight());
        @this.solid_GDMutableGrid = array<bool>((size == -1 ? jdiv(size, this.stride_GDMutableGrid) : this.stride_GDMutableGrid / size) * ((size == -1 ? jdiv(size, image.getHeight()) : image.getHeight() / size)));
        { auto@ jeach0 = String::split(collision, ","); for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            string token = jeach0[jindex0];
            if (!String::trim(token).isEmpty()) {
                this.solid_GDMutableGrid[Integer::parseInt(String::trim(token))] = true;
            }
        } }
        @this.picture_GDMutableGrid = array<int>(columns * rows * size * size);
        string[]@ tokens = String::split(cells, ",");
        if (int(tokens.length()) != columns * rows) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Bad grid length"));
        }
        @this.ids_GDMutableGrid = array<int>(int(tokens.length()));
        for (int i = 0; i < int(this.ids_GDMutableGrid.length()); i++) {
            this.ids_GDMutableGrid[i] = Integer::parseInt(tokens[i]);
            this.copyCell(i);
        }
        this.rebuild(map);
        return this;
    }
    

    void copyCell(int at)
    {
        int id = this.ids_GDMutableGrid[at];
        int across = (this.size_GDMutableGrid == -1 ? jdiv(this.size_GDMutableGrid, this.stride_GDMutableGrid) : this.stride_GDMutableGrid / this.size_GDMutableGrid);
        int from = ((across == -1 ? jdiv(across, id) : id / across) * this.stride_GDMutableGrid + (across == -1 ? jrem(across, id) : id % across)) * this.size_GDMutableGrid;
        int width = this.columns_GDMutableGrid * this.size_GDMutableGrid;
        int to = ((this.columns_GDMutableGrid == -1 ? jdiv(this.columns_GDMutableGrid, at) : at / this.columns_GDMutableGrid) * width + (this.columns_GDMutableGrid == -1 ? jrem(this.columns_GDMutableGrid, at) : at % this.columns_GDMutableGrid)) * this.size_GDMutableGrid;
        for (int y = 0; y < this.size_GDMutableGrid; y++) {
            if (id < 0) {
                Arrays::fill(this.picture_GDMutableGrid, to + y * width, to + y * width + this.size_GDMutableGrid, 0);
            } else {
                System::arraycopy(@this.source_GDMutableGrid, from + y * this.stride_GDMutableGrid, @this.picture_GDMutableGrid, to + y * width, this.size_GDMutableGrid);
            }
        }
    }
    

    void rebuild(GDGameLayer@ map)
    {
        map.worldImage[0].setFrame(this.picture_GDMutableGrid);
        int[]@ rectangles = array<int>(int(this.ids_GDMutableGrid.length()) * 4);
        int used = 0;
        for (int i = 0; i < int(this.ids_GDMutableGrid.length()); i++) {
            int id = this.ids_GDMutableGrid[i];
            if (id < 0 || !this.solid_GDMutableGrid[id]) {
                continue;
            }
            int x = (this.columns_GDMutableGrid == -1 ? jrem(this.columns_GDMutableGrid, i) : i % this.columns_GDMutableGrid);
            int y = (this.columns_GDMutableGrid == -1 ? jdiv(this.columns_GDMutableGrid, i) : i / this.columns_GDMutableGrid);
            int left = (this.columns_GDMutableGrid == -1 ? jdiv(this.columns_GDMutableGrid, x * map.gdObject.width) : x * map.gdObject.width / this.columns_GDMutableGrid);
            int top = (this.rows_GDMutableGrid == -1 ? jdiv(this.rows_GDMutableGrid, y * map.gdObject.height) : y * map.gdObject.height / this.rows_GDMutableGrid);
            rectangles[used++] = left;
            rectangles[used++] = top;
            rectangles[used++] = (this.columns_GDMutableGrid == -1 ? jdiv(this.columns_GDMutableGrid, (x + 1) * map.gdObject.width) : (x + 1) * map.gdObject.width / this.columns_GDMutableGrid) - left;
            rectangles[used++] = (this.rows_GDMutableGrid == -1 ? jdiv(this.rows_GDMutableGrid, (y + 1) * map.gdObject.height) : (y + 1) * map.gdObject.height / this.rows_GDMutableGrid) - top;
        }
        @this.bounds = Arrays::copyOf(rectangles, used);
        @map.tileSurfaces = Arrays::copyOf(this.bounds, int(this.bounds.length()));
        for (int r = 0; r < used; r += 4) {
            map.tileSurfaces[r + 2] += map.tileSurfaces[r];
            map.tileSurfaces[r + 3] += map.tileSurfaces[r + 1];
        }
    }
    

    int at(GDGameLayer@ map, GDGameLayer@ cursor)
    {
        int x = cursor.gdObject.CenterX() - map.gdObject.X();
        int y = cursor.gdObject.CenterY() - map.gdObject.Y();
        if (x < 0 || y < 0 || x >= map.gdObject.width || y >= map.gdObject.height) {
            return -1;
        }
        return (jdiv(map.gdObject.height, y * this.rows_GDMutableGrid)) * this.columns_GDMutableGrid + jdiv(map.gdObject.width, x * this.columns_GDMutableGrid);
    }
    

    int id(int cell)
    {
        return (cell < 0 || cell >= int(this.ids_GDMutableGrid.length()) ? -1 : this.ids_GDMutableGrid[cell]);
    }
    

    void set(GDGameLayer@ map, int cell, int value)
    {
        if (cell < 0 || cell >= int(this.ids_GDMutableGrid.length()) || value < -1 || value >= int(this.solid_GDMutableGrid.length()) || this.ids_GDMutableGrid[cell] == value) {
            return;
        }
        this.ids_GDMutableGrid[cell] = value;
        this.copyCell(cell);
        this.rebuild(map);
    }
    

    void snap(GDGameLayer@ map, GDGameLayer@ cursor, int cell)
    {
        if (cell < 0) {
            return;
        }
        int x = map.gdObject.X() + jdiv((2 * this.columns_GDMutableGrid), (2 * ((this.columns_GDMutableGrid == -1 ? jrem(this.columns_GDMutableGrid, cell) : cell % this.columns_GDMutableGrid)) + 1) * map.gdObject.width);
        int y = map.gdObject.Y() + jdiv((2 * this.rows_GDMutableGrid), (2 * ((this.columns_GDMutableGrid == -1 ? jdiv(this.columns_GDMutableGrid, cell) : cell / this.columns_GDMutableGrid)) + 1) * map.gdObject.height);
        cursor.setPosition(x - cursor.gdObject.width / 2, y - cursor.gdObject.height / 2, cursor.getZP());
        cursor.updateGDObject(0);
    }
}

namespace GDMutableGrid
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDMutableGrid().jinit_GDMutableGrid();
    }

    GDMutableGrid@ jcell_EMPTY;
    GDMutableGrid@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDMutableGrid@ value) property { jclinit(); @jcell_EMPTY = value; }
}


// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.Arrays;
import javax.microedition.lcdui.Image;
using StringTools;
using jre.lang.JavaStringMethods;

// One editable square-tile layer, with shared visual and platform state. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDMutableGrid {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDMutableGrid();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDMutableGrid;
    private static function get_EMPTY() : GDMutableGrid { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDMutableGrid
    #else
    public static final EMPTY : GDMutableGrid = new GDMutableGrid()
    #end
    ;
    private var columns : Int;
    private var rows : Int;
    private var size : Int;
    private var stride : Int;
    private var ids : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var source : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var picture : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var solid : haxe.ds.Vector<Bool> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) false]);
    public var bounds : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDMutableGrid);
        if (args.length == 0) {
            this._newGDMutableGrid0();
        }
        else if (args.length == 7) {
            final map : GDGameLayer = args[0];
            final resource : String = args[1];
            final columns : Int = args[2];
            final rows : Int = args[3];
            final size : Int = args[4];
            final cells : String = args[5];
            final collision : String = args[6];
            this._newGDMutableGrid1(map, resource, columns, rows, size, cells, collision);
        }
    }

    private function _newGDMutableGrid0() : Void {
    }

    private function _newGDMutableGrid1(map : GDGameLayer, resource : String, columns : Int, rows : Int, size : Int, cells : String, collision : String) : Void {
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        final image : Image = GDWorldImage.load(resource);
        this.stride = image.getWidth();
        this.source = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.stride * image.getHeight()) 0]);
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight());
        this.solid = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.toInt(jre.lang.JavaMath.idiv(this.stride, size) * (jre.lang.JavaNumber.divide(image.getHeight(), size)))) false]);
        for (jforeachN66487 in jre.lang.JavaIterable.of(jre.lang.JavaString.split(collision, ","))) {
            var token : String = jforeachN66487;
            if (!(StringTools.trim(token).length == 0)) {
                this.solid[jre.lang.Integer.parseInt(StringTools.trim(token))] = true;
            }
        }
        this.picture = haxe.ds.Vector.fromArrayCopy([for (index in 0...columns * rows * size * size) 0]);
        final tokens : haxe.ds.Vector<String> = jre.lang.JavaString.split(cells, ",");
        if (tokens.length != columns * rows) {
            throw new IllegalArgumentException("Bad grid length");
        }
        this.ids = haxe.ds.Vector.fromArrayCopy([for (index in 0...tokens.length) 0]);
        for (i in 0...this.ids.length) {
            this.ids[i] = jre.lang.Integer.parseInt(tokens[i]);
            this.copyCell(i);
        }
        this.rebuild(map);
    }

    private function copyCell(at : Int) : Void {
        final id : Int = this.ids[at];
        final across : Int = jre.lang.JavaMath.idiv(this.stride, this.size);
        final from : Int = (jre.lang.JavaMath.idiv(id, across) * this.stride + jre.lang.JavaMath.irem(id, across)) * this.size;
        final width : Int = this.columns * this.size;
        final to : Int = (jre.lang.JavaMath.idiv(at, this.columns) * width + jre.lang.JavaMath.irem(at, this.columns)) * this.size;
        for (y in 0...this.size) {
            if (id < 0) {
                Arrays.fill(this.picture, to + y * width, to + y * width + this.size, 0);
            } else {
                haxe.ds.Vector.blit(this.source, from + y * this.stride, this.picture, to + y * width, this.size);
            }
        }
    }

    private function rebuild(map : GDGameLayer) : Void {
        map.worldImage[0].setFrame(this.picture);
        final rectangles : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.ids.length * 4) 0]);
        var used : Int = 0;
        for (i in 0...this.ids.length) {
            final id : Int = this.ids[i];
            if (id < 0 || !this.solid[id]) {
                continue;
            }
            final x : Int = jre.lang.JavaMath.irem(i, this.columns);
            final y : Int = jre.lang.JavaMath.idiv(i, this.columns);
            final left : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(x * map.gdObject.width, this.columns));
            final top : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(y * map.gdObject.height, this.rows));
            rectangles[used++] = left;
            rectangles[used++] = top;
            rectangles[used++] = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((x + 1) * map.gdObject.width, this.columns) - left);
            rectangles[used++] = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((y + 1) * map.gdObject.height, this.rows) - top);
        }
        this.bounds = Arrays.copyOf(rectangles, used);
        map.tileSurfaces = Arrays.copyOf(this.bounds, this.bounds.length);
        {
            var r : Int = 0;
            while (r < used) {
            map.tileSurfaces[r + 2] += map.tileSurfaces[r];
            map.tileSurfaces[r + 3] += map.tileSurfaces[r + 1];
                r += 4;
            }
        }
    }

    public function at(map : GDGameLayer, cursor : GDGameLayer) : Int {
        final x : Int = jre.lang.JavaNumber.toInt(cursor.gdObject.CenterX() - map.gdObject.X());
        final y : Int = jre.lang.JavaNumber.toInt(cursor.gdObject.CenterY() - map.gdObject.Y());
        if (x < 0 || y < 0 || x >= map.gdObject.width || y >= map.gdObject.height) {
            return -1;
        }
        return jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(y * this.rows, map.gdObject.height)) * this.columns + jre.lang.JavaNumber.divide(x * this.columns, map.gdObject.width));
    }

    public function id(cell : Int) : Int {
        return (cell < 0 || cell >= this.ids.length ? -1 : this.ids[cell]);
    }

    public function set(map : GDGameLayer, cell : Int, value : Int) : Void {
        if (cell < 0 || cell >= this.ids.length || value < -1 || value >= this.solid.length || this.ids[cell] == value) {
            return;
        }
        this.ids[cell] = value;
        this.copyCell(cell);
        this.rebuild(map);
    }

    // throws Exception
    public function snap(map : GDGameLayer, cursor : GDGameLayer, cell : Int) : Void {
        if (cell < 0) {
            return;
        }
        final x : Int = jre.lang.JavaNumber.toInt(map.gdObject.X() + jre.lang.JavaNumber.divide((2 * (jre.lang.JavaMath.irem(cell, this.columns)) + 1) * map.gdObject.width, (2 * this.columns)));
        final y : Int = jre.lang.JavaNumber.toInt(map.gdObject.Y() + jre.lang.JavaNumber.divide((2 * (jre.lang.JavaMath.idiv(cell, this.columns)) + 1) * map.gdObject.height, (2 * this.rows)));
        cursor.setPosition(cast (x - jre.lang.JavaNumber.divide(cursor.gdObject.width, 2)), cast (y - jre.lang.JavaNumber.divide(cursor.gdObject.height, 2)), cursor.getZP());
        cursor.updateGDObject(0);
    }

}


/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer.behavior;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.util.BasicArrayList;

class DestroyOutsideBehavior extends GDBehavior {
    private final gdUtil : GDUtil;
    public override function process(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], BasicArrayList)) && Std.isOfType(args[1], Int) && (args[2] == null || Std.isOfType(args[2], Graphics))) {
            return this.process_BasicArrayList_int_Graphics(args[0], args[1], args[2]);
        }
        if (args.length == 4 && (args[0] == null || Std.isOfType(args[0], BasicArrayList)) && Std.isOfType(args[1], Int) && (args[2] == null || Std.isOfType(args[2], Graphics)) && Std.isOfType(args[3], Float)) {
            return this.process_BasicArrayList_int_Graphics_double(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 6 && (args[0] == null || Std.isOfType(args[0], BasicArrayList)) && Std.isOfType(args[1], Int) && (args[2] == null || Std.isOfType(args[2], Graphics)) && Std.isOfType(args[3], Float) && Std.isOfType(args[4], Int) && Std.isOfType(args[5], Int)) {
            return this.process_BasicArrayList_int_Graphics_double_int_int(args[0], args[1], args[2], args[3], args[4], args[5]);
        }
        return super.process(...args);
    }

    public override function process_BasicArrayList_int_Graphics(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Bool {
        return this.process(gameLayerList, index, graphics, 0);
    }

    public function process_BasicArrayList_int_Graphics_double(gameLayerList : BasicArrayList, index : Int, graphics : Graphics, border : Float) : Bool {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
    }

    public function process_BasicArrayList_int_Graphics_double_int_int(gameLayerList : BasicArrayList, index : Int, graphics : Graphics, border : Float, sceneWidth : Int, sceneHeight : Int) : Bool {
        final gameLayer : GDGameLayer = (cast gameLayerList.get(index) : GDGameLayer);
        final gdObject : GDObject = gameLayer.gdObject;
        if (gdObject == null) {
            return false;
        }
        if (gdObject.xP > sceneWidth + gdObject.Width(graphics) + border) {
            return true;
        }
        if (gdObject.yP > sceneHeight + gdObject.Height(graphics) + border) {
            return true;
        }
        if (gdObject.yP + gdObject.Height(graphics) < -border) {
            return true;
        }
        if (gdObject.xP + gdObject.Width(graphics) < -border) {
            return true;
        }
        return false;
    }

    public function SceneWindowWidth() : Int {
        return this.gdUtil.SceneWindowWidth();
    }

    public function SceneWindowHeight() : Int {
        return this.gdUtil.SceneWindowHeight();
    }

    public function new() {
        super();
        this.gdUtil = GDUtil.getInstance();
    }
}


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
package org.allbinary.game.canvas;

import org.allbinary.game.paint.help.HelpPaintable;
import org.allbinary.graphics.color.BasicColorFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGameHelpPaintable extends HelpPaintable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new GDGameHelpPaintable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : HelpPaintable;
    private static function get_SINGLETON() : HelpPaintable { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : HelpPaintable) : HelpPaintable { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : HelpPaintable
    #else
    private static var SINGLETON : HelpPaintable = new GDGameHelpPaintable()
    #end
    ;
    public static function getInstance() : HelpPaintable {
        return GDGameHelpPaintable.SINGLETON;
    }

    public function new() {
        super("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED);
        this.setInputInfoP(haxe.ds.Vector.fromArrayCopy((["Line 1", "Line 2"] : Array<String>)));
    }

}


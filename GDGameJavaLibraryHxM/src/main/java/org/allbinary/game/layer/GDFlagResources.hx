/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer;

import org.allbinary.game.layer.waypoint.FlagGameResources;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDFlagResources extends FlagGameResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : FlagGameResources {
        if (GDFlagResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            GDFlagResources.instance = new GDFlagResources();
        }
        return (cast GDFlagResources.instance : GDFlagResources);
    }

    public function new() {
        super();
        final ROOT : String = "/gd_flag";
        final SMALL : String = "_64_by_64.png";
        final MEDIUM : String = SMALL;
        final SIZE_FOUR : String = SMALL;
        final SIZE_FIVE : String = SMALL;
        final SIZE_SIX : String = SMALL;
        final SIZE : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy(([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX] : Array<String>));
        super.init(ROOT, SIZE);
        this.NAME = "Player Waypoint";
    }

}


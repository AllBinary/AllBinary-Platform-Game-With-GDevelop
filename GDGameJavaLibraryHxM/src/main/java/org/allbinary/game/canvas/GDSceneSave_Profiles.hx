// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDSceneSave_Profiles {
    private final standard : Bool;
    private final names : haxe.ds.Vector<String>;
    public function new(standard : Bool, names : String) {
        this.standard = standard;
        this.names = jre.lang.JavaString.split(names, ",");
    }

    public function allows(profile : String) : Bool {
        for (jforeachN65979 in jre.lang.JavaIterable.of(jre.lang.JavaString.split(profile, ","))) {
            var candidate : String = jforeachN65979;
            final value : String = StringTools.trim(candidate);
            if (((value.length == 0) || jre.lang.JavaObject.equals(GDSceneSave.DEFAULT, value)) && this.standard) {
                return true;
            }
            if ((value.length == 0)) {
                continue;
            }
            for (jforeachN66162 in jre.lang.JavaIterable.of(this.names)) {
                var name : String = jforeachN66162;
                if ((value == StringTools.trim(name))) {
                    return true;
                }
            }
        }
        return false;
    }

}


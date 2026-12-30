// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

@:allow(org.allbinary.game.canvas) class GDSceneSave_Definition {
    private final profiles : HashMap<String, GDSceneSave_Profiles> = new HashMap();
    private final types : HashMap<String, GDExtensionObjectList> = new HashMap();
    private final globals : ArrayList<String> = new ArrayList();
    private final locals : ArrayList<String> = new ArrayList();
    public function variable(name : String, global : Bool) : Void {
        if (global) {
            this.globals.add(name);
        } else {
            this.locals.add(name);
        }
    }

    public function anyType(name : String, factory : GDExtensionObjectList, standard : Bool, profiles : String) : Void {
        this.profiles.put(name, new GDSceneSave_Profiles(standard, profiles));
        this.types.put(name, factory);
    }

    public function new() {
    }
}


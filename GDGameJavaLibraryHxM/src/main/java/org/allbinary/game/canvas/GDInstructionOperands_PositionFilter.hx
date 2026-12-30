// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.logic.io.file.FileSystem;
//import java.lang.reflect.Array;
//import java.text.NumberFormat;
import jre.util.ArrayList;
import jre.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDUtil;

@:allow(org.allbinary.game.canvas) class GDInstructionOperands_PositionFilter {
    public final target : String;
    public final horizontal : Bool;
    public final op : String;
    public final threshold : String;
    public final inverted : Bool;
    public function new(target : String, horizontal : Bool, op : String, threshold : String, inverted : Bool) {
        this.target = target;
        this.horizontal = horizontal;
        this.op = op;
        this.threshold = threshold;
        this.inverted = inverted;
    }

}


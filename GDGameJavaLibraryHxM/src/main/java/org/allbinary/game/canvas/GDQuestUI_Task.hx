// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.LinkedHashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

@:allow(org.allbinary.game.canvas) class GDQuestUI_Task {
    public final title : String;
    public final target : Int;
    public final reward : Int;
    public var progress : Int = 0;
    public var claimed : Bool = false;
    public function new(title : String, target : Int, reward : Int) {
        this.title = title;
        this.target = jre.lang.JavaMath.imax(1, target);
        this.reward = reward;
    }

}


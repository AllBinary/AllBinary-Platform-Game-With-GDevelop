// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import jre.util.ArrayList;
import jre.util.Collections;
import jre.util.PriorityQueue;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDPathMotion_GridNavigationFactory implements GDPathMotion_NavigationFactory {
    public function bake(cells : String, columns : Int, rows : Int) : GDPathMotion_Navigation {
        return GDPathMotion.GRID;
    }

    public function new() {
    }
}


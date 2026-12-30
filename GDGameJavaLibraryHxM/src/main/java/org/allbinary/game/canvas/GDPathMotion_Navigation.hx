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

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
interface GDPathMotion_Navigation {
    function findPath(startX : Float, startY : Float, endX : Float, endY : Float) : haxe.ds.Vector<Float>;

}


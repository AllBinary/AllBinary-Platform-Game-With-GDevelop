// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.ByteArrayOutputStream;
import jre.io.InputStream;
import jre.io.OutputStream;
import jre.net.HttpURLConnection;
import jre.net.URL;
import jre.util.ArrayList;
import jre.util.ArrayDeque;
import jre.util.HashMap;
import jre.util.Iterator;
import jre.util.HashSet;
import jre.util.Random;
import jre.util.WeakHashMap;
import jre.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.lcdui.Canvas;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDStrokeSurface;
import org.allbinary.game.layer.GDLightMap;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.game.layer.GDViewControl;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layer.GDButtonEffect;
import org.allbinary.game.layer.GDBitmapText;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.graphics.GPoint;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDInstructionState_Orbit {
    public var quantity : Float = 0.0;
    public var speed : Float = 0.0;
    public var radiusX : Float = 0.0;
    public var radiusY : Float = 0.0;
    public var spin : Float = 0.0;
    public var angle : Float = 0.0;
    public var depth : Int = 0;
    public var fillGap : Bool = false;
    public final offsets : WeakHashMap<GDGameLayer, Null<Float>> = new WeakHashMap();
    // throws Exception
    public function animate(state : GDInstructionState, center : GDGameLayer, factory : GDExtensionObjectList, seconds : Float) : Void {
        final children : ArrayList<GDGameLayer> = new ArrayList();
        for (index in 0...Std.int(factory.instances.size())) {
            final child : GDGameLayer = (cast factory.instances.get(index) : GDGameLayer);
            if (!child.isDestroyed() && center.linkedGDGameLayerList.contains(child)) {
                children.add(child);
            }
        }
        final count : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.quantity));
        final changed : Bool = count != children.size();
        while (children.size() > count) {
            final removed : GDGameLayer = children.remove(children.size() - 1);
            center.linkedGDGameLayerList.remove(removed);
            removed.linkedGDGameLayerList.remove(center);
            this.offsets.remove(removed);
            removed.setDestroyed(true);
        }
        while (children.size() < count) {
            final child : GDGameLayer = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName);
            center.linkedGDGameLayerList.add(child);
            child.linkedGDGameLayerList.add(center);
            children.add(child);
        }
        this.angle = (this.angle + this.speed * seconds) % 360.0;
        for (index in 0...count) {
            final child : GDGameLayer = children.get(index);
            if (!this.offsets.containsKey(child) || (changed && this.fillGap)) {
                this.offsets.put(child, 360.0 * (index + 1) / count);
            }
            final radians : Float = ((this.angle + this.offsets.get(child)) * Math.PI / 180);
            final x : Int = jre.lang.JavaNumber.toInt(center.getXP() + (jre.lang.JavaMath.roundD(jre.lang.JavaNumber.promoted((center.gdObject.width - child.gdObject.width) * 0.5) + this.radiusX * Math.cos(radians))).low);
            final y : Int = jre.lang.JavaNumber.toInt(center.getYP() + (jre.lang.JavaMath.roundD(jre.lang.JavaNumber.promoted((center.gdObject.height - child.gdObject.height) * 0.5) + this.radiusY * Math.sin(radians))).low);
            final z : Int = center.getZP() + this.depth;
            final reorder : Bool = child.getZP() != z;
            child.setPosition(x, y, z);
            child.gdObject.zOrder = z;
            child.updateGDObject(0);
            if (reorder) {
                state.updateDepth(child);
            }
            if (this.spin != 0.0) {
                state.eventForces.rotate(child, this.spin * seconds);
            }
        }
    }

    public function new() {
    }
}


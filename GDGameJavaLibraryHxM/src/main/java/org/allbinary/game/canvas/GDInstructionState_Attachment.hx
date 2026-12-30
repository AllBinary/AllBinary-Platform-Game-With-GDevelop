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

@:allow(org.allbinary.game.canvas) class GDInstructionState_Attachment {
    public final base : GDGameLayer;
    public final dx : Int;
    public final dy : Int;
    public final start : Int;
    public final offset : Int;
    public final baseX : Float;
    public final baseY : Float;
    public var lastX : Float;
    public var lastY : Float;
    public function new(child : GDGameLayer, base : GDGameLayer) {
        this.base = base;
        this.start = base.gdObject.Angle();
        this.baseX = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0.0001, jre.lang.JavaMath.abs(base.gdObject.scaleX)));
        this.baseY = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0.0001, jre.lang.JavaMath.abs(base.gdObject.scaleY)));
        this.lastX = this.baseX;
        this.lastY = this.baseY;
        this.offset = jre.lang.JavaNumber.toInt(child.gdObject.Angle() - this.start);
        this.dx = jre.lang.JavaNumber.toInt(child.gdObject.CenterX() - base.gdObject.CenterX());
        this.dy = jre.lang.JavaNumber.toInt(child.gdObject.CenterY() - base.gdObject.CenterY());
    }

    // throws Exception
    public function apply(child : GDGameLayer) : Void {
        final angle : Int = this.base.gdObject.Angle();
        final radians : Float = ((angle - this.start) * Math.PI / 180);
        final cos : Float = Math.cos(radians);
        final sin : Float = Math.sin(radians);
        final sx : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0.0001, jre.lang.JavaMath.abs(this.base.gdObject.scaleX)));
        final sy : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0.0001, jre.lang.JavaMath.abs(this.base.gdObject.scaleY)));
        final dx : Float = this.dx * sx / this.baseX;
        final dy : Float = this.dy * sy / this.baseY;
        if (sx != this.lastX || sy != this.lastY) {
            jre.lang.JavaField.op(child.gdObject.scaleX *= sx / this.lastX);
            jre.lang.JavaField.op(child.gdObject.scaleY *= sy / this.lastY);
            child.updateSize();
            this.lastX = sx;
            this.lastY = sy;
        }
        child.setPosition(cast (this.base.gdObject.CenterX() + (jre.lang.JavaMath.roundD(dx * cos - dy * sin)).low - jre.lang.JavaNumber.divide(child.gdObject.width, 2)), cast (this.base.gdObject.CenterY() + (jre.lang.JavaMath.roundD(dx * sin + dy * cos)).low - jre.lang.JavaNumber.divide(child.gdObject.height, 2)), child.getZP());
        child.gdObject.setAngle(((((angle + this.offset)) << 16) >> 16), child);
        child.updateGDObject(0);
    }

}


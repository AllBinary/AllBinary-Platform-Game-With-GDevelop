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

@:allow(org.allbinary.game.canvas) class GDInstructionState_Fade {
    private final channels : HashMap<Null<Int>, GDGlobals_Channel>;
    private final index : Int;
    private final channel : GDGlobals_Channel;
    private final initial : Int;
    private final target : Int;
    private final start : haxe.Int64 = haxe.Int64.fromFloat(Date.now().getTime());
    private final duration : haxe.Int64;
    public function new(channels : HashMap<Null<Int>, GDGlobals_Channel>, index : Int, target : Int, duration : haxe.Int64) {
        this.channels = channels;
        this.index = index;
        this.channel = channels.get(index);
        this.initial = this.channel.volume;
        this.target = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(100, target));
        this.duration = duration;
    }

    public function step(now : haxe.Int64) : Bool {
        if (this.channels.get(this.index) != this.channel) {
            return true;
        }
        final ratio : Float = (jre.lang.JavaNumber.promoted(this.duration <= 0) ? 1 : jre.lang.JavaMath.dmin(1, jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, now - this.start)) /jre.lang.JavaNumber.toFloat(this.duration)));
        final volume : Int = (jre.lang.JavaMath.roundD(this.initial + (this.target - this.initial) * ratio)).low;
        this.channel.setVolume(volume);
        this.channel.volumeFraction = 0;
        return ratio >= 1.0;
    }

}


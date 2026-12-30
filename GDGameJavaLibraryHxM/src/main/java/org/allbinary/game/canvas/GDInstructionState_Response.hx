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

@:allow(org.allbinary.game.canvas) class GDInstructionState_Response {
    public final generation : Int;
    public final destination : String;
    public final body : String;
    public final continuation : haxe.ds.Vector<GDNode>;
    public function new(generation : Int, destination : String, body : String, continuation : haxe.ds.Vector<GDNode>) {
        this.continuation = continuation;
        this.generation = generation;
        this.destination = destination;
        this.body = body;
    }

}


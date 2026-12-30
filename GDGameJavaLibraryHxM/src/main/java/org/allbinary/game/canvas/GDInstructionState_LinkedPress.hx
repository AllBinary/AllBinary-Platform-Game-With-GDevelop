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

@:allow(org.allbinary.game.canvas) class GDInstructionState_LinkedPress {
    private final slots : haxe.ds.Vector<GDGameLayer>;
    private final sourceSlot : Int;
    private final targetSlot : Int;
    private final previousSource : GDGameLayer;
    private final previousTarget : GDGameLayer;
    private final previousPicks : HashMap<String, GDGameLayer>;
    public function new(slots : haxe.ds.Vector<GDGameLayer>, sourceSlot : Int, targetSlot : Int, picks : HashMap<String, GDGameLayer>) {
        this.slots = slots;
        this.sourceSlot = sourceSlot;
        this.targetSlot = targetSlot;
        this.previousSource = slots[sourceSlot];
        this.previousTarget = slots[targetSlot];
        this.previousPicks = new HashMap(picks);
    }

}


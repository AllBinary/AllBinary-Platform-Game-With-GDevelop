// Generated Code Do Not Modify
package org.allbinary.game.canvas;

//import java.lang.reflect.Array;
import jre.lang.reflect.Field;
//import java.lang.reflect.Modifier;
import org.allbinary.game.configuration.persistance.GDStructure;
import jre.util.HashMap;
import jre.util.IdentityHashMap;
import jre.util.Map;
import jre.util.ArrayList;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.game.layer.GDRectanglePath;
import org.allbinary.game.layer.GDStrokeSurface;
import org.allbinary.game.layer.GDWorldImage;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDRenderView;
import org.allbinary.game.layer.GDChatBubble;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDObject;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.input.motion.button.TouchScreenTypesFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.util.BasicArrayList;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

@:allow(org.allbinary.game.canvas) class GDInstruction_RayMask {
    public final name : String;
    public final animation : Int;
    public final polygons : haxe.ds.Vector<haxe.ds.Vector<Float>>;
    public function new(name : String, animation : Int, polygons : haxe.ds.Vector<haxe.ds.Vector<Float>>) {
        this.name = name;
        this.animation = animation;
        this.polygons = polygons;
    }

}


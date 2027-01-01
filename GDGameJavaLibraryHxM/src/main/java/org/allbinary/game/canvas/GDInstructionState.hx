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

// Mutable state shared by the instruction nodes of one scene. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDInstructionState {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_orientationSource = new GDInstructionState_OrientationSource();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final dialogue : GDDialogueTree = new GDDialogueTree();
    public var layerManager : AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance();
    public final variables : GDInstructionVariables = new GDInstructionVariables();
    public final quests : GDQuestUI = new GDQuestUI();
    public final layerTimeScale : HashMap<String, Null<Float>> = new HashMap();
    private final cameraZooms : HashMap<String, Null<Float>> = new HashMap();
    public final dungeonLayers : HashSet<String> = new HashSet();
    public function cameraZoom(layer : String) : Float {
        return jre.lang.JavaNumber.toFloat(this.cameraZooms.getOrDefault(layer, 1.0));
    }

    public function setCameraZoom(layer : String, zoom : Float) : Void {
        if (zoom > 0.0 && Math.isFinite(zoom)) {
            this.cameraZooms.put(layer, zoom);
            if (this.dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer));
            }
        }
    }

    public final cameraAngles : HashMap<String, Null<Float>> = new HashMap();
    public function copyCameraAngle(source : String, destination : String) : Void {
        this.cameraAngles.put(destination, this.cameraAngles.getOrDefault(source, 0.0));
    }

    public final cameraX : HashMap<String, Null<Int>> = new HashMap();
    public final cameraY : HashMap<String, Null<Int>> = new HashMap();
    public function cameraLeft(layer : String) : Int {
        return this.cameraX.getOrDefault(layer, 0);
    }

    public function cameraTop(layer : String) : Int {
        return this.cameraY.getOrDefault(layer, 0);
    }

    public final originalColors : WeakHashMap<GDGameLayer, BasicColor> = new WeakHashMap();
    public final effectsField : WeakHashMap<GDGameLayer, HashMap<String, String>> = new WeakHashMap();
    private final storage : HashMap<String, JSONObject> = new HashMap();
    private final down : HashSet<Null<Int>> = new HashSet();
    private final pressed : HashSet<Null<Int>> = new HashSet();
    private final released : HashSet<Null<Int>> = new HashSet();
    private final releasedControllers : HashSet<Null<Int>> = new HashSet();
    public var voiceRecognition : GDVoiceRecognition = new GDVoiceRecognition();
    public function installVoiceRecognition(service : GDVoiceRecognition) : Void {
        this.voiceRecognition = service;
    }

    private final controllerPresses : HashMap<Null<Int>, HashSet<String>> = new HashMap();
    private final controllerReleases : HashMap<Null<Int>, HashSet<String>> = new HashMap();
    private final heldButtons : HashMap<Null<Int>, HashSet<String>> = new HashMap();
    private final controllerDown : HashMap<Null<Int>, HashSet<Null<Int>>> = new HashMap();
    public var sceneStarted : Bool = false;
    private final fades : ArrayList<GDInstructionState_Fade> = new ArrayList();
    private final responses : ConcurrentLinkedQueue<GDInstructionState_Response> = new ConcurrentLinkedQueue();
    private final heldEvents : HashSet<Null<Int>> = new HashSet();
    public function firstMatch(event : Int, active : Bool) : Bool {
        if (active) {
            return this.heldEvents.add(event);
        }
        this.heldEvents.remove(event);
        return false;
    }

    private var opened : Bool = false;
    public var resumed : Bool = false;
    public function booleanArgument(values : haxe.ds.Vector<Any>, numbers : haxe.ds.Vector<Int>, index : Int) : Bool {
        if (values != null && index < values.length && values[index] != null) {
            final value : String = Std.string(values[index]);
            return (value.toLowerCase() == "true") || ("1" == value) || ("yes".toLowerCase() == value.toLowerCase());
        }
        return numbers != null && index < numbers.length && numbers[index] != 0;
    }

    public var touchStarted : Bool = false;
    public final attracted : WeakHashMap<GDGameLayer, Null<Bool>> = new WeakHashMap();
    public final curves : GDCurvePath = new GDCurvePath();
    public final swipe : GDInstructionState_Swipe = new GDInstructionState_Swipe();
    public final objectSwipe : GDInstructionState_Swipe = new GDInstructionState_Swipe();
    public function swipePoint(expression : String) : Int {
        return jre.lang.JavaNumber.toInt(this.objectSwipe.measure(expression));
    }

    private final touchStarts : ArrayList<Null<Int>> = new ArrayList();
    private final touchEnds : HashSet<Null<Int>> = new HashSet();
    public final layerListMap : HashMap<String, BasicArrayList> = new HashMap();
    private final touchPoints : HashMap<Null<Int>, GPoint> = new HashMap();
    public final structureStrings : HashMap<String, String> = new HashMap();
    public var clickedObject : String = "";
    private final pressedPoints : HashMap<Null<Int>, GPoint> = new HashMap();
    private final clickStarts : ArrayList<GPoint> = new ArrayList();
    private final clickEnds : ArrayList<GPoint> = new ArrayList();
    private final layersVisible : HashMap<String, Null<Bool>> = new HashMap();
    public function layerVisible(name : String) : Bool {
        return this.layersVisible.getOrDefault(name, true);
    }

    public function setLayerVisible(name : String, visible : Bool) : Void {
        this.layersVisible.put(name, visible);
    }

    public function initiallyHidden(name : String) : Void {
        this.layersVisible.putIfAbsent(name, false);
    }

    private function inside(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.inside_GDGameLayer_GPoint(args[0], args[1]);
        }
        if (args.length == 3) {
            return this.inside_GDGameLayer_int_int(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: inside");
    }

    private function inside_GDGameLayer_GPoint(layer : GDGameLayer, point : GPoint) : Bool {
        return this.inside_GDGameLayer_int_int(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false));
    }

    private function inside_GDGameLayer_int_int(layer : GDGameLayer, x : Int, y : Int) : Bool {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false));
    }

    private final disabledBehaviors : WeakHashMap<GDGameLayer, HashSet<String>> = new WeakHashMap();
    public function enableBehavior(layer : GDGameLayer, behavior : String, enabled : Bool) : Void {
        if (enabled) {
            if (this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.get(layer).remove(behavior);
            }
        } else {
            if (!this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.put(layer, new HashSet<String>());
            }
            this.disabledBehaviors.get(layer).add(behavior);
        }
    }

    public final bombCandidates : ArrayList<GDGameLayer> = new ArrayList();
    // throws Exception
    public function initializeBombPlayer(layer : GDGameLayer, behavior : String, id : Float, capacity : Float, range : Float, bombKey : String) : Void {
        final prefix : String = "__behavior." + behavior + ".";
        this.variables.set(layer.gdObject, prefix + "Id", id);
        this.variables.set(layer.gdObject, prefix + "InitialBombCapacity", capacity);
        this.variables.set(layer.gdObject, prefix + "InitialBombRange", range);
        this.variables.set(layer.gdObject, prefix + "BombCapacity", capacity);
        this.variables.set(layer.gdObject, prefix + "BombRange", range);
        this.variables.set(layer.gdObject, prefix + "IsDead", false);
        if (!(bombKey.length == 0)) {
            this.variables.set(layer.gdObject, "Keys.Bomb", bombKey);
        }
    }

    public function enabled(layer : GDGameLayer, behavior : String) : Bool {
        return !this.disabledBehaviors.containsKey(layer) || !this.disabledBehaviors.get(layer).contains(behavior);
    }

    private final stacks : WeakHashMap<GDGameLayer, ArrayList<GDGameLayer>> = new WeakHashMap();
    private final flipNames : WeakHashMap<GDGameLayer, haxe.ds.Vector<String>> = new WeakHashMap();
    // throws Exception
    public function stack(owner : GDGameLayer) : ArrayList<GDGameLayer> {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, new ArrayList());
        }
        final stack : ArrayList<GDGameLayer> = this.stacks.get(owner);
        {
            var i : Int = jre.lang.JavaNumber.toInt(stack.size() - 1);
            while (i >= 0) {
            if (stack.get(i).isDestroyed()) {
                stack.remove(i);
            }
                i--;
            }
        }
        return stack;
    }

    public function configureFlip(layer : GDGameLayer, front : String, back : String) : Void {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, haxe.ds.Vector.fromArrayCopy(([front, back] : Array<String>)));
        }
    }

    public function flipped(layer : GDGameLayer) : Bool {
        return this.flipNames.containsKey(layer) && jre.lang.JavaObject.equals(this.flipNames.get(layer)[1], layer.gdObject.getAnimationFromIndex(layer.gdObject.animation));
    }

    // throws Exception
    public function flip(layer : GDGameLayer, back : Bool) : Void {
        if (this.flipNames.containsKey(layer)) {
            final name : String = this.flipNames.get(layer)[(back ? 1 : 0)];
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation();
            }
        }
    }

    private final spritePoints : HashMap<String, haxe.ds.Vector<Int>> = new HashMap();
    public function needsSpritePoints() : Bool {
        return this.spritePoints.isEmpty();
    }

    public function registerPoint(...args : Dynamic) : Dynamic {
        if (args.length == 5) {
            this.registerPoint_String_int_String_int_int(args[0], args[1], args[2], args[3], args[4]);
            return null;
        }
        if (args.length == 7) {
            this.registerPoint_String_int_String_int_int_int_int(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: registerPoint");
    }

    public function registerPoint_String_int_String_int_int(name : String, animation : Int, point : String, x : Int, y : Int) : Void {
        this.registerPoint_String_int_String_int_int_int_int(name, animation, point, x, y, 0, 0);
    }

    public function registerPoint_String_int_String_int_int_int_int(name : String, animation : Int, point : String, x : Int, y : Int, originX : Int, originY : Int) : Void {
        this.spritePoints.put(name + "/" + animation + "/" + point, haxe.ds.Vector.fromArrayCopy(([x, y, originX, originY] : Array<Int>)));
    }

    public function hasOffsetOrigin(anyType : GDObject, point : String) : Bool {
        final xy : haxe.ds.Vector<Int> = this.spritePoints.get(jre.lang.JavaField.text(anyType.name) + "/" + jre.lang.JavaField.text(anyType.animation) + "/" + point);
        return xy != null && (xy[2] != 0 || xy[3] != 0);
    }

    public function spriteWorldPoint(anyType : GDObject, point : String, horizontal : Bool) : Int {
        final xy : haxe.ds.Vector<Int> = this.spritePoints.get(jre.lang.JavaField.text(anyType.name) + "/" + jre.lang.JavaField.text(anyType.animation) + "/" + point);
        final base : Int = (horizontal ? anyType.X() : anyType.Y());
        if (xy == null) {
            return base;
        }
        final x : Float = jre.lang.JavaNumber.promoted((xy[0] - xy[2]) * anyType.scaleX);
        final y : Float = jre.lang.JavaNumber.promoted((xy[1] - xy[3]) * anyType.scaleY);
        final angle : Float = ((anyType.Angle()) * Math.PI / 180);
        final offset : Float = (horizontal ? x * Math.cos(angle) - y * Math.sin(angle) : x * Math.sin(angle) + y * Math.cos(angle));
        return base + (jre.lang.JavaMath.roundD(offset)).low;
    }

    public function pointOffset(layer : GDGameLayer, point : String, axis : Int, fallback : Int) : Int {
        if (this.spritePoints.isEmpty()) {
            return fallback;
        }
        final key : String = jre.lang.JavaField.text(layer.gdObject.name) + "/" + jre.lang.JavaField.text(layer.gdObject.animation) + "/" + point;
        return (this.spritePoints.containsKey(key) ? this.spritePoints.get(key)[axis] : fallback);
    }

    public final reflections : WeakHashMap<GDGameLayer, HashMap<String, GDGameLayer>> = new WeakHashMap();
    private var pressedButton : Int = 1;
    public function pointerDown(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.pointerDown_String(args[0]);
        }
        if (args.length == 0) {
            return this.pointerDown_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: pointerDown");
    }

    public function pointerDown_String(name : String) : Bool {
        final code : Int = (("Right".toLowerCase() == name.toLowerCase()) ? 3 : (("Middle".toLowerCase() == name.toLowerCase()) ? 2 : 1));
        return this.pointerDown() && this.pressedButton == code;
    }

    private var pressNumberField : haxe.Int64 = haxe.Int64.ofInt(0);
    public function pressNumber() : haxe.Int64 {
        return this.pressNumberField;
    }

    public function touchBeganOnSide(left : Bool, width : Int) : Bool {
        for (jforeachN79637 in jre.lang.JavaIterable.of(this.touchStarts)) {
            var id : Null<Int> = jforeachN79637;
            if (this.pressedPoints.containsKey(id) && (this.pressedPoints.get(id).getX() < Std.int(width / 2)) == left) {
                return true;
            }
        }
        return false;
    }

    public function pointerDown_() : Bool {
        return !this.pressedPoints.isEmpty();
    }

    private var randomIndexField : Int = 0;
    public function randomIndex() : Int {
        return this.randomIndexField;
    }

    // throws Exception
    public function chooseRandom(layers : BasicArrayList, visibility : Int) : Bool {
        var count : Int = 0;
        this.randomIndexField = 0;
        for (index in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(index) : GDGameLayer);
            if (layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())) {
                continue;
            }
            count++;
            if (Math.random() * count < 1.0) {
                this.randomIndexField = index;
            }
        }
        return count > 0;
    }

    public function pressedCenter(objects : BasicArrayList, horizontal : Bool, fallback : Int) : Int {
        for (index in 0...Std.int(objects.size())) {
            final layer : GDGameLayer = (cast objects.get(index) : GDGameLayer);
            if (this.pressing(layer)) {
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
            }
        }
        return fallback;
    }

    private var selectorStart : haxe.Int64 = haxe.Int64.ofInt(-1);
    public function startingSelectors() : Bool {
        return jre.lang.JavaNumber.promoted(this.selectorStart >= 0) && jre.lang.JavaNumber.promoted(this.selectorStart == this.frameIndexField);
    }

    public function updateSelector(layer : GDGameLayer) : Void {
        if (this.selectorStart < 0) {
            this.selectorStart = this.frameIndexField;
        }
        layer.selector.chosen = 0;
        for (index in 0...Std.int(this.clickEnds.size())) {
            final point : GPoint = this.clickEnds.get(index);
            if (this.inside(layer, this.clickStarts.get(index)) && this.inside_GDGameLayer_GPoint(layer, point)) {
                layer.selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP());
            }
        }
    }

    public function pressingAny(objects : BasicArrayList) : Bool {
        for (i in 0...Std.int(objects.size())) {
            if (this.pressing((cast objects.get(i) : GDGameLayer))) {
                return true;
            }
        }
        return false;
    }

    public function hasPointerInput() : Bool {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty();
    }

    private final switches : WeakHashMap<GDGameLayer, Null<Bool>> = new WeakHashMap();
    private final previousSwitches : WeakHashMap<GDGameLayer, Null<Bool>> = new WeakHashMap();
    public var selectedTool : String = "None";
    public final shadows : HashMap<GDGameLayer, GDShadowClones> = new HashMap();
    // throws Exception
    public function updateSwitch(layer : GDGameLayer, initial : Bool) : Void {
        final value : Bool = this.switches.getOrDefault(layer, initial);
        this.previousSwitches.put(layer, value);
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value);
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value);
        }
    }

    // throws Exception
    public function setSwitch(layer : GDGameLayer, checked : Bool) : Void {
        this.switches.put(layer, checked);
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((checked ? 1 : 0)))) {
            layer.resetAnimation();
        }
    }

    public function checked(layer : GDGameLayer) : Bool {
        return this.switches.getOrDefault(layer, false);
    }

    public function justSwitched(layer : GDGameLayer, value : Bool) : Bool {
        return this.checked(layer) == value && this.previousSwitches.getOrDefault(layer, false) != value;
    }

    public final panelControls : GDPanelControls = new GDPanelControls();
    public final eventForces : GDEventForces = new GDEventForces();
    private final joystickPads : HashMap<GDGameLayer, GDGameLayer> = new HashMap();
    private final stickAngles : HashMap<GDGameLayer, Null<Float>> = new HashMap();
    private final touchSticks : HashMap<String, BasicArrayList> = new HashMap();
    public function registerTouchStick(player : Int, identifier : String, layers : BasicArrayList) : Void {
        this.touchSticks.put(player + ":" + identifier, layers);
    }

    public function touchStick(player : Int, identifier : String, angle : Bool) : Float {
        final layers : BasicArrayList = this.touchSticks.get(player + ":" + identifier);
        if (layers == null || layers.size() == 0) {
            return 0.0;
        }
        for (index in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(index) : GDGameLayer);
            if (this.stickPosition(layer) != this.idlePoint) {
                return this.joystick(layer, angle);
            }
        }
        return (angle ? this.joystick((cast layers.get(0) : GDGameLayer), true) : 0);
    }

    private function stickPosition(layer : GDGameLayer) : GPoint {
        for (jforeachN83818 in jre.lang.JavaIterable.of(this.pressedPoints.keySet())) {
            var id : Null<Int> = jforeachN83818;
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                return this.touchPoints.get(id);
            }
        }
        return this.idlePoint;
    }

    private final idlePoint : GPoint = new GPoint(0, 0, 0);
    public function joystick(layer : GDGameLayer, angle : Bool) : Float {
        final point : GPoint = this.stickPosition(layer);
        if (point == this.idlePoint) {
            return (angle ? this.stickAngles.getOrDefault(layer, 0.0) : 0);
        }
        final x : Float = point.getX() - layer.gdObject.CenterX();
        final y : Float = point.getY() - layer.gdObject.CenterY();
        final radius : Float = jre.lang.JavaMath.dmax(1, cast (jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(layer.gdObject.width, layer.gdObject.height)) *0.5)));
        if (x != 0.0 || y != 0.0) {
            this.stickAngles.put(layer, ((Math.atan2(jre.lang.JavaNumber.toFloat(y), jre.lang.JavaNumber.toFloat(x))) * 180 / Math.PI));
        }
        return (angle ? this.stickAngles.getOrDefault(layer, 0.0) : jre.lang.JavaMath.dmin(1, jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(x, y)
            ) /radius));
    }

    // throws Exception
    public function activateJoystick(layer : GDGameLayer, pad : GDExtensionObjectList) : Void {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName));
        }
        final handle : GDGameLayer = this.joystickPads.get(layer);
        final radians : Float = ((this.joystick(layer, true)) * Math.PI / 180);
        final distance : Float = jre.lang.JavaNumber.promoted(this.joystick(layer, false)* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(layer.gdObject.width, layer.gdObject.height))) * 0.5;
        final x : Int = jre.lang.JavaNumber.toInt(layer.gdObject.CenterX() - jre.lang.JavaNumber.divide(handle.gdObject.width, 2) + (jre.lang.JavaMath.roundD(distance * Math.cos(radians))).low);
        final y : Int = jre.lang.JavaNumber.toInt(layer.gdObject.CenterY() - jre.lang.JavaNumber.divide(handle.gdObject.height, 2) + (jre.lang.JavaMath.roundD(distance * Math.sin(radians))).low);
        handle.setPosition(x, y, layer.getZP() + 1);
        handle.updateGDObject(0);
    }

    public function pressingX(layer : GDGameLayer) : Int {
        for (jforeachN85825 in jre.lang.JavaIterable.of(this.pressedPoints.keySet())) {
            var id : Null<Int> = jforeachN85825;
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                final point : GPoint = this.touchPoints.get(id);
                return layer.sliderCoordinate(point.getX(), point.getY(), true);
            }
        }
        return layer.getXP();
    }

    public function pressedOutside(layer : GDGameLayer) : Bool {
        for (jforeachN86172 in jre.lang.JavaIterable.of(this.pressedPoints.keySet())) {
            var id : Null<Int> = jforeachN86172;
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id) && !this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }

    public function pressing(layer : GDGameLayer) : Bool {
        for (jforeachN86454 in jre.lang.JavaIterable.of(this.pressedPoints.keySet())) {
            var id : Null<Int> = jforeachN86454;
            if (this.inside(layer, this.pressedPoints.get(id)) && this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }

    public function overPointer(layer : GDGameLayer, x : Int, y : Int) : Bool {
        for (jforeachN86703 in jre.lang.JavaIterable.of(this.clickEnds)) {
            var point : GPoint = jforeachN86703;
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false;
        }
        return this.hovered(layer, x, y);
    }

    public function hovered(layer : GDGameLayer, x : Int, y : Int) : Bool {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (jforeachN87044 in jre.lang.JavaIterable.of(this.touchPoints.values())) {
            var point : GPoint = jforeachN87044;
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y);
    }

    // throws Exception
    public function clickedIndex(layers : BasicArrayList) : Int {
        for (i in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i;
            }
        }
        return -1;
    }

    public function updateInputFocus(layer : GDGameLayer) : Void {
        if (!this.clickEnds.isEmpty()) {
            final last : Int = jre.lang.JavaNumber.toInt(this.clickEnds.size() - 1);
            final focused : Bool = layer.isVisible() && layer.sceneLayerVisible && this.inside(layer, this.clickStarts.get(last)) && this.inside(layer, this.clickEnds.get(last));
            GDTextInputFocus.getInstance().click(layer, focused);
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, this.clickEnds.get(last).getX() - layer.getXP());
            }
        }
    }

    private static function insideChoice(layer : GDGameLayer, point : GPoint, bounds : haxe.ds.Vector<Int>, start : Int) : Bool {
        final x : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.promoted((point.getX() - layer.getXP()) * bounds[0]));
        final y : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.promoted((point.getY() - layer.getYP()) * bounds[1]));
        final width : Int = layer.gdObject.width;
        final height : Int = layer.gdObject.height;
        return x >= bounds[start] * width && x < (bounds[start] + bounds[start + 2]) * width && y >= bounds[start + 1] * height && y < (bounds[start + 1] + bounds[start + 3]) * height;
    }

    public final dialogs : GDSettingsDialog_Values = new GDSettingsDialog_Values();
    public function dialogCoordinate(layer : GDGameLayer, horizontal : Bool) : Int {
        if (this.clickEnds.isEmpty()) {
            return -1;
        }
        final index : Int = jre.lang.JavaNumber.toInt(this.clickEnds.size() - 1);
        final start : GPoint = this.clickStarts.get(index);
        if (start.getX() < layer.getXP() || jre.lang.JavaNumber.promoted(start.getX() >= layer.getX2()) || start.getY() < layer.getYP() || jre.lang.JavaNumber.promoted(start.getY() >= layer.getY2())) {
            return -1;
        }
        final end : GPoint = this.clickEnds.get(index);
        return (horizontal ? end.getX() - layer.getXP() : end.getY() - layer.getYP());
    }

    public final titleClicks : HashMap<String, String> = new HashMap();
    public function titleHit(layer : GDGameLayer, bounds : haxe.ds.Vector<Int>) : Int {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1;
        }
        for (i in 0...Std.int(this.clickEnds.size())) {
            {
                var start : Int = 2;
                while (start + 3 < bounds.length) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return Std.int((start - 2) / 4);
                }
                    start += 4;
                }
            }
        }
        return -1;
    }

    public function choiceClicked(layer : GDGameLayer, bounds : haxe.ds.Vector<Int>) : Bool {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (i in 0...Std.int(this.clickEnds.size())) {
            {
                var start : Int = 2;
                while (start + 3 < bounds.length) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return true;
                }
                    start += 4;
                }
            }
        }
        return false;
    }

    public function hasDialogueClick() : Bool {
        return !this.clickEnds.isEmpty();
    }

    public function clicked(layer : GDGameLayer) : Bool {
        for (i in 0...Std.int(this.clickEnds.size())) {
            if (this.inside(layer, this.clickStarts.get(i)) && this.inside(layer, this.clickEnds.get(i))) {
                this.clickedObject = layer.gdObject.name;
                return true;
            }
        }
        return false;
    }

    public final orbits : WeakHashMap<GDGameLayer, HashMap<String, GDInstructionState_Orbit>> = new WeakHashMap();
    public final sceneFractions : HashMap<String, Null<Float>> = new HashMap();
    public final eventNumbers : HashMap<String, Null<Float>> = new HashMap();
    private function groupCoordinate(layer : GDGameLayer, pixel : Int, horizontal : Bool) : Int {
        final name : String = layer.gdObject.gdLayerName;
        if (!this.groupCamera || !this.followedViews.containsKey(name)) {
            return pixel;
        }
        final util : GDUtil = GDUtil.getInstance();
        final center : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())), 2));
        return this.projectedOrigin(name, horizontal) + center + (jre.lang.JavaMath.roundD((pixel - center) / this.cameraZoom(name))).low;
    }

    // throws Exception
    public function overNamedObjects(scene : GDSceneGlobals, game : GDGlobals, name : String, point : GPoint) : Bool {
        final members : ArrayList<GDGameLayer> = new ArrayList();
        this.variables.collect(scene, name, members);
        if (members.isEmpty()) {
            this.variables.collect(game, name, members);
        }
        for (jforeachN94445 in jre.lang.JavaIterable.of(members)) {
            var item : GDGameLayer = jforeachN94445;
            if (item.isDestroyed() || !item.isVisible() || !this.layerVisible(item.gdObject.gdLayerName)) {
                continue;
            }
            final x : Int = this.groupCoordinate(item, point.getX(), true);
            final y : Int = this.groupCoordinate(item, point.getY(), false);
            if (item.viewControl != GDViewControl.EMPTY) {
                if (item.viewControl.contains(x - item.getXP(), y - item.getYP())) {
                    return true;
                }
            } else if (jre.lang.JavaNumber.promoted(x >= item.getXP()) && x < item.getX2() && jre.lang.JavaNumber.promoted(y >= item.getYP()) && y < item.getY2()) {
                return true;
            }
        }
        return false;
    }

    private var groupCamera : Bool = false;
    public function usesGroupCamera(layer : String) : Bool {
        return this.groupCamera && this.followedViews.containsKey(layer);
    }

    private final drags : HashMap<Null<Int>, GDInstructionState_Drag> = new HashMap();
    private final droppedField : HashSet<GDGameLayer> = new HashSet();
    private static final RETURN_TWEEN : String = "__CancellableDraggable";
    private final dragOrigins : WeakHashMap<GDGameLayer, GDInstructionState_DragOrigin> = new WeakHashMap();
    private final dragReturns : HashMap<GDGameLayer, GDInstructionState_DragOrigin> = new HashMap();
    private final cancelledDrags : HashSet<GDGameLayer> = new HashSet();
    public function dragCancelled(layer : GDGameLayer) : Bool {
        return this.cancelledDrags.contains(layer);
    }

    // throws Exception
    public function cancelDrag(layer : GDGameLayer, duration : haxe.Int64, easing : String) : Void {
        final origin : GDInstructionState_DragOrigin = this.dragOrigins.get(layer);
        if (origin == null || origin.anyType != layer.gdObject || layer.isDestroyed() || this.dragging(layer, origin.behavior) || this.dragReturns.containsKey(layer)) {
            return;
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.x, origin.y, easing, this.sceneTime(), jre.lang.JavaMath.max(0, duration), false);
        this.enableBehavior(layer, origin.behavior, false);
        this.dragReturns.put(layer, origin);
        this.dragOrigins.remove(layer);
    }

    // throws Exception
    private function finishDragReturns() : Void {
        if (this.dragReturns.isEmpty()) {
            return;
        }
        final layers : Iterator<GDGameLayer> = this.dragReturns.keySet().iterator();
        while (layers.hasNext()) {
            final layer : GDGameLayer = layers.next();
            final origin : GDInstructionState_DragOrigin = this.dragReturns.get(layer);
            if (layer.isDestroyed() || layer.gdObject != origin.anyType) {
                layers.remove();
            } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.behavior, true);
                this.cancelledDrags.add(layer);
                layers.remove();
            }
        }
    }

    public function dragging(layer : GDGameLayer, behavior : String) : Bool {
        for (jforeachN97612 in jre.lang.JavaIterable.of(this.drags.values())) {
            var drag : GDInstructionState_Drag = jforeachN97612;
            if (jre.lang.JavaNumber.promoted(drag.layer == layer) && (behavior == drag.behavior)) {
                return true;
            }
        }
        return false;
    }

    public function dropped(layer : GDGameLayer) : Bool {
        return this.droppedField.contains(layer);
    }

    // throws Exception
    public function beginDrag(id : Int, candidates : BasicArrayList, behavior : String, originX : Float, originY : Float) : Void {
        if (!this.pressedPoints.containsKey(id)) {
            return;
        }
        final point : GPoint = this.pressedPoints.get(id);
        final selected : Int = this.pickAt(candidates, point.getX() + (jre.lang.JavaMath.roundD(originX)).low, point.getY() + (jre.lang.JavaMath.roundD(originY)).low);
        if (selected < 0) {
            return;
        }
        final layer : GDGameLayer = (cast candidates.get(selected) : GDGameLayer);
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return;
        }
        if (this.drags.containsKey(id) && this.drags.get(id).layer.getZP() > layer.getZP()) {
            return;
        }
        for (jforeachN98490 in jre.lang.JavaIterable.of(this.drags.values())) {
            var active : GDInstructionState_Drag = jforeachN98490;
            if (jre.lang.JavaNumber.promoted(active.layer == layer)) {
                return;
            }
        }
        this.dragOrigins.put(layer, new GDInstructionState_DragOrigin(layer, behavior));
        this.drags.put(id, new GDInstructionState_Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)));
    }

    // throws Exception
    public function startTouch(id : Int, point : GPoint) : Void {
        this.relativePointer.pressed(id, point);
        this.drags.remove(id);
        this.pressedButton = GDPointer.getInstance().latestButton();
        if (this.pressedButton == 1) {
            this.controlInput(id, point, true, false);
        }
        this.pressNumberField++;
        this.touchStarted = true;
        if (this.pressedButton == 1) {
            this.swipe.begin(id, point, this.sceneMillis);
            this.objectSwipe.begin(id, point, this.sceneMillis);
        }
        this.touchStarts.add(id);
        this.pressedPoints.put(id, point);
        this.touchPoints.put(id, point);
    }

    // throws Exception
    public function moveTouch(id : Int, point : GPoint, ended : Bool) : Void {
        this.controlInput(id, point, false, ended);
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndexField);
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndexField);
        if (this.drags.containsKey(id)) {
            final drag : GDInstructionState_Drag = this.drags.get(id);
            if (!drag.layer.isDestroyed() && this.enabled(drag.layer, drag.behavior)) {
                final previous : GPoint = this.touchPoints.getOrDefault(id, point);
                if (!ended || previous.getX() != point.getX() || previous.getY() != point.getY()) {
                    drag.layer.setPosition(this.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX, this.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY, drag.layer.getZP());
                    drag.layer.updateGDObject(0);
                }
                if (ended) {
                    this.droppedField.add(drag.layer);
                }
            } else {
                this.drags.remove(id);
            }
            if (ended) {
                this.drags.remove(id);
            }
        }
        this.relativePointer.moved(id, point, ended);
        if (ended) {
            this.touchEnds.add(id);
            if (this.pressedPoints.containsKey(id)) {
                this.clickStarts.add(this.pressedPoints.remove(id));
                this.clickEnds.add(point);
            }
            this.touchPoints.remove(id);
        } else if (this.touchPoints.containsKey(id)) {
            this.touchPoints.put(id, point);
        }
    }

    // throws Exception
    public function updateButton(layer : GDGameLayer, type : String, asset : String, idle : String, focused : String, pressed : String, easeIn : String, easeOut : String, fadeIn : haxe.Int64, fadeOut : haxe.Int64, thickness : Int, outline : String, x : Int, y : Int) : Void {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            return;
        }
        if (layer.bitmapText != GDBitmapText.EMPTY && layer.bitmapText.width() > 0 && layer.bitmapText.height() > 0 && (layer.gdObject.width != layer.bitmapText.width() || layer.gdObject.height != layer.bitmapText.height() || layer.getWidth() != layer.bitmapText.width() || layer.getHeight() != layer.bitmapText.height())) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height());
        }
        final down : Bool = this.pressing(layer);
        final over : Bool = !this.pressedOutside(layer) && this.hovered(layer, x, y);
        final active : Bool = down || over;
        if (layer.bitmapText != GDBitmapText.EMPTY) {
            final effect : String = (down ? pressed : (over ? focused : idle));
            if (StringTools.endsWith(type, "ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline(((effect.length == 0) ? 0 : thickness), outline);
            } else if (StringTools.endsWith(type, "ButtonColorTintTween") && !(effect.length == 0)) {
                layer.bitmapText.setTint(GDRichText.rgb(effect));
            }
            return;
        }
        if (jre.lang.JavaNumber.promoted(layer.buttonEffect == GDButtonEffect.EMPTY)) {
            layer.buttonEffect = new GDButtonEffect(type, asset, thickness, outline);
        }
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut));
    }

    private final spawners : WeakHashMap<GDGameLayer, GDObjectSpawner> = new WeakHashMap();
    public function spawner(layer : GDGameLayer) : GDObjectSpawner {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, new GDObjectSpawner());
        }
        return this.spawners.get(layer);
    }

    public final linkMotion : WeakHashMap<GDGameLayer, GDLinkedGrid_Motion> = new WeakHashMap();
    // throws Exception
    public function stepLinkedPaths(layers : BasicArrayList, behavior : String, elapsed : haxe.Int64, acceleration : Float, maximum : Float, rotate : Bool, rotationSpeed : Float, offset : Float) : Void {
        for (i in 0...Std.int(layers.size())) {
            final actor : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor);
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                this.linkMotion.get(actor).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }

    // throws Exception
    public function stepTurrets(layers : BasicArrayList, name : String, elapsed : haxe.Int64) : Void {
        for (i in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed));
            }
        }
    }

    // throws Exception
    public function updateAbilities(layer : GDGameLayer) : Void {
        layer.abilities.begin(this.sceneTime());
        if (layer.isDestroyed() || !layer.sceneLayerVisible || !layer.isVisible()) {
            return;
        }
        if (layer.abilities.keys()) {
            for (index in 0...Std.int(layer.abilities.count())) {
                final key : String = layer.abilities.key(index);
                if (!(key.length == 0)) {
                    layer.abilities.input(index, this.held(key), this.justPressed(key));
                }
            }
        }
        for (index in 0...Std.int(this.clickStarts.size())) {
            final down : GPoint = this.clickStarts.get(index);
            final up : GPoint = this.clickEnds.get(index);
            layer.abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP());
        }
    }

    // throws Exception
    public function updateScroll(layer : GDGameLayer) : Void {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            layer.scrollView.end();
            return;
        }
        final x : Int = layer.getXP();
        final y : Int = layer.getYP();
        for (jforeachN105087 in jre.lang.JavaIterable.of(this.pressedPoints.keySet())) {
            var id : Int = jforeachN105087;
            final start : GPoint = this.pressedPoints.get(id);
            if (this.touchPoints.containsKey(id)) {
                layer.scrollView.drag(id, start.getX() - x, start.getY() - y, this.touchPoints.get(id).getY() - y, false);
            }
        }
        for (i in 0...Std.int(this.clickStarts.size())) {
            final start : GPoint = this.clickStarts.get(i);
            layer.scrollView.drag(0, start.getX() - x, start.getY() - y, this.clickEnds.get(i).getY() - y, true);
        }
        if (this.pressedPoints.isEmpty()) {
            layer.scrollView.end();
        }
    }

    public function pinching() : Bool {
        return this.touchPoints.size() == 2;
    }

    public function pinchCenter(horizontal : Bool, layer : String) : Float {
        if (!this.pinching()) {
            return 0.0;
        }
        var sum : Float = 0.0;
        for (jforeachN105938 in jre.lang.JavaIterable.of(this.touchPoints.values())) {
            var point : GPoint = jforeachN105938;
            sum += (horizontal ? point.getX() : point.getY());
        }
        return sum / 2.0 + ((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer)));
    }

    public function startedTouches() : Int {
        return this.touchStarts.size();
    }

    public function hasPointer(id : Int) : Bool {
        return this.touchPoints.containsKey(id);
    }

    public function startedId(index : Int) : Int {
        if (index < 0 || index >= this.touchStarts.size()) {
            return -1;
        }
        return this.touchStarts.get(index);
    }

    public function hasTouchEnded() : Bool {
        return !this.touchEnds.isEmpty();
    }

    public function ended(id : Int) : Bool {
        return this.touchEnds.contains(id);
    }

    public function touchCoordinate(id : Int, horizontal : Bool) : Int {
        if (!this.touchPoints.containsKey(id)) {
            return 0;
        }
        final point : GPoint = this.touchPoints.get(id);
        return (horizontal ? point.getX() : point.getY());
    }

    public final sliderValues : WeakHashMap<GDGameLayer, Null<Float>> = new WeakHashMap();
    public final sliderMaximum : WeakHashMap<GDGameLayer, Null<Float>> = new WeakHashMap();
    private final viewControls : ArrayList<GDGameLayer> = new ArrayList();
    private final controlPointers : HashMap<Null<Int>, GDGameLayer> = new HashMap();
    public function draggingControl(layer : GDGameLayer) : Bool {
        return this.controlPointers.containsValue(layer);
    }

    public function hasViewControl(layer : GDGameLayer) : Bool {
        return this.viewControls.contains(layer);
    }

    public function addViewControl(layer : GDGameLayer) : Void {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer);
        }
    }

    // throws Exception
    private function controlInput(id : Int, point : GPoint, press : Bool, ended : Bool) : Void {
        if (press) {
            this.controlPointers.remove(id);
            for (jforeachN107470 in jre.lang.JavaIterable.of(this.viewControls)) {
                var control : GDGameLayer = jforeachN107470;
                if (control.isVisible() && !control.isDestroyed() && this.layerVisible(control.gdObject.gdLayerName) && control.viewControl.contains(point.getX() - control.getXP(), point.getY() - control.getYP())) {
                    this.controlPointers.put(id, control);
                    break;
                }
            }
        }
        if (this.controlPointers.containsKey(id)) {
            final control : GDGameLayer = this.controlPointers.get(id);
            control.viewControl.input(point.getX() - control.getXP(), press);
            this.sliderValues.put(control, control.viewControl.value());
            if (ended) {
                this.controlPointers.remove(id);
            }
        }
    }

    private var sampledX : Int = 0;
    private var sampledY : Int = 0;
    private var sampledColor : Int = 0;
    private var sampled : Bool = false;
    private final strokeLayers : ArrayList<GDGameLayer> = new ArrayList();
    private var strokeBackground : Int = 0;
    public function addStrokeSurface(layer : GDGameLayer, width : Int, height : Int, background : Int, color : Int) : Void {
        if (width <= 0 || height <= 0) {
            return;
        }
        layer.strokeSurface = new GDStrokeSurface(width, height);
        layer.strokeSurface.setColor(color);
        this.strokeBackground = 0xff000000 | background;
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer);
        }
    }

    // throws Exception
    public function renderStroke(source : GDGameLayer, target : GDGameLayer) : Bool {
        if (jre.lang.JavaNumber.promoted(source.strokeSurface.width() == 0) || source == target) {
            return false;
        }
        final copy : GDStrokeSurface = source.strokeSurface.snapshot();
        target.strokeSurface = copy;
        target.gdObject.setX(source.getXP() + source.strokeSurface.left());
        target.gdObject.setY(source.getYP() + source.strokeSurface.top());
        target.gdObject.updateSize(copy.width(), copy.height());
        target.updateSize();
        target.updatePosition();
        this.strokeLayers.remove(target);
        this.strokeLayers.add(target);
        return true;
    }

    public function forgetStroke(layer : GDGameLayer) : Void {
        if (layer.strokeSurface != GDStrokeSurface.EMPTY) {
            this.strokeLayers.remove(layer);
        }
    }

    // throws Exception
    private function strokePixel(x : Int, y : Int) : Int {
        var color : Int = this.strokeBackground;
        var depth : Int = Integer.MIN_VALUE;
        {
            var i : Int = jre.lang.JavaNumber.toInt(this.strokeLayers.size() - 1);
            while (i >= 0) {
                // continue skips the update below
            final layer : GDGameLayer = this.strokeLayers.get(i);
            if (layer.isDestroyed() || jre.lang.JavaNumber.promoted(layer.strokeSurface == GDStrokeSurface.EMPTY)) {
                this.strokeLayers.remove(i);
                { i--; continue; }
            }
            if (!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName) || jre.lang.JavaNumber.promoted(layer.getZP() <= depth)) {
                { i--; continue; }
            }
            final sample : Int = layer.strokeSurface.pixel(x - layer.getXP(), y - layer.getYP());
            if ((sample >>> 24) != 0) {
                color = sample;
                depth = layer.getZP();
            }
                i--;
            }
        }
        return color;
    }

    private var displayImageUnavailable : Bool = false;
    public function channel(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.channel_String_int_int(args[0], args[1], args[2]);
        }
        if (args.length == 5) {
            this.channel_GDGlobals_int_String_int_double(args[0], args[1], args[2], args[3], args[4]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: channel");
    }

    // throws Exception
    public function channel_String_int_int(function_ : String, x : Int, y : Int) : Int {
        if (!this.strokeLayers.isEmpty()) {
            final component : Int = (StringTools.endsWith(function_, "Alpha") ? 24 : (StringTools.endsWith(function_, "Red") ? 16 : (StringTools.endsWith(function_, "Green") ? 8 : 0)));
            return (this.strokePixel(x, y) >>> component) & 255;
        }
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            var frame : Any = null;
            try {
                final device : Any = jre.lang.JavaClass.forName("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(null);
                final display : Any = jre.lang.JavaClass.getMethod(std.Type.getClass(device), "getDeviceDisplay").invoke(device);
                frame = jre.lang.JavaClass.getMethod(std.Type.getClass(display), "getDisplayImage").invoke(display);
            } catch (unavailable : ClassNotFoundException) {
                this.displayImageUnavailable = true;
                return 0;
            } catch (unavailable : NoSuchMethodException) {
                this.displayImageUnavailable = true;
                return 0;
            }
            final image : Any = jre.lang.JavaClass.getField(std.Type.getClass(frame), "image").get(frame);
            final data : Any = jre.lang.JavaClass.getMethod(std.Type.getClass(image), "getImageData").invoke(image);
            final type : Class<Dynamic> = std.Type.getClass(data);
            if (x < 0 || y < 0 || jre.lang.JavaNumber.promoted(x >= jre.lang.JavaClass.getField(type, "width").getInt(data)) || jre.lang.JavaNumber.promoted(y >= jre.lang.JavaClass.getField(type, "height").getInt(data))) {
                return 0;
            }
            final pixel : Int = (cast jre.lang.JavaClass.getMethod(type, "getPixel").invoke(data, x, y) : Null<Int>);
            final palette : Any = jre.lang.JavaClass.getField(type, "palette").get(data);
            final rgb : Any = jre.lang.JavaClass.getMethod(std.Type.getClass(palette), "getRGB").invoke(palette, pixel);
            final alpha : Int = (cast jre.lang.JavaClass.getMethod(type, "getAlpha").invoke(data, x, y) : Null<Int>);
            this.sampledColor = (alpha << 24) | (jre.lang.JavaClass.getField(std.Type.getClass(rgb), "red").getInt(rgb) << 16) | (jre.lang.JavaClass.getField(std.Type.getClass(rgb), "green").getInt(rgb) << 8) | jre.lang.JavaClass.getField(std.Type.getClass(rgb), "blue").getInt(rgb);
            this.sampledX = x;
            this.sampledY = y;
            this.sampled = true;
        }
        final shift : Int = (StringTools.endsWith(function_, "Alpha") ? 24 : (StringTools.endsWith(function_, "Red") ? 16 : (StringTools.endsWith(function_, "Green") ? 8 : 0)));
        return (this.sampledColor >>> shift) & 255;
    }

    public final noise : GDNoise2D = new GDNoise2D();
    public final fieldPaths : WeakHashMap<GDGameLayer, GDFieldPath> = new WeakHashMap();
    public function addFieldPath(layer : GDGameLayer, width : Float, height : Float, minimumLength : Float) : Void {
        this.fieldPaths.put(layer, new GDFieldPath(width, height, minimumLength));
    }

    public final noiseFrequencies : HashMap<String, Null<Float>> = new HashMap();
    public final noiseOctaves : HashMap<String, Null<Int>> = new HashMap();
    public final noisePersistence : HashMap<String, Null<Float>> = new HashMap();
    public final noiseLacunarity : HashMap<String, Null<Float>> = new HashMap();
    public function noise2d(generator : String, x : Float, y : Float) : Float {
        var frequency : Float = jre.lang.JavaNumber.toFloat(this.noiseFrequencies.getOrDefault(generator, 1.0));
        final persistence : Float = jre.lang.JavaNumber.toFloat(this.noisePersistence.getOrDefault(generator, 0.5));
        final lacunarity : Float = jre.lang.JavaNumber.toFloat(this.noiseLacunarity.getOrDefault(generator, 2.0));
        final octaves : Int = this.noiseOctaves.getOrDefault(generator, 1);
        var amplitude : Float = 1.0;
        var weights : Float = 0.0;
        var total : Float = 0.0;
        for (i in 0...octaves) {
            total += jre.lang.JavaNumber.promoted(amplitude* jre.lang.JavaNumber.toFloat(this.noise.value(x * frequency, y * frequency)));
            weights += jre.lang.JavaMath.dabs(amplitude);
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return (weights == 0.0 ? 0 : total / weights);
    }

    public var rayX : Float = 0.0;
    public var rayY : Float = 0.0;
    public var rayZ : Float = 0.0;
    public var rayDX : Float = 0.0;
    public var rayDY : Float = 0.0;
    public var rayDZ : Float = 0.0;
    public var intersectionX : Float = 0.0;
    public var intersectionY : Float = 0.0;
    public var hasViewRay : Bool = false;
    public function setViewRay(x : Float, y : Float, z : Float, dx : Float, dy : Float, dz : Float) : Void {
        final length : Float = Math.sqrt(dx * dx + dy * dy + dz * dz);
        if (!(length > 0.0) || !Math.isFinite(length)) {
            throw new IllegalArgumentException("Invalid view direction");
        }
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        this.rayDX = dx / length;
        this.rayDY = dy / length;
        this.rayDZ = dz / length;
        this.hasViewRay = true;
    }

    public var cameraPitch : Float = 0.0;
    public var cameraYaw : Float = 0.0;
    public final relativePointer : GDRelativePointer = new GDRelativePointer();
    public var timeScale : Float = 1.0;
    public var dialogueDelta : Float = 0.0;
    #if cpp
    private static var jvalue_orientationSource : GDInstructionState_OrientationSource;
    private static function get_orientationSource() : GDInstructionState_OrientationSource { ensureJavaStaticFields(); return jvalue_orientationSource; }
    private static function set_orientationSource(v : GDInstructionState_OrientationSource) : GDInstructionState_OrientationSource { ensureJavaStaticFields(); return jvalue_orientationSource = v; }
    public static var orientationSource(get, set) : GDInstructionState_OrientationSource
    #else
    public static var orientationSource : GDInstructionState_OrientationSource = new GDInstructionState_OrientationSource()
    #end
    ;
    private var orientationListening : Bool = false;
    private var orientationAvailable : Bool = false;
    private var orientationFromDevice : Bool = false;
    private var alpha : Float = 0.0;
    private var beta : Float = 0.0;
    private var gamma : Float = 0.0;
    public function listenForOrientation(enabled : Bool) : Void {
        this.orientationListening = enabled;
        if (!enabled) {
            this.orientationAvailable = false;
            this.orientationFromDevice = false;
            this.alpha = 0.0;
            this.beta = 0.0;
            this.gamma = 0.0;
        }
    }

    public function orientationActive() : Bool {
        return this.orientationListening && this.orientationAvailable;
    }

    public function orientationSample(heading : Float, pitch : Float, roll : Float) : Void {
        if (!this.orientationListening || !Math.isFinite(heading) || !Math.isFinite(pitch) || !Math.isFinite(roll)) {
            return;
        }
        this.orientationFromDevice = true;
        this.alpha = ((heading % 360.0) + 360.0) % 360.0;
        this.beta = pitch;
        this.gamma = roll;
        this.orientationAvailable = true;
    }

    private function keyboardOrientation(elapsed : haxe.Int64) : Void {
        if (!this.orientationListening || this.orientationFromDevice) {
            return;
        }
        final spin : Int = ((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0));
        final roll : Int = ((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0));
        final pitch : Int = ((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0));
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable = true;
        }
        this.alpha = (this.alpha + 360.0 + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(spin * jre.lang.JavaMath.min(haxe.Int64.ofInt(100), elapsed))) *0.12)) % 360.0;
        this.beta = 20 * pitch;
        this.gamma = 20 * roll;
    }

    public function orientationAlpha() : Float {
        return this.alpha;
    }

    public function orientationBeta() : Float {
        return this.beta;
    }

    public function orientationGamma() : Float {
        return this.gamma;
    }

    public final saves : GDSceneSave = new GDSceneSave();
    public final flock : GDFlock = new GDFlock();
    public final vibration : GDDeviceVibration = new GDDeviceVibration();
    private var sceneMillis : haxe.Int64 = haxe.Int64.ofInt(0);
    private final objectTimers : WeakHashMap<GDObject, HashMap<String, GDInstructionState_ObjectTimer>> = new WeakHashMap();
    private function objectTimer(layer : GDGameLayer, name : String) : GDInstructionState_ObjectTimer {
        if (!this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.put(layer.gdObject, new HashMap<String, GDInstructionState_ObjectTimer>());
        }
        final clocks : HashMap<String, GDInstructionState_ObjectTimer> = this.objectTimers.get(layer.gdObject);
        if (!clocks.containsKey(name)) {
            clocks.put(name, new GDInstructionState_ObjectTimer(this.sceneMillis));
        }
        return clocks.get(name);
    }

    public function resetObjectTimer(layer : GDGameLayer, name : String) : Void {
        final clock : GDInstructionState_ObjectTimer = this.objectTimer(layer, name);
        clock.start = this.sceneMillis;
        if (jre.lang.JavaNumber.promoted(clock.pausedAt >= 0)) {
            clock.pausedAt = clock.start;
        }
    }

    public function pauseObjectTimer(layer : GDGameLayer, name : String, paused : Bool) : Void {
        final clock : GDInstructionState_ObjectTimer = this.objectTimer(layer, name);
        if (paused && clock.pausedAt < 0) {
            clock.pausedAt = this.sceneMillis;
        } else if (!paused && jre.lang.JavaNumber.promoted(clock.pausedAt >= 0)) {
            jre.lang.JavaField.op(clock.start += this.sceneMillis - clock.pausedAt);
            clock.pausedAt = -1;
        }
    }

    private function hasObjectTimer(layer : GDGameLayer, name : String) : Bool {
        return this.objectTimers.containsKey(layer.gdObject) && this.objectTimers.get(layer.gdObject).containsKey(name);
    }

    public function objectTimerPaused(layer : GDGameLayer, name : String) : Bool {
        return this.hasObjectTimer(layer, name) && jre.lang.JavaNumber.promoted(this.objectTimers.get(layer.gdObject).get(name).pausedAt >= 0);
    }

    public function objectTimerReached(layer : GDGameLayer, name : String, seconds : Float) : Bool {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name);
            return false;
        }
        return this.objectSeconds(layer, name) >= seconds;
    }

    public function readObjectTimer(layer : GDGameLayer, name : String) : Float {
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0);
    }

    public function removeObjectTimer(layer : GDGameLayer, name : String) : Void {
        if (this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.get(layer.gdObject).remove(name);
        }
    }

    public function objectSeconds(layer : GDGameLayer, name : String) : Float {
        return jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.objectTimer(layer, name).elapsed(this.sceneMillis)) *0.001);
    }

    public final tweens : GDPositionTweens = new GDPositionTweens();
    public function sceneTime() : haxe.Int64 {
        return this.sceneMillis;
    }

    private var cursorSampleFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var lastCursorMotion : haxe.Int64 = haxe.Int64.ofInt(0);
    private var cursorX : Int = 0;
    private var cursorY : Int = 0;
    private var movedCursor : Bool = false;
    public function cursorMoving(x : Int, y : Int) : Bool {
        if (this.cursorSampleFrame != this.frameIndexField) {
            this.cursorSampleFrame = this.frameIndexField;
            this.movedCursor = this.cursorX != x || this.cursorY != y;
            this.cursorX = x;
            this.cursorY = y;
            if (this.movedCursor) {
                this.lastCursorMotion = this.sceneMillis;
            }
        }
        return this.movedCursor;
    }

    public function cursorStill(x : Int, y : Int, seconds : Float) : Bool {
        return !this.cursorMoving(x, y) && jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.sceneMillis - this.lastCursorMotion) >= seconds * 1000.0);
    }

    private final deferred : ArrayList<GDInstructionState_DeferredCall> = new ArrayList();
    public function afterSeconds(...args : Dynamic) : Dynamic {
        if (args.length == 2 && Std.isOfType(args[0], Float) && (args[1] == null || Std.isOfType(args[1], Runnable))) {
            this.afterSeconds_double_Runnable(args[0], args[1]);
            return null;
        }
        if (args.length == 2) {
            this.afterSeconds_double_GDNode(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: afterSeconds");
    }

    // synchronized
    public function afterSeconds_double_Runnable(seconds : Float, action : Runnable) : Void {
        this.deferred.add(new GDInstructionState_DeferredCall(this.sceneMillis + jre.lang.JavaMath.max(haxe.Int64.ofInt(0), jre.lang.JavaMath.roundD(seconds * 1000.0)), action));
    }

    public function afterSeconds_double_GDNode(seconds : Float, action : GDNode) : Void {
        this.afterSeconds(seconds, new GDInstructionState_Anon_afterSeconds_1(action));
    }

    private function resumeDueCalls() : Void {
        var ready : ArrayList<GDInstructionState_DeferredCall> = null;
        {
        #if (cpp && allbinary_swt)
        var jmonitorN120364 = jre.lang.JavaMonitor.enter(this);
        untyped __cpp__('struct JScopeN120364 { ::jre::lang::JavaMonitor lock; ~JScopeN120364() { lock->leave(); } } jscopeN120364{ {0} }', jmonitorN120364);
        #end
            if (this.deferred.isEmpty()) {
                return;
            }
            ready = new ArrayList();
            {
                var i : Int = 0;
                while (i < this.deferred.size()) {
                if (jre.lang.JavaNumber.promoted(this.deferred.get(i).due <= this.sceneMillis)) {
                    ready.add(this.deferred.remove(i));
                } else {
                    i++;
                }
                }
            }
        }
        for (jforeachN120653 in jre.lang.JavaIterable.of(ready)) {
            var call : GDInstructionState_DeferredCall = jforeachN120653;
            call.action.run();
        }
    }

    private final timerStarts : HashMap<String, Null<haxe.Int64>> = new HashMap();
    private final pausedTimers : HashMap<String, Null<haxe.Int64>> = new HashMap();
    public function removeTimer(timer : String) : Void {
        this.timerStarts.remove(timer);
        this.pausedTimers.remove(timer);
    }

    public function timerPaused(timer : String) : Bool {
        return this.pausedTimers.containsKey(timer);
    }

    public function pauseTimer(timer : String, paused : Bool) : Void {
        if (paused) {
            this.pausedTimers.putIfAbsent(timer, this.sceneMillis);
        } else if (this.pausedTimers.containsKey(timer)) {
            final duration : haxe.Int64 = this.sceneMillis - this.pausedTimers.remove(timer);
            this.timerStarts.put(timer, this.timerStarts.getOrDefault(timer, haxe.Int64.ofInt(0)) + duration);
        }
    }

    public function resetTimer(timer : String) : Void {
        this.pausedTimers.remove(timer);
        this.timerStarts.put(timer, this.sceneMillis);
    }

    public function repeatEvery(timer : String, interval : Float) : Bool {
        this.timerStarts.putIfAbsent(timer, this.sceneMillis);
        if (this.timerSeconds(timer) < interval) {
            return false;
        }
        this.resetTimer(timer);
        return true;
    }

    public function timerSeconds(timer : String) : Float {
        return jre.lang.JavaNumber.promoted((this.pausedTimers.getOrDefault(timer, this.sceneMillis) - this.timerStarts.getOrDefault(timer, haxe.Int64.ofInt(0))) * 0.001);
    }

    private var sceneRemainder : Float = 0.0;
    private final layerRemainders : HashMap<String, Null<Float>> = new HashMap();
    private final layerDeltas : HashMap<String, Null<haxe.Int64>> = new HashMap();
    private final frameTimes : ArrayDeque<Null<haxe.Int64>> = new ArrayDeque();
    private var framesPerSecond : Float = 0.0;
    public function recordFrame(now : haxe.Int64) : Void {
        if (!this.frameTimes.isEmpty() && now < this.frameTimes.getLast()) {
            this.frameTimes.clear();
        }
        final duration : haxe.Int64 = (this.frameTimes.isEmpty() ? 0 : now - this.frameTimes.getFirst());
        if (duration > 0) {
            this.framesPerSecond = this.frameTimes.size() * 1000.0/ jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(duration));
        }
        while (!this.frameTimes.isEmpty() && this.frameTimes.getFirst() < now - 1000) {
            this.frameTimes.removeFirst();
        }
        this.frameTimes.addLast(now);
    }

    public function frameRate() : Float {
        return this.framesPerSecond;
    }

    // throws Exception
    public function showFrameRate(labels : BasicArrayList, prefix : String, decimals : Int) : Void {
        final factor : Float = Math.pow(10, jre.lang.JavaMath.imax(0, decimals));
        final rounded : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.roundD(this.framesPerSecond * factor))) /factor;
        var value : String = (decimals <= 0 ? Std.string(jre.lang.JavaMath.d2l(rounded)) : Std.string(rounded));
        if (decimals > 0 && jre.lang.JavaNumber.promoted(value.indexOf(String.fromCharCode(".".code)) >= 0)) {
            while (value.length - value.indexOf(String.fromCharCode(".".code)) - 1 < decimals) {
                value += "0";
            }
        }
        final text : String = prefix + value;
        for (i in 0...Std.int(labels.size())) {
            final label : GDGameLayer = (cast labels.get(i) : GDGameLayer);
            if (!(text == label.Text())) {
                label.setText_String(text);
            }
        }
    }

    private var frameIndexField : haxe.Int64 = haxe.Int64.ofInt(0);
    public function frameIndex() : haxe.Int64 {
        return this.frameIndexField;
    }

    public function beginFrame(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.beginFrame_long(args[0]);
        }
        if (args.length == 2) {
            return this.beginFrame_long_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: beginFrame");
    }

    public function beginFrame_long(elapsed : haxe.Int64) : haxe.Int64 {
        return this.beginFrame_long_int(elapsed, 0);
    }

    public function beginFrame_long_int(elapsed : haxe.Int64, minimumFPS : Int) : haxe.Int64 {
        this.frameIndexField++;
        this.dialogueDelta = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, jre.lang.JavaMath.min(elapsed, 100))) /1000.0;
        for (jforeachN123715 in jre.lang.JavaIterable.of(this.viewControls)) {
            var control : GDGameLayer = jforeachN123715;
            control.viewControl.beginFrame();
        }
        this.sampled = false;
        this.layerDeltas.clear();
        final bounded : Float = (minimumFPS > 0 ? jre.lang.JavaMath.min(elapsed, 1000.0 / minimumFPS) : jre.lang.JavaNumber.toFloat(elapsed));
        final scaled : Float = bounded * this.timeScale + this.sceneRemainder;
        final delta : haxe.Int64 = jre.lang.JavaMath.d2l(scaled);
        this.sceneRemainder = scaled- jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(delta));
        this.sceneMillis += delta;
        this.vibration.advance_long(elapsed);
        GDInstructionState.orientationSource.update(this, this.orientationListening);
        this.keyboardOrientation(elapsed);
        return delta;
    }

    public function layerDelta(layer : String, elapsed : haxe.Int64) : haxe.Int64 {
        if (!this.layerTimeScale.containsKey(layer)) {
            return elapsed;
        }
        if (!this.layerDeltas.containsKey(layer)) {
            final scaled : Float = jre.lang.JavaNumber.promoted(elapsed * this.layerTimeScale.get(layer)) + this.layerRemainders.getOrDefault(layer, 0.0);
            final delta : haxe.Int64 = jre.lang.JavaMath.d2l(scaled);
            this.layerRemainders.put(layer, scaled- jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(delta)));
            this.layerDeltas.put(layer, delta);
        }
        return this.layerDeltas.get(layer);
    }

    private var generation : Int;
    public function open() : Void {
        GDPointer.getInstance().watchButtons();
        this.sceneStarted = !this.opened;
        this.resumed = this.opened;
        this.opened = true;
    }

    public final lights : GDLightMap = new GDLightMap();
    public final topDown : GDTopDownMotion = new GDTopDownMotion();
    public final roomCamera : GDRoomCamera = new GDRoomCamera();
    public final unitSelection : GDRtsSelection = new GDRtsSelection();
    public final sliderNumbers : HashMap<String, Null<Float>> = new HashMap();
    public final paths : GDPathMotion = new GDPathMotion();
    public final navigation : GDPathMotion = new GDPathMotion();
    private final flashes : WeakHashMap<GDGameLayer, HashMap<String, GDFlash>> = new WeakHashMap();
    public function flash(layer : GDGameLayer, behavior : String, kind : String, period : Float) : GDFlash {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, new HashMap());
        }
        final group : HashMap<String, GDFlash> = this.flashes.get(layer);
        if (!group.containsKey(behavior)) {
            group.put(behavior, new GDFlash(kind, period));
        }
        return group.get(behavior);
    }

    // throws Exception
    public function updateFlash(layer : GDGameLayer, behavior : String, kind : String, period : Float, delta : haxe.Int64) : Void {
        this.flash(layer, behavior, kind, period).step(layer, this, delta);
    }

    // throws Exception
    public function childKeys(scene : GDSceneGlobals, path : String) : haxe.ds.Vector<String> {
        return this.variables.childKeys(scene, path);
    }

    // throws Exception
    public function bindNestedChild(scene : GDSceneGlobals, path : String, key : String, keyVariable : String, valueVariable : String) : Bool {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable);
    }

    // throws Exception
    public function structureKeys(structure : Any, declared : haxe.ds.Vector<String>) : haxe.ds.Vector<String> {
        return this.variables.structureKeys(structure, declared);
    }

    // throws Exception
    public function childCount(scene : GDSceneGlobals, name : String) : Int {
        return this.variables.count(scene, name);
    }

    // throws Exception
    public function bindArrayChild(scene : GDSceneGlobals, name : String, index : Int, keyVariable : String, valueVariable : String) : Bool {
        final children : Any = this.variables.get(scene, name);
        final key : String = Std.string(index);
        if (!this.variables.has(children, key)) {
            return false;
        }
        if (!(keyVariable.length == 0)) {
            this.variables.set(scene, keyVariable, index);
        }
        if (!(valueVariable.length == 0)) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key));
        }
        return true;
    }

    // throws Exception
    public function bindChild(scene : GDSceneGlobals, structure : Any, key : String, keyVariable : String, valueVariable : String) : Bool {
        if (!this.variables.has(structure, key)) {
            return false;
        }
        this.variables.set(scene, keyVariable, key);
        this.variables.set(scene, valueVariable, this.variables.get(structure, key));
        return true;
    }

    public final platforms : GDPlatformMotion = new GDPlatformMotion();
    public final hedgehog : GDHedgehogMotion = new GDHedgehogMotion();
    private final worlds : ArrayList<GDPhysicsWorld> = new ArrayList(1);
    public function hasPhysics() : Bool {
        return !this.worlds.isEmpty();
    }

    private final jointConnectors : WeakHashMap<GDGameLayer, GDJointConnector> = new WeakHashMap();
    private var externalX : Int = 0;
    private var externalY : Int = 0;
    public function jointConnector(marker : GDGameLayer) : GDJointConnector {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, new GDJointConnector());
        }
        return this.jointConnectors.get(marker);
    }

    // throws Exception
    public function placeExternalLayout(scene : GDSceneGlobals, game : GDGlobals, layout : GDNode, x : String, y : String) : Void {
        final priorX : Int = this.externalX;
        final priorY : Int = this.externalY;
        var jfin_N128198 : Int = 0; var jfinExc_N128198 : Dynamic = null;
        do {
            try {
            {
            this.externalX = (jre.lang.JavaMath.roundD(this.readDecimal(scene, game, x))).low;
            this.externalY = (jre.lang.JavaMath.roundD(this.readDecimal(scene, game, y))).low;
            layout.process();
        }
            } catch (jfinx_N128198 : Dynamic) { jfin_N128198 = 1; jfinExc_N128198 = jfinx_N128198; }
        } while (false);
        {
            this.externalX = priorX;
            this.externalY = priorY;
        }
        if (jfin_N128198 == 1) throw jfinExc_N128198;
    }

    public function offsetExternalObject(anyType : GDObject) : Void {
        anyType.setX(anyType.X() + this.externalX);
        anyType.setY(anyType.Y() + this.externalY);
    }

    public function physics() : GDPhysicsWorld {
        if (this.worlds.isEmpty()) {
            this.worlds.add(new GDPhysicsWorld());
        }
        return this.worlds.get(0);
    }

    public static final NO_PHYSICS_POINTER : Int = Integer.MIN_VALUE;
    private function physicsCoordinate(layer : GDGameLayer, point : GPoint, horizontal : Bool) : Float {
        final pixel : Int = (horizontal ? point.getX() : point.getY());
        final origin : Int = (horizontal ? layer.viewOriginX : layer.viewOriginY);
        if (jre.lang.JavaNumber.promoted(layer.viewZoom == 1.0)) {
            return origin + pixel;
        }
        final util : GDUtil = GDUtil.getInstance();
        final center : Float = jre.lang.JavaNumber.promoted(((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) * 0.5);
        return origin + center + (pixel - center)/ jre.lang.JavaNumber.toFloat(layer.viewZoom);
    }

    public function physicsPress(layer : GDGameLayer) : Int {
        for (jforeachN129480 in jre.lang.JavaIterable.of(this.touchStarts)) {
            var id : Null<Int> = jforeachN129480;
            if (!this.touchPoints.containsKey(id)) {
                continue;
            }
            final start : GPoint = this.pressedPoints.get(id);
            final x : Int = (jre.lang.JavaMath.roundD(this.physicsCoordinate(layer, start, true))).low;
            final y : Int = (jre.lang.JavaMath.roundD(this.physicsCoordinate(layer, start, false))).low;
            if (this.inside_GDGameLayer_int_int(layer, x, y)) {
                return id;
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER;
    }

    public function physicsHeld(id : Int) : Bool {
        return this.touchPoints.containsKey(id);
    }

    public function physicsPointer(layer : GDGameLayer, id : Int, start : Bool, horizontal : Bool) : Float {
        return this.physicsCoordinate(layer, (start ? this.pressedPoints.get(id) : this.touchPoints.get(id)), horizontal);
    }

    public function pointerReleased(button : String) : Bool {
        final code : Int = (("Right".toLowerCase() == button.toLowerCase()) ? 3 : (("Middle".toLowerCase() == button.toLowerCase()) ? 2 : 1));
        return this.hasTouchEnded() && this.pressedButton == code;
    }

    private static function followAxis(current : Float, desired : Float, rate : Float, elapsed : haxe.Int64) : Float {
        final speed : Float = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, rate));
        return desired + (current - desired) * Math.pow(1.0 - speed, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) *0.001);
    }

    private final worldImages : HashMap<String, haxe.ds.Vector<GDWorldImage>> = new HashMap();
    // throws Exception
    public function worldImage(resource : String) : haxe.ds.Vector<GDWorldImage> {
        if (!this.worldImages.containsKey(resource)) {
            this.worldImages.put(resource, haxe.ds.Vector.fromArrayCopy(([new GDWorldImage(resource)] : Array<GDWorldImage>)));
        }
        return this.worldImages.get(resource);
    }

    // throws Exception
    public function spriteEffect(layer : GDGameLayer, resource : String, name : String, type : String, size : Float, color : String) : Void {
        final base : haxe.ds.Vector<GDWorldImage> = this.worldImage(resource);
        if (!(this.effects(layer).getOrDefault(name, "false").toLowerCase() == "true")) {
            layer.worldImage = base;
            return;
        }
        final key : String = resource + "/" + type + "/" + jre.lang.JavaString.dstr(size) + "/" + color;
        if (!this.worldImages.containsKey(key)) {
            this.worldImages.put(key, haxe.ds.Vector.fromArrayCopy(([base[0].filter(type, (jre.lang.JavaMath.roundD(size)).low, GDInstruction.tintColor(color))] : Array<GDWorldImage>)));
        }
        layer.worldImage = this.worldImages.get(key);
    }

    private final followedViews : HashMap<String, haxe.ds.Vector<Float>> = new HashMap();
    private final followLimits : HashMap<String, haxe.ds.Vector<Int>> = new HashMap();
    public function limitFollow(layer : String, left : Int, top : Int, right : Int, bottom : Int, width : Int, height : Int) : Void {
        if (!this.followLimits.containsKey(layer)) {
            this.followLimits.put(layer, haxe.ds.Vector.fromArrayCopy([for (index in 0...7) 0]));
        }
        final limits : haxe.ds.Vector<Int> = this.followLimits.get(layer);
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = (this.frameIndexField).low;
    }

    public function projectedOrigin(layer : String, horizontal : Bool) : Int {
        if (!this.followedViews.containsKey(layer)) {
            return 0;
        }
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }

    // throws Exception
    public function follow(layers : BasicArrayList, halfWidth : Int, halfHeight : Int, elapsed : haxe.Int64, horizontal : Bool, vertical : Bool, offsetX : Float, offsetY : Float, left : Float, right : Float, up : Float, down : Float) : Void {
        if (layers.size() == 0) {
            return;
        }
        final target : GDGameLayer = (cast layers.get(0) : GDGameLayer);
        final name : String = target.gdObject.gdLayerName;
        final x : Float = (horizontal ? target.gdObject.CenterX() + offsetX - halfWidth : 0);
        final y : Float = (vertical ? target.gdObject.CenterY() + offsetY - halfHeight : 0);
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, haxe.ds.Vector.fromArrayCopy(([x, y] : Array<Float>)));
        }
        final view : haxe.ds.Vector<Float> = this.followedViews.get(name);
        view[0] = jre.lang.JavaNumber.toFloat(GDInstructionState.followAxis(view[0], x, (view[0] > x ? left : right), elapsed));
        view[1] = jre.lang.JavaNumber.toFloat(GDInstructionState.followAxis(view[1], y, (view[1] > y ? up : down), elapsed));
        if (this.followLimits.containsKey(name) && this.followLimits.get(name)[6] == (this.frameIndexField).low) {
            final limits : haxe.ds.Vector<Int> = this.followLimits.get(name);
            view[0] = jre.lang.JavaNumber.toFloat(GDInstruction.clamp((jre.lang.JavaMath.roundD(view[0])).low, limits[0], limits[2], limits[4]));
            view[1] = jre.lang.JavaNumber.toFloat(GDInstruction.clamp((jre.lang.JavaMath.roundD(view[1])).low, limits[1], limits[3], limits[5]));
        }
        this.projectView(name, (jre.lang.JavaMath.roundD(view[0])).low, (jre.lang.JavaMath.roundD(view[1])).low);
    }

    public function easeView(name : String, left : Float, top : Float, targetZoom : Float, ratio : Float) : Void {
        this.groupCamera = true;
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, haxe.ds.Vector.fromArrayCopy(([this.cameraLeft(name), this.cameraTop(name)] : Array<Float>)));
        }
        final view : haxe.ds.Vector<Float> = this.followedViews.get(name);
        view[0] += (left - view[0]) * ratio;
        view[1] += (top - view[1]) * ratio;
        this.projectView(name, (jre.lang.JavaMath.roundD(view[0])).low, (jre.lang.JavaMath.roundD(view[1])).low);
        final zoom : Float = this.cameraZoom(name);
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio);
    }

    public function centerWorldView(name : String, x : Int, y : Int) : Void {
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0.0]));
        }
        final view : haxe.ds.Vector<Float> = this.followedViews.get(name);
        view[0] = x;
        view[1] = y;
        this.projectView(name, x, y);
    }

    private function projectView(name : String, originX : Int, originY : Int) : Void {
        this.cameraX.put(name, originX);
        this.cameraY.put(name, originY);
        for (index in 0...Std.int(this.layerManager.getSize())) {
            if (Std.isOfType(this.layerManager.getLayerAt(index), GDGameLayer)) {
                final item : GDGameLayer = (cast this.layerManager.getLayerAt(index) : GDGameLayer);
                if ((name == item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX;
                    item.viewOriginY = originY;
                    if (this.dungeonLayers.contains(name)) {
                        item.viewZoom = this.cameraZoom(name);
                    }
                }
            }
        }
    }

    public function reset() : Void {
        this.frameIndexField++;
        this.touchSticks.clear();
        this.initialDepthChecked = false;
        this.initialDepthPending = false;
        this.selectorStart = haxe.Int64.ofInt(-1);
        this.quests.reset();
        this.orbits.clear();
        this.sceneFractions.clear();
        this.attachments.clear();
        this.oscillations.clear();
        this.objectSwipe.enabled = false;
        this.objectSwipe.active = false;
        this.objectSwipe.endFrame = -1;
        this.attracted.clear();
        this.swipe.enabled = false;
        this.swipe.active = false;
        this.swipe.endFrame = -1;
        this.swipe.start = 0;
        this.swipe.end = 0;
        this.swipe.lastX = 0;
        this.swipe.x = this.swipe.lastX;
        this.swipe.lastY = 0;
        this.swipe.y = this.swipe.lastY;
        this.swipe.layer = "";
        this.groupCamera = false;
        this.followedViews.clear();
        this.followLimits.clear();
        this.worldImages.clear();
        this.noise.setSeed(0);
        this.noiseFrequencies.clear();
        this.noiseOctaves.clear();
        this.fieldPaths.clear();
        this.strokeLayers.clear();
        this.noisePersistence.clear();
        this.noiseLacunarity.clear();
        this.cameraPitch = 0.0;
        this.cameraYaw = 0.0;
        this.hasViewRay = false;
        this.switches.clear();
        this.previousSwitches.clear();
        this.selectedTool = "None";
        this.shadows.clear();
        this.panelControls.reset();
        this.joystickPads.clear();
        this.stickAngles.clear();
        this.eventForces.reset();
        this.sliderValues.clear();
        this.sliderMaximum.clear();
        this.controlPointers.clear();
        this.viewControls.clear();
        this.sampled = false;
        this.disabledBehaviors.clear();
        this.lights.reset();
        this.topDown.reset();
        this.roomCamera.reset();
        this.unitSelection.reset();
        this.sliderNumbers.clear();
        this.paths.clear();
        this.navigation.clear();
        this.spritePoints.clear();
        this.reflections.clear();
        this.releasedGroups.clear();
        this.stacks.clear();
        this.dialogs.clear();
        this.bombCandidates.clear();
        this.flipNames.clear();
        this.flashes.clear();
        this.platforms.reset();
        this.hedgehog.reset();
        this.worlds.clear();
        this.generation++;
        this.opened = false;
        this.resumed = false;
        this.touchStarted = false;
        this.touchStarts.clear();
        this.touchEnds.clear();
        this.droppedField.clear();
        this.eventNumbers.clear();
        this.clickStarts.clear();
        this.clickEnds.clear();
        this.clickedObject = "";
        this.timeScale = 1.0;
        this.drags.clear();
        this.dragOrigins.clear();
        this.dragReturns.clear();
        this.cancelledDrags.clear();
        this.touchPoints.clear();
        this.relativePointer.reset();
        this.down.clear();
        this.heldEvents.clear();
        this.pressed.clear();
        this.released.clear();
        this.releasedControllers.clear();
        this.controllerPresses.clear();
        this.controllerReleases.clear();
        this.heldButtons.clear();
        this.controllerDown.clear();
        this.sceneStarted = false;
        for (jforeachN138370 in jre.lang.JavaIterable.of(this.originalColors.keySet())) {
            var layer : GDGameLayer = jforeachN138370;
            layer.gdObject.basicColor = this.originalColors.get(layer);
            layer.setBasicColor(layer.gdObject.basicColor);
        }
        this.originalColors.clear();
        this.effectsField.clear();
        this.cameraZooms.clear();
        this.dungeonLayers.clear();
        this.layersVisible.clear();
        this.spawners.clear();
        this.linkMotion.clear();
        this.cameraAngles.clear();
        this.cameraX.clear();
        this.cameraY.clear();
        this.tweens.clear();
        this.layerTimeScale.clear();
        this.layerDeltas.clear();
        this.layerRemainders.clear();
        this.sceneRemainder = 0.0;
        this.listenForOrientation(false);
        this.saves.clear();
        this.flock.clear();
        this.titleClicks.clear();
        this.vibration.stop();
        this.sceneMillis = 0;
        this.jointConnectors.clear();
        this.cursorSampleFrame = haxe.Int64.ofInt(-1);
        this.lastCursorMotion = 0;
        this.cursorX = 0;
        this.cursorY = 0;
        this.frameTimes.clear();
        this.framesPerSecond = 0.0;
        {
        #if (cpp && allbinary_swt)
        var jmonitorN139195 = jre.lang.JavaMonitor.enter(this);
        untyped __cpp__('struct JScopeN139195 { ::jre::lang::JavaMonitor lock; ~JScopeN139195() { lock->leave(); } } jscopeN139195{ {0} }', jmonitorN139195);
        #end
            this.deferred.clear();
        }
        this.timerStarts.clear();
        this.pausedTimers.clear();
        this.pressedPoints.clear();
        this.objectTimers.clear();
        this.storage.clear();
        this.fades.clear();
        this.responses.clear();
        this.variables.reset();
    }

    private var lastPressedCode : Int = 0;
    private var keySeen : Bool = false;
    private var polledLetters : Int = 0;
    public function polledLetterMask() : Int {
        return this.polledLetters;
    }

    public function lastPressedKey() : String {
        this.polledLetters = (1 << 26) - 1;
        if (!this.keySeen) {
            return "";
        }
        if (jre.lang.JavaNumber.promoted(this.lastPressedCode == Canvas.UP)) {
            return "Up";
        }
        if (jre.lang.JavaNumber.promoted(this.lastPressedCode == Canvas.DOWN)) {
            return "Down";
        }
        if (jre.lang.JavaNumber.promoted(this.lastPressedCode == Canvas.LEFT)) {
            return "Left";
        }
        if (jre.lang.JavaNumber.promoted(this.lastPressedCode == Canvas.RIGHT)) {
            return "Right";
        }
        if (this.lastPressedCode == 32) {
            return "Space";
        }
        if (ABToGBUtil.getInstance().abCanvas != null) {
            try {
                return ABToGBUtil.getInstance().abCanvas.getKeyName(this.lastPressedCode);
            } catch (unmapped : haxe.Exception) {
            }
        }
        return Std.string(((this.lastPressedCode) & 0xFFFF));
    }

    private final controllerNames : HashMap<Null<Int>, String> = new HashMap();
    private final controllerButtons : HashMap<Null<Int>, HashMap<String, String>> = new HashMap();
    private final lastButtonIds : HashMap<Null<Int>, Null<Int>> = new HashMap();
    public function gamepadButtonState(player : Int, controller : String, layout : String, button : String, id : Int, held : Bool) : Void {
        if (held) {
            this.gamepadButton_int_String_String_String_int(player, controller, layout, button, id);
        } else if (this.controllerDown.containsKey(player) && this.controllerDown.get(player).remove(id)) {
            this.releasedControllers.add(player);
            this.heldButtons.get(player).remove(button);
            if (!this.controllerReleases.containsKey(player)) {
                this.controllerReleases.put(player, new HashSet());
            }
            this.controllerReleases.get(player).add(button);
        }
    }

    public function gamepadCount() : Int {
        return this.controllerNames.size();
    }

    public function buttonHeld(player : Int, button : String) : Bool {
        return this.heldButtons.containsKey(player) && (((button.length == 0) ? !this.heldButtons.get(player).isEmpty() : this.heldButtons.get(player).contains(button)));
    }

    public function buttonReleased(player : Int, button : String) : Bool {
        return this.controllerReleases.containsKey(player) && this.controllerReleases.get(player).contains(button);
    }

    public function stick(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.stick_int_String_boolean(args[0], args[1], args[2]);
        }
        if (args.length == 2) {
            this.stick_GDGameLayer_GDGameLayer(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: stick");
    }

    public function stick_int_String_boolean(player : Int, name : String, angle : Bool) : Float {
        final x : Float = this.axisValue(player, name, "Horizontal");
        final y : Float = this.axisValue(player, name, "Vertical");
        return (angle ? ((Math.atan2(jre.lang.JavaNumber.toFloat(y), jre.lang.JavaNumber.toFloat(x))) * 180 / Math.PI) : jre.lang.JavaMath.dmin(1, Math.sqrt(x * x + y * y)));
    }

    public function anyGamepadButtonReleased(player : Int) : Bool {
        return this.releasedControllers.contains(player);
    }

    public function gamepadJustPressed(player : Int, button : String) : Bool {
        return this.controllerPresses.containsKey(player) && this.controllerPresses.get(player).contains(button);
    }

    private final stickPositions : HashMap<Null<Int>, haxe.ds.Vector<Float>> = new HashMap();
    public function gamepadButton(...args : Dynamic) : Dynamic {
        if (args.length == 5) {
            this.gamepadButton_int_String_String_String_int(args[0], args[1], args[2], args[3], args[4]);
            return null;
        }
        if (args.length == 4) {
            this.gamepadButton_int_String_String_String(args[0], args[1], args[2], args[3]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: gamepadButton");
    }

    public function gamepadButton_int_String_String_String_int(player : Int, controller : String, layout : String, button : String, id : Int) : Void {
        this.gamepadButton_int_String_String_String(player, controller, layout, button);
        this.lastButtonIds.put(player, id);
        if (!this.controllerDown.containsKey(player)) {
            this.controllerDown.put(player, new HashSet());
        }
        if (this.controllerDown.get(player).add(id)) {
            if (!this.heldButtons.containsKey(player)) {
                this.heldButtons.put(player, new HashSet());
            }
            this.heldButtons.get(player).add(button);
            if (!this.controllerPresses.containsKey(player)) {
                this.controllerPresses.put(player, new HashSet());
            }
            this.controllerPresses.get(player).add(button);
        }
    }

    public function lastButtonId(player : Int) : Int {
        return this.lastButtonIds.getOrDefault(player, -1);
    }

    public function gamepadStick(player : Int, controller : String, right : Bool, x : Float, y : Float) : Void {
        this.controllerNames.put(player, controller);
        if (!this.stickPositions.containsKey(player)) {
            this.stickPositions.put(player, haxe.ds.Vector.fromArrayCopy([for (index in 0...4) 0.0]));
        }
        final axes : haxe.ds.Vector<Float> = this.stickPositions.get(player);
        final index : Int = (right ? 2 : 0);
        axes[index] = jre.lang.JavaMath.dmax(-1, jre.lang.JavaMath.dmin(1, x));
        axes[index + 1] = jre.lang.JavaMath.dmax(-1, jre.lang.JavaMath.dmin(1, y));
    }

    public function axisValue(player : Int, stick : String, direction : String) : Float {
        if (!this.stickPositions.containsKey(player)) {
            return 0.0;
        }
        final axes : haxe.ds.Vector<Float> = this.stickPositions.get(player);
        final index : Int = (("right".toLowerCase() == stick.toLowerCase()) ? 2 : 0);
        if (("horizontal".toLowerCase() == direction.toLowerCase())) {
            return axes[index];
        }
        if (("vertical".toLowerCase() == direction.toLowerCase())) {
            return axes[index + 1];
        }
        if (("left".toLowerCase() == direction.toLowerCase())) {
            return jre.lang.JavaMath.dmax(0, -axes[index]);
        }
        if (("right".toLowerCase() == direction.toLowerCase())) {
            return jre.lang.JavaMath.dmax(0, axes[index]);
        }
        if (("up".toLowerCase() == direction.toLowerCase())) {
            return jre.lang.JavaMath.dmax(0, -axes[index + 1]);
        }
        if (("down".toLowerCase() == direction.toLowerCase())) {
            return jre.lang.JavaMath.dmax(0, axes[index + 1]);
        }
        return 0.0;
    }

    public function gamepadButton_int_String_String_String(player : Int, controller : String, layout : String, button : String) : Void {
        this.controllerNames.put(player, controller);
        if (!this.controllerButtons.containsKey(player)) {
            this.controllerButtons.put(player, new HashMap());
        }
        this.controllerButtons.get(player).put(layout, button);
    }

    public function disconnectGamepad(player : Int) : Void {
        this.lastButtonIds.remove(player);
        this.controllerDown.remove(player);
        this.controllerPresses.remove(player);
        this.controllerReleases.remove(player);
        this.heldButtons.remove(player);
        this.releasedControllers.remove(player);
        this.stickPositions.remove(player);
        this.controllerNames.remove(player);
        this.controllerButtons.remove(player);
    }

    public function gamepadType(player : Int) : String {
        return this.controllerNames.getOrDefault(player, "");
    }

    public function lastGamepadButton(player : Int, layout : String) : String {
        if (!this.controllerButtons.containsKey(player)) {
            return "";
        }
        return this.controllerButtons.get(player).getOrDefault(layout, "");
    }

    public function updateTextEntries(entries : BasicArrayList) : Void {
        for (index in 0...Std.int(entries.size())) {
            final entry : GDGameLayer = (cast entries.get(index) : GDGameLayer);
            if (!entry.textEntryActive) {
                entry.textEntryActive = true;
                entry.textEntryValue = "";
                continue;
            }
            for (jforeachN145169 in jre.lang.JavaIterable.of(this.pressed)) {
                var code : Int = jforeachN145169;
                if (code == 8 && !entry.textEntryValue.isEmpty()) {
                    entry.textEntryValue = entry.textEntryValue.substring(0, jre.lang.JavaString.length(entry.textEntryValue) - 1);
                } else if (code >= 32 && code <= 126) {
                    jre.lang.JavaField.op(entry.textEntryValue += ((code) & 0xFFFF));
                }
            }
        }
    }

    public function key(code : Int, held : Bool) : Void {
        if (held) {
            if (this.down.add(code)) {
                this.pressed.add(code);
                this.lastPressedCode = code;
                this.keySeen = true;
            }
        } else {
            if (this.down.remove(code)) {
                this.released.add(code);
            }
        }
    }

    public function justPressed(name : String) : Bool {
        return this.hasKey(this.pressed, name);
    }

    public function held(name : String) : Bool {
        return this.hasKey(this.down, name);
    }

    public function anyKeyPressed() : Bool {
        return !this.down.isEmpty();
    }

    public function anyKeyReleased() : Bool {
        return !this.released.isEmpty();
    }

    public function justReleased(name : String) : Bool {
        return this.hasKey(this.released, name);
    }

    private var pollsSpace : Bool = false;
    private var pollsControl : Bool = false;
    public function pollsPhysicalKey(code : Int) : Bool {
        return (code == 32 && this.pollsSpace) || (code == 17 && this.pollsControl);
    }

    private function hasKey(keys : HashSet<Null<Int>>, name : String) : Bool {
        if (name.length == 1) {
            final letter : Int = String.fromCharCode(name.charCodeAt(0)).toUpperCase().charCodeAt(0);
            if (letter >= "A".code && letter <= "Z".code) {
                this.polledLetters |= 1 << (letter - "A".code);
            }
        }
        if (("Add".toLowerCase() == name.toLowerCase())) {
            return keys.contains(107) || keys.contains(43);
        }
        if (("Subtract".toLowerCase() == name.toLowerCase())) {
            return keys.contains(109) || keys.contains(45);
        }
        if (("LShift".toLowerCase() == name.toLowerCase()) || ("RShift".toLowerCase() == name.toLowerCase())) {
            return keys.contains(16);
        }
        if (("LControl".toLowerCase() == name.toLowerCase())) {
            this.pollsControl = true;
            return keys.contains(17);
        }
        if (("Back".toLowerCase() == name.toLowerCase()) || ("Backspace".toLowerCase() == name.toLowerCase())) {
            return keys.contains(8);
        }
        if (name.length == 4 && StringTools.startsWith(name, "Num") && (name.charCodeAt(3) >= "0".code && name.charCodeAt(3) <= "9".code)) {
            return keys.contains(name.charCodeAt(3));
        }
        if (name.length == 7 && StringTools.startsWith(name, "Numpad") && (name.charCodeAt(6) >= "0".code && name.charCodeAt(6) <= "9".code)) {
            return keys.contains(name.charCodeAt(6));
        }
        if (("Escape".toLowerCase() == name.toLowerCase())) {
            return keys.contains(27);
        }
        if (("Delete".toLowerCase() == name.toLowerCase())) {
            return keys.contains(127);
        }
        if (("Space".toLowerCase() == name.toLowerCase())) {
            this.pollsSpace = true;
            return keys.contains(32);
        }
        if (("Up".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.UP);
        }
        if (("Down".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.DOWN);
        }
        if (("Left".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.LEFT);
        }
        if (("Right".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.RIGHT);
        }
        if (("Return".toLowerCase() == name.toLowerCase()) || ("NumpadReturn".toLowerCase() == name.toLowerCase()) || ("Fire".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.KEY_NUM0);
        }
        for (jforeachN148016 in jre.lang.JavaIterable.of(keys)) {
            var code : Null<Int> = jforeachN148016;
            if (name.length == 1 && jre.lang.JavaNumber.promoted(String.fromCharCode(((jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.toInt(code))) & 0xFFFF)).toLowerCase().charCodeAt(0) == String.fromCharCode(name.charCodeAt(0)).toLowerCase().charCodeAt(0))) {
                return true;
            }
            if (name.length == 1 && code >= 32 && code <= 126) {
                continue;
            }
            try {
                if (ABToGBUtil.getInstance().abCanvas != null && (name.toLowerCase() == ABToGBUtil.getInstance().abCanvas.getKeyName(code).toLowerCase())) {
                    return true;
                }
            } catch (unmapped : haxe.Exception) {
            }
        }
        return false;
    }

    public final releasedGroups : HashMap<String, GDGameLayer> = new HashMap();
    private final linkedPresses : ArrayDeque<GDInstructionState_LinkedPress> = new ArrayDeque();
    // throws Exception
    public function beginLinkedPress(scene : GDSceneGlobals, sourceName : String, targetName : String, pointerId : Int, slots : haxe.ds.Vector<GDGameLayer>, sourceSlot : Int, targetSlot : Int) : Bool {
        if (!this.pressedPoints.containsKey(pointerId) || !this.touchPoints.containsKey(pointerId)) {
            return false;
        }
        final sources : ArrayList<GDGameLayer> = new ArrayList();
        this.variables.collect(scene, sourceName, sources);
        final targets : ArrayList<GDGameLayer> = new ArrayList();
        this.variables.collect(scene, targetName, targets);
        {
            var index : Int = jre.lang.JavaNumber.toInt(sources.size() - 1);
            while (index >= 0) {
                // continue skips the update below
            final source : GDGameLayer = sources.get(index);
            if (source.isDestroyed() || !source.isVisible() || !source.sceneLayerVisible || !this.inside(source, this.pressedPoints.get(pointerId)) || !this.inside(source, this.touchPoints.get(pointerId))) {
                { index--; continue; }
            }
            for (jforeachN149860 in jre.lang.JavaIterable.of(targets)) {
                var target : GDGameLayer = jforeachN149860;
                if (target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))) {
                    continue;
                }
                this.linkedPresses.push(new GDInstructionState_LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups));
                this.releasedGroups.put(sourceName, source);
                this.releasedGroups.put(targetName, target);
                slots[sourceSlot] = source;
                slots[targetSlot] = target;
                return true;
            }
            return false;
                index--;
            }
        }
        return false;
    }

    public function endLinkedPress() : Void {
        final saved : GDInstructionState_LinkedPress = this.linkedPresses.pop();
        saved.slots[saved.sourceSlot] = saved.previousSource;
        saved.slots[saved.targetSlot] = saved.previousTarget;
        this.releasedGroups.clear();
        this.releasedGroups.putAll(saved.previousPicks);
    }

    // throws Exception
    public function pickPressedGroup(scene : GDSceneGlobals, game : GDGlobals, group : String, button : String) : Bool {
        if (!this.pointerDown_String(button)) {
            return false;
        }
        for (jforeachN150881 in jre.lang.JavaIterable.of(this.pressedPoints.values())) {
            var start : GPoint = jforeachN150881;
            if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                return true;
            }
        }
        return false;
    }

    // throws Exception
    public function pickGroupAt(scene : GDSceneGlobals, game : GDGlobals, group : String, x : Int, y : Int) : Bool {
        final objects : ArrayList<GDGameLayer> = new ArrayList();
        this.variables.collect(scene, group, objects);
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects);
        }
        final rectangles : RectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        {
            var index : Int = jre.lang.JavaNumber.toInt(objects.size() - 1);
            while (index >= 0) {
            final anyType : GDGameLayer = objects.get(index);
            if (!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups.containsKey(group) || this.releasedGroups.get(group).getZP() < anyType.getZP())) {
                this.releasedGroups.put(group, anyType);
            }
                index--;
            }
        }
        return this.releasedGroups.containsKey(group);
    }

    public function groupPick(group : String) : GDGameLayer {
        return this.releasedGroups.get(group);
    }

    public function endGroupPick(group : String) : Void {
        this.releasedGroups.remove(group);
    }

    // throws Exception
    public function deleteGroupPick(group : String) : Bool {
        if (!this.releasedGroups.containsKey(group)) {
            return false;
        }
        final picked : GDGameLayer = this.releasedGroups.get(group);
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true);
        }
        return true;
    }

    // throws Exception
    public function pickAt(layers : BasicArrayList, x : Int, y : Int) : Int {
        final rectangles : RectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        var selected : Int = -1;
        var top : Int = Integer.MIN_VALUE;
        {
            var i : Int = jre.lang.JavaNumber.toInt(layers.size() - 1);
            while (i >= 0) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (this.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                selected = i;
                top = layer.getZP();
            }
                i--;
            }
        }
        return selected;
    }

    public final nearestByNode : HashMap<Null<Int>, GDGameLayer> = new HashMap();
    public final instanceRandom : Random = new Random();
    private final instancePicks : HashMap<Null<Int>, GDInstanceSelection> = new HashMap();
    // throws Exception
    public function selectedLayers(scene : GDSceneGlobals, name : String, node : Int) : haxe.ds.Vector<GDGameLayer> {
        final layers : ArrayList<GDGameLayer> = new ArrayList();
        this.variables.collect(scene, name, layers);
        this.picks(node).restrict(layers);
        return layers.toArray(haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]));
    }

    public function picks(node : Int) : GDInstanceSelection {
        if (!this.instancePicks.containsKey(node)) {
            this.instancePicks.put(node, new GDInstanceSelection());
        }
        return this.instancePicks.get(node);
    }

    public function isPicked(node : Int, layer : GDGameLayer) : Bool {
        return this.picks(node).includes(layer);
    }

    // throws Exception
    public function pickedLayer(scene : GDSceneGlobals, name : String, node : Int) : GDGameLayer {
        final candidates : ArrayList<GDGameLayer> = new ArrayList();
        this.variables.collect(scene, name, candidates);
        for (jforeachN154193 in jre.lang.JavaIterable.of(candidates)) {
            var layer : GDGameLayer = jforeachN154193;
            if (this.isPicked(node, layer)) {
                return layer;
            }
        }
        throw new IllegalStateException("No selected instance of " + name);
    }

    public function finishFrame() : Void {
        this.cancelledDrags.clear();
        this.relativePointer.finishFrame();
        this.nearestByNode.clear();
        for (jforeachN154512 in jre.lang.JavaIterable.of(this.instancePicks.values())) {
            var selection : GDInstanceSelection = jforeachN154512;
            selection.reset();
        }
        this.touchStarted = false;
        this.touchStarts.clear();
        this.touchEnds.clear();
        this.droppedField.clear();
        this.eventNumbers.clear();
        this.clickStarts.clear();
        this.clickEnds.clear();
        this.clickedObject = "";
        this.resumed = false;
        this.pressed.clear();
        this.released.clear();
        this.releasedControllers.clear();
        this.controllerPresses.clear();
        this.controllerReleases.clear();
        this.sceneStarted = false;
    }

    public function setLoopIndex(key : String, index : Int) : Void {
        this.eventNumbers.put(key, index);
    }

    public function eventNumber(key : String) : Int {
        return jre.lang.JavaObject.intValue(this.eventNumbers.getOrDefault(key, 0.0));
    }

    public function structureNumber(array : String, index : String, key : String) : Int {
        final path : String = array + "[" + this.eventNumber(index) + "]." + key;
        return jre.lang.JavaNumber.toInt(Std.parseFloat(this.structureStrings.getOrDefault(path, "0")));
    }

    // throws Exception
    public function readText(scene : GDSceneGlobals, game : GDGlobals, expression : String) : String {
        return new GDInstructionOperands(scene, game).text(expression);
    }

    // throws Exception
    public function readColor(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Int {
        return 0xff000000 | GDRichText.rgb(this.readText(scene, game, expression));
    }

    // throws Exception
    public function readNumber(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Int {
        return jre.lang.JavaMath.d2i(this.readDecimal(scene, game, expression));
    }

    // throws Exception
    public function readDecimal(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Float {
        return jre.lang.JavaNumber.toFloat(new GDInstructionOperands(scene, game).number(expression));
    }

    // throws Exception
    public function repeatExtensionCount(scene : GDSceneGlobals, game : GDGlobals, expression : GDNode, argument : String) : Int {
        final operands : GDInstructionOperands = new GDInstructionOperands(scene, game);
        final args : haxe.ds.Vector<Any> = ((argument.length == 0) ? haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]) : haxe.ds.Vector.fromArrayCopy((["", operands.number(argument)] : Array<Any>)));
        expression.processExtensionParams(args, haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0.0]));
        return jre.lang.JavaObject.intValue(((cast expression.getReturnValue() : Dynamic)));
    }

    // throws Exception
    public function repeatCount(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Int {
        return jre.lang.JavaNumber.toInt(new GDInstructionOperands(scene, game).number(expression));
    }

    private final oscillations : WeakHashMap<GDGameLayer, haxe.ds.Vector<Float>> = new WeakHashMap();
    // throws Exception
    public function sineMotion(layers : BasicArrayList, behavior : String, x : Float, y : Float, horizontal : Float, vertical : Float, speedX : Float, speedY : Float, phaseX : Float, phaseY : Float, elapsed : haxe.Int64) : Void {
        for (i in 0...Std.int(layers.size())) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue;
            }
            if (!this.oscillations.containsKey(layer)) {
                final initial : Bool = x == 0.0 && y == 0.0;
                this.oscillations.put(layer, haxe.ds.Vector.fromArrayCopy(([(initial ? layer.gdObject.X() : x), (initial ? layer.gdObject.Y() : y), phaseX, phaseY] : Array<Float>)));
            }
            final location : haxe.ds.Vector<Float> = this.oscillations.get(layer);
            final left : Int = (horizontal == 0.0 ? layer.gdObject.X() : (jre.lang.JavaMath.roundD(location[0] + Math.cos(((location[2]) * Math.PI / 180)) * horizontal)).low);
            final top : Int = (vertical == 0.0 ? layer.gdObject.Y() : (jre.lang.JavaMath.roundD(location[1] + Math.sin(((location[3]) * Math.PI / 180)) * vertical)).low);
            layer.setPosition(left, top, layer.getZP());
            layer.updateGDObject(0);
            location[2] = (location[2] + speedX* jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) * 0.001) % 360.0;
            location[3] = (location[3] + speedY* jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) * 0.001) % 360.0;
        }
    }

    // throws Exception
    public function attached(child : GDGameLayer, base : GDGameLayer) : Bool {
        return this.attachments.containsKey(child) && jre.lang.JavaNumber.promoted(this.attachments.get(child).base == base) && !base.isDestroyed();
    }

    private final attachments : WeakHashMap<GDGameLayer, GDInstructionState_Attachment> = new WeakHashMap();
    public function stick_GDGameLayer_GDGameLayer(child : GDGameLayer, base : GDGameLayer) : Void {
        if (child != base) {
            this.attachments.put(child, new GDInstructionState_Attachment(child, base));
        }
    }

    public function unstick(child : GDGameLayer) : Void {
        this.attachments.remove(child);
    }

    // throws Exception
    public function updateAttachments() : Void {
        if (!this.attachments.isEmpty()) {
            for (jforeachN161044 in jre.lang.JavaIterable.of(this.attachments.keySet())) {
                var child : GDGameLayer = jforeachN161044;
                final attachment : GDInstructionState_Attachment = this.attachments.get(child);
                if (!child.isDestroyed() && !attachment.base.isDestroyed()) {
                    attachment.apply(child);
                }
            }
        }
    }

    private final depthOffsets : HashMap<String, Null<Int>> = new HashMap();
    private final creationDepths : HashMap<String, Null<Int>> = new HashMap();
    public function registerPlacementDepth(anyType : GDObject, logicalDepth : Int, zeroDefault : Bool) : Void {
        final layer : String = anyType.gdLayerName;
        final offset : Int = jre.lang.JavaNumber.toInt(anyType.zOrder - logicalDepth);
        anyType.placementDepthBase = offset;
        this.depthOffsets.put(layer, offset);
        final next : Int = (zeroDefault ? offset : (jre.lang.JavaNumber.promoted(anyType.zOrder == Integer.MAX_VALUE) ? Integer.MAX_VALUE : anyType.zOrder + 1));
        if (!this.creationDepths.containsKey(layer) || next > this.creationDepths.get(layer)) {
            this.creationDepths.put(layer, next);
        }
    }

    public function layerDepthOffset(layer : String) : Int {
        return this.depthOffsets.getOrDefault(layer, ((layer.length == 0) ? 200 : 0));
    }

    public function creationDepth(layer : String) : Int {
        return this.creationDepths.getOrDefault(layer, this.layerDepthOffset(layer));
    }

    private var initialDepthPending : Bool = false;
    private var initialDepthChecked : Bool = false;
    // throws Exception
    public function sortByY(layer : GDGameLayer) : Void {
        final depth : Int = layer.gdObject.placementDepthBase + layer.getYP();
        if (depth != layer.getZP()) {
            layer.gdObject.zOrder = depth;
            layer.setPosition(layer.getXP(), layer.getYP(), depth);
            this.updateDepth(layer);
        }
    }

    // throws Exception
    public function updateDepth(layer : GDGameLayer) : Void {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true;
        }
        this.layerManager.update(layer);
    }

    // throws Exception
    private function initializeDepthOrder() : Void {
        final count : Int = this.layerManager.getSize();
        if (count == 0) {
            return;
        }
        var previous : Int = Integer.MAX_VALUE;
        for (i in 0...count) {
            if (Std.isOfType(this.layerManager.getLayerAt(i), AllBinaryLayer)) {
                final item : AllBinaryLayer = (cast this.layerManager.getLayerAt(i) : AllBinaryLayer);
                if (item.getZP() > previous) {
                    this.layerManager.update(item);
                } else {
                    previous = item.getZP();
                }
            }
        }
        this.initialDepthChecked = true;
        this.initialDepthPending = false;
    }

    // throws Exception
    public function update(scene : GDSceneGlobals) : Void {
        if (!this.shadows.isEmpty()) {
            final trails : Iterator<GDShadowClones> = this.shadows.values().iterator();
            while (trails.hasNext()) {
                if (trails.next().expired()) {
                    trails.remove();
                }
            }
        }
        if (this.initialDepthPending) {
            this.initializeDepthOrder();
        }
        this.resumeDueCalls();
        this.tweens.update(this.sceneMillis);
        this.finishDragReturns();
        final now : haxe.Int64 = haxe.Int64.fromFloat(Date.now().getTime());
        {
            var i : Int = jre.lang.JavaNumber.toInt(this.fades.size() - 1);
            while (i >= 0) {
            if (this.fades.get(i).step(now)) {
                this.fades.remove(i);
            }
                i--;
            }
        }
        var response : GDInstructionState_Response = null;
        while (((response = this.responses.poll())) != null) {
            if (jre.lang.JavaNumber.promoted(response.generation == this.generation)) {
                this.variables.set(scene, response.destination, response.body);
                for (jforeachN163896 in jre.lang.JavaIterable.of(response.continuation)) {
                    var action : GDNode = jforeachN163896;
                    action.process();
                }
            }
        }
    }

    // throws Exception
    public function channel_GDGlobals_int_String_int_double(game : GDGlobals, index : Int, action : String, volume : Int, seconds : Float) : Void {
        if (("FadeMusicVolume" == action) || ("FadeSoundVolume" == action)) {
            final channels : HashMap<Null<Int>, GDGlobals_Channel> = (("FadeSoundVolume" == action) ? game.soundChannels : game.musicChannels);
            if (!channels.containsKey(index)) {
                return;
            }
            {
                var j : Int = jre.lang.JavaNumber.toInt(this.fades.size() - 1);
                while (j >= 0) {
                final current : GDInstructionState_Fade = this.fades.get(j);
                if (jre.lang.JavaNumber.promoted(current.channels == channels) && jre.lang.JavaNumber.promoted(current.index == index)) {
                    this.fades.remove(j);
                }
                    j--;
                }
            }
            final fade : GDInstructionState_Fade = new GDInstructionState_Fade(channels, index, volume, jre.lang.JavaMath.d2l((seconds * 1000.0)));
            if (!fade.step(haxe.Int64.fromFloat(Date.now().getTime()))) {
                this.fades.add(fade);
            }
            return;
        }
        final music : Bool = ("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action);
        final sound : GDGlobals_Channel = ((music ? game.musicChannels : game.soundChannels)).get(index);
        if (sound == null) {
            return;
        }
        if (("PauseSoundCanal" == action) || ("PauseMusicChannel" == action)) {
            if (!sound.paused) {
                sound.player.stop();
                sound.paused = true;
            }
        } else if (sound.paused) {
            final pausedAt : haxe.Int64 = sound.player.getMediaTime();
            if (pausedAt > 0) {
                sound.player.setMediaTime(pausedAt);
                sound.player.getPlayerP().start();
            } else {
                sound.player.start();
            }
            sound.paused = false;
        }
    }

    public function effects(layer : GDGameLayer) : HashMap<String, String> {
        if (!this.effectsField.containsKey(layer)) {
            this.effectsField.put(layer, new HashMap<String, String>());
        }
        return this.effectsField.get(layer);
    }

    // throws Exception
    public function deleteStorage(name : String, client : AbeClientInformationInterface) : Void {
        final storageFile : JSONPersistance = new JSONPersistance(name);
        storageFile.loadAll_AbeClientInformationInterface(client);
        storageFile.deleteAll(client);
        this.unloadStorage(name);
    }

    public function unloadStorage(name : String) : Void {
        this.storage.remove(name);
    }

    // throws Exception
    public function storeValue(name : String, record : JSONObject, path : String, value : Any, client : AbeClientInformationInterface) : Void {
        var parent : JSONObject = record;
        var begin : Int = 0;
        var slash : Int = path.indexOf(String.fromCharCode("/".code));
        while (slash >= 0) {
            final key : String = path.substring(begin, slash);
            if (!parent.has(key)) {
                parent.put(key, new JSONObject());
            }
            parent = parent.getJSONObject(key);
            begin = slash + 1;
            slash = path.indexOf(String.fromCharCode("/".code), begin);
        }
        final key : String = path.substring(begin);
        if (parent.has(key) && !(Std.isOfType(parent.get(key), JSONObject))) {
            parent.put(key, value);
        } else {
            if (!parent.has(key)) {
                parent.put(key, new JSONObject());
            }
            parent.getJSONObject(key).put("value", value);
        }
        new JSONPersistance(name).save(client, Std.string(record));
        this.refreshStorage(name, record);
    }

    public function refreshStorage(name : String, record : JSONObject) : Void {
        if (this.storage.containsKey(name)) {
            this.storage.put(name, record);
        }
    }

    // throws Exception
    public function load(name : String, client : AbeClientInformationInterface, cache : Bool) : JSONObject {
        if (!cache && this.storage.containsKey(name)) {
            return this.storage.get(name);
        }
        final persistence : JSONPersistance = new JSONPersistance(name);
        persistence.loadAll_AbeClientInformationInterface(client);
        final json : String = persistence.getJSONAsString();
        final result : JSONObject = ((json.length == 0) ? new JSONObject() : (cast new JSONTokener(json).nextValue() : JSONObject));
        if (cache) {
            this.storage.put(name, result);
        }
        return result;
    }

    public function request(url : String, body : String, method : String, contentType : String, result : String, error : String, continuation : haxe.ds.Vector<GDNode>) : Void {
        final token : Int = this.generation;
        final worker : Thread = new Thread(new GDInstructionState_Anon_request_1(url, method, contentType, body, token, result, continuation, error, this), "GD request");
        worker.setDaemon(true);
        worker.start();
    }

    public function new() {
    }
}


// Generated Code Do Not Modify
package org.allbinary.game.canvas;

//import java.lang.reflect.Array;
import jre.lang.reflect.Field;
//import java.lang.reflect.Modifier;
import org.allbinary.game.configuration.persistance.GDStructure;
import jre.util.HashMap;
import jre.util.IdentityHashMap;
import jre.util.Map;
import jre.util.Map_Entry;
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
using StringTools;
using jre.lang.JavaStringMethods;

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDInstruction extends GDInstructionOperands {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NO_ORBIT = new GDInstructionState_Orbit();
            jvalue_NO_SAVE_BINDINGS = new GDSceneSave_Definition();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private final type : String;
    private final parameters : haxe.ds.Vector<String>;
    private final inverted : Bool;
    private final channels : haxe.ds.Vector<BasicArrayList>;
    private static final NO_PICK : haxe.ds.Vector<GDGameLayer> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public function new(scene : GDSceneGlobals, game : GDGlobals, channels : haxe.ds.Vector<BasicArrayList>, type : String, inverted : Bool, parameters : haxe.ds.Vector<String>) {
        super(scene, game);
        this.creationBindings = new ArrayList();
        this.orbitDefaults = GDInstruction.NO_ORBIT;
        this.namedObjects = new HashMap();
        this.dungeonImages = new HashMap();
        this.sliceImages = new HashMap();
        this.recolorImages = GDInstruction.NO_RECOLOR_IMAGES;
        this.recolorNames = GDInstruction.NO_RECOLOR_NAMES;
        this.targetCollision = -1;
        this.collisionContext = GDInstruction.NO_PICK;
        this.createSource = GDInstruction.NO_PICK;
        this.collisionActionOffset = -1;
        this.choiceBounds = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
        this.choiceName = "";
        this.selectionBoxes = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.floodTiles = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.bubble = GDChatBubble.NONE;
        this.bubbleText = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.bubbleInitial = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
        this.resultNode = -1;
        this.saveBindings = GDInstruction.NO_SAVE_BINDINGS;
        this.sceneConditionArguments = -1;
        this.directoryResult = "";
        this.testerControls = GDInstruction.NO_TESTER_CONTROLS;
        this.absorptionSource = -1;
        this.absorptionTarget = -1;
        this.numberFilters = new ArrayList();
        this.stringFilters = new ArrayList();
        this.captionFilters = new ArrayList();
        this.behaviorExpressions = new HashMap();
        this.behaviorDefaults = GDInstruction.NO_DEFAULTS;
        this.healthDefaults = GDInstruction.NO_HEALTH_DEFAULTS;
        this.buttonFilter = "";
        this.objectSlot = -1;
        this.collisionSlot = -1;
        this.pairFrame = haxe.Int64.ofInt(-1);
        this.cameraPointer = -1;
        this.spawnTarget = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]);
        this.rayMasks = GDInstruction.NO_MASKS;
        this.type = type;
        if (("DialogueTree::KeyPressed" == type) || ("DialogueTree::KeyReleased" == type) || ("KeyFromTextPressed" == type) || ("KeyFromTextReleased" == type) || ("AnyKeyPressed" == type) || ("AnyKeyReleased" == type)) {
            GDGameInputProcessor.registerLetterInput(scene);
        }
        this.inverted = inverted;
        this.channels = channels;
        this.parameters = parameters;
    }

    private var seenSubmissions : Int = 0;
    private function isSubmitted(layer : GDGameLayer) : Bool {
        final submissions : Int = GDTextInputFocus.getInstance().submissions(layer);
        final submitted : Bool = submissions > this.seenSubmissions;
        this.seenSubmissions = submissions;
        return submitted;
    }

    private final creationBindings : ArrayList<GDExtensionObjectList>;
    #if cpp
    private static var jvalue_NO_ORBIT : GDInstructionState_Orbit;
    private static function get_NO_ORBIT() : GDInstructionState_Orbit { ensureJavaStaticFields(); return jvalue_NO_ORBIT; }
    private static var NO_ORBIT(get, never) : GDInstructionState_Orbit
    #else
    private static final NO_ORBIT : GDInstructionState_Orbit = new GDInstructionState_Orbit()
    #end
    ;
    private var orbitDefaults : GDInstructionState_Orbit;
    private final namedObjects : HashMap<String, GDExtensionObjectList>;
    private final dungeonImages : HashMap<String, String>;
    public function withDungeonObject(name : String, image : String, binding : GDExtensionObjectList) : GDInstruction {
        this.dungeonImages.put(name, image);
        return this.withNamedObject(name, binding);
    }

    private final sliceImages : HashMap<String, String>;
    private static final NO_RECOLOR_IMAGES : haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]);
    private static final NO_RECOLOR_NAMES : haxe.ds.Vector<haxe.ds.Vector<String>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]);
    private var recolorImages : haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>>;
    private var recolorNames : haxe.ds.Vector<haxe.ds.Vector<String>>;
    public function withRecolorFrames(names : haxe.ds.Vector<haxe.ds.Vector<String>>) : GDInstruction {
        this.recolorNames = names;
        return this;
    }

    // throws Exception
    private function recolor(layer : GDGameLayer) : Void {
        if (this.recolorImages.length == 0) {
            if (this.recolorNames.length == 0) {
                throw new IllegalStateException("Missing Recolorizer frames " + jre.lang.JavaField.text(layer.gdObject.name));
            }
            final images : haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>> = new haxe.ds.Vector<haxe.ds.Vector<GDWorldImage>>(this.recolorNames.length);
            for (i in 0...this.recolorNames.length) {
                final names : haxe.ds.Vector<String> = this.recolorNames[i];
                if (names.length == 0) {
                    throw new IllegalStateException("Empty Recolorizer animation " + i);
                }
                images[i] = haxe.ds.Vector.fromArrayCopy([for (index in 0...names.length) null]);
                for (j in 0...names.length) {
                    images[i][j] = this.state.worldImage(names[j])[0];
                }
            }
            this.recolorImages = images;
        }
        final from : Int = GDInstruction.tintColor(this.s(2));
        final to : Int = (this.p(3).contains("RandomColor::") ? this.util.Random(0xffffff) : GDInstruction.tintColor(this.s(3)));
        layer.recolorizer = new GDRecolorizer(layer.recolorizer, this.recolorImages, new GDRecolorizer_Rule(from, to, this.n(4), this.n(5), this.n(6)));
    }

    public function withSliceSource(name : String, resource : String) : GDInstruction {
        this.sliceImages.put(name, resource);
        return this;
    }

    // throws Exception
    private function sliceObjects(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final factory : GDExtensionObjectList = this.namedObjects.get(this.p(2));
        if (factory == null) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        final source : GDGameLayer = this.sourceLayer(this.selection);
        if (source == null || !source.isVisible()) {
            return false;
        }
        final path : String = this.sliceImages.get(source.gdObject.name);
        if (path == null || (path.length == 0)) {
            return false;
        }
        final image : Image = GDWorldImage.load(path);
        final width : Int = source.gdObject.width;
        final height : Int = source.gdObject.height;
        final columns : Int = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(this.n(3)));
        final rows : Int = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(this.n((this.p(6).isEmpty() ? 4 : 6))));
        final dx : Int = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.roundF(width / columns));
        final dy : Int = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.roundF(height / rows));
        final pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.promoted(image.getWidth() * image.getHeight())) 0]);
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        final surface : haxe.ds.Vector<GDWorldImage> = haxe.ds.Vector.fromArrayCopy(([new GDWorldImage(Image.createRGBImage(haxe.ds.Vector.fromArrayCopy(([0xffffffff] : Array<Int>)), 1, 1, true))] : Array<GDWorldImage>));
        var created : Bool = false;
        {
            var y : Int = 0;
            while (y < height) {
                // continue skips the update below
            final h : Int = jre.lang.JavaMath.imin(height - y, dy);
            final scan : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.divide(jre.lang.JavaNumber.promoted((y + Std.int(h / 2)) * image.getHeight()), height) * image.getWidth()));
            {
                var x : Int = 0;
                while (x < width) {
                    // continue skips the update below
                final w : Int = jre.lang.JavaMath.imin(width - x, dx);
                final pixel : Int = pixels[scan + jre.lang.JavaNumber.divide(jre.lang.JavaNumber.promoted((x + Std.int(w / 2)) * image.getWidth()), width)];
                if ((pixel >>> 24) == 0) {
                    { x += dx; continue; }
                }
                final part : GDGameLayer = factory.create(this.state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName);
                part.gdObject.updateSize(w, h);
                part.updateSize();
                part.worldImage = surface;
                part.gdObject.basicColor = this.util.createTint(pixel);
                part.setBasicColor(part.gdObject.basicColor);
                part.linkedGDGameLayerList.add(source);
                source.linkedGDGameLayerList.add(part);
                this.pick(picked, part);
                created = true;
                    x += dx;
                }
            }
                y += dy;
            }
        }
        return created;
    }

    public function withNamedObject(name : String, binding : GDExtensionObjectList) : GDInstruction {
        this.namedObjects.put(name, binding);
        return this;
    }

    private var targetCollision : Int;
    private var maskAnchorX : Float = 0.0;
    private var maskAnchorY : Float = 0.0;
    public function withMaskAnchor(x : Float, y : Float) : GDInstruction {
        this.maskAnchorX = x;
        this.maskAnchorY = y;
        return this;
    }

    private var collisionContext : haxe.ds.Vector<GDGameLayer>;
    private var createSource : haxe.ds.Vector<GDGameLayer>;
    private var collisionActionOffset : Int;
    public function withCreateSource(context : haxe.ds.Vector<GDGameLayer>) : GDInstruction {
        this.createSource = context;
        return this;
    }

    public function withCollisionActionContext(context : haxe.ds.Vector<GDGameLayer>, secondOffset : Int) : GDInstruction {
        this.collisionContext = context;
        this.collisionActionOffset = secondOffset;
        return this;
    }

    public function withCollisionTargets(node : Int, context : haxe.ds.Vector<GDGameLayer>) : GDInstruction {
        this.targetCollision = node;
        this.collisionContext = context;
        return this;
    }

    private var choiceBounds : haxe.ds.Vector<Int>;
    private var choiceName : String;
    public function withChoices(name : String, bounds : haxe.ds.Vector<Int>) : GDInstruction {
        this.choiceName = name;
        this.choiceBounds = bounds;
        return this;
    }

    private var selectionBoxes : haxe.ds.Vector<GDExtensionObjectList>;
    private var boxColor : Int = 0;
    private var drawingStyle : Bool = false;
    public function withDrawingStyle() : GDInstruction {
        this.drawingStyle = true;
        return this;
    }

    public function withSelectionBox(binding : GDExtensionObjectList, color : Int) : GDInstruction {
        this.selectionBoxes = haxe.ds.Vector.fromArrayCopy(([binding] : Array<GDExtensionObjectList>));
        this.boxColor = color;
        return this;
    }

    // throws Exception
    private function gridCell() : Bool {
        final snap : Bool = (this.type == "TileMapTools::SnapOnTile");
        final remove : Bool = (this.type == "TileMapTools::RemoveTileAtObject");
        final cursorIndex : Int = (snap || remove ? 1 : 3);
        this.collect(this.p(cursorIndex), this.selection);
        final maps : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(cursorIndex + 1), maps);
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false;
        }
        final map : GDGameLayer = maps.get(0);
        final cursor : GDGameLayer = this.sourceLayer(this.selection);
        final cell : Int = map.grid.at(map, cursor);
        if (snap) {
            map.grid.snap(map, cursor, cell);
        } else if (remove) {
            map.grid.set(map, cell, -1);
        } else if ((this.type == "TileMapTools::TileIdAtObject")) {
            return this.inverted != (cell >= 0 && this.matches(map.grid.id(cell), 1));
        } else {
            map.grid.set(map, cell, jre.lang.JavaMath.d2i(this.adjusted(map.grid.id(cell), 1)));
        }
        return true;
    }

    private var roomView : Bool = false;
    private var initialMotionSetting : Float = 0.0;
    public function withMotionSetting(initial : Float) : GDInstruction {
        this.initialMotionSetting = initial;
        return this;
    }

    private var floodTiles : haxe.ds.Vector<GDExtensionObjectList>;
    public function withRoomView() : GDInstruction {
        this.roomView = true;
        return this;
    }

    public function withFloodTiles(tiles : GDExtensionObjectList) : GDInstruction {
        this.floodTiles = haxe.ds.Vector.fromArrayCopy(([tiles] : Array<GDExtensionObjectList>));
        return this;
    }

    private var bubble : GDChatBubble;
    private var bubbleText : haxe.ds.Vector<GDExtensionObjectList>;
    private var bubbleInitial : haxe.ds.Vector<String>;
    public function withBubbleText(binding : GDExtensionObjectList, initial : String) : GDInstruction {
        final count : Int = this.bubbleText.length;
        final labels : haxe.ds.Vector<GDExtensionObjectList> = haxe.ds.Vector.fromArrayCopy([for (index in 0...count + 1) null]);
        final initialValues : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...count + 1) null]);
        haxe.ds.Vector.blit(this.bubbleText, 0, labels, 0, count);
        haxe.ds.Vector.blit(this.bubbleInitial, 0, initialValues, 0, count);
        labels[count] = binding;
        initialValues[count] = initial;
        this.bubbleText = labels;
        this.bubbleInitial = initialValues;
        return this;
    }

    public function withBubbleColor(background : String, tag : String) : GDInstruction {
        this.bubble = new GDChatBubble(background, tag);
        return this;
    }

    // throws Exception
    private function bubbleString(index : Int) : String {
        if (index >= this.bubbleText.length) {
            return "";
        }
        final label : GDExtensionObjectList = this.bubbleText[index];
        if (label.instances.size() == 0) {
            final layer : GDGameLayer = label.create(this.state, 0, 0, this.s(5));
            layer.setText(this.bubbleInitial[index]);
        }
        final layer : GDGameLayer = (cast label.instances.get(0) : GDGameLayer);
        if (index == 0) {
            layer.chatBubble = this.bubble;
        } else {
            this.bubble.nameLayer(layer);
            layer.gdObject.setX(-layer.gdObject.width - 32);
            layer.updatePosition();
        }
        return layer.Text();
    }

    public function withSatellite(binding : GDExtensionObjectList) : GDInstruction {
        this.creationBindings.add(binding);
        return this;
    }

    public function withOrbit(quantity : Float, speed : Float, radiusX : Float, radiusY : Float, spin : Float, offset : Float, depth : Float, fillGap : Bool) : GDInstruction {
        final defaults : GDInstructionState_Orbit = new GDInstructionState_Orbit();
        defaults.quantity = quantity;
        defaults.speed = speed;
        defaults.radiusX = radiusX;
        defaults.radiusY = radiusY;
        defaults.spin = spin;
        defaults.angle = offset;
        defaults.depth = jre.lang.JavaMath.d2i(depth);
        defaults.fillGap = fillGap;
        this.orbitDefaults = defaults;
        return this;
    }

    // throws Exception
    private function orbit(layer : GDGameLayer) : Void {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, new HashMap<String, GDInstructionState_Orbit>());
        }
        final behaviors : HashMap<String, GDInstructionState_Orbit> = this.state.orbits.get(layer);
        final name : String = this.p(1);
        if (!behaviors.containsKey(name)) {
            final defaults : GDInstructionState_Orbit = this.orbitDefaults;
            final initial : GDInstructionState_Orbit = new GDInstructionState_Orbit();
            initial.quantity = defaults.quantity;
            initial.speed = defaults.speed;
            initial.radiusX = defaults.radiusX;
            initial.radiusY = defaults.radiusY;
            initial.spin = defaults.spin;
            initial.angle = defaults.angle;
            initial.depth = defaults.depth;
            initial.fillGap = defaults.fillGap;
            behaviors.put(name, initial);
        }
        final orbit : GDInstructionState_Orbit = behaviors.get(name);
        switch (this.type.substring(this.type.lastIndexOf("::") + 2)) {
            case switchValue if (switchValue == "SetRadiusX"):
                orbit.radiusX = this.adjusted(orbit.radiusX, 2);
                
            case switchValue if (switchValue == "SetRadiusY"):
                orbit.radiusY = this.adjusted(orbit.radiusY, 2);
                
            case switchValue if (switchValue == "SetQuantity"):
                orbit.quantity = this.adjusted(orbit.quantity, 2);
                
            case switchValue if (switchValue == "SetOrbitAngularSpeed"):
                orbit.speed = this.adjusted(orbit.speed, 2);
                
            case switchValue if (switchValue == "SetSpiningSpeed"):
                orbit.spin = this.adjusted(orbit.spin, 2);
                
            case switchValue if (switchValue == "AnimateOrbitingObjects"):
                if (!this.creationBindings.isEmpty()) {
                    orbit.animate(this.state, layer, this.creationBindings.get(0), this.util.TimeDelta());
                }
                
            default:
                throw new IllegalArgumentException(this.type);
        }
    }

    public function withJoystick(binding : GDExtensionObjectList) : GDInstruction {
        this.creationBindings.add(binding);
        return this;
    }

    public function withPoint(x : Int, y : Int) : GDInstruction {
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }

    private var resultNode : Int;
    public function withInstanceFilters(outputNode : Int, inputs : haxe.ds.Vector<Int>) : GDInstruction {
        if (outputNode >= 0) {
            this.resultNode = outputNode;
        }
        if (this.instanceFilters.length == 0) {
            this.instanceFilters = inputs;
        } else if (inputs.length > 0) {
            final combined : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.instanceFilters.length + inputs.length) 0]);
            haxe.ds.Vector.blit(this.instanceFilters, 0, combined, 0, this.instanceFilters.length);
            haxe.ds.Vector.blit(inputs, 0, combined, this.instanceFilters.length, inputs.length);
            this.instanceFilters = combined;
        }
        return this;
    }

    public function withPositionFilter(target : String, horizontal : Bool, op : String, threshold : String, inverted : Bool) : GDInstruction {
        this.addPositionFilter(target, horizontal, op, threshold, inverted);
        return this;
    }

    public function parameterCount() : Int {
        return this.parameters.length;
    }

    public function p(index : Int) : String {
        final value : String = (index < this.parameters.length ? this.parameters[index] : "");
        if ((value.length == 0) && index < this.behaviorDefaults.length) {
            return this.behaviorDefaults[index];
        }
        return value;
    }

    // throws Exception
    public function n(index : Int) : Float {
        return jre.lang.JavaNumber.toFloat(this.number(this.p(index)));
    }

    // throws Exception
    private function s(index : Int) : String {
        final expression : String = this.p(index);
        if ((StringTools.startsWith(expression, "ObjectVarToJSON(") || StringTools.startsWith(expression, "this.gdUtil.ObjectVarToJSON(")) && StringTools.endsWith(expression, ")")) {
            final comma : Int = expression.indexOf(String.fromCharCode(",".code));
            if (comma > 0) {
                final source : String = this.structurePath(expression.substring(expression.indexOf(String.fromCharCode("(".code)) + 1, comma));
                final path : String = this.structurePath(expression.substring(comma + 1, expression.length - 1));
                final layers : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(source, layers);
                if (layers.isEmpty()) {
                    return "";
                }
                final anyType : GDObject = this.sourceLayer(layers).gdObject;
                if (!this.variables.has(anyType, path)) {
                    return "";
                }
                final wrapper : JSONArray = new JSONArray();
                wrapper.put(this.storageJson(this.variables.get(anyType, path)));
                final encoded : String = Std.string(wrapper);
                return encoded.substring(1, encoded.length - 1);
            }
        }
        if ((StringTools.startsWith(expression, "GlobalVarToJSON(") || StringTools.startsWith(expression, "this.gdUtil.GlobalVarToJSON(")) && StringTools.endsWith(expression, ")")) {
            final path : String = this.structurePath(expression.substring(expression.indexOf(String.fromCharCode("(".code)) + 1, expression.length - 1));
            return (this.variables.has(this.game, path) ? GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path))) : "");
        }
        return this.text(expression);
    }

    // throws Exception
    public function executeAwaited(continuation : haxe.ds.Vector<GDNode>) : Bool {
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation);
        return true;
    }

    public function execute(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.execute_();
        }
        if (args.length == 2) {
            return this.execute_int_GDGameLayerArray(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: execute");
    }

    // throws Exception
    public function execute_() : Bool {
        return this.execute(-1, GDInstruction.NO_PICK);
    }

    // throws Exception
    public function executeIndex(index : Int) : Bool {
        return this.execute(index, GDInstruction.NO_PICK);
    }

    // throws Exception
    public function executePicked(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        return this.execute(-1, picked);
    }

    // throws Exception
    public function executeLinkSource(picked : haxe.ds.Vector<GDGameLayer>, slot : Int) : Bool {
        if (slot < 0 || slot >= picked.length || picked[slot] == null || picked[slot].isDestroyed()) {
            return false;
        }
        return this.execute(-1, haxe.ds.Vector.fromArrayCopy(([picked[slot]] : Array<GDGameLayer>)));
    }

    // throws Exception
    public function linkCreated(created : GDGameLayer, source : GDGameLayer) : Bool {
        if (created == null || source == null || created.isDestroyed() || source.isDestroyed()) {
            return false;
        }
        GDInstruction.link(created, source);
        return true;
    }

    // throws Exception
    public function scaleCreatedText(created : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.context = GDInstruction.NO_PICK;
        this.selection.clear();
        for (jforeachN82534 in jre.lang.JavaIterable.of(created)) {
            var layer : GDGameLayer = jforeachN82534;
            if (layer != null && !layer.isDestroyed()) {
                this.selection.add(layer);
            }
        }
        {
            this.selected = 0;
            while (this.selected < this.selection.size()) {
            this.change(this.selection.get(this.selected));
                this.selected++;
            }
        }
        return !this.selection.isEmpty();
    }

    // throws Exception
    public function executeExtension(names : haxe.ds.Vector<String>, objects : haxe.ds.Vector<Any>, ints : haxe.ds.Vector<Int>, longs : haxe.ds.Vector<haxe.Int64>, floats : haxe.ds.Vector<Float>) : Bool {
        this.arguments.clear();
        final first : Int = (names.length > 0 && names[0].isEmpty() ? 1 : 0);
        if ((this.type == "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (first == 1 && objects != null && objects.length > 0 && Std.isOfType(objects[0], Runnable)) {
                ((cast objects[0] : Runnable)).run();
            }
            return true;
        }
        for (i in first...names.length) {
            if (objects != null && i < objects.length && objects[i] != null) {
                final argument : Any = objects[i];
                if ((this.type == "CopyArgumentToVariable2") && jre.lang.JavaClass.isArray(std.Type.getClass(argument))) {
                    final length : Int = jre.lang.reflect.JavaArray.getLength(argument)
            ;
                    final copy : Any = jre.lang.reflect.JavaArray.newInstance(jre.lang.JavaClass.getComponentType(std.Type.getClass(argument)), length)
            ;
                    haxe.ds.Vector.blit(argument, 0, copy, 0, length);
                    this.arguments.put(names[i], copy);
                } else {
                    this.arguments.put(names[i], argument);
                }
            } else if (ints != null && i < ints.length) {
                this.arguments.put(names[i], ints[i]);
            } else if (floats != null && i < floats.length) {
                this.arguments.put(names[i], floats[i]);
            } else if (longs != null && i < longs.length) {
                this.arguments.put(names[i], longs[i]);
            }
        }
        return this.execute();
    }

    // throws Exception
    public function storagePicked(client : Any, layers : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.context = layers;
        var jfin_N84439 : Int = 0; var jfinExc_N84439 : Dynamic = null; var jfinRet_N84439 : Bool = false;
        do {
            try {
            {
            { jfinRet_N84439 = this.storage((cast client : AbeClientInformationInterface)); jfin_N84439 = 2; break; }
        }
            } catch (jfinx_N84439 : Dynamic) { jfin_N84439 = 1; jfinExc_N84439 = jfinx_N84439; }
        } while (false);
        {
            this.context = GDInstruction.NO_PICK;
        }
        if (jfin_N84439 == 1) throw jfinExc_N84439;
        return jfinRet_N84439;
    }

    // throws Exception
    public function storageExists(client : Any) : Bool {
        return this.storagePicked(client, GDInstruction.NO_PICK);
    }

    #if cpp
    private static var jvalue_NO_SAVE_BINDINGS : GDSceneSave_Definition;
    private static function get_NO_SAVE_BINDINGS() : GDSceneSave_Definition { ensureJavaStaticFields(); return jvalue_NO_SAVE_BINDINGS; }
    private static var NO_SAVE_BINDINGS(get, never) : GDSceneSave_Definition
    #else
    private static final NO_SAVE_BINDINGS : GDSceneSave_Definition = new GDSceneSave_Definition()
    #end
    ;
    private var saveBindings : GDSceneSave_Definition;
    public function withSavedVariable(name : String, global : Bool) : GDInstruction {
        if (jre.lang.JavaNumber.promoted(this.saveBindings == GDInstruction.NO_SAVE_BINDINGS)) {
            this.saveBindings = new GDSceneSave_Definition();
        }
        this.saveBindings.variable(name, global);
        return this;
    }

    public function withSavedSprite(name : String, factory : GDExtensionObjectList, standard : Bool, profiles : String) : GDInstruction {
        if (jre.lang.JavaNumber.promoted(this.saveBindings == GDInstruction.NO_SAVE_BINDINGS)) {
            this.saveBindings = new GDSceneSave_Definition();
        }
        this.saveBindings.anyType(name, factory, standard, profiles);
        return this;
    }

    // throws Exception
    public function storage(client : AbeClientInformationInterface) : Bool {
        if (("SaveState::CreateGameSaveStateInStorage" == this.type) || ("SaveState::RestoreGameSaveStateFromStorage" == this.type)) {
            this.state.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), ("SaveState::CreateGameSaveStateInStorage" == this.type), client);
            return true;
        }
        if (("DeleteFichier" == this.type)) {
            this.state.deleteStorage(this.s(0), client);
            return true;
        }
        final cache : Bool = (this.type == "LoadFile");
        final record : JSONObject = this.state.load(this.s(0), client, cache);
        if (("GroupExists" == this.type)) {
            var current : JSONObject = record;
            var key : String = this.s(1);
            while (!current.has(key)) {
                final split : Int = key.indexOf(String.fromCharCode("/".code));
                if (split < 0) {
                    return false;
                }
                final group : String = key.substring(0, split);
                if (!current.has(group) || !(Std.isOfType(current.get(group), JSONObject))) {
                    return false;
                }
                current = current.getJSONObject(group);
                key = key.substring(split + 1);
            }
            return true;
        }
        if (("EcrireFichierExp" == this.type)) {
            this.state.storeValue(this.s(0), record, this.s(1), this.n(2), client);
            return true;
        }
        if (("EcrireFichierTxt" == this.type)) {
            final text : String = this.p(2);
            var serialized : String = null;
            if ((StringTools.startsWith(text, "ToJSON(") || StringTools.startsWith(text, "this.gdUtil.ToJSON(")) && StringTools.endsWith(text, ")")) {
                final path : String = this.structurePath(text.substring(text.indexOf(String.fromCharCode("(".code)) + 1, text.length - 1));
                serialized = Std.string(this.storageJson(this.variables.get(this.owner(path), path)));
            } else {
                serialized = this.s(2);
            }
            this.state.storeValue(this.s(0), record, this.s(1), serialized, client);
            return true;
        }
        return cache || this.readNumber(record, this.s(1));
    }

    // throws Exception
    private function storageJson(value : Any) : Any {
        if (value == null) {
            return 0;
        }
        if (Std.isOfType(value, Map)) {
            final fields : JSONObject = new JSONObject();
            for (jforeachN87221 in jre.lang.JavaIterable.of(((cast value : Map<Dynamic, Dynamic>)).entrySet())) {
                var entry : jre.util.Map.Entry<Dynamic, Dynamic> = jforeachN87221;
                fields.put(Std.string(entry.getKey()), this.storageJson(entry.getValue()));
            }
            return fields;
        }
        if (jre.lang.JavaClass.isArray(std.Type.getClass(value))) {
            final items : JSONArray = new JSONArray();
            for (index in 0...Std.int(jre.lang.reflect.JavaArray.getLength(value)
            )) {
                items.put(this.storageJson(jre.lang.reflect.JavaArray.get(value, index)
            ));
            }
            return items;
        }
        if (Std.isOfType(value, GDStructure)) {
            final fields : JSONObject = new JSONObject();
            for (jforeachN87736 in jre.lang.JavaIterable.of(jre.lang.JavaClass.getDeclaredFields(std.Type.getClass(value)))) {
                var field : Field = jforeachN87736;
                final key : String = field.getName();
                if (!jre.lang.reflect.Modifier.isPublic(field.getModifiers())
             || jre.lang.reflect.Modifier.isStatic(field.getModifiers())
             || field.isSynthetic() || (StringTools.endsWith(key, "Index") && this.variables.has(value, key.substring(0, key.length - 5)))) {
                    continue;
                }
                if (!StringTools.endsWith(key, "JSONObject") && !StringTools.endsWith(key, "JSONArray")) {
                    fields.put(key, this.storageJson(field.get(value)));
                }
            }
            for (jforeachN88225 in jre.lang.JavaIterable.of(this.variables.structureKeys(value, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null])))) {
                var member : String = jforeachN88225;
                if (!fields.has(member)) {
                    fields.put(member, this.storageJson(this.variables.get(value, member)));
                }
            }
            return fields;
        }
        return value;
    }

    // throws Exception
    public function readNumber(record : JSONObject, path : String) : Bool {
        var current : JSONObject = record;
        var key : String = path;
        while (!current.has(key)) {
            final slash : Int = key.indexOf(String.fromCharCode("/".code));
            if (slash < 0) {
                return false;
            }
            final segment : String = key.substring(0, slash);
            if (!current.has(segment) || !(Std.isOfType(current.get(segment), JSONObject))) {
                return false;
            }
            current = current.getJSONObject(segment);
            key = key.substring(slash + 1);
        }
        if (Std.isOfType(current.get(key), JSONObject)) {
            current = current.getJSONObject(key);
            key = "value";
            if (!current.has(key)) {
                return false;
            }
        }
        final value : Any = current.get(key);
        if (("ReadStringFromStorage" == this.type) || ("LireFichierTxt" == this.type)) {
            this.variables.set(this.owner(this.p(3)), this.p(3), Std.string(value));
            return true;
        }
        if (!(jre.lang.JavaObject.isNumber(value)) && !(Std.isOfType(value, String))) {
            return false;
        }
        var number : Float = 0.0;
        try {
            number = jre.lang.JavaNumber.toFloat(Std.parseFloat(Std.string(value)));
        } catch (invalid : NumberFormatException) {
            return false;
        }
        if (Math.isNaN(number) || (Math.abs(number) == Math.POSITIVE_INFINITY)) {
            return false;
        }
        this.variables.set(this.scene, this.p(3), number);
        return true;
    }

    private static function copyValue(source : Any) : Any {
        if (Std.isOfType(source, Map)) {
            final result : HashMap<String, Any> = new HashMap();
            final values : Map<Dynamic, Dynamic> = (cast source : Map<Dynamic, Dynamic>);
            for (jforeachN90025 in jre.lang.JavaIterable.of(values.keySet())) {
                var key : Any = jforeachN90025;
                result.put(Std.string(key), GDInstruction.copyValue(values.get(key)));
            }
            return result;
        }
        if (Std.isOfType(source, ArrayList)) {
            final copy : ArrayList<Any> = new ArrayList();
            for (jforeachN90269 in jre.lang.JavaIterable.of((cast source : ArrayList<Dynamic>))) {
                var child : Any = jforeachN90269;
                copy.add(GDInstruction.copyValue(child));
            }
            return copy;
        }
        if (jre.lang.JavaClass.isArray(std.Type.getClass(source))) {
            final length : Int = jre.lang.reflect.JavaArray.getLength(source)
            ;
            final component : Class<Dynamic> = jre.lang.JavaClass.getComponentType(std.Type.getClass(source));
            final copy : Any = jre.lang.reflect.JavaArray.newInstance(component, length)
            ;
            if (jre.lang.JavaClass.isPrimitive(component)) {
                haxe.ds.Vector.blit(source, 0, copy, 0, length);
            } else {
                for (i in 0...length) {
                    final child : Any = jre.lang.reflect.JavaArray.get(source, i)
            ;
                    if (child != null) {
                        jre.lang.reflect.JavaArray.set(copy, i, GDInstruction.copyValue(child))
            ;
                    }
                }
            }
            return copy;
        }
        return source;
    }

    // throws Exception
    private function copyToArgument(argument : String, source : String) : Bool {
        final target : Any = this.arguments.get(GDInstructionOperands.unquote(argument));
        if (target == null) {
            return false;
        }
        final owner : Any = ((this.type == "CopyVariableToArgument") ? this.scene : this.owner(source));
        if (!this.variables.has(owner, source)) {
            return false;
        }
        final copy : Any = GDInstruction.copyValue(this.variables.get(owner, source));
        if (Std.isOfType(target, String)) {
            final path : String = (cast target : String);
            this.variables.set(this.owner(path), path, copy);
            return true;
        }
        if (Std.isOfType(target, Map) && Std.isOfType(copy, Map)) {
            final destination : Map<Any, Any> = (cast target : Map<Any, Any>);
            destination.clear();
            destination.putAll((cast copy : Map<Dynamic, Dynamic>));
            return true;
        }
        if (Std.isOfType(target, ArrayList) && Std.isOfType(copy, ArrayList)) {
            final destination : ArrayList<Any> = (cast target : ArrayList<Any>);
            destination.clear();
            destination.addAll((cast copy : ArrayList<Dynamic>));
            return true;
        }
        if (jre.lang.JavaNumber.promoted(std.Type.getClass(target) == std.Type.getClass(copy)) && jre.lang.JavaClass.isArray(std.Type.getClass(target)) && jre.lang.JavaNumber.promoted(jre.lang.reflect.JavaArray.getLength(target)
             == jre.lang.reflect.JavaArray.getLength(copy)
            )) {
            haxe.ds.Vector.blit(copy, 0, target, 0, jre.lang.reflect.JavaArray.getLength(copy)
            );
            return true;
        }
        return false;
    }

    private function adjusted(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.adjusted_double(args[0]);
        }
        if (args.length == 2) {
            return this.adjusted_double_int(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: adjusted");
    }

    // throws Exception
    private function adjusted_double(original : Float) : Float {
        return this.adjusted_double_int(original, 2);
    }

    // throws Exception
    private function adjusted_double_int(original : Float, operator_ : Int) : Float {
        final delta : Float = this.n(operator_ + 1);
        switch (this.p(operator_)) {
            case switchValue if (switchValue == "+"):
                return original + delta;
            case switchValue if (switchValue == "-"):
                return original - delta;
            case switchValue if (switchValue == "*"):
                return original * delta;
            case switchValue if (switchValue == "/"):
                return (delta == 0.0 ? original : original / delta);
            case switchValue if (switchValue == "="):
                return delta;
            default:
                throw new IllegalArgumentException("Audio operator " + this.p(operator_));
        }
    }

    // throws Exception
    private function adjustAudioChannel() : Bool {
        final index : Int = jre.lang.JavaMath.d2i(this.n(1));
        final channel : GDGlobals_Channel = ((("ModPlayingOffsetSoundChannel" == this.type) || ("SetSoundChannelPitch" == this.type) || ("SetSoundChannelVolume" == this.type) ? this.game.soundChannels : this.game.musicChannels)).get(index);
        if (channel == null) {
            return false;
        }
        if (("ModPitchMusicChannel" == this.type) || ("SetSoundChannelPitch" == this.type)) {
            GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)));
        } else if (StringTools.startsWith(this.type, "ModPlayingOffset")) {
            final position : Float = this.adjusted_double(jre.lang.JavaNumber.toFloat(channel.player.getMediaTime()) /1000000.0);
            channel.player.setMediaTime(jre.lang.JavaMath.d2l((jre.lang.JavaMath.dmax(0, position) * 1000000.0)));
        } else {
            final music : GDGlobals_Channel = channel;
            final volume : Float = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(100, this.adjusted(music.volume + music.volumeFraction)));
            final rounded : Int = (jre.lang.JavaMath.roundD(volume)).low;
            if (rounded != music.volume) {
                music.setVolume(rounded);
            }
            music.volume = rounded;
            music.volumeFraction = volume - rounded;
        }
        return true;
    }

    // throws Exception
    private function flag(current : Bool) : Bool {
        return (("Toggle" == this.p(1)) ? !current : (this.p(1).toLowerCase() == "true"));
    }

    // throws Exception
    private function toggle(owner : Any, path : String) : Void {
        this.variables.set(owner, path, !jre.lang.JavaObject.equals(true, this.variables.get(owner, path)));
    }

    // throws Exception
    private function matches(left : Float, op : Int) : Bool {
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1));
    }

    // throws Exception
    private function readStructure(destination : Any, source : JSONObject) : Void {
        for (jforeachN94453 in jre.lang.JavaIterable.of(source.keysAsArray())) {
            var key : Any = jforeachN94453;
            final child : String = Std.string(key);
            final value : Any = source.get(child);
            if (Std.isOfType(value, JSONObject) && this.variables.has(destination, child)) {
                final nested : Any = this.variables.get(destination, child);
                if (!(Std.isOfType(nested, String)) && !(jre.lang.JavaObject.isNumber(nested)) && !(Std.isOfType(nested, Bool))) {
                    this.readStructure(nested, (cast value : JSONObject));
                    continue;
                }
            }
            this.variables.set(destination, child, this.jsonValue(value));
        }
    }

    // throws Exception
    private function jsonValue(item : Any) : Any {
        if (jre.lang.JavaNumber.promoted(item == JSONObject.NULL)) {
            return "";
        }
        if (Std.isOfType(item, JSONObject)) {
            final structure : HashMap<String, Any> = new HashMap();
            this.readStructure(structure, (cast item : JSONObject));
            return structure;
        }
        if (Std.isOfType(item, JSONArray)) {
            final array : JSONArray = (cast item : JSONArray);
            final values : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...array.length()) null]);
            for (i in 0...Std.int(array.length())) {
                values[i] = this.jsonValue(array.get(i));
            }
            return values;
        }
        return item;
    }

    // throws Exception
    private function followGroup() : Bool {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        final layerName : String = this.selection.get(0).gdObject.gdLayerName;
        var left : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
        var top : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
        var right : Float = jre.lang.JavaNumber.toFloat(Math.NEGATIVE_INFINITY);
        var bottom : Float = jre.lang.JavaNumber.toFloat(Math.NEGATIVE_INFINITY);
        for (jforeachN95999 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN95999;
            if (layer.isDestroyed()) {
                continue;
            }
            final anyType : GDObject = layer.gdObject;
            left = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft")));
            top = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop")));
            right = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight")));
            bottom = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom")));
        }
        if (!Math.isFinite(left)) {
            return false;
        }
        final width : Float = right - left + 2.0 * this.n(2);
        final height : Float = bottom - top + 2.0 * this.n(3);
        final wrapper : Bool = (this.type == "FollowObjectsWithCamera::FollowObjectsWithCamera");
        final maximum : Float = this.n((wrapper ? 5 : 4));
        final speed : Float = this.n((wrapper ? 8 : 5));
        final ratio : Float = (speed > 0.0 ? speed : 0.05);
        final screenWidth : Int = this.util.SceneWindowWidth();
        final screenHeight : Int = this.util.SceneWindowHeight();
        final targetZoom : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min((maximum == 0.0 ? 1 : maximum), jre.lang.JavaMath.dmin(screenWidth / jre.lang.JavaMath.dmax(1, width), screenHeight / jre.lang.JavaMath.dmax(1, height))));
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", width);
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", height);
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", targetZoom);
        this.state.easeView(layerName, (left + right - screenWidth) / 2.0, (top + bottom - screenHeight) / 2.0, targetZoom, ratio);
        return true;
    }

    // throws Exception
    private function copyView() : Bool {
        final source : String = this.s(1);
        final destination : String = this.s(3);
        final left : Int = (this.copySetting(5) ? this.state.cameraLeft(source) : this.state.cameraLeft(destination));
        final top : Int = (this.copySetting(6) ? this.state.cameraTop(source) : this.state.cameraTop(destination));
        this.state.centerWorldView(destination, left, top);
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source));
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(destination, this.state.cameraAngles.getOrDefault(source, 0.0));
        }
        return true;
    }

    private function copySetting(index : Int) : Bool {
        final flag : String = this.p(index);
        return (flag.length == 0) || ("yes".toLowerCase() == flag.toLowerCase()) || ("true".toLowerCase() == flag.toLowerCase()) || ("oui".toLowerCase() == flag.toLowerCase());
    }

    // throws Exception
    private function travel(index : Int, picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        {
            this.selected = 0;
            while (this.selected < this.selection.size()) {
                // continue skips the update below
            final actor : GDGameLayer = this.selection.get(this.selected);
            if (index >= 0 && index != this.selected) {
                { this.selected++; continue; }
            }
            if (picked.length > 0 && actor != this.sourceLayerForTravel(picked)) {
                { this.selected++; continue; }
            }
            if (this.state.paths.speed(actor) > 0 || this.state.paths.found(actor)) {
                { this.selected++; continue; }
            }
            final minimum : Int = jre.lang.JavaMath.d2i(jre.lang.JavaMath.dabs(this.n(3)));
            final maximum : Int = jre.lang.JavaMath.d2i(jre.lang.JavaMath.dabs(this.n(4)));
            final distance : Int = this.util.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum));
            final spread : Int = jre.lang.JavaMath.d2i((180.0 * (1.0 - this.n(6))));
            final direction : Float = ((this.n(5) + this.util.RandomInRange(-spread, spread)) * Math.PI / 180);
            this.state.paths.destination(actor, actor.getXP() + (jre.lang.JavaMath.roundD(distance * Math.cos(direction))).low, actor.getYP() + (jre.lang.JavaMath.roundD(distance * Math.sin(direction))).low);
                this.selected++;
            }
        }
        return true;
    }

    private function sourceLayerForTravel(picked : haxe.ds.Vector<GDGameLayer>) : GDGameLayer {
        for (jforeachN99619 in jre.lang.JavaIterable.of(picked)) {
            var layer : GDGameLayer = jforeachN99619;
            if (layer != null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return this.selection.get(this.selected);
    }

    private var sceneConditionArguments : Int;
    public function withSceneCondition(node : GDNode, count : Int) : GDInstruction {
        this.behaviorExpressions.put(this.type, node);
        this.sceneConditionArguments = count;
        return this;
    }

    // throws Exception
    private function evaluateSceneCondition(index : Int, picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final node : GDNode = this.behaviorExpressions.get(this.type);
        if (this.sceneConditionArguments == 0) {
            node.processExtensionParams(haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]), haxe.ds.Vector.fromArrayCopy([for (index in 0...1) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...1) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...1) 0.0]));
            return this.inverted != jre.lang.JavaObject.equals(true, node.getReturnValue());
        }
        this.collect(this.p(1), this.selection);
        for (i in 0...Std.int(this.selection.size())) {
            final layer : GDGameLayer = this.selection.get(i);
            if (index >= 0 && index != i) {
                continue;
            }
            if (picked.length > 0 && this.sourceLayer(this.selection) != layer) {
                continue;
            }
            node.processExtensionParams(haxe.ds.Vector.fromArrayCopy((["", layer] : Array<Any>)), haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...2) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0.0]));
            if (jre.lang.JavaObject.equals(true, node.getReturnValue())) {
                return !this.inverted;
            }
        }
        return this.inverted;
    }

    public function withSettingsClient(client : AbeClientInformationInterface) : GDInstruction {
        this.state.dialogs.bind(client);
        return this;
    }

    private var noticeDistance : Float = 0.0;
    private var noticeSeconds : Float = 0.0;
    public function withFloatingLabel(distance : Float, seconds : Float) : GDInstruction {
        this.noticeDistance = distance;
        this.noticeSeconds = seconds;
        return this;
    }

    private var directoryResult : String;
    public function afterDirectoryCreation(result : String) : GDInstruction {
        this.directoryResult = result;
        return this;
    }

    // throws Exception
    private function transition(start : Bool) : Bool {
        this.collect(this.p(0), this.selection);
        var matched : Bool = false;
        for (jforeachN101421 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN101421;
            if (layer.isDestroyed()) {
                continue;
            }
            if (!start) {
                matched = (layer.transition.length != 0 && layer.transition[0].ended()) || matched;
            } else if (layer.transition.length == 0 || layer.transition[0].ended()) {
                final color : String = this.s(2);
                layer.transition = haxe.ds.Vector.fromArrayCopy(([new GDFlashTransition(this.state, ((color.length == 0) ? 0 : GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (this.p(6).isEmpty() ? 255 : jre.lang.JavaMath.d2i(this.n(6))))] : Array<GDFlashTransition>));
                matched = true;
            }
        }
        return this.inverted != matched;
    }

    // throws Exception
    private function dialogueBox() : Bool {
        this.collect(this.p(0), this.selection);
        final operation : String = this.type.substring(this.type.lastIndexOf("::") + 2);
        final frame : haxe.Int64 = this.state.frameIndex();
        var matches : Bool = false;
        for (jforeachN102311 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN102311;
            final box : GDDialogueBox = layer.dialogueBox;
            if (jre.lang.JavaNumber.promoted(box == GDDialogueBox.EMPTY)) {
                continue;
            }
            box.input(this.state, layer);
            switch (operation) {
                case switchValue if (switchValue == "IsOpen"):
                    matches = (box.isOpen()) || matches;
                    continue;
                case switchValue if (switchValue == "IsTyping"):
                    matches = (box.typing()) || matches;
                    continue;
                case switchValue if (switchValue == "IsWaitingForChoice"):
                    matches = (box.waiting()) || matches;
                    continue;
                case switchValue if (switchValue == "WasFinished"):
                    matches = (box.finished(frame)) || matches;
                    continue;
                case switchValue if (switchValue == "HasJustAdvanced"):
                    matches = (box.advanced(frame)) || matches;
                    continue;
                case switchValue if (switchValue == "WasTypedCharacter"):
                    matches = (box.typed(frame)) || matches;
                    continue;
                case switchValue if (switchValue == "WasChoicePicked"):
                    matches = (box.chose(frame)) || matches;
                    continue;
                case switchValue if (switchValue == "IsChoicePicked"):
                    matches = (box.chose(frame) && jre.lang.JavaObject.equals(box.picked(frame), this.s(1))) || matches;
                    continue;
                case switchValue if (switchValue == "Open"):
                    box.open(this.state);
                    
                case switchValue if (switchValue == "Close"):
                    box.close(this.state);
                    
                case switchValue if (switchValue == "Clear"):
                    box.clear();
                    
                case switchValue if (switchValue == "SkipTyping"):
                    box.skip();
                    
                case switchValue if (switchValue == "Advance"):
                    box.advance(this.state);
                    
                case switchValue if (switchValue == "AddLine" || switchValue == "ShowLine"):
                    box.addLine(this.state, this.s(1), this.s(2), this.s(3), (operation == "ShowLine"));
                    
                case switchValue if (switchValue == "AddChoice"):
                    box.addChoice(this.s(1), this.s(2));
                    
                case switchValue if (switchValue == "SetTypingSpeed"):
                    box.setSpeed(this.n(1));
                    
                case switchValue if (switchValue == "SetShouldPauseGame"):
                    box.setPause(this.state, ("yes".toLowerCase() == this.p(1).toLowerCase()) || (this.p(1).toLowerCase() == "true"));
                    
                case switchValue if (switchValue == "SetShouldShowPortrait"):
                    box.setPortrait(("yes".toLowerCase() == this.p(1).toLowerCase()) || (this.p(1).toLowerCase() == "true"));
                    
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }

    private static final NO_TESTER_CONTROLS : haxe.ds.Vector<haxe.ds.Vector<String>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]);
    private var testerControls : haxe.ds.Vector<haxe.ds.Vector<String>>;
    private var testerWidth : Int = 0;
    private var testerHeight : Int = 0;
    private var testerSceneWidth : Int = 0;
    private var testerSceneHeight : Int = 0;
    public function withGamepadTester(controls : haxe.ds.Vector<haxe.ds.Vector<String>>, width : Int, height : Int, sceneWidth : Int, sceneHeight : Int) : GDInstruction {
        this.testerControls = controls;
        this.testerWidth = width;
        this.testerHeight = height;
        this.testerSceneWidth = sceneWidth;
        this.testerSceneHeight = sceneHeight;
        return this;
    }

    // throws Exception
    private function weaponHud() : Bool {
        this.collect(this.p(0), this.selection);
        final operation : String = this.type.substring(this.type.lastIndexOf("::") + 2);
        var matched : Bool = false;
        for (jforeachN104609 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN104609;
            final hud : GDWeaponHud = layer.weaponHud;
            if (jre.lang.JavaNumber.promoted(hud == GDWeaponHud.EMPTY)) {
                continue;
            }
            switch (operation) {
                case switchValue if (switchValue == "WasWeaponChanged"):
                    matched = (hud.changed(this.state, layer)) || matched;
                    continue;
                case switchValue if (switchValue == "SetSlot"):
                    hud.setSlot(jre.lang.JavaMath.d2i(this.n(1)), this.s(3), jre.lang.JavaMath.d2i(this.n(5)), jre.lang.JavaMath.d2i(this.n(6)), jre.lang.JavaMath.d2i(this.n(7)), ("yes" == this.p(8)) || (this.p(8).toLowerCase() == "true"));
                    
                case switchValue if (switchValue == "SelectSlot"):
                    hud.select(jre.lang.JavaMath.d2i(this.n(1)), this.state.frameIndex());
                    
                case switchValue if (switchValue == "SetAmmo"):
                    hud.ammo(jre.lang.JavaMath.d2i(this.n(1)), jre.lang.JavaMath.d2i(this.n(2)), jre.lang.JavaMath.d2i(this.n(3)));
                    
                case switchValue if (switchValue == "SetReloadTimeLeft"):
                    hud.reload(this.n(1), this.n(2));
                    
                case switchValue if (switchValue == "TriggerFireFlash" || switchValue == "TriggerEmptyFlash"):
                    hud.flash(haxe.Int64.fromFloat(Date.now().getTime()), (operation == "TriggerEmptyFlash"));
                    
                default:
                    return false;
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    // throws Exception
    private function upgradePicker() : Bool {
        this.collect(this.p(0), this.selection);
        final operation : String = this.type.substring(this.type.lastIndexOf("::") + 2);
        final frame : haxe.Int64 = this.state.frameIndex();
        var matches : Bool = false;
        for (jforeachN105778 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN105778;
            final picker : GDUpgradePicker = layer.upgradePicker;
            if (jre.lang.JavaNumber.promoted(picker == GDUpgradePicker.EMPTY)) {
                continue;
            }
            picker.input(this.state, layer);
            switch (operation) {
                case switchValue if (switchValue == "IsOpen"):
                    matches = (picker.isOpen()) || matches;
                    continue;
                case switchValue if (switchValue == "WasCardPicked"):
                    matches = (picker.wasPicked(frame)) || matches;
                    continue;
                case switchValue if (switchValue == "IsCardPicked"):
                    matches = (picker.picked(frame, this.s(1))) || matches;
                    continue;
                case switchValue if (switchValue == "WasRerolled"):
                    matches = (picker.rerolled(frame)) || matches;
                    continue;
                case switchValue if (switchValue == "Clear"):
                    picker.clear();
                    
                case switchValue if (switchValue == "AddCard"):
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7));
                    
                case switchValue if (switchValue == "SetTitle"):
                    picker.title = this.s(1);
                    
                case switchValue if (switchValue == "SetSubtitle"):
                    picker.subtitle = this.s(1);
                    
                case switchValue if (switchValue == "SetRerollText"):
                    picker.rerollText = this.s(1);
                    
                case switchValue if (switchValue == "SetRerollCount"):
                    picker.rerolls = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.n(1)));
                    
                case switchValue if (switchValue == "Open"):
                    picker.open(this.state);
                    
                case switchValue if (switchValue == "Close"):
                    picker.close(this.state);
                    
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }

    // throws Exception
    private function inventory() : Bool {
        this.collect(this.p(0), this.selection);
        final op : String = this.type.substring(this.type.lastIndexOf("::") + 2);
        var matched : Bool = false;
        for (jforeachN107099 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN107099;
            final shop : GDShopDialog = layer.shop;
            if (jre.lang.JavaNumber.promoted(shop == GDShopDialog.EMPTY)) {
                continue;
            }
            shop.input(this.state, layer);
            switch (op) {
                case switchValue if (switchValue == "IsOpen"):
                    matched = (layer.isVisible()) || matched;
                    continue;
                case switchValue if (switchValue == "IsItemBought"):
                    matched = (!shop.bought().isEmpty()) || matched;
                    continue;
                case switchValue if (switchValue == "WasItemBought"):
                    matched = (jre.lang.JavaObject.equals(shop.bought(), this.s(1))) || matched;
                    continue;
                case switchValue if (switchValue == "IsPurchaseFailed"):
                    matched = (!shop.failure().isEmpty()) || matched;
                    continue;
                case switchValue if (switchValue == "WasClosed"):
                    matched = (shop.closed(this.state.frameIndex())) || matched;
                    continue;
                case switchValue if (switchValue == "IsItemLocked"):
                    matched = (shop.known(this.s(1)) && shop.item(this.s(1)).locked) || matched;
                    continue;
                case switchValue if (switchValue == "Open"):
                    shop.open(layer, this.state.frameIndex());
                    
                case switchValue if (switchValue == "Amount"):
                    matched = (this.matches(shop.amount(), 1)) || matched;
                    continue;
                case switchValue if (switchValue == "SetAmount"):
                    shop.amount(jre.lang.JavaMath.d2i(this.adjusted(shop.amount(), 1)));
                    
                case switchValue if (switchValue == "SetAmountInstantly"):
                    shop.amount(jre.lang.JavaMath.d2i(this.n(1)));
                    
                case switchValue if (switchValue == "SetMoney"):
                    shop.money(this.s(1), jre.lang.JavaMath.d2i(this.n(2)));
                    
                case switchValue if (switchValue == "AddItem"):
                    shop.add(this.s(1), this.s(2), this.s(3), jre.lang.JavaMath.d2i(this.n(4)), this.s(5), this.s(6));
                    
                case switchValue if (switchValue == "AddItemsFromVariable"):
                    final source : String = this.p(1);
                    final values : Any = this.variables.get(this.owner(source), source);
                    {
                        var i : Int = 0;
                        while (this.variables.has(values, Std.string(i))) {
                        final row : Any = this.variables.get(values, Std.string(i));
                        shop.add(Std.string(this.variables.get(row, "Id")), Std.string(this.variables.get(row, "Title")), Std.string(this.variables.get(row, "Description")), jre.lang.JavaNumber.toInt(this.numericVariable(row, "Price")), Std.string(this.variables.get(row, "Icon")), Std.string(this.variables.get(row, "Category")));
                            i++;
                        }
                    }
                    
                case switchValue if (switchValue == "SaveToVariable" || switchValue == "LoadFromVariable"):
                    final path : String = this.p(1) + ".ShopInventory";
                    if (("SaveToVariable" == op)) {
                        this.variables.set(this.owner(path), path, shop.save());
                    } else if (this.variables.has(this.owner(path), path)) {
                        shop.load(Std.string(this.variables.get(this.owner(path), path)));
                    }
                    
                default:
                    final id : String = this.s(1);
                    if (!shop.known(id)) {
                        continue;
                    }
                    final item : GDShopDialog_Item = shop.item(id);
                    switch (op) {
                        case switchValue if (switchValue == "SetItemMaxLevel"):
                            item.max = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.n(2)));
                            
                        case switchValue if (switchValue == "SetItemLevel"):
                            item.level = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.n(2)));
                            
                        case switchValue if (switchValue == "SetItemPriceMultiplier"):
                            item.multiplier = jre.lang.JavaMath.dmax(0, this.n(2));
                            
                        case switchValue if (switchValue == "SetItemCurrency"):
                            item.currency = this.s(2);
                            
                        case switchValue if (switchValue == "SetItemCanBeEquipped"):
                            item.equip = ("yes" == this.p(2)) || (this.p(2).toLowerCase() == "true");
                            
                        case switchValue if (switchValue == "EquipItem"):
                            shop.equip(item);
                            
                        case switchValue if (switchValue == "LockItem"):
                            item.locked = ("yes" == this.p(2)) || (this.p(2).toLowerCase() == "true");
                            item.lockReason = this.s(3);
                            
                        default:
                            return false;
                    }
                    
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    // throws Exception
    private function dialog() : Bool {
        if ((this.type == "SettingsDialog::IsToggleOn")) {
            return this.inverted != (jre.lang.JavaNumber.promoted(this.state.dialogs.number(this.s(1)) >= 0.5));
        }
        if ((this.type == "SettingsDialog::ChoiceValue")) {
            return this.inverted != GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(this.state.dialogs.label(this.s(3)), this.s(2)), this.p(1), 0);
        }
        this.collect(this.p(0), this.selection);
        final operation : String = this.type.substring(this.type.lastIndexOf("::") + 2);
        var matched : Bool = false;
        for (jforeachN110677 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN110677;
            final dialog : GDSettingsDialog = layer.dialog;
            if (jre.lang.JavaNumber.promoted(dialog == GDSettingsDialog.EMPTY)) {
                continue;
            }
            dialog.input(this.state, layer);
            switch (operation) {
                case switchValue if (switchValue == "AddSlider"):
                    dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8));
                    
                case switchValue if (switchValue == "AddChoice"):
                    dialog.choice(this.state, this.s(1), this.s(2), this.s(3), jre.lang.JavaMath.d2i(this.n(4)), this.s(5));
                    
                case switchValue if (switchValue == "AddToggle"):
                    dialog.toggle(this.state, this.s(1), this.s(2), ("yes".toLowerCase() == this.p(3).toLowerCase()) || (this.p(3).toLowerCase() == "true"), this.s(4));
                    
                case switchValue if (switchValue == "SetDescription"):
                    dialog.describe(this.s(1), this.s(2));
                    
                case switchValue if (switchValue == "Open"):
                    dialog.open(this.state, layer);
                    
                case switchValue if (switchValue == "IsOpen"):
                    matched = (layer.isVisible()) || matched;
                    continue;
                case switchValue if (switchValue == "WasClosed"):
                    matched = (dialog.wasClosed(this.state.frameIndex())) || matched;
                    continue;
                case switchValue if (switchValue == "WasAnySettingChanged"):
                    matched = (dialog.changed(this.state.frameIndex())) || matched;
                    continue;
                case switchValue if (switchValue == "IsSelectionMoved"):
                    matched = (dialog.moved(this.state.frameIndex())) || matched;
                    continue;
                case switchValue if (switchValue == "IsButtonClicked"):
                    matched = (dialog.clicked(this.s(1))) || matched;
                    continue;
                default:
                    return false;
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    private var absorptionSource : Int;
    private var absorptionTarget : Int;
    public function withAbsorptionSlots(source : Int, target : Int) : GDInstruction {
        this.absorptionSource = source;
        this.absorptionTarget = target;
        return this;
    }

    // throws Exception
    private function execute_int_GDGameLayerArray(index : Int, picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.context = picked;
        this.selection.clear();
        this.selected = 0;
        if (!(this.directoryResult.length == 0) && !jre.lang.JavaObject.equals(GDDirectories.OK, this.variables.get(this.scene, this.directoryResult))) {
            return false;
        }
        if ((this.type == "Absorbus::PlaceImage") || (this.type == "Absorbus::RemoveWithImage") || (this.type == "Absorbus::Absorb") || (this.type == "Absorbus::AreGoingNearer")) {
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget);
        }
        if (StringTools.startsWith(this.type, "JointConnector::")) {
            return GDJointConnector.execute(this, this.type, picked, index);
        }
        if ((this.type == "DungeonGenerator::GenerateDungeonRooms") || (this.type == "DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator.generate(this, StringTools.endsWith(this.type, "Cave"), this.namedObjects, this.dungeonImages);
        }
        if ((this.type == "DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection);
            return this.inverted != (!this.selection.isEmpty() && this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0);
        }
        if (StringTools.startsWith(this.type, "DialogueTree::")) {
            return this.inverted != this.state.dialogue.execute(this, this.type.substring("DialogueTree::".length), this.state.frameIndex());
        }
        if (StringTools.startsWith(this.type, "BoidsMovement::BoidsMovement::")) {
            final operation : String = this.type.substring(this.type.lastIndexOf("::") + 2);
            if (("MoveToObject" == operation)) {
                this.collect(this.p(2), this.selection);
                if (this.selection.isEmpty()) {
                    return false;
                }
                final target : GDGameLayer = this.selection.get(0);
                this.collect(this.p(0), this.selection);
                final weight : Float = this.n(3);
                for (jforeachN114742 in jre.lang.JavaIterable.of(this.selection)) {
                    var bird : GDGameLayer = jforeachN114742;
                    this.state.flock.seek(bird, target, weight);
                }
            } else if (("MoveToPosition" == operation)) {
                final x : Float = this.n(2);
                final y : Float = this.n(3);
                final weight : Float = this.n(4);
                this.collect(this.p(0), this.selection);
                for (jforeachN114376 in jre.lang.JavaIterable.of(this.selection)) {
                    var bird : GDGameLayer = jforeachN114376;
                    this.state.flock.seek(bird, x, y, weight);
                }
            } else if (("AvoidObject" == operation)) {
                final radius : Float = this.n(3);
                final weight : Float = this.n(4);
                final obstacles : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), obstacles);
                this.collect(this.p(0), this.selection);
                for (jforeachN113938 in jre.lang.JavaIterable.of(this.selection)) {
                    var bird : GDGameLayer = jforeachN113938;
                    for (jforeachN113946 in jre.lang.JavaIterable.of(obstacles)) {
                        var obstacle : GDGameLayer = jforeachN113946;
                        if (bird != obstacle) {
                            this.state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight);
                        }
                    }
                }
            } else if (StringTools.startsWith(operation, "Set")) {
                this.collect(this.p(0), this.selection);
                final key : String = operation.substring(3);
                final value : Float = this.n(2);
                for (jforeachN113574 in jre.lang.JavaIterable.of(this.selection)) {
                    var bird : GDGameLayer = jforeachN113574;
                    this.state.flock.set(bird, key, value);
                }
            }
            return true;
        }
        if ((this.type == "GameOverDialog::GameOverDialog::SetScore") || (this.type == "GameOverDialog::GameOverDialog::IsRetryClicked")) {
            this.collect(this.p(0), this.selection);
            var accepted : Bool = false;
            for (jforeachN115005 in jre.lang.JavaIterable.of(this.selection)) {
                var dialogLayer : GDGameLayer = jforeachN115005;
                final gameOver : GDGameOverDialog = dialogLayer.gameOverDialog;
                if (jre.lang.JavaNumber.promoted(gameOver == GDGameOverDialog.EMPTY)) {
                    continue;
                }
                if (StringTools.endsWith(this.type, "::SetScore")) {
                    gameOver.setScore(jre.lang.JavaMath.d2i(this.n(1)));
                    accepted = true;
                } else {
                    accepted = (gameOver.retryClicked(this.state, dialogLayer)) || accepted;
                }
            }
            return this.inverted != accepted;
        }
        if (this.state.quests.enabled && (StringTools.startsWith(this.type, "InventoryUI::") || StringTools.startsWith(this.type, "Objectives::") || StringTools.startsWith(this.type, "ObjectiveMarker::") || StringTools.startsWith(this.type, "PauseMenu::PauseDialog::") || (this.type == "Inventories::SetItemCount") || (this.type == "Inventories::SetIsItemEquipped") || (this.type == "Inventories::RemoveItem"))) {
            return this.inverted != this.state.quests.process(this, this.type);
        }
        if (StringTools.startsWith(this.type, "CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection);
            final operation : String = this.type.substring(this.type.lastIndexOf("::") + 2);
            var matched : Bool = false;
            for (jforeachN115872 in jre.lang.JavaIterable.of(this.selection)) {
                var layer : GDGameLayer = jforeachN115872;
                if (layer.characterSelector != GDCharacterSelector.EMPTY) {
                    matched = (layer.characterSelector.process(this, layer, operation)) || matched;
                }
            }
            return this.inverted != matched;
        }
        if (StringTools.startsWith(this.type, "WeaponHUD::WeaponHUD::")) {
            return this.weaponHud();
        }
        if (StringTools.startsWith(this.type, "UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker();
        }
        if (StringTools.startsWith(this.type, "DialogueBox::DialogueBox::")) {
            return this.dialogueBox();
        }
        if ((this.type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true);
        }
        if ((this.type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false);
        }
        if (StringTools.startsWith(this.type, "Shop::ShopDialog::") || StringTools.startsWith(this.type, "Shop::CurrencyCounter::")) {
            return this.inventory();
        }
        if ((this.type == "FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection);
            if (this.selection.isEmpty()) {
                return false;
            }
            final label : GDGameLayer = this.selection.get(this.selection.size() - 1);
            label.floatingLabel = this.s(2);
            this.state.tweens.start(label, "Notice", false, jre.lang.JavaNumber.toFloat(label.getYP()) -this.noticeDistance, "easeOutQuad", this.state.sceneTime(), jre.lang.JavaMath.d2l((1000.0 * this.noticeSeconds)), true);
            return true;
        }
        if (StringTools.startsWith(this.type, "SettingsDialog::") || StringTools.startsWith(this.type, "PauseMenu::PauseDialog::")) {
            return this.dialog();
        }
        if (StringTools.startsWith(this.type, "TitleMenu::TitleMenu::")) {
            final name : String = this.p(0);
            this.collect(name, this.selection);
            final check : Bool = StringTools.endsWith(this.type, "::WasAnyButtonClicked");
            var clicked : Bool = false;
            for (jforeachN117110 in jre.lang.JavaIterable.of(this.selection)) {
                var layer : GDGameLayer = jforeachN117110;
                final menu : GDTitleMenu = layer.titleMenu;
                if (jre.lang.JavaNumber.promoted(menu == GDTitleMenu.EMPTY)) {
                    continue;
                }
                if (check && menu.input(this.state, layer)) {
                    this.state.titleClicks.put(name, menu.clicked());
                    clicked = true;
                } else if (StringTools.endsWith(this.type, "::SetButtonEnabled")) {
                    menu.enable(this.s(1), ("yes".toLowerCase() == this.p(2).toLowerCase()) || ("true".toLowerCase() == this.p(2).toLowerCase()));
                } else if (StringTools.endsWith(this.type, "::ShowMenu") || StringTools.endsWith(this.type, "::HideMenu")) {
                    menu.show(layer, StringTools.endsWith(this.type, "::ShowMenu"));
                }
            }
            if (check && !clicked) {
                this.state.titleClicks.remove(name);
            }
            return !check || this.inverted != clicked;
        }
        if (this.choiceBounds.length > 0) {
            this.collect(this.choiceName, this.selection);
            for (jforeachN117874 in jre.lang.JavaIterable.of(this.selection)) {
                var choice : GDGameLayer = jforeachN117874;
                if (this.state.choiceClicked(choice, this.choiceBounds)) {
                    return !this.inverted;
                }
            }
            return this.inverted;
        }
        if (("RTSUnitSelection::IsSelected" == this.type) || ("RTSUnitSelection::IsPreSelected" == this.type)) {
            this.collect(this.p(1), this.selection);
            final pending : Bool = StringTools.endsWith(this.type, "::IsPreSelected");
            for (jforeachN118184 in jre.lang.JavaIterable.of(picked)) {
                var unit : GDGameLayer = jforeachN118184;
                if (unit != null && this.selection.contains(unit)) {
                    return this.inverted != this.state.unitSelection.contains(unit, pending);
                }
            }
            for (i in 0...Std.int(this.selection.size())) {
                final candidate : GDGameLayer = this.selection.get(i);
                if (index >= 0 && i != index) {
                    continue;
                }
                if (this.inverted != this.state.unitSelection.contains(candidate, pending)) {
                    return true;
                }
            }
            return false;
        }
        if ((this.type == "TileMapTools::TileIdAtObject")) {
            return this.gridCell();
        }
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked);
        }
        final name : String = this.p(0);
        { final jswitch_N118828 = this.type; var jcase_N118828 : Int = 1000000;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ObjectSlicer::SliceObjectIntoPieces")) jcase_N118828 = 0;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CreateByName")) jcase_N118828 = 1;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "TileMapTools::SnapOnTile" || jswitch_N118828 == "TileMapTools::SetTileIdAtObject" || jswitch_N118828 == "TileMapTools::RemoveTileAtObject")) jcase_N118828 = 2;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RTSUnitSelection::RTSUnitSelection")) jcase_N118828 = 3;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RoomBasedCameraMovement::ActiveRoomChanged")) jcase_N118828 = 4;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RoomBasedCameraMovement::IsCameraMoving")) jcase_N118828 = 5;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RoomBasedCameraMovement::IsCameraZooming")) jcase_N118828 = 6;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RoomBasedCameraMovement::MoveCameraToActiveRoom")) jcase_N118828 = 7;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Noise::Create")) jcase_N118828 = 8;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Noise::SetSeed")) jcase_N118828 = 9;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Noise::SetFrequency")) jcase_N118828 = 10;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Noise::SetOctaves")) jcase_N118828 = 11;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Noise::SetPersistence")) jcase_N118828 = 12;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Noise::SetLacunarity")) jcase_N118828 = 13;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Checkpoints::SaveCheckpoint" || jswitch_N118828 == "Checkpoints::CheckpointExist" || jswitch_N118828 == "Checkpoints::LoadCheckpoint")) jcase_N118828 = 14;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject")) jcase_N118828 = 15;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RectangularFloodFill::RectangularFloodFill")) jcase_N118828 = 16;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ChatBubble::ChatBubble::DrawChatBubble" || jswitch_N118828 == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag")) jcase_N118828 = 17;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpriteMasking::Mask")) jcase_N118828 = 18;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpriteMasking::MaskWithShapePainter")) jcase_N118828 = 19;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CurvedMovement::CreatePathFromSvg")) jcase_N118828 = 20;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CurvedMovement::ScalePath")) jcase_N118828 = 21;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetSceneVariableAsBoolean")) jcase_N118828 = 22;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SceneVariableAsBoolean")) jcase_N118828 = 23;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ToggleSceneVariableAsBoolean")) jcase_N118828 = 24;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ToggleGlobalVariableAsBoolean")) jcase_N118828 = 25;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "PushNumber" || jswitch_N118828 == "SceneVariablePushNumber")) jcase_N118828 = 26;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "GlobalVariablePushString" || jswitch_N118828 == "PushString")) jcase_N118828 = 27;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ArrayTools::AppendAll")) jcase_N118828 = 28;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ArrayTools::ObjectShuffle")) jcase_N118828 = 29;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ArrayTools::Shuffle" || jswitch_N118828 == "ArrayTools::Sort")) jcase_N118828 = 30;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VariableClearChildren" || jswitch_N118828 == "ClearVariableChildren")) jcase_N118828 = 31;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SceneVariableRemoveAt" || jswitch_N118828 == "GlobalVariableRemoveAt")) jcase_N118828 = 32;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SceneVariableChildCount")) jcase_N118828 = 33;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RemoveVariableAt")) jcase_N118828 = 34;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VariableRemoveChild")) jcase_N118828 = 35;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VariableChildExists2")) jcase_N118828 = 36;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VariableChildCount")) jcase_N118828 = 37;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CompareArgumentAsNumber")) jcase_N118828 = 38;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CopyVariableToArgument" || jswitch_N118828 == "CopyVariableToArgument2")) jcase_N118828 = 39;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CopyArgumentToVariable2")) jcase_N118828 = 40;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SendAsyncRequest")) jcase_N118828 = 41;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "UnloadFile")) jcase_N118828 = 42;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpatialSound::SetSoundPosition")) jcase_N118828 = 43;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpatialSound::SetListenerPosition")) jcase_N118828 = 44;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "GlobalVariableAsBoolean")) jcase_N118828 = 45;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetGlobalVariableAsBoolean")) jcase_N118828 = 46;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "GlobalVolume")) jcase_N118828 = 47;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Toolbar::SelectedTool")) jcase_N118828 = 48;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Toolbar::SetTool")) jcase_N118828 = 49;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Toolbar::UpdateToolSelection")) jcase_N118828 = 50;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetGlobalVolume" || jswitch_N118828 == "ModGlobalVolume")) jcase_N118828 = 51;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetSoundChannelPitch" || jswitch_N118828 == "SetSoundChannelVolume" || jswitch_N118828 == "SetMusicChannelVolume" || jswitch_N118828 == "ModVolumeMusicCanal" || jswitch_N118828 == "ModPitchMusicChannel" || jswitch_N118828 == "ModPlayingOffsetMusicChannel" || jswitch_N118828 == "ModPlayingOffsetSoundChannel")) jcase_N118828 = 52;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SoundChannelPlayingOffset" || jswitch_N118828 == "MusicChannelPlayingOffset")) jcase_N118828 = 53;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SoundChannelPitch")) jcase_N118828 = 54;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "StopSoundChannel")) jcase_N118828 = 55;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "StopMusicChannel")) jcase_N118828 = 56;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "UnloadAllAudio")) jcase_N118828 = 57;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MusicPlaying")) jcase_N118828 = 58;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MusicPaused")) jcase_N118828 = 59;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SoundChannelVolume")) jcase_N118828 = 60;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MusicChannelVolume" || jswitch_N118828 == "MusicCanalVolume")) jcase_N118828 = 61;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "FileSystem::MakeDirectory" || jswitch_N118828 == "FileSystem.MakeDirectory")) jcase_N118828 = 62;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Screenshot::TakeScreenshot")) jcase_N118828 = 63;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ShowLayer" || jswitch_N118828 == "HideLayer")) jcase_N118828 = 64;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LayerVisible")) jcase_N118828 = 65;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetWindowTitle")) jcase_N118828 = 66;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetAdaptGameResolutionAtRuntime")) jcase_N118828 = 67;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetGameResolutionResizeMode")) jcase_N118828 = 68;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "HideCursor" || jswitch_N118828 == "CacheSouris")) jcase_N118828 = 69;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ShowCursor" || jswitch_N118828 == "MontreSouris")) jcase_N118828 = 70;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "IsMouseInsideCanvas")) jcase_N118828 = 71;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraBorderLeft")) jcase_N118828 = 72;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraBorderTop")) jcase_N118828 = 73;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraBorderRight")) jcase_N118828 = 74;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraBorderBottom")) jcase_N118828 = 75;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraAngle")) jcase_N118828 = 76;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetCameraAngle" || jswitch_N118828 == "RotateCamera")) jcase_N118828 = 77;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetGameResolutionSize")) jcase_N118828 = 78;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "FollowObjectsWithCamera::FollowObjectsWithCamera" || jswitch_N118828 == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera")) jcase_N118828 = 79;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CopyCameraSettings::CopyCameraSettings")) jcase_N118828 = 80;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "TravelToRandomPositions::TravelToRandomPositions")) jcase_N118828 = 81;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Tween::TweenSceneVariableNumber3")) jcase_N118828 = 82;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Tween::TweenCameraPosition")) jcase_N118828 = 83;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ZoomCamera")) jcase_N118828 = 84;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetCameraCenterX")) jcase_N118828 = 85;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetCameraCenterY")) jcase_N118828 = 86;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ClampCamera")) jcase_N118828 = 87;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DragCameraWithPointer::DragCameraWithPointer")) jcase_N118828 = 88;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "PauseMusicChannel" || jswitch_N118828 == "ResumeMusicChannel" || jswitch_N118828 == "RePlaySoundCanal" || jswitch_N118828 == "PauseSoundCanal" || jswitch_N118828 == "FadeMusicVolume" || jswitch_N118828 == "FadeSoundVolume")) jcase_N118828 = 89;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MouseX" || jswitch_N118828 == "CursorX")) jcase_N118828 = 90;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MouseY" || jswitch_N118828 == "SourisY")) jcase_N118828 = 91;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SoundPaused")) jcase_N118828 = 92;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SoundStopped")) jcase_N118828 = 93;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SoundPlaying")) jcase_N118828 = 94;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VarScene")) jcase_N118828 = 95;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "NumberVariable")) jcase_N118828 = 96;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "StringVariable")) jcase_N118828 = 97;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetStringVariable")) jcase_N118828 = 98;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "JSONToVariableStructure2" || jswitch_N118828 == "JSONToGlobalVariableStructure")) jcase_N118828 = 99;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ModVarGlobalTxt")) jcase_N118828 = 100;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ModVarGlobal")) jcase_N118828 = 101;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ModVarSceneTxt")) jcase_N118828 = 102;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ModVarScene")) jcase_N118828 = 103;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetNumberVariable")) jcase_N118828 = 104;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "PinchGesture::IsPinching")) jcase_N118828 = 105;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "TouchX" || jswitch_N118828 == "TouchY")) jcase_N118828 = 106;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "HasTouchEnded")) jcase_N118828 = 107;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SystemInfo::HasTouchScreen")) jcase_N118828 = 108;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SystemInfo::IsPreview")) jcase_N118828 = 109;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "AnyKeyReleased")) jcase_N118828 = 110;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VoiceRecognition::StartListening")) jcase_N118828 = 111;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VoiceRecognition::OnSuccess")) jcase_N118828 = 112;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VoiceRecognition::OnError")) jcase_N118828 = 113;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_Any_Button_pressed")) jcase_N118828 = 114;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_Button_released")) jcase_N118828 = 115;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpriteMultitouchJoystick::StickForce" || jswitch_N118828 == "SpriteMultitouchJoystick::StickAngle")) jcase_N118828 = 116;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::StickForce")) jcase_N118828 = 117;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::IsButtonJustPressed")) jcase_N118828 = 118;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_any_button_released")) jcase_N118828 = 119;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide")) jcase_N118828 = 120;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Player::IsSteppingOnFloor")) jcase_N118828 = 121;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::RequestPointerLock")) jcase_N118828 = 122;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::ExitPointerLock")) jcase_N118828 = 123;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::isPointerActuallyLocked")) jcase_N118828 = 124;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::isPointerLockUnavailable")) jcase_N118828 = 125;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::isPointerLocked" || jswitch_N118828 == "MousePointerLock::isEmulatingPointerLock")) jcase_N118828 = 126;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::IsMoving")) jcase_N118828 = 127;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::MovementX" || jswitch_N118828 == "MousePointerLock::MovementY")) jcase_N118828 = 128;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::TouchSpeedFactor")) jcase_N118828 = 129;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::SetMovementX")) jcase_N118828 = 130;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::SetMovementY")) jcase_N118828 = 131;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MousePointerLock::SetTouchSpeedFactor")) jcase_N118828 = 132;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CursorMovement::CursorIsMoving")) jcase_N118828 = 133;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CursorMovement::CursorStayStill")) jcase_N118828 = 134;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_Controller_X_is_connected")) jcase_N118828 = 135;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_Controller_type")) jcase_N118828 = 136;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_Axis_pushed" || jswitch_N118828 == "SpriteMultitouchJoystick::IsDirectionPushed4Way")) jcase_N118828 = 137;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Gamepads::C_Button_pressed")) jcase_N118828 = 138;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SpriteMultitouchJoystick::IsButtonPressed")) jcase_N118828 = 139;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "BackButton::onBackButtonPressed")) jcase_N118828 = 140;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "KeyFromTextPressed" || jswitch_N118828 == "KeyPressed")) jcase_N118828 = 141;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DeviceVibration::StartVibration")) jcase_N118828 = 142;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DeviceVibration::StartVibrationPattern")) jcase_N118828 = 143;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SaveState::SetVariableSaveConfiguration")) jcase_N118828 = 144;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SaveState::SaveJustSucceeded" || jswitch_N118828 == "SaveState::SaveJustFailed" || jswitch_N118828 == "SaveState::LoadJustSucceeded" || jswitch_N118828 == "SaveState::LoadJustFailed")) jcase_N118828 = 145;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SaveState::TimeSinceLastSave" || jswitch_N118828 == "SaveState::TimeSinceLastLoad")) jcase_N118828 = 146;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DeviceSensors::ActivateOrientationListener")) jcase_N118828 = 147;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DeviceSensors::DeactivateOrientationListener")) jcase_N118828 = 148;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DeviceSensors::OrientationSensorActive")) jcase_N118828 = 149;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "DeviceVibration::StopVibration")) jcase_N118828 = 150;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ResetTimer")) jcase_N118828 = 151;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "NoCollisionPoint" || jswitch_N118828 == "AnyCollisionPoint")) jcase_N118828 = 152;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "NoCursorOnVisibleObject" || jswitch_N118828 == "NoCursorOnObject" || jswitch_N118828 == "CursorOnAny")) jcase_N118828 = 153;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "NoJoystickPressed" || jswitch_N118828 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed")) jcase_N118828 = 154;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MouseButtonFromTextPressed" || jswitch_N118828 == "SourisBouton" || jswitch_N118828 == "MouseButtonPressed")) jcase_N118828 = 155;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::EnableSwipeDetection")) jcase_N118828 = 156;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::SetLayer")) jcase_N118828 = 157;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::DrawSwipe")) jcase_N118828 = 158;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::IsSwipeInProgress")) jcase_N118828 = 159;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::HasSwipeJustEnded")) jcase_N118828 = 160;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::SwipeDirection_4way")) jcase_N118828 = 161;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SwipeGesture::Distance" || jswitch_N118828 == "SwipeGesture::Duration")) jcase_N118828 = 162;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "AnyKeyPressed")) jcase_N118828 = 163;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "NbObjet")) jcase_N118828 = 164;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "KeyReleased")) jcase_N118828 = 165;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MouseButtonReleased")) jcase_N118828 = 166;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::GravityY")) jcase_N118828 = 167;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::PrismaticJointLimitsEnabled" || jswitch_N118828 == "Physics2::PrismaticJointMotorEnabled" || jswitch_N118828 == "Physics2::RevoluteJointLimitsEnabled" || jswitch_N118828 == "Physics2::RevoluteJointMotorEnabled" || jswitch_N118828 == "Physics2::WheelJointMotorEnabled")) jcase_N118828 = 168;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::DistanceJointDampingRatio" || jswitch_N118828 == "Physics2::DistanceJointFrequency" || jswitch_N118828 == "Physics2::DistanceJointLength" || jswitch_N118828 == "Physics2::EnablePrismaticJointLimits" || jswitch_N118828 == "Physics2::EnablePrismaticJointMotor" || jswitch_N118828 == "Physics2::EnableRevoluteJointMotor" || jswitch_N118828 == "Physics2::EnableWheelJointMotor" || jswitch_N118828 == "Physics2::FrictionJointMaxForce" || jswitch_N118828 == "Physics2::FrictionJointMaxTorque" || jswitch_N118828 == "Physics2::GearJointRatio" || jswitch_N118828 == "Physics2::MotorJointAngularOffset" || jswitch_N118828 == "Physics2::MotorJointCorrectionFactor" || jswitch_N118828 == "Physics2::MotorJointMaxForce" || jswitch_N118828 == "Physics2::MotorJointMaxTorque" || jswitch_N118828 == "Physics2::MotorJointOffset" || jswitch_N118828 == "Physics2::MouseJointDampingRatio" || jswitch_N118828 == "Physics2::MouseJointFrequency" || jswitch_N118828 == "Physics2::MouseJointMaxForce" || jswitch_N118828 == "Physics2::PrismaticJointLimits" || jswitch_N118828 == "Physics2::PrismaticJointMaxMotorForce" || jswitch_N118828 == "Physics2::PrismaticJointMotorSpeed" || jswitch_N118828 == "Physics2::RevoluteJointLimits" || jswitch_N118828 == "Physics2::RevoluteJointMaxMotorTorque" || jswitch_N118828 == "Physics2::RopeJointMaxLength" || jswitch_N118828 == "Physics2::WeldJointDampingRatio" || jswitch_N118828 == "Physics2::WeldJointFrequency" || jswitch_N118828 == "Physics2::WheelJointDampingRatio" || jswitch_N118828 == "Physics2::WheelJointFrequency" || jswitch_N118828 == "Physics2::RevoluteJointMotorSpeed" || jswitch_N118828 == "Physics2::EnableRevoluteJointLimits" || jswitch_N118828 == "Physics2::WheelJointMaxMotorTorque" || jswitch_N118828 == "Physics2::WheelJointMotorSpeed")) jcase_N118828 = 169;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::Gravity")) jcase_N118828 = 170;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::TimeScale")) jcase_N118828 = 171;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::JointReactionForce")) jcase_N118828 = 172;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::MouseJointTarget")) jcase_N118828 = 173;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Physics2::Remove joint")) jcase_N118828 = 174;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "HasAnyTouchOrMouseStarted" || jswitch_N118828 == "HasAnyTouchStarted")) jcase_N118828 = 175;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "KeyFromTextJustPressed")) jcase_N118828 = 176;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SetBooleanVariable")) jcase_N118828 = 177;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "BooleanVariable")) jcase_N118828 = 178;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "VarGlobalTxt")) jcase_N118828 = 179;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "BuiltinCommonInstructions::CompareStrings")) jcase_N118828 = 180;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "TimerPaused")) jcase_N118828 = 181;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "PauseTimer")) jcase_N118828 = 182;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "UnPauseTimer")) jcase_N118828 = 183;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RepeatEveryXSeconds::Repeat")) jcase_N118828 = 184;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Timer")) jcase_N118828 = 185;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "KeyFromTextReleased")) jcase_N118828 = 186;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CompareTimer")) jcase_N118828 = 187;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Inventories::HasItem")) jcase_N118828 = 188;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Inventories::AddItem" || jswitch_N118828 == "Inventories::RemoveItem")) jcase_N118828 = 189;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Sticker::IsStuck" || jswitch_N118828 == "Sticker::Sticker::IsStuck")) jcase_N118828 = 190;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Distance")) jcase_N118828 = 191;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkTools::LinkPathFinding::MoveTo" || jswitch_N118828 == "LinkTools::LinkPathFinding::ForgetPath" || jswitch_N118828 == "LinkTools::LinkPathFinding::HasReachedNode" || jswitch_N118828 == "LinkTools::LinkPathFinding::HasReachedDestination" || jswitch_N118828 == "LinkTools::LinkPathFinding::IsMoving")) jcase_N118828 = 192;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkTools::CanReach")) jcase_N118828 = 193;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkTools::CanReachWithMaxWeight" || jswitch_N118828 == "LinkTools::CanReachWithMaxLength")) jcase_N118828 = 194;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Isometry::SnapObjectToIsometricVirtualGrid")) jcase_N118828 = 195;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkTools::LinkIsometricRectangularNeighbors")) jcase_N118828 = 196;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "MinesweeperFunctions::CalculateGridNeighbors")) jcase_N118828 = 197;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkTools::LinkHexagonalNeighbors")) jcase_N118828 = 198;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkedObjects::PickObjectsLinkedTo")) jcase_N118828 = 199;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkedObjects::RemoveLinkBetween")) jcase_N118828 = 200;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkedObjects::RemoveAllLinksOf")) jcase_N118828 = 201;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RectangleMovement::MoveToNearestCorner" || jswitch_N118828 == "RectangleMovement::MoveAlongBorderOfObject")) jcase_N118828 = 202;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LinkedObjects::LinkObjects")) jcase_N118828 = 203;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CharacterMovement::ChooseAnimationDirection")) jcase_N118828 = 204;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "PickRandomInstance" || jswitch_N118828 == "AjoutHasard")) jcase_N118828 = 205;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ObjectStack::Contains" || jswitch_N118828 == "ObjectStack::ContainsAt" || jswitch_N118828 == "ObjectStack::HasOnTop" || jswitch_N118828 == "ObjectStack::ContainsBetween")) jcase_N118828 = 206;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SnapToGrid::SnapObjectToVirtualGrid")) jcase_N118828 = 207;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "AjoutObjConcern" || jswitch_N118828 == "PickAllInstances")) jcase_N118828 = 208;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "Raycaster3D::RaycastFromCameraCenter")) jcase_N118828 = 209;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SceneInstancesCount")) jcase_N118828 = 210;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "BuiltinCommonInstructions::CompareNumbers" || jswitch_N118828 == "Egal")) jcase_N118828 = 211;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RenderToSprite::RenderObject")) jcase_N118828 = 212;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "AllBinaryProject::Show")) jcase_N118828 = 213;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "RenderToSprite::RenderScene")) jcase_N118828 = 214;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "FixCamera")) jcase_N118828 = 215;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CentreCamera" || jswitch_N118828 == "CenterCameraOnObject")) jcase_N118828 = 216;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "SceneJustResumed")) jcase_N118828 = 217;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "WithThreeJS::Rotate3DCameraLikeHead")) jcase_N118828 = 218;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ChangeTimeScale")) jcase_N118828 = 219;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "ChangeLayerTimeScale")) jcase_N118828 = 220;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "TimeScale")) jcase_N118828 = 221;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraCenterX")) jcase_N118828 = 222;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "CameraCenterY")) jcase_N118828 = 223;
            if (jcase_N118828 == 1000000 && (jswitch_N118828 == "LayerTimeScale")) jcase_N118828 = 224;
            if (jcase_N118828 == 1000000) jcase_N118828 = 225;
            do {
                if (jcase_N118828 <= 0) {
                return this.sliceObjects(picked);
                }
                if (jcase_N118828 <= 1) {
                {
                    final requested : String = this.s(2);
                    if (!this.namedObjects.containsKey(requested)) {
                        return false;
                    }
                    final created : GDGameLayer = this.namedObjects.get(requested).create(this.state, jre.lang.JavaMath.d2i(this.n(3)), jre.lang.JavaMath.d2i(this.n(4)), this.s(5));
                    this.pick(picked, created);
                    return true;
                }
                }
                if (jcase_N118828 <= 2) {
                return this.gridCell();
                }
                if (jcase_N118828 <= 3) {
                {
                    if (this.selectionBoxes.length == 0) {
                        return false;
                    }
                    final boxes : GDExtensionObjectList = this.selectionBoxes[0];
                    if (boxes.instances.size() == 0) {
                        boxes.create(this.state, 0, 0, this.s(3));
                    }
                    final painter : GDGameLayer = (cast boxes.instances.get(0) : GDGameLayer);
                    painter.gdObject.zOrder = jre.lang.JavaMath.d2i(this.n(4));
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder);
                    this.state.updateDepth(painter);
                    this.collect(this.p(1), this.selection);
                    this.state.unitSelection.update(this.state, this.selection, painter, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor);
                    return true;
                }
                }
                if (jcase_N118828 <= 4) {
                return this.inverted != this.state.roomCamera.changed;
                }
                if (jcase_N118828 <= 5) {
                return this.inverted != this.state.roomCamera.moving;
                }
                if (jcase_N118828 <= 6) {
                return this.inverted != this.state.roomCamera.zooming;
                }
                if (jcase_N118828 <= 7) {
                {
                    this.collect(this.p(1), this.selection);
                    final triggers : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(2), triggers);
                    if (triggers.isEmpty()) {
                        return false;
                    }
                    this.state.roomCamera.follow(this.state, this.selection, triggers.get(0).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util.SceneWindowWidth(), this.util.SceneWindowHeight());
                    return true;
                }
                }
                if (jcase_N118828 <= 8) {
                this.state.noiseFrequencies.putIfAbsent(this.s(1), 1.0);
                return true;
                }
                if (jcase_N118828 <= 9) {
                this.state.noise.setSeed(jre.lang.JavaMath.d2i(this.n(1)));
                return true;
                }
                if (jcase_N118828 <= 10) {
                this.state.noiseFrequencies.put(this.s(2), this.n(1));
                return true;
                }
                if (jcase_N118828 <= 11) {
                this.state.noiseOctaves.put(this.s(2), jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(this.n(1))));
                return true;
                }
                if (jcase_N118828 <= 12) {
                this.state.noisePersistence.put(this.s(2), this.n(1));
                return true;
                }
                if (jcase_N118828 <= 13) {
                this.state.noiseLacunarity.put(this.s(2), this.n(1));
                return true;
                }
                if (jcase_N118828 <= 14) {
                {
                    this.collect(this.p(1), this.selection);
                    final save : Bool = StringTools.endsWith(this.type, "::SaveCheckpoint");
                    final exists : Bool = StringTools.endsWith(this.type, "::CheckpointExist");
                    if (this.selection.isEmpty()) {
                        return exists && this.inverted;
                    }
                    final key : String = this.s((save ? 4 : (exists ? 2 : 3)));
                    final horizontal : String = "__Checkpoints.Position.X" + key;
                    final vertical : String = "__Checkpoints.Position.Y" + key;
                    if (save) {
                        final x : Float = this.n(2);
                        final y : Float = this.n(3);
                        var selectedOwner : Bool = false;
                        for (jforeachN121746 in jre.lang.JavaIterable.of(this.context)) {
                            var candidate : GDGameLayer = jforeachN121746;
                            if (this.selection.contains(candidate)) {
                                selectedOwner = true;
                                break;
                            }
                        }
                        for (jforeachN121863 in jre.lang.JavaIterable.of(this.selection)) {
                            var owner : GDGameLayer = jforeachN121863;
                            if (selectedOwner && owner != this.sourceLayer(this.selection)) {
                                continue;
                            }
                            this.variables.set(owner.gdObject, horizontal, x);
                            this.variables.set(owner.gdObject, vertical, y);
                        }
                        return true;
                    }
                    final owner : GDObject = this.sourceLayer(this.selection).gdObject;
                    final present : Bool = this.variables.has(owner, horizontal) && this.variables.has(owner, vertical);
                    if (exists) {
                        return this.inverted != present;
                    }
                    if (!present && (("yes".toLowerCase() == this.p(4).toLowerCase()) || ("true".toLowerCase() == this.p(4).toLowerCase()))) {
                        return true;
                    }
                    final x : Int = (present ? jre.lang.JavaNumber.toInt(this.numericVariable(owner, horizontal)) : 0);
                    final y : Int = (present ? jre.lang.JavaNumber.toInt(this.numericVariable(owner, vertical)) : 0);
                    final targets : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(2), targets);
                    for (jforeachN122715 in jre.lang.JavaIterable.of(targets)) {
                        var target : GDGameLayer = jforeachN122715;
                        target.setPosition(x, y, target.getZP());
                        target.updateGDObject(0);
                    }
                    return true;
                }
                }
                if (jcase_N118828 <= 15) {
                {
                    final copies : GDExtensionObjectList = this.namedObjects.get(this.p(1));
                    if (copies == null) {
                        return false;
                    }
                    copies.createGrid(this.state, jre.lang.JavaMath.d2i(this.n(2)), jre.lang.JavaMath.d2i(this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), jre.lang.JavaMath.d2i(this.n(10)));
                    return true;
                }
                }
                if (jcase_N118828 <= 16) {
                {
                    if (this.floodTiles.length == 0) {
                        return false;
                    }
                    this.collect(this.p(1), this.selection);
                    for (jforeachN123331 in jre.lang.JavaIterable.of(this.selection)) {
                        var rectangle : GDGameLayer = jforeachN123331;
                        this.floodTiles[0].fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), jre.lang.JavaMath.d2i(this.n(6)));
                    }
                    return true;
                }
                }
                if (jcase_N118828 <= 17) {
                this.collect(name, this.selection);
                if (this.selection.isEmpty() || jre.lang.JavaNumber.promoted(this.bubble == GDChatBubble.NONE)) {
                    return false;
                }
                this.bubble.update(jre.lang.JavaMath.d2i(this.n(2)), jre.lang.JavaMath.d2i(this.n(3)), this.bubbleString(0), this.bubbleString(1));
                return true;
                }
                if (jcase_N118828 <= 18) {
                final masks : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), masks);
                if (masks.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                for (jforeachN123998 in jre.lang.JavaIterable.of(this.selection)) {
                    var masked : GDGameLayer = jforeachN123998;
                    masked.clipToSprite(masks.get(0), this.maskAnchorX, this.maskAnchorY);
                }
                return !this.selection.isEmpty();
                }
                if (jcase_N118828 <= 19) {
                final painters : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), painters);
                if (painters.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                for (jforeachN124347 in jre.lang.JavaIterable.of(this.selection)) {
                    var masked : GDGameLayer = jforeachN124347;
                    masked.fieldMask = painters.get(0).field;
                }
                return !this.selection.isEmpty();
                }
                if (jcase_N118828 <= 20) {
                this.state.curves.create(this.s(1), this.s(2));
                return true;
                }
                if (jcase_N118828 <= 21) {
                this.state.curves.scale(this.s(1), this.n(2), this.n(3));
                return true;
                }
                if (jcase_N118828 <= 22) {
                final beforeFlag : Any = (this.variables.has(this.scene, name) ? this.variables.get(this.scene, name) : null);
                final sceneFlag : Bool = this.flag((jre.lang.JavaObject.isNumber(beforeFlag) ? jre.lang.JavaObject.doubleValue(((cast beforeFlag : Dynamic))) != 0 : jre.lang.JavaObject.equals(true, beforeFlag)));
                if (jre.lang.JavaObject.isNumber(beforeFlag)) {
                    this.variables.set(this.scene, name, (sceneFlag ? 1 : 0));
                } else {
                    this.variables.set(this.scene, name, sceneFlag);
                }
                return true;
                }
                if (jcase_N118828 <= 23) {
                final flagValue : Any = this.variables.get(this.scene, name);
                final actualFlag : Bool = (jre.lang.JavaObject.isNumber(flagValue) ? jre.lang.JavaObject.doubleValue(((cast flagValue : Dynamic))) != 0 : jre.lang.JavaObject.equals(true, flagValue));
                return this.inverted != (jre.lang.JavaNumber.promoted(actualFlag == (this.p(1).toLowerCase() == "true")));
                }
                if (jcase_N118828 <= 24) {
                this.toggle(this.scene, name);
                return true;
                }
                if (jcase_N118828 <= 25) {
                this.toggle(this.game, name);
                return true;
                }
                if (jcase_N118828 <= 26) {
                this.variables.resize(((this.type == "PushNumber") ? this.owner(name) : this.scene), name, 0, this.n(1), true);
                return true;
                }
                if (jcase_N118828 <= 27) {
                this.variables.pushString(((this.type == "GlobalVariablePushString") ? this.game : this.owner(name)), name, this.s(1));
                return true;
                }
                if (jcase_N118828 <= 28) {
                this.variables.appendAll(this.scene, this.p(1), this.p(2));
                return true;
                }
                if (jcase_N118828 <= 29) {
                this.collect(this.p(1), this.selection);
                for (jforeachN126025 in jre.lang.JavaIterable.of(this.selection)) {
                    var targetLayer : GDGameLayer = jforeachN126025;
                    this.variables.reorder(targetLayer.gdObject, this.p(2), true);
                }
                return true;
                }
                if (jcase_N118828 <= 30) {
                this.variables.reorder(this.scene, this.p(1), (this.type == "ArrayTools::Shuffle"));
                return true;
                }
                if (jcase_N118828 <= 31) {
                final owner : Any = this.owner(name);
                final children : Any = this.variables.get(owner, name);
                if (jre.lang.JavaObject.isArray(children)) {
                    this.variables.set(owner, name, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]));
                } else if (children != null && jre.lang.JavaClass.isArray(std.Type.getClass(children))) {
                    this.variables.set(owner, name, jre.lang.reflect.JavaArray.newInstance(jre.lang.JavaClass.getComponentType(std.Type.getClass(children)), 0)
            );
                } else if (Std.isOfType(children, HashMap)) {
                    ((cast children : HashMap<Dynamic, Dynamic>)).clear();
                }
                return true;
                }
                if (jcase_N118828 <= 32) {
                this.variables.removeAt(((this.type == "GlobalVariableRemoveAt") ? this.game : this.scene), name, jre.lang.JavaMath.d2i(this.n(1)));
                return true;
                }
                if (jcase_N118828 <= 33) {
                return this.inverted != this.matches(this.variables.count(this.scene, name), 1);
                }
                if (jcase_N118828 <= 34) {
                this.variables.resize(this.owner(name), name, jre.lang.JavaMath.d2i(this.n(1)), 0, false);
                return true;
                }
                if (jcase_N118828 <= 35) {
                this.variables.removeChild(this.owner(name), name, this.s(1));
                return true;
                }
                if (jcase_N118828 <= 36) {
                return this.inverted != this.variables.has(this.owner(name), name + "." + this.s(1));
                }
                if (jcase_N118828 <= 37) {
                return this.inverted != this.matches(this.variables.count(this.owner(name), name), 1);
                }
                if (jcase_N118828 <= 38) {
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1);
                }
                if (jcase_N118828 <= 39) {
                return this.copyToArgument(name, this.structurePath(this.p(1)));
                }
                if (jcase_N118828 <= 40) {
                final key : String = GDInstructionOperands.unquote(name);
                if (!this.arguments.containsKey(key)) {
                    return false;
                }
                final destination : String = this.structurePath(this.p(1));
                this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key)));
                return true;
                }
                if (jcase_N118828 <= 41) {
                this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]));
                return true;
                }
                if (jcase_N118828 <= 42) {
                this.state.unloadStorage(this.s(0));
                return true;
                }
                if (jcase_N118828 <= 43) {
                this.game.positionSound(jre.lang.JavaMath.d2i(this.n(1)), this.n(2), this.n(3), this.n(4));
                return true;
                }
                if (jcase_N118828 <= 44) {
                this.game.moveListener(this.n(0), this.n(1), this.n(2));
                return true;
                }
                if (jcase_N118828 <= 45) {
                final globalFlag : Any = this.variables.get(this.game, name);
                final activeFlag : Bool = (jre.lang.JavaObject.isNumber(globalFlag) ? jre.lang.JavaObject.doubleValue(((cast globalFlag : Dynamic))) != 0 : jre.lang.JavaObject.equals(true, globalFlag));
                return this.inverted != (jre.lang.JavaNumber.promoted(activeFlag == (this.p(1).toLowerCase() == "true")));
                }
                if (jcase_N118828 <= 46) {
                this.variables.set(this.game, name, (this.p(1).toLowerCase() == "true"));
                return true;
                }
                if (jcase_N118828 <= 47) {
                return this.inverted != this.matches(this.game.masterVolume(), 1);
                }
                if (jcase_N118828 <= 48) {
                return this.inverted != GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(this.state.selectedTool, this.s(2)), this.p(1), 0);
                }
                if (jcase_N118828 <= 49) {
                this.state.selectedTool = this.s(2);
                this.collect(this.p(1), this.selection);
                for (jforeachN129132 in jre.lang.JavaIterable.of(this.selection)) {
                    var button : GDGameLayer = jforeachN129132;
                    this.state.setSwitch(button, jre.lang.JavaObject.equals(this.state.selectedTool, this.variables.get(button.gdObject, "BuildingName")));
                }
                return true;
                }
                if (jcase_N118828 <= 50) {
                this.collect(this.p(1), this.selection);
                for (jforeachN129361 in jre.lang.JavaIterable.of(this.selection)) {
                    var button : GDGameLayer = jforeachN129361;
                    if (this.state.justSwitched(button, true)) {
                        for (jforeachN129411 in jre.lang.JavaIterable.of(this.selection)) {
                            var otherButton : GDGameLayer = jforeachN129411;
                            if (otherButton != button) {
                                this.state.setSwitch(otherButton, false);
                            }
                        }
                        break;
                    }
                }
                this.state.selectedTool = "None";
                for (jforeachN129615 in jre.lang.JavaIterable.of(this.selection)) {
                    var button : GDGameLayer = jforeachN129615;
                    if (this.state.checked(button)) {
                        this.state.selectedTool = Std.string(this.variables.get(button.gdObject, "BuildingName"));
                        break;
                    }
                }
                return true;
                }
                if (jcase_N118828 <= 51) {
                this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1));
                return true;
                }
                if (jcase_N118828 <= 52) {
                return this.adjustAudioChannel();
                }
                if (jcase_N118828 <= 53) {
                final playback : GDGlobals_Channel = ((("SoundChannelPlayingOffset" == this.type) ? this.game.soundChannels : this.game.musicChannels)).get(jre.lang.JavaMath.d2i(this.n(1)));
                return this.inverted != this.matches((playback == null ? 0 : jre.lang.JavaNumber.toFloat(playback.player.getMediaTime()) /1000000.0), 2);
                }
                if (jcase_N118828 <= 54) {
                return this.inverted != this.matches(GDGlobals.pitch(this.game.soundChannels.get(jre.lang.JavaMath.d2i(this.n(1)))), 2);
                }
                if (jcase_N118828 <= 55) {
                this.game.stopSoundChannel(jre.lang.JavaMath.d2i(this.n(1)));
                return true;
                }
                if (jcase_N118828 <= 56) {
                this.game.stopMusicChannel(jre.lang.JavaMath.d2i(this.n(1)));
                return true;
                }
                if (jcase_N118828 <= 57) {
                this.game.unloadAllAudio(this.channels);
                return true;
                }
                if (jcase_N118828 <= 58) {
                return this.inverted != this.game.musicPlaying(jre.lang.JavaMath.d2i(this.n(1)));
                }
                if (jcase_N118828 <= 59) {
                return this.inverted != this.game.musicPaused(jre.lang.JavaMath.d2i(this.n(1)));
                }
                if (jcase_N118828 <= 60) {
                {
                    final channel : GDGlobals_Channel = this.game.soundChannels.get(jre.lang.JavaMath.d2i(this.n(1)));
                    return this.inverted != this.matches((channel == null ? 0 : channel.volume + channel.volumeFraction), 2);
                }
                }
                if (jcase_N118828 <= 61) {
                final music : GDGlobals_Channel = this.game.musicChannels.get(jre.lang.JavaMath.d2i(this.n(1)));
                return this.inverted != this.matches((music == null ? 0 : music.volume + music.volumeFraction), 2);
                }
                if (jcase_N118828 <= 62) {
                {
                    final created : Bool = GDDirectories.getInstance().makeDirectory(this.s(0));
                    if (!this.p(1).isEmpty()) {
                        this.variables.set(this.scene, this.p(1), (created ? GDDirectories.OK : GDDirectories.ERROR));
                    }
                    return created;
                }
                }
                if (jcase_N118828 <= 63) {
                GDScreenshot.getInstance().save(this.s(1));
                return true;
                }
                if (jcase_N118828 <= 64) {
                this.state.setLayerVisible(this.s(1), (this.type == "ShowLayer"));
                return true;
                }
                if (jcase_N118828 <= 65) {
                return this.inverted != this.state.layerVisible(this.s(1));
                }
                if (jcase_N118828 <= 66) {
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1));
                return true;
                }
                if (jcase_N118828 <= 67) {
                this.util.setAdaptResolution(("yes" == this.p(1)) || ("oui" == this.p(1)) || (this.p(1).toLowerCase() == "true"), (this.parameters.length >= 4 ? jre.lang.JavaMath.d2i(this.n(2)) : 0), (this.parameters.length >= 4 ? jre.lang.JavaMath.d2i(this.n(3)) : 0));
                return true;
                }
                if (jcase_N118828 <= 68) {
                this.util.setResizeMode(this.s(1));
                return true;
                }
                if (jcase_N118828 <= 69) {
                GDPointer.getInstance().setVisible(false);
                return true;
                }
                if (jcase_N118828 <= 70) {
                GDPointer.getInstance().setVisible(true);
                return true;
                }
                if (jcase_N118828 <= 71) {
                return this.inverted != this.util.mouseInsideCanvas();
                }
                if (jcase_N118828 <= 72) {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)), 3);
                }
                if (jcase_N118828 <= 73) {
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)), 3);
                }
                if (jcase_N118828 <= 74) {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)) + this.util.SceneWindowWidth(), 3);
                }
                if (jcase_N118828 <= 75) {
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)) + this.util.SceneWindowHeight(), 3);
                }
                if (jcase_N118828 <= 76) {
                return this.inverted != this.matches(this.state.cameraAngles.getOrDefault(this.s(3), 0.0), 1);
                }
                if (jcase_N118828 <= 77) {
                final angleLayer : String = this.s(3);
                final previousAngle : Float = jre.lang.JavaNumber.toFloat(this.state.cameraAngles.getOrDefault(angleLayer, 0.0));
                var angleValue : Float = this.n(2);
                switch (this.p(1)) {
                    case switchValue if (switchValue == "+"):
                        angleValue = previousAngle + angleValue;
                        
                    case switchValue if (switchValue == "-"):
                        angleValue = previousAngle - angleValue;
                        
                    case switchValue if (switchValue == "*"):
                        angleValue = previousAngle * angleValue;
                        
                    case switchValue if (switchValue == "/"):
                        if (angleValue == 0.0) {
                            return false;
                        }
                        angleValue = previousAngle / angleValue;
                        
                    case switchValue if (switchValue == "=" || switchValue == ""):
                        
                    default:
                        throw new IllegalArgumentException("Camera rotation operator " + this.p(1));
                }
                this.state.cameraAngles.put(angleLayer, angleValue);
                return true;
                }
                if (jcase_N118828 <= 78) {
                this.util.setResolution(jre.lang.JavaMath.d2i(this.n(1)), jre.lang.JavaMath.d2i(this.n(2)));
                return true;
                }
                if (jcase_N118828 <= 79) {
                return this.followGroup();
                }
                if (jcase_N118828 <= 80) {
                return this.copyView();
                }
                if (jcase_N118828 <= 81) {
                return this.travel(index, picked);
                }
                if (jcase_N118828 <= 82) {
                this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), jre.lang.JavaMath.roundD(1000.0 * this.n(5)));
                return true;
                }
                if (jcase_N118828 <= 83) {
                this.state.tweens.startCamera(this.state, this.s(1), this.s(4), this.n(2) - jre.lang.JavaNumber.toFloat(this.util.SceneWindowWidth()) /2.0, this.n(3) - jre.lang.JavaNumber.toFloat(this.util.SceneWindowHeight()) /2.0, this.s(6), jre.lang.JavaMath.roundD(this.n(5)));
                return true;
                }
                if (jcase_N118828 <= 84) {
                this.state.setCameraZoom(this.s(2), this.n(1));
                return true;
                }
                if (jcase_N118828 <= 85) {
                return this.moveCamera(true);
                }
                if (jcase_N118828 <= 86) {
                return this.moveCamera(false);
                }
                if (jcase_N118828 <= 87) {
                this.clampCamera();
                return true;
                }
                if (jcase_N118828 <= 88) {
                this.dragCamera();
                return true;
                }
                if (jcase_N118828 <= 89) {
                final channel : Int = jre.lang.JavaMath.d2i(this.n(1));
                if (channel >= 0) {
                    this.state.channel(this.game, channel, this.type, jre.lang.JavaMath.d2i(this.n(2)), this.n(3));
                }
                return true;
                }
                if (jcase_N118828 <= 90) {
                return this.inverted != this.matches(this.util.MouseX() + this.state.cameraX.getOrDefault(this.s(3), 0), 1);
                }
                if (jcase_N118828 <= 91) {
                return this.inverted != this.matches(this.util.MouseY() + this.state.cameraY.getOrDefault(this.s(3), 0), 1);
                }
                if (jcase_N118828 <= 92) {
                return this.inverted != this.game.soundPaused(jre.lang.JavaMath.d2i(this.n(1)));
                }
                if (jcase_N118828 <= 93) {
                return this.inverted != this.game.soundStopped(jre.lang.JavaMath.d2i(this.n(1)));
                }
                if (jcase_N118828 <= 94) {
                final soundIndex : Int = jre.lang.JavaMath.d2i(this.n(1));
                return this.inverted != (!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex));
                }
                if (jcase_N118828 <= 95) {
                if (StringTools.contains(name, "[")) {
                    final reference : String = this.structurePath(name);
                    final left : Float = (this.variables.has(this.scene, reference) ? jre.lang.JavaObject.doubleValue(((cast this.variables.get(this.scene, reference) : Dynamic))) : 0);
                    return this.inverted != this.matches(left, 1);
                }
                }
                if (jcase_N118828 <= 96) {
                return this.inverted != this.matches(this.number(name), 1);
                }
                if (jcase_N118828 <= 97) {
                final stringField : String = (StringTools.contains(name, "].") ? this.structurePath(name) : name);
                final stringOwner : Any = this.owner(stringField);
                final currentText : String = (this.variables.has(stringOwner, stringField) ? Std.string(this.variables.get(stringOwner, stringField)) : "");
                return this.inverted != GDInstructionOperands.compare(Reflect.compare(currentText, this.s(2)), this.p(1), 0);
                }
                if (jcase_N118828 <= 98) {
                this.variables.set(this.owner(name), (StringTools.contains(name, "].") ? this.structurePath(name) : name), this.s(2));
                return true;
                }
                if (jcase_N118828 <= 99) {
                final serialized : String = this.s(0);
                if ((serialized.length == 0)) {
                    return false;
                }
                final parsed : JSONObject = new JSONObject(serialized);
                final destinationPath : String = this.p(1);
                final destinationOwner : Any = ((this.type == "JSONToVariableStructure2") ? this.scene : this.game);
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed);
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed));
                }
                return true;
                }
                if (jcase_N118828 <= 100) {
                final globalTextPath : String = this.structurePath(name);
                final fieldDot : Int = globalTextPath.indexOf(String.fromCharCode(".".code));
                final rootField : String = (fieldDot > 0 ? globalTextPath.substring(0, fieldDot) : globalTextPath);
                if (this.game.implicitStructureStrings.containsKey(globalTextPath) || !this.variables.has(this.game, rootField)) {
                    this.game.implicitStructureStrings.put(globalTextPath, this.s(2));
                    return true;
                }
                this.variables.set(this.game, globalTextPath, this.s(2));
                return true;
                }
                if (jcase_N118828 <= 101) {
                this.variables.set(this.game, name, this.adjusted(this.numericVariable(this.game, name), 1));
                return true;
                }
                if (jcase_N118828 <= 102) {
                final textPath : String = this.structurePath(name);
                final textPrefix : String = (("+" == this.p(1)) && this.variables.has(this.scene, textPath) ? Std.string(this.variables.get(this.scene, textPath)) : "");
                this.variables.set(this.scene, textPath, textPrefix + this.s(2));
                return true;
                }
                if (jcase_N118828 <= 103) {
                final numericPath : String = this.structurePath(name);
                final next : Float = this.n(2);
                final accumulate : Bool = this.p(2).contains("TimeDelta(") && (("+" == this.p(1)) || ("-" == this.p(1)));
                final stored : Float = (("=" == this.p(1)) || !this.variables.has(this.scene, numericPath) ? 0 : jre.lang.JavaObject.doubleValue(((cast this.variables.get(this.scene, numericPath) : Dynamic))));
                final prior : Float = (accumulate ? stored + this.state.sceneFractions.getOrDefault(numericPath, 0.0) : stored);
                var result : Float = 0.0;
                switch (this.p(1)) {
                    case switchValue if (switchValue == "+"):
                        result = prior + next;
                        
                    case switchValue if (switchValue == "-"):
                        result = prior - next;
                        
                    case switchValue if (switchValue == "*"):
                        result = prior * next;
                        
                    case switchValue if (switchValue == "/"):
                        result = prior / next;
                        
                    default:
                        result = next;
                }
                this.variables.set(this.scene, numericPath, result);
                if (this.p(2).contains(".DraggableSliderControl::") || (("=" == this.p(1)) && (this.p(2).contains("/") || this.p(2).contains("ExtendedMath::")) && result != jre.lang.JavaMath.rint(result))) {
                    this.state.sliderNumbers.put(numericPath, result);
                } else {
                    this.state.sliderNumbers.remove(numericPath);
                }
                if (accumulate) {
                    final written : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast this.variables.get(this.scene, numericPath) : Dynamic))));
                    this.state.sceneFractions.put(numericPath, result - written);
                } else {
                    this.state.sceneFractions.remove(numericPath);
                }
                return true;
                }
                if (jcase_N118828 <= 104) {
                if (StringTools.contains(name, "].") && name.indexOf(String.fromCharCode("[".code)) > 0) {
                    final field : String = this.structurePath(name);
                    final root : Any = this.owner(field);
                    final priorChildValue : Float = (("=" == this.p(1)) ? 0 : this.numericVariable(root, field));
                    this.variables.set(root, field, this.adjusted_double_int(priorChildValue, 1));
                    return true;
                }
                if ((StringTools.contains(name, ".") && !StringTools.startsWith(name, "this.") && this.variables.has(this.owner(name), name.substring(0, name.indexOf(String.fromCharCode(".".code))))) || (name.indexOf(String.fromCharCode("[".code)) > 0 && StringTools.endsWith(name, "]") && this.variables.has(this.owner(name), name.substring(0, name.indexOf(String.fromCharCode("[".code)))))) {
                    final path : String = this.structurePath(name);
                    final variableOwner : Any = this.owner(path);
                    final oldValue : Float = (("=" == this.p(1)) ? 0 : this.numericVariable(variableOwner, path));
                    this.variables.set(variableOwner, path, this.adjusted_double_int(oldValue, 1));
                    return true;
                }
                if (("=" == this.p(1)) && this.variables.has(this.owner(name), name)) {
                    this.variables.set(this.owner(name), name, this.n(2));
                    return true;
                }
                final previous : Float = jre.lang.JavaNumber.toFloat(this.state.eventNumbers.getOrDefault(name, 0.0));
                final operand : Float = this.n(2);
                switch (this.p(1)) {
                    case switchValue if (switchValue == "+"):
                        this.state.eventNumbers.put(name, previous + operand);
                        
                    case switchValue if (switchValue == "-"):
                        this.state.eventNumbers.put(name, previous - operand);
                        
                    case switchValue if (switchValue == "*"):
                        this.state.eventNumbers.put(name, previous * operand);
                        
                    case switchValue if (switchValue == "/"):
                        this.state.eventNumbers.put(name, previous / operand);
                        
                    default:
                        this.state.eventNumbers.put(name, operand);
                }
                return true;
                }
                if (jcase_N118828 <= 105) {
                return this.inverted != this.state.pinching();
                }
                if (jcase_N118828 <= 106) {
                final horizontal : Bool = (this.type == "TouchX");
                return this.inverted != this.matches(this.state.touchCoordinate(jre.lang.JavaMath.d2i(this.n(1)), horizontal) + ((horizontal ? this.state.cameraLeft(this.s(4)) : this.state.cameraTop(this.s(4)))), 2);
                }
                if (jcase_N118828 <= 107) {
                return this.inverted != this.state.ended(jre.lang.JavaMath.d2i(this.n(1)));
                }
                if (jcase_N118828 <= 108) {
                final touchScreenFactory : TouchScreenFactory = TouchScreenFactory.getInstance();
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || touchScreenFactory.getTouchScreenType() != TouchScreenTypesFactory.getInstance().NOTOUCH));
                }
                if (jcase_N118828 <= 109) {
                return this.inverted;
                }
                if (jcase_N118828 <= 110) {
                return this.inverted != this.state.anyKeyReleased();
                }
                if (jcase_N118828 <= 111) {
                this.state.voiceRecognition.listen(this.s(1));
                return true;
                }
                if (jcase_N118828 <= 112) {
                return this.inverted != this.state.voiceRecognition.success();
                }
                if (jcase_N118828 <= 113) {
                return this.inverted != this.state.voiceRecognition.failed();
                }
                if (jcase_N118828 <= 114) {
                return this.inverted != this.state.buttonHeld(jre.lang.JavaMath.d2i(this.n(1)), "");
                }
                if (jcase_N118828 <= 115) {
                return this.inverted != this.state.buttonReleased(jre.lang.JavaMath.d2i(this.n(1)), this.s(2));
                }
                if (jcase_N118828 <= 116) {
                return this.inverted != GDInstructionOperands.compare(this.state.touchStick(jre.lang.JavaMath.d2i(this.n(3)), this.s(4), StringTools.endsWith(this.type, "StickAngle")), this.p(1), this.n(2));
                }
                if (jcase_N118828 <= 117) {
                return this.inverted != GDInstructionOperands.compare(this.state.stick(jre.lang.JavaMath.d2i(this.n(3)), this.s(4), false), this.p(1), this.n(2));
                }
                if (jcase_N118828 <= 118) {
                return this.inverted != this.state.gamepadJustPressed(jre.lang.JavaMath.d2i(this.n(1)), this.s(2));
                }
                if (jcase_N118828 <= 119) {
                return this.inverted != this.state.anyGamepadButtonReleased(jre.lang.JavaMath.d2i(this.n(1)));
                }
                if (jcase_N118828 <= 120) {
                return this.inverted != this.state.touchBeganOnSide(("Left".toLowerCase() == this.s(2).toLowerCase()), this.util.SceneWindowWidth());
                }
                if (jcase_N118828 <= 121) {
                {
                    final end : Int = this.parameters.length - 1;
                    final animationIndex : Int = jre.lang.Integer.parseInt(this.p(end));
                    this.collect(this.p(1), this.selection);
                    for (jforeachN142859 in jre.lang.JavaIterable.of(this.selection)) {
                        var player : GDGameLayer = jforeachN142859;
                        if (!this.state.platforms.grounded(player) || !jre.lang.JavaObject.equals(this.p(animationIndex), player.gdObject.getAnimationFromIndex(player.gdObject.animation))) {
                            continue;
                        }
                        final frame : Int = player.getIndexedAnimationInterface().getFrame();
                        for (i in animationIndex + 1...end) {
                            if (jre.lang.JavaNumber.promoted(frame == jre.lang.Integer.parseInt(this.p(i)))) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
                }
                if (jcase_N118828 <= 122) {
                this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY());
                return true;
                }
                if (jcase_N118828 <= 123) {
                this.state.relativePointer.exit();
                return true;
                }
                if (jcase_N118828 <= 124) {
                return this.inverted;
                }
                if (jcase_N118828 <= 125) {
                return !this.inverted;
                }
                if (jcase_N118828 <= 126) {
                return this.inverted != this.state.relativePointer.active();
                }
                if (jcase_N118828 <= 127) {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                return this.inverted != (this.state.relativePointer.dx != 0 || this.state.relativePointer.dy != 0);
                }
                if (jcase_N118828 <= 128) {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                return this.inverted != this.matches((StringTools.endsWith(this.type, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), 1);
                }
                if (jcase_N118828 <= 129) {
                return this.inverted != this.matches(this.state.relativePointer.touchSpeed, 1);
                }
                if (jcase_N118828 <= 130) {
                this.state.relativePointer.dx = this.adjusted(this.state.relativePointer.dx, 1);
                return true;
                }
                if (jcase_N118828 <= 131) {
                this.state.relativePointer.dy = this.adjusted(this.state.relativePointer.dy, 1);
                return true;
                }
                if (jcase_N118828 <= 132) {
                this.state.relativePointer.touchSpeed = this.adjusted(this.state.relativePointer.touchSpeed, 1);
                return true;
                }
                if (jcase_N118828 <= 133) {
                return this.inverted != this.state.cursorMoving(this.util.MouseX(), this.util.MouseY());
                }
                if (jcase_N118828 <= 134) {
                return this.inverted != this.state.cursorStill(this.util.MouseX(), this.util.MouseY(), this.n(1));
                }
                if (jcase_N118828 <= 135) {
                return this.inverted != !this.state.gamepadType(jre.lang.JavaMath.d2i(this.n(1))).isEmpty();
                }
                if (jcase_N118828 <= 136) {
                {
                    final controllerPlayer : Float = this.n(1);
                    final controllerType : String = this.s(2);
                    if (controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != jre.lang.JavaMath.d2i(controllerPlayer) || (controllerType.length == 0)) {
                        return this.inverted;
                    }
                    final controllerName : String = this.state.gamepadType(jre.lang.JavaMath.d2i(controllerPlayer));
                    final length : Int = controllerType.length;
                    for (offset in 0...Std.int(controllerName.length - length) + 1) {
                        if (controllerName.regionMatches(true, offset, controllerType, 0, length)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                }
                if (jcase_N118828 <= 137) {
                return this.inverted != this.state.held(this.s(3));
                }
                if (jcase_N118828 <= 138) {
                if (this.state.gamepadCount() > 0) {
                    return this.inverted != this.state.buttonHeld(jre.lang.JavaMath.d2i(this.n(1)), this.s(2));
                }
                return this.inverted != this.state.held(this.s(2));
                }
                if (jcase_N118828 <= 139) {
                return this.inverted != this.state.held(this.s(2));
                }
                if (jcase_N118828 <= 140) {
                return this.inverted != this.state.justPressed("Escape");
                }
                if (jcase_N118828 <= 141) {
                return this.inverted != this.state.held(this.s(1));
                }
                if (jcase_N118828 <= 142) {
                this.state.vibration.start(jre.lang.JavaMath.d2i(this.n(0)));
                return true;
                }
                if (jcase_N118828 <= 143) {
                this.state.vibration.startPattern(this.s(0));
                return true;
                }
                if (jcase_N118828 <= 144) {
                this.state.saves.configure(this.p(1), ("yes".toLowerCase() == this.p(2).toLowerCase()) || (this.p(2).toLowerCase() == "true"), this.s(3));
                return true;
                }
                if (jcase_N118828 <= 145) {
                return this.inverted != this.state.saves.completed(StringTools.startsWith(this.type, "SaveState::Save"), StringTools.endsWith(this.type, "Succeeded"), this.state.frameIndex());
                }
                if (jcase_N118828 <= 146) {
                return this.inverted != this.matches(this.state.saves.elapsed(StringTools.endsWith(this.type, "Save"), this.state.sceneTime()), 1);
                }
                if (jcase_N118828 <= 147) {
                this.state.listenForOrientation(true);
                return true;
                }
                if (jcase_N118828 <= 148) {
                this.state.listenForOrientation(false);
                return true;
                }
                if (jcase_N118828 <= 149) {
                return this.inverted != this.state.orientationActive();
                }
                if (jcase_N118828 <= 150) {
                this.state.vibration.stop();
                return true;
                }
                if (jcase_N118828 <= 151) {
                this.state.resetTimer(this.s(1));
                return true;
                }
                if (jcase_N118828 <= 152) {
                {
                    final requireHit : Bool = (this.type == "AnyCollisionPoint");
                    final pointX : Float = this.n(1);
                    final pointY : Float = this.n(2);
                    this.collect(name, this.selection);
                    for (jforeachN146948 in jre.lang.JavaIterable.of(this.selection)) {
                        var candidate : GDGameLayer = jforeachN146948;
                        if (!candidate.isDestroyed() && this.state.platforms.contains(candidate, (jre.lang.JavaMath.roundD(pointX + jre.lang.JavaNumber.promoted(this.originX* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(candidate.gdObject.scaleX))))).low, (jre.lang.JavaMath.roundD(pointY + jre.lang.JavaNumber.promoted(this.originY* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(candidate.gdObject.scaleY))))).low)) {
                            return this.inverted != requireHit;
                        }
                    }
                    return this.inverted == requireHit;
                }
                }
                if (jcase_N118828 <= 153) {
                final matchRequired : Bool = (this.type == "CursorOnAny");
                final visibleOnly : Bool = (this.type == "NoCursorOnVisibleObject");
                this.collect(name, this.selection);
                for (jforeachN147522 in jre.lang.JavaIterable.of(this.selection)) {
                    var candidate : GDGameLayer = jforeachN147522;
                    if (visibleOnly && !candidate.isVisible()) {
                        continue;
                    }
                    if (!candidate.isDestroyed() && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                        return this.inverted != matchRequired;
                    }
                }
                return this.inverted == matchRequired;
                }
                if (jcase_N118828 <= 154) {
                this.collect(name, this.selection);
                var joystickPressed : Bool = false;
                for (jforeachN147876 in jre.lang.JavaIterable.of(this.selection)) {
                    var joystick : GDGameLayer = jforeachN147876;
                    if (this.state.pressing(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                }
                return this.inverted != ((("NoJoystickPressed" == this.type) ? !joystickPressed : joystickPressed));
                }
                if (jcase_N118828 <= 155) {
                return this.inverted != this.state.pointerDown(this.s(1));
                }
                if (jcase_N118828 <= 156) {
                this.state.swipe.enabled = (this.p(1).toLowerCase() == "true");
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active = false;
                }
                return true;
                }
                if (jcase_N118828 <= 157) {
                this.state.swipe.layer = this.s(2);
                return true;
                }
                if (jcase_N118828 <= 158) {
                this.collect(this.p(1), this.selection);
                if (this.state.swipe.active) {
                    for (jforeachN148526 in jre.lang.JavaIterable.of(this.selection)) {
                        var painter : GDGameLayer = jforeachN148526;
                        if (Std.isOfType(painter.primitiveDrawing, GDPrimitiveDrawing)) {
                            final swipe : GDInstructionState_Swipe = this.state.swipe;
                            ((cast painter.primitiveDrawing : GDPrimitiveDrawing)).draw(false, swipe.x - painter.getXP(), swipe.y - painter.getYP(), swipe.lastX - painter.getXP(), swipe.lastY - painter.getYP(), jre.lang.JavaMath.d2i(this.n(2)));
                        }
                    }
                }
                return true;
                }
                if (jcase_N118828 <= 159) {
                return this.inverted != this.state.swipe.active;
                }
                if (jcase_N118828 <= 160) {
                return this.inverted != (jre.lang.JavaNumber.promoted(this.state.frameIndex() == this.state.swipe.endFrame));
                }
                if (jcase_N118828 <= 161) {
                return this.inverted != this.state.swipe.direction(this.s(1));
                }
                if (jcase_N118828 <= 162) {
                return this.inverted != this.matches(this.state.swipe.value(this.type, this.state.sceneTime()), 1);
                }
                if (jcase_N118828 <= 163) {
                return this.inverted != this.state.anyKeyPressed();
                }
                if (jcase_N118828 <= 164) {
                return this.inverted != this.matches(this.countInstances(name, this.instanceFilters.length > 0), 1);
                }
                if (jcase_N118828 <= 165) {
                return this.inverted != this.state.justReleased(this.s(1));
                }
                if (jcase_N118828 <= 166) {
                return this.inverted != this.state.pointerReleased(this.s(1));
                }
                if (jcase_N118828 <= 167) {
                this.state.physics().changeGravityY(this);
                return true;
                }
                if (jcase_N118828 <= 168) {
                return this.inverted != (this.state.physics().jointValue(this.type.substring("Physics2::".length), jre.lang.JavaMath.d2i(this.n(2))) != 0);
                }
                if (jcase_N118828 <= 169) {
                this.state.physics().adjustJoint(this.type, this);
                return true;
                }
                if (jcase_N118828 <= 170) {
                this.state.physics().gravity(this.n(2), this.n(3));
                return true;
                }
                if (jcase_N118828 <= 171) {
                this.state.physics().timeScale(this.n(2));
                return true;
                }
                if (jcase_N118828 <= 172) {
                return this.inverted != this.matches(this.state.physics().reactionForce(jre.lang.JavaMath.d2i(this.n(2))), 3);
                }
                if (jcase_N118828 <= 173) {
                this.state.physics().target(jre.lang.JavaMath.d2i(this.n(2)), this.n(3), this.n(4));
                return true;
                }
                if (jcase_N118828 <= 174) {
                this.state.physics().remove(jre.lang.JavaMath.d2i(this.n(2)));
                return true;
                }
                if (jcase_N118828 <= 175) {
                return this.inverted != this.state.touchStarted;
                }
                if (jcase_N118828 <= 176) {
                return this.inverted != this.state.justPressed(this.s(1));
                }
                if (jcase_N118828 <= 177) {
                if (StringTools.contains(name, ".")) {
                    final booleanOwner : Any = this.owner(name);
                    final current : Bool = this.variables.has(booleanOwner, name) && jre.lang.JavaObject.equals(true, this.variables.get(booleanOwner, name));
                    this.variables.set(booleanOwner, name, this.flag(current));
                    return true;
                }
                this.state.eventNumbers.put(name, (this.flag(this.state.eventNumbers.getOrDefault(name, 0.0) != 0) ? 1.0 : 0.0));
                return true;
                }
                if (jcase_N118828 <= 178) {
                if (StringTools.contains(name, ".")) {
                    final booleanOwner : Any = this.owner(name);
                    final current : Bool = this.variables.has(booleanOwner, name) && jre.lang.JavaObject.equals(true, this.variables.get(booleanOwner, name));
                    return this.inverted != (jre.lang.JavaNumber.promoted(current == (this.p(1).toLowerCase() == "true")));
                }
                return this.inverted != (jre.lang.JavaNumber.promoted((this.state.eventNumbers.getOrDefault(name, 0.0) != 0) == (this.p(1).toLowerCase() == "true")));
                }
                if (jcase_N118828 <= 179) {
                {
                    final variable : String = this.structurePath(name);
                    final value : String = (this.variables.has(this.game, variable) ? Std.string(this.variables.get(this.game, variable)) : this.game.implicitStructureStrings.getOrDefault(variable, ""));
                    return this.inverted != GDInstructionOperands.compare(Reflect.compare(value, this.s(2)), this.p(1), 0);
                }
                }
                if (jcase_N118828 <= 180) {
                if (StringTools.endsWith(name, ".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(name.substring(0, name.length - ".ObjectName()".length), this.selection);
                    for (jforeachN152333 in jre.lang.JavaIterable.of(this.selection)) {
                        var candidate : GDGameLayer = jforeachN152333;
                        if ((this.state.pressing(candidate) || this.state.clicked(candidate)) && GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(candidate.gdObject.name, this.s(2)), this.p(1), 0)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                return this.inverted != GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(this.s(0), this.s(2)), this.p(1), 0);
                }
                if (jcase_N118828 <= 181) {
                return this.inverted != this.state.timerPaused(this.s(1));
                }
                if (jcase_N118828 <= 182) {
                this.state.pauseTimer(this.s(1), true);
                return true;
                }
                if (jcase_N118828 <= 183) {
                this.state.pauseTimer(this.s(1), false);
                return true;
                }
                if (jcase_N118828 <= 184) {
                return this.inverted != this.state.repeatEvery(this.s(1), this.n(2));
                }
                if (jcase_N118828 <= 185) {
                return this.inverted != (jre.lang.JavaNumber.promoted(this.state.timerSeconds(this.s(2)) >= this.n(1)));
                }
                if (jcase_N118828 <= 186) {
                return this.inverted != this.state.justReleased(this.s(1));
                }
                if (jcase_N118828 <= 187) {
                return this.inverted != this.matches(this.state.timerSeconds(this.s(1)), 2);
                }
                if (jcase_N118828 <= 188) {
                final item : String = this.s(2);
                final itemCount : String = "Inventories." + this.s(1) + "." + item + ".Count";
                return this.inverted != (!(item.length == 0) && this.variables.has(this.scene, itemCount) && jre.lang.JavaObject.doubleValue(((cast this.variables.get(this.scene, itemCount) : Dynamic))) > 0);
                }
                if (jcase_N118828 <= 189) {
                return this.behaviorExpressions.get(this.type).processExtensionParams(haxe.ds.Vector.fromArrayCopy((["", this.s(1), this.s(2)] : Array<Any>)), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0.0]));
                }
                if (jcase_N118828 <= 190) {
                {
                    final first : Int = ((this.type == "Sticker::IsStuck") ? 1 : 0);
                    this.collect(this.p(first), this.selection);
                    final parents : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(first + 2), parents);
                    if (this.resultNode >= 0) {
                        final matches : GDInstanceSelection = this.state.picks(this.resultNode);
                        matches.reset();
                        var found : Bool = false;
                        for (jforeachN154237 in jre.lang.JavaIterable.of(this.selection)) {
                            var child : GDGameLayer = jforeachN154237;
                            matches.consider(child);
                            var attached : Bool = false;
                            for (jforeachN154303 in jre.lang.JavaIterable.of(parents)) {
                                var parent : GDGameLayer = jforeachN154303;
                                if (this.state.attached(child, parent)) {
                                    attached = true;
                                    break;
                                }
                            }
                            if (attached != this.inverted) {
                                matches.include(child);
                                found = true;
                            }
                        }
                        return found;
                    }
                    for (jforeachN154571 in jre.lang.JavaIterable.of(this.selection)) {
                        var child : GDGameLayer = jforeachN154571;
                        for (jforeachN154579 in jre.lang.JavaIterable.of(parents)) {
                            var parent : GDGameLayer = jforeachN154579;
                            if (this.state.attached(child, parent)) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
                }
                if (jcase_N118828 <= 191) {
                if (this.distanceTargets) {
                    return this.selectDistanceTargets();
                }
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked);
                }
                this.collect(name, this.selection);
                final destinationsForDistance : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(1), destinationsForDistance);
                final distanceLimit : Float = this.n(2);
                for (jforeachN155072 in jre.lang.JavaIterable.of(this.selection)) {
                    var from : GDGameLayer = jforeachN155072;
                    if (from.isDestroyed()) {
                        continue;
                    }
                    for (jforeachN155110 in jre.lang.JavaIterable.of(destinationsForDistance)) {
                        var to : GDGameLayer = jforeachN155110;
                        if (from == to || to.isDestroyed()) {
                            continue;
                        }
                        final dx : Float = to.gdObject.CenterX() - from.gdObject.CenterX();
                        final dy : Float = to.gdObject.CenterY() - from.gdObject.CenterY();
                        if (this.inverted != (Math.sqrt(dx * dx + dy * dy) < distanceLimit)) {
                            this.pick(picked, from);
                            return true;
                        }
                    }
                }
                return false;
                }
                if (jcase_N118828 <= 192) {
                return this.inverted != GDLinkedGrid.pathAction(this, this.type.substring(this.type.lastIndexOf("::") + 2));
                }
                if (jcase_N118828 <= 193) {
                return this.canReach(picked);
                }
                if (jcase_N118828 <= 194) {
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, (this.type == "LinkTools::CanReachWithMaxWeight"));
                }
                if (jcase_N118828 <= 195) {
                return GDLinkedGrid.snap(this);
                }
                if (jcase_N118828 <= 196) {
                return GDLinkedGrid.linkIsometric(this);
                }
                if (jcase_N118828 <= 197) {
                return this.calculateGridNeighbors();
                }
                if (jcase_N118828 <= 198) {
                return this.linkHexagonalNeighbors(picked);
                }
                if (jcase_N118828 <= 199) {
                this.collect(this.p(1), this.selection);
                final sources : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), sources);
                if (!sources.isEmpty() && picked.length > 0) {
                    final source : GDGameLayer = this.sourceLayer(sources);
                    sources.clear();
                    sources.add(source);
                }
                final linked : GDInstanceSelection = this.state.picks(this.resultNode);
                linked.reset();
                var foundLink : Bool = false;
                for (jforeachN156508 in jre.lang.JavaIterable.of(this.selection)) {
                    var candidate : GDGameLayer = jforeachN156508;
                    linked.consider(candidate);
                    for (jforeachN156547 in jre.lang.JavaIterable.of(sources)) {
                        var source : GDGameLayer = jforeachN156547;
                        if (candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate)) {
                            linked.include(candidate);
                            if (!foundLink) {
                                this.pick(picked, candidate);
                            }
                            foundLink = true;
                            break;
                        }
                    }
                }
                return this.inverted != foundLink;
                }
                if (jcase_N118828 <= 200) {
                this.collect(this.p(1), this.selection);
                final linkedPartners : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), linkedPartners);
                for (jforeachN157033 in jre.lang.JavaIterable.of(this.selection)) {
                    var source : GDGameLayer = jforeachN157033;
                    for (jforeachN157041 in jre.lang.JavaIterable.of(linkedPartners)) {
                        var partner : GDGameLayer = jforeachN157041;
                        source.linkedGDGameLayerList.remove(partner);
                        partner.linkedGDGameLayerList.remove(source);
                    }
                }
                return true;
                }
                if (jcase_N118828 <= 201) {
                this.collect(this.p(1), this.selection);
                for (jforeachN157283 in jre.lang.JavaIterable.of(picked)) {
                    var selectedOwner : GDGameLayer = jforeachN157283;
                    if (selectedOwner != null && this.selection.contains(selectedOwner)) {
                        this.selection.clear();
                        this.selection.add(selectedOwner);
                        break;
                    }
                }
                for (jforeachN157454 in jre.lang.JavaIterable.of(this.selection)) {
                    var linkedOwner : GDGameLayer = jforeachN157454;
                    GDInstruction.unlinkAll(linkedOwner);
                }
                return true;
                }
                if (jcase_N118828 <= 202) {
                return this.followRectangleBorder(picked);
                }
                if (jcase_N118828 <= 203) {
                this.collect(this.p(1), this.selection);
                if (this.createdOrbitTarget && this.selection.size() > 1) {
                    this.selection.subList(0, this.selection.size() - 1).clear();
                }
                final partners : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), partners);
                if (this.instanceFilters.length > 0 && picked.length == 1) {
                    GDInstruction.restrictLinkSource(this.selection, picked[0]);
                    GDInstruction.restrictLinkSource(partners, picked[0]);
                }
                if (jre.lang.JavaNumber.promoted(this.nearestNode >= 0) && this.state.nearestByNode.containsKey(this.nearestNode)) {
                    final nearest : GDGameLayer = this.state.nearestByNode.get(this.nearestNode);
                    if (this.selection.contains(nearest)) {
                        this.selection.clear();
                        this.selection.add(nearest);
                    }
                    if (partners.contains(nearest)) {
                        partners.clear();
                        partners.add(nearest);
                    }
                }
                for (jforeachN158396 in jre.lang.JavaIterable.of(this.selection)) {
                    var first : GDGameLayer = jforeachN158396;
                    for (jforeachN158404 in jre.lang.JavaIterable.of(partners)) {
                        var second : GDGameLayer = jforeachN158404;
                        GDInstruction.link(first, second);
                    }
                }
                return true;
                }
                if (jcase_N118828 <= 204) {
                return this.objects(this.p(1), index, picked);
                }
                if (jcase_N118828 <= 205) {
                return this.objects((this.p(1).isEmpty() ? name : this.p(1)), index, picked);
                }
                if (jcase_N118828 <= 206) {
                return this.objects(this.p(3), index, picked);
                }
                if (jcase_N118828 <= 207) {
                return this.objects(this.p(1), index, picked);
                }
                if (jcase_N118828 <= 208) {
                this.collect((this.p(1).isEmpty() ? name : this.p(1)), this.selection);
                return !this.inverted;
                }
                if (jcase_N118828 <= 209) {
                return this.inverted != this.castViewRay(picked);
                }
                if (jcase_N118828 <= 210) {
                return this.inverted != this.matches(this.countInstances(this.p(1), false), 2);
                }
                if (jcase_N118828 <= 211) {
                return this.inverted != this.matches(this.n(0), 1);
                }
                if (jcase_N118828 <= 212) {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return false;
                    }
                    final sprites : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(2), sprites);
                    if (sprites.isEmpty()) {
                        return false;
                    }
                    final target : GDGameLayer = (this.createdOrbitTarget ? sprites.get(sprites.size() - 1) : this.sourceLayer(sprites));
                    return this.state.renderStroke(this.sourceLayer(this.selection), target);
                }
                }
                if (jcase_N118828 <= 213) {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    final canvas : GDGameLayer = this.pickedViewLayer();
                    if (jre.lang.JavaNumber.promoted(canvas.renderView == GDRenderView.EMPTY)) {
                        canvas.renderView = new GDRenderView();
                    }
                    canvas.renderView.showProject(this.s(2), jre.lang.JavaMath.d2i(this.n(3)), jre.lang.JavaMath.d2i(this.n(4)));
                    return true;
                }
                }
                if (jcase_N118828 <= 214) {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    final target : GDGameLayer = this.pickedViewLayer();
                    if (jre.lang.JavaNumber.promoted(target.renderView == GDRenderView.EMPTY)) {
                        target.renderView = new GDRenderView();
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2));
                    return true;
                }
                }
                if (jcase_N118828 <= 215) {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    final focus : GDObject = this.pickedViewLayer().gdObject;
                    final camera : String = this.s(6);
                    final width : Int = this.util.SceneWindowWidth();
                    final height : Int = this.util.SceneWindowHeight();
                    final left : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.max(jre.lang.JavaMath.d2i(this.n(2)), jre.lang.JavaMath.min(jre.lang.JavaMath.d2i(this.n(4)) - width, focus.X() + jre.lang.JavaNumber.divide((focus.width - width), 2))));
                    final top : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.max(jre.lang.JavaMath.d2i(this.n(3)), jre.lang.JavaMath.min(jre.lang.JavaMath.d2i(this.n(5)) - height, focus.Y() + jre.lang.JavaNumber.divide((focus.height - height), 2))));
                    this.state.centerWorldView(camera, left, top);
                    return true;
                }
                }
                if (jcase_N118828 <= 216) {
                this.collect(this.p(1), this.selection);
                if (!this.selection.isEmpty()) {
                    final focus : GDObject = this.selection.get(0).gdObject;
                    final camera : String = this.s(3);
                    final left : Int = jre.lang.JavaNumber.toInt(focus.X() + jre.lang.JavaNumber.divide(focus.width, 2) - jre.lang.JavaNumber.divide(this.util.SceneWindowWidth(), 2));
                    final top : Int = jre.lang.JavaNumber.toInt(focus.Y() + jre.lang.JavaNumber.divide(focus.height, 2) - jre.lang.JavaNumber.divide(this.util.SceneWindowHeight(), 2));
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top);
                        return true;
                    }
                    final physicsTarget : Bool = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center");
                    if (physicsTarget && (("yes".toLowerCase() == this.p(2).toLowerCase()) || ("true".toLowerCase() == this.p(2).toLowerCase()))) {
                        this.state.physics().followCamera(camera, this.selection.get(0));
                    }
                    if (this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies() || this.state.topDown.usesGrid(this.selection.get(0)) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top);
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top);
                    }
                }
                return true;
                }
                if (jcase_N118828 <= 217) {
                return this.inverted != this.state.resumed;
                }
                if (jcase_N118828 <= 218) {
                final sign : Int = (("-" == this.p(1)) ? -1 : 1);
                if (("=" == this.p(1))) {
                    this.state.cameraPitch = 0;
                    this.state.cameraYaw = 0;
                }
                if (!this.p(2).isEmpty()) {
                    jre.lang.JavaField.op(this.state.cameraPitch += sign * this.n(2));
                }
                if (!this.p(3).isEmpty()) {
                    jre.lang.JavaField.op(this.state.cameraYaw += sign * this.n(3));
                }
                return true;
                }
                if (jcase_N118828 <= 219) {
                final scale : Float = this.n(1);
                if (scale >= 0.0 && Math.isFinite(scale)) {
                    this.state.timeScale = scale;
                }
                return true;
                }
                if (jcase_N118828 <= 220) {
                final layerScale : Float = this.n(2);
                if (layerScale >= 0.0 && Math.isFinite(layerScale)) {
                    this.state.layerTimeScale.put(this.s(1), layerScale);
                }
                return true;
                }
                if (jcase_N118828 <= 221) {
                return this.inverted != this.matches(this.state.timeScale, 1);
                }
                if (jcase_N118828 <= 222) {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(3)) + jre.lang.JavaNumber.toFloat(this.util.SceneWindowWidth()) /2.0, 1);
                }
                if (jcase_N118828 <= 223) {
                return this.inverted != this.matches(this.state.cameraTop(this.s(3)) + jre.lang.JavaNumber.toFloat(this.util.SceneWindowHeight()) /2.0, 1);
                }
                if (jcase_N118828 <= 224) {
                return this.inverted != this.matches(this.state.layerTimeScale.getOrDefault(this.s(1), 1.0), 2);
                }
                if (jcase_N118828 <= 225) {
                return this.objects(name, index, picked);
                }
            } while (false);
            throw new jre.lang.IllegalStateException("unreachable");
        }
    }

    private final numberFilters : ArrayList<haxe.ds.Vector<String>>;
    public function withNumberFilter(name : String, operator_ : String, value : String, inverted : Bool) : GDInstruction {
        this.numberFilters.add(haxe.ds.Vector.fromArrayCopy(([name, operator_, value, Std.string(inverted)] : Array<String>)));
        return this;
    }

    // throws Exception
    private function matchesNumbers(anyType : GDObject) : Bool {
        for (jforeachN164062 in jre.lang.JavaIterable.of(this.numberFilters)) {
            var filter : haxe.ds.Vector<String> = jforeachN164062;
            final value : Float = jre.lang.JavaNumber.toFloat(this.numericVariable(anyType, filter[0]));
            if (jre.lang.JavaNumber.promoted((filter[3].toLowerCase() == "true") == GDInstructionOperands.compare(value, filter[1], this.number(filter[2])))) {
                return false;
            }
        }
        return true;
    }

    private final stringFilters : ArrayList<haxe.ds.Vector<String>>;
    public function withStringFilter(name : String, operator_ : String, text : String, inverted : Bool) : GDInstruction {
        this.stringFilters.add(haxe.ds.Vector.fromArrayCopy(([name, operator_, text, Std.string(inverted)] : Array<String>)));
        return this;
    }

    private final captionFilters : ArrayList<haxe.ds.Vector<String>>;
    public function withCaptionFilter(operator_ : String, text : String, inverted : Bool) : GDInstruction {
        this.captionFilters.add(haxe.ds.Vector.fromArrayCopy(([operator_, text, Std.string(inverted)] : Array<String>)));
        return this;
    }

    // throws Exception
    private function matchesCaptions(layer : GDGameLayer) : Bool {
        for (jforeachN164955 in jre.lang.JavaIterable.of(this.captionFilters)) {
            var filter : haxe.ds.Vector<String> = jforeachN164955;
            final comparison : Int = jre.lang.JavaObject.compareTo(layer.Text(), this.text(filter[1]));
            if (jre.lang.JavaNumber.promoted((filter[2].toLowerCase() == "true") == GDInstructionOperands.compare(comparison, filter[0], 0))) {
                return false;
            }
        }
        return true;
    }

    // throws Exception
    private function matchesStrings(anyType : GDObject) : Bool {
        for (jforeachN165277 in jre.lang.JavaIterable.of(this.stringFilters)) {
            var filter : haxe.ds.Vector<String> = jforeachN165277;
            final stored : String = (this.variables.has(anyType, filter[0]) ? Std.string(this.variables.get(anyType, filter[0])) : "");
            if (jre.lang.JavaNumber.promoted((filter[3].toLowerCase() == "true") == GDInstructionOperands.compare(Reflect.compare(stored, this.text(filter[2])), filter[1], 0))) {
                return false;
            }
        }
        return true;
    }

    private final behaviorExpressions : HashMap<String, GDNode>;
    private var behaviorAction : Bool = false;
    private static final NO_DEFAULTS : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private var behaviorDefaults : haxe.ds.Vector<String>;
    private var accumulatedForce : Bool = false;
    public function withAccumulatedForce() : GDInstruction {
        this.accumulatedForce = true;
        return this;
    }

    public function withBehaviorAction(node : GDNode, ...defaults : String) : GDInstruction {
        this.behaviorAction = true;
        this.behaviorExpressions.put(this.type, node);
        this.behaviorDefaults = haxe.ds.Vector.fromArrayCopy(defaults.toArray());
        return this;
    }

    private static final NO_HEALTH_DEFAULTS : haxe.ds.Vector<haxe.ds.Vector<String>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...0) null])]);
    private var healthDefaults : haxe.ds.Vector<haxe.ds.Vector<String>>;
    public function withHealthDefaults(initial : String, maximum : String) : GDInstruction {
        this.healthDefaults = haxe.ds.Vector.fromArrayCopy([haxe.ds.Vector.fromArrayCopy((["Health", "Number", initial] : Array<String>)), haxe.ds.Vector.fromArrayCopy((["CurrentHealth", "Number", initial] : Array<String>)), haxe.ds.Vector.fromArrayCopy((["MaxHealth", "Number", maximum] : Array<String>))]);
        return this;
    }

    private var swipeSeconds : Float = 0.0;
    private var swipeDistance : Float = 0.0;
    public function withSwipe(seconds : Float, distance : Float) : GDInstruction {
        this.swipeSeconds = seconds;
        this.swipeDistance = distance;
        return this;
    }

    public function withBehaviorExpression(function_ : String, node : GDNode) : GDInstruction {
        this.behaviorExpressions.put(function_, node);
        return this;
    }

    // throws Exception
    public override function behaviorValue(layer : GDGameLayer, function_ : String, argument : String) : Float {
        final name : String = StringTools.replace(function_, "::this.gdUtil.", "::");
        if (StringTools.endsWith(name, "::JoystickAngle")) {
            return jre.lang.JavaNumber.toFloat(this.state.joystick(layer, true));
        }
        if (StringTools.endsWith(name, "::JoystickForce")) {
            return jre.lang.JavaNumber.toFloat(this.state.joystick(layer, false));
        }
        if (StringTools.endsWith(name, ".ObjectStack::Height")) {
            return this.state.stack(layer).size();
        }
        if (StringTools.endsWith(name, ".ObjectStack::HeightOf")) {
            final elements : ArrayList<GDGameLayer> = new ArrayList();
            this.collect(StringTools.trim(argument), elements);
            if (elements.isEmpty()) {
                return -1;
            }
            final stack : ArrayList<GDGameLayer> = this.state.stack(layer);
            if (this.selected < this.selection.size() && elements.contains(this.selection.get(this.selected))) {
                return jre.lang.JavaNumber.toFloat(stack.indexOf(this.selection.get(this.selected)));
            }
            return jre.lang.JavaNumber.toFloat(stack.indexOf(this.sourceLayer(elements)));
        }
        if (StringTools.endsWith(name, ".ObjectSpawner::SpawnerCapacity")) {
            return jre.lang.JavaNumber.toFloat(this.state.spawner(layer).capacityField);
        }
        if (StringTools.endsWith(name, ".ObjectSpawner::SpawnPeriod")) {
            return jre.lang.JavaNumber.toFloat(this.state.spawner(layer).periodField);
        }
        if (StringTools.endsWith(name, "::AimingAngle") || StringTools.contains(name, ".PlayingCard::")) {
            return jre.lang.JavaNumber.toFloat(super.behaviorValue(layer, function_, argument));
        }
        final expression : GDNode = this.behaviorExpressions.get(name);
        if (expression == null) {
            return jre.lang.JavaNumber.toFloat(super.behaviorValue(layer, function_, argument));
        }
        final behavior : String = name.substring(name.indexOf(String.fromCharCode(".".code)) + 1, name.indexOf("::"));
        final arguments : haxe.ds.Vector<Any> = ((argument.length == 0) ? haxe.ds.Vector.fromArrayCopy((["", layer, behavior] : Array<Any>)) : haxe.ds.Vector.fromArrayCopy((["", layer, behavior, this.number(argument)] : Array<Any>)));
        expression.processExtensionParams(arguments, haxe.ds.Vector.fromArrayCopy([for (index in 0...arguments.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...arguments.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...arguments.length) 0.0]));
        return jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast expression.getReturnValue() : Dynamic))));
    }

    private var pointerFilter : Bool = false;
    private var buttonFilter : String;
    private var buttonInverted : Bool = false;
    public function withButtonFilter(type : String, inverted : Bool) : GDInstruction {
        this.buttonFilter = type;
        this.buttonInverted = inverted;
        return this;
    }

    // throws Exception
    private function buttonMatches(layer : GDGameLayer, type : String) : Bool {
        if (!this.state.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (StringTools.endsWith(type, "::IsClicked")) {
            return this.state.clicked(layer);
        }
        if (StringTools.endsWith(type, "::IsPressed")) {
            return this.state.pressing(layer);
        }
        if (StringTools.endsWith(type, "::IsPressedOutside")) {
            return this.state.pressedOutside(layer);
        }
        final over : Bool = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        if (StringTools.endsWith(type, "::IsHovered")) {
            return over && !this.state.pressing(layer);
        }
        return !over && !this.state.pressing(layer) && !this.state.pressedOutside(layer);
    }

    public function withPointerSelection(name : String) : GDInstruction {
        this.pointerSelection = name;
        return this;
    }

    private var originX : Float = 0.0;
    private var originY : Float = 0.0;
    public function withCollisionOrigin(x : Float, y : Float) : GDInstruction {
        this.originX = x;
        this.originY = y;
        return this;
    }

    public function withPointerSource() : GDInstruction {
        this.pointerSource = true;
        return this;
    }

    public function withPointerFilter() : GDInstruction {
        this.pointerFilter = true;
        return this;
    }

    private var objectSlot : Int;
    private var createdOrbitTarget : Bool = false;
    private var fieldCellWidth : Int = 0;
    private var fieldCellHeight : Int = 0;
    public function withCreatedMarchingField(width : Int, height : Int) : GDInstruction {
        this.fieldCellWidth = width;
        this.fieldCellHeight = height;
        return this.withNewestInstance();
    }

    private var newestStackMember : Bool = false;
    public function withNewestStackMember() : GDInstruction {
        this.newestStackMember = true;
        return this;
    }

    public function withCreatedOrbitTarget() : GDInstruction {
        return this.withNewestInstance();
    }

    public function withNewestInstance() : GDInstruction {
        this.createdOrbitTarget = true;
        return this;
    }

    private var platformCollisionSelection : Bool = false;
    public function withPlatformCollisionSelection() : GDInstruction {
        this.platformCollisionSelection = true;
        return this;
    }

    private var collisionSlot : Int;
    private var iteratedCollisionTarget : Bool = false;
    public function withIteratedCollisionTarget() : GDInstruction {
        this.iteratedCollisionTarget = true;
        return this;
    }

    public function withCollisionSlot(slot : Int) : GDInstruction {
        this.collisionSlot = slot;
        return this;
    }

    private static function tileOverlap(map : GDGameLayer, left : Float, top : Float, right : Float, bottom : Float) : Bool {
        final surfaces : haxe.ds.Vector<Int> = map.tileSurfaces;
        {
            var i : Int = 0;
            while (i < surfaces.length) {
            if (right > map.getXP() + surfaces[i] && bottom > map.getYP() + surfaces[i + 1] && left < map.getXP() + surfaces[i + 2] && top < map.getYP() + surfaces[i + 3]) {
                return true;
            }
                i += 4;
            }
        }
        return false;
    }

    // throws Exception
    private static function intersectsTiles(map : GDGameLayer, other : GDGameLayer) : Bool {
        final surfaces : haxe.ds.Vector<Int> = other.tileSurfaces;
        if (jre.lang.JavaNumber.promoted(surfaces == GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"));
        }
        {
            var i : Int = 0;
            while (i < surfaces.length) {
            if (GDInstruction.tileOverlap(map, other.getXP() + surfaces[i], other.getYP() + surfaces[i + 1], other.getXP() + surfaces[i + 2], other.getYP() + surfaces[i + 3])) {
                return true;
            }
                i += 4;
            }
        }
        return false;
    }

    private static final NO_CONTACT : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0.0]);
    private static function orbitContact(surface : GDObject, moving : GDObject, contact : haxe.ds.Vector<Float>) : Bool {
        final angle : Float = ((surface.Angle()) * Math.PI / 180);
        final cos : Float = Math.cos(angle);
        final sin : Float = Math.sin(angle);
        final dx : Float = moving.CenterX() - surface.CenterX();
        final dy : Float = moving.CenterY() - surface.CenterY();
        final c : Float = jre.lang.JavaMath.dabs(cos);
        final s : Float = jre.lang.JavaMath.dabs(sin);
        if (2.0 * jre.lang.JavaMath.dabs(dx) > moving.width + jre.lang.JavaNumber.promoted(c* jre.lang.JavaNumber.toFloat(surface.width)) + jre.lang.JavaNumber.promoted(s* jre.lang.JavaNumber.toFloat(surface.height)) || 2.0 * jre.lang.JavaMath.dabs(dy) > moving.height + jre.lang.JavaNumber.promoted(s* jre.lang.JavaNumber.toFloat(surface.width)) + jre.lang.JavaNumber.promoted(c* jre.lang.JavaNumber.toFloat(surface.height))) {
            return false;
        }
        final u : Float = dx * cos + dy * sin;
        final v : Float = dy * cos - dx * sin;
        final along : Float = jre.lang.JavaNumber.promoted((surface.width + jre.lang.JavaNumber.promoted(c* jre.lang.JavaNumber.toFloat(moving.width)) + jre.lang.JavaNumber.promoted(s* jre.lang.JavaNumber.toFloat(moving.height))) * 0.5) - jre.lang.JavaMath.dabs(u);
        final across : Float = jre.lang.JavaNumber.promoted((surface.height + jre.lang.JavaNumber.promoted(s* jre.lang.JavaNumber.toFloat(moving.width)) + jre.lang.JavaNumber.promoted(c* jre.lang.JavaNumber.toFloat(moving.height))) * 0.5) - jre.lang.JavaMath.dabs(v);
        if (along < 0.0 || across < 0.0) {
            return false;
        }
        if (contact.length == 3) {
            final sign : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.copySign(1.0, (along < across ? u : v))
            );
            contact[0] = sign * ((along < across ? cos : -sin));
            contact[1] = sign * ((along < across ? sin : cos));
            contact[2] = jre.lang.JavaMath.dmin(along, across) + 1.0;
        }
        return true;
    }

    private static function fieldContact(field : GDMarchingField, body : GDGameLayer, displacement : haxe.ds.Vector<Float>) : Bool {
        final left : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft"));
        final right : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight"));
        final top : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop"));
        final bottom : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom"));
        var west : Float = 0.0;
        var east : Float = 0.0;
        var north : Float = 0.0;
        var south : Float = 0.0;
        final bounds : haxe.ds.Vector<Int> = field.hitboxes();
        {
            var i : Int = 0;
            while (i < bounds.length) {
                // continue skips the update below
            final x : Int = bounds[i];
            final y : Int = bounds[i + 1];
            final endX : Int = x + bounds[i + 2];
            final endY : Int = y + bounds[i + 3];
            if (right <= x || left >= endX || top >= endY || bottom <= y) {
                { i += 4; continue; }
            }
            if (displacement.length == 0) {
                return true;
            }
            west = jre.lang.JavaMath.dmax(west, right - x);
            east = jre.lang.JavaMath.dmax(east, endX - left);
            north = jre.lang.JavaMath.dmax(north, bottom - y);
            south = jre.lang.JavaMath.dmax(south, endY - top);
                i += 4;
            }
        }
        if (west == 0.0) {
            return false;
        }
        final dx : Float = (west < east ? -Math.fceil(west) : Math.fceil(east));
        final dy : Float = (north < south ? -Math.fceil(north) : Math.fceil(south));
        displacement[0] = (jre.lang.JavaMath.dabs(dx) < jre.lang.JavaMath.dabs(dy) ? dx : 0);
        displacement[1] = (jre.lang.JavaMath.dabs(dx) < jre.lang.JavaMath.dabs(dy) ? 0 : dy);
        return true;
    }

    // throws Exception
    public static function intersects(first : GDGameLayer, second : GDGameLayer) : Bool {
        if (first == second || first.isDestroyed() || second.isDestroyed()) {
            return false;
        }
        if (first.field != GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT);
        }
        if (second.field != GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT);
        }
        if (first.hasPathBox() && second.hasPathBox()) {
            return first.pathContact(second);
        }
        final a : GDObject = first.gdObject;
        final b : GDObject = second.gdObject;
        if (b.orbitSurface && jre.lang.JavaNumber.promoted(a.Angle() == 0)) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT);
        }
        if (a.orbitSurface && jre.lang.JavaNumber.promoted(b.Angle() == 0)) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT);
        }
        if (jre.lang.JavaNumber.promoted(a.Angle() == 0) && jre.lang.JavaNumber.promoted(b.Angle() == 0) && a.width > 0 && a.height > 0 && b.width > 0 && b.height > 0) {
            if (a.collisionParts().length > 0 && b.collisionParts().length == 0) {
                return a.intersectsCenteredParts(b);
            }
            if (b.collisionParts().length > 0 && a.collisionParts().length == 0) {
                return b.intersectsCenteredParts(a);
            }
        }
        if (a.width > 0 && b.width > 0 && a.height > 0 && b.height > 0 && (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") || GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") || GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") || GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop"))) {
            return false;
        }
        if (first.tileSurfaces != GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(first, second);
        }
        if (second.tileSurfaces != GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(second, first);
        }
        if (jre.lang.JavaNumber.promoted(b.width == 0) && jre.lang.JavaNumber.promoted(b.height == 0) && a.width > 0 && a.height > 0) {
            return second.getCollidableInferface().isCollision(second, first);
        }
        return first.getCollidableInferface().isCollision(first, second);
    }

    private var pairSelection : Bool = false;
    private var movingPair : Bool = false;
    private var pairFrame : haxe.Int64;
    private var previousPairX : Int = 0;
    private var previousPairY : Int = 0;
    private static function restrictLinkSource(layers : ArrayList<GDGameLayer>, source : GDGameLayer) : Void {
        if (layers.contains(source)) {
            layers.clear();
            layers.add(source);
        }
    }

    // throws Exception
    private function followRectangleBorder(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.collect(this.p(1), this.selection);
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked[0]);
        }
        final centers : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(3), centers);
        final chooseCorner : Bool = (this.type == "RectangleMovement::MoveToNearestCorner");
        for (jforeachN177964 in jre.lang.JavaIterable.of(this.selection)) {
            var moving : GDGameLayer = jforeachN177964;
            if (moving.isDestroyed() || jre.lang.JavaNumber.promoted(moving.rectanglePath == GDRectanglePath.EMPTY)) {
                continue;
            }
            var selectedCenter : Int = -1;
            var distance : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
            for (i in 0...Std.int(centers.size())) {
                final center : GDGameLayer = centers.get(i);
                if (moving == center || center.isDestroyed()) {
                    continue;
                }
                if (moving.linkedGDGameLayerList.contains(center)) {
                    selectedCenter = i;
                    break;
                }
                final nextDistance : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.distanceToClosestEdge(center, moving));
                if (nextDistance < distance) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            }
            if (selectedCenter < 0) {
                continue;
            }
            final center : GDGameLayer = centers.get(selectedCenter);
            if (!moving.linkedGDGameLayerList.contains(center)) {
                GDInstruction.link(moving, center);
                this.variables.set(moving.gdObject, "__RectangleMovement.Linked", true);
                this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance);
            }
            final path : GDRectanglePath = moving.rectanglePath;
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"));
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"));
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"));
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"));
            if (chooseCorner) {
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false));
            }
        }
        return true;
    }

    private var unlinkOnDelete : Bool = false;
    public function withUnlinkOnDelete() : GDInstruction {
        this.unlinkOnDelete = true;
        return this;
    }

    // throws Exception
    private static function unlinkAll(owner : GDGameLayer) : Void {
        final links : BasicArrayList = owner.linkedGDGameLayerList;
        {
            var n : Int = jre.lang.JavaNumber.toInt(links.size() - 1);
            while (n >= 0) {
            final partner : GDGameLayer = (cast links.get(n) : GDGameLayer);
            partner.linkedGDGameLayerList.remove(owner);
                n--;
            }
        }
        links.clear();
    }

    // throws Exception
    public static function link(first : GDGameLayer, second : GDGameLayer) : Void {
        if (first == second || first.isDestroyed() || second.isDestroyed()) {
            return;
        }
        if (!first.linkedGDGameLayerList.contains(second)) {
            first.linkedGDGameLayerList.add(second);
        }
        if (!second.linkedGDGameLayerList.contains(first)) {
            second.linkedGDGameLayerList.add(first);
        }
    }

    private static final BOMB_CELL : Int = 48;
    private static final BOMB_CLEARANCE : Int = 59;
    private static final BOMB_DEPTH : Int = 10;
    private static function bombCoordinate(position : Int) : Int {
        return jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.promoted((jre.lang.JavaMath.roundD(position / jre.lang.JavaNumber.toFloat(GDInstruction.BOMB_CELL))).low * GDInstruction.BOMB_CELL));
    }

    // throws Exception
    private function canPutBomb(player : GDGameLayer) : Bool {
        final settings : String = "__behavior." + this.p(1) + ".";
        final capacity : Int = jre.lang.JavaNumber.toInt(this.numericVariable(player.gdObject, settings + "BombCapacity"));
        final id : Int = jre.lang.JavaNumber.toInt(this.numericVariable(player.gdObject, settings + "Id"));
        final x : Int = GDInstruction.bombCoordinate(player.gdObject.X());
        final y : Int = GDInstruction.bombCoordinate(player.gdObject.Y());
        this.collectScene(this.p(2), this.state.bombCandidates);
        var owned : Int = 0;
        for (jforeachN180827 in jre.lang.JavaIterable.of(this.state.bombCandidates)) {
            var bomb : GDGameLayer = jforeachN180827;
            if (bomb.isDestroyed()) {
                continue;
            }
            if (jre.lang.JavaNumber.promoted(bomb.gdObject.X() == x) && jre.lang.JavaNumber.promoted(bomb.gdObject.Y() == y)) {
                return false;
            }
            if (jre.lang.JavaNumber.promoted(this.numericVariable(bomb.gdObject, "__behavior." + this.p(3) + ".PlayerId") == id)) {
                owned++;
            }
        }
        return owned < capacity;
    }

    // throws Exception
    private function putBomb(player : GDGameLayer) : Void {
        final factory : GDExtensionObjectList = this.namedObjects.get(this.p(2));
        if (factory == null || !this.canPutBomb(player)) {
            return;
        }
        final settings : String = "__behavior." + this.p(1) + ".";
        final id : Int = jre.lang.JavaNumber.toInt(this.numericVariable(player.gdObject, settings + "Id"));
        final range : Int = jre.lang.JavaNumber.toInt(this.numericVariable(player.gdObject, settings + "BombRange"));
        final x : Int = GDInstruction.bombCoordinate(player.gdObject.X());
        final y : Int = GDInstruction.bombCoordinate(player.gdObject.Y());
        final bomb : GDGameLayer = factory.create(this.state, x, y, "");
        final behavior : String = "__behavior." + this.p(3) + ".";
        this.variables.set(bomb.gdObject, behavior + "PlayerId", id);
        this.variables.set(bomb.gdObject, this.p(3) + "::PlayerId", id);
        this.variables.set(bomb.gdObject, behavior + "ExplosionRange", range);
        this.variables.set(bomb.gdObject, "IsOverlaping." + id, true);
        this.state.resetObjectTimer(bomb, "Detonator");
        bomb.gdObject.zOrder = bomb.gdObject.placementDepthBase + y + GDInstruction.BOMB_DEPTH;
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP());
        this.state.updateDepth(bomb);
    }

    // throws Exception
    private function bombContact(player : GDGameLayer, allow : Bool) : Void {
        final key : String = "IsOverlaping." + jre.lang.JavaNumber.toInt(this.numericVariable(player.gdObject, "__behavior." + this.p(1) + ".Id"));
        this.collectScene(this.p(2), this.state.bombCandidates);
        for (jforeachN182635 in jre.lang.JavaIterable.of(this.state.bombCandidates)) {
            var bomb : GDGameLayer = jforeachN182635;
            if (bomb.isDestroyed()) {
                continue;
            }
            final touching : Bool = GDInstruction.intersects(player, bomb);
            if (allow) {
                if (touching) {
                    this.variables.set(bomb.gdObject, key, true);
                }
                continue;
            }
            if (jre.lang.JavaObject.equals(true, this.variables.get(bomb.gdObject, key))) {
                final distance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY())
            );
                if (jre.lang.JavaNumber.promoted(distance <= GDInstruction.BOMB_CLEARANCE)) {
                    continue;
                }
                this.variables.set(bomb.gdObject, key, false);
            }
            if (touching) {
                this.state.topDown.separate(player, bomb);
            }
        }
    }

    // throws Exception
    private function calculateGridNeighbors() : Bool {
        this.collect(this.p(1), this.selection);
        final neighbors : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(2), neighbors);
        for (jforeachN183523 in jre.lang.JavaIterable.of(this.selection)) {
            var cell : GDGameLayer = jforeachN183523;
            if (cell.isDestroyed()) {
                continue;
            }
            final tile : GDObject = cell.gdObject;
            final centerX : Int = tile.CenterX();
            final centerY : Int = tile.CenterY();
            var count : Int = 0;
            for (row in -1...1 + 1) {
                for (column in -1...1 + 1) {
                    final x : Int = centerX + jre.lang.JavaNumber.promoted(column * tile.width);
                    final y : Int = centerY + jre.lang.JavaNumber.promoted(row * tile.width);
                    for (jforeachN183890 in jre.lang.JavaIterable.of(neighbors)) {
                        var neighbor : GDGameLayer = jforeachN183890;
                        if (neighbor == cell || neighbor.isDestroyed()) {
                            continue;
                        }
                        if (this.linkPoint(neighbor, x + jre.lang.JavaNumber.promoted(this.originX* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(neighbor.gdObject.scaleX))), y + jre.lang.JavaNumber.promoted(this.originY* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(neighbor.gdObject.scaleY))))) {
                            count++;
                            break;
                        }
                    }
                }
            }
            this.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, count);
        }
        return true;
    }

    // throws Exception
    private function linkHexagonalNeighbors(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        this.collect(this.p(1), this.selection);
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked[0]);
        }
        final neighbors : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(2), neighbors);
        final width : Float = this.n(3);
        final row : Float = this.n(4) * 0.75;
        for (jforeachN184818 in jre.lang.JavaIterable.of(this.selection)) {
            var source : GDGameLayer = jforeachN184818;
            if (source.isDestroyed()) {
                continue;
            }
            for (jforeachN184856 in jre.lang.JavaIterable.of(neighbors)) {
                var neighbor : GDGameLayer = jforeachN184856;
                if (neighbor == source || neighbor.isDestroyed()) {
                    continue;
                }
                final x : Float = source.gdObject.X() + jre.lang.JavaNumber.promoted(this.originX* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(neighbor.gdObject.scaleX)));
                final y : Float = source.gdObject.Y() + jre.lang.JavaNumber.promoted(this.originY* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(neighbor.gdObject.scaleY)));
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }

    private function linkPoint(neighbor : GDGameLayer, x : Float, y : Float) : Bool {
        return this.state.platforms.contains(neighbor, (jre.lang.JavaMath.roundD(x)).low, (jre.lang.JavaMath.roundD(y)).low);
    }

    // throws Exception
    private function canReach(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final result : GDInstanceSelection = this.state.picks(this.resultNode);
        result.reset();
        this.collectScene(this.p(1), this.selection);
        for (jforeachN186126 in jre.lang.JavaIterable.of(this.selection)) {
            var candidate : GDGameLayer = jforeachN186126;
            result.consider(candidate);
        }
        this.collect(this.p(1), this.selection);
        final remaining : IdentityHashMap<GDGameLayer, Null<Bool>> = new IdentityHashMap();
        for (jforeachN186323 in jre.lang.JavaIterable.of(this.selection)) {
            var candidate : GDGameLayer = jforeachN186323;
            if (!candidate.isDestroyed()) {
                remaining.put(candidate, true);
            }
        }
        final queue : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(2), queue);
        var head : Int = 0;
        var distance : Int = 0;
        var found : Bool = false;
        while (head < queue.size()) {
            final end : Int = queue.size();
            while (head < end) {
                final source : GDGameLayer = queue.get(head++);
                if (source.isDestroyed()) {
                    continue;
                }
                if (distance == 0) {
                    this.variables.set(source.gdObject, "__linkTools.weightSum", 0);
                }
                final links : BasicArrayList = source.linkedGDGameLayerList;
                for (i in 0...Std.int(links.size())) {
                    final adjacent : GDGameLayer = (cast links.get(i) : GDGameLayer);
                    if (jre.lang.JavaNumber.promoted(remaining.remove(adjacent) == null)) {
                        continue;
                    }
                    result.include(adjacent);
                    this.variables.set(adjacent.gdObject, "__linkTools.weightSum", distance + 1);
                    queue.add(adjacent);
                    if (!found) {
                        this.pick(picked, adjacent);
                    }
                    found = true;
                }
            }
            distance++;
        }
        return this.inverted != found;
    }

    public function withCollisionPair(output : Int, moving : Bool) : GDInstruction {
        this.resultNode = output;
        this.pairSelection = true;
        this.movingPair = moving;
        return this;
    }

    // throws Exception
    private function selectPhysicsPairs() : Bool {
        final matches : GDInstanceSelection = this.state.picks(this.resultNode);
        matches.reset();
        final targets : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(2), targets);
        final started : Bool = (this.type == "Physics2::CollisionStarted");
        for (jforeachN187912 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN187912;
            matches.consider(layer);
        }
        if (!this.inverted) {
            for (jforeachN188019 in jre.lang.JavaIterable.of(targets)) {
                var target : GDGameLayer = jforeachN188019;
                matches.consider(target);
            }
        }
        var found : Bool = false;
        for (jforeachN188129 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN188129;
            if (layer.isDestroyed()) {
                continue;
            }
            var hit : Bool = false;
            for (jforeachN188194 in jre.lang.JavaIterable.of(targets)) {
                var target : GDGameLayer = jforeachN188194;
                if (layer != target && !target.isDestroyed() && this.state.physics().touching(layer, target, started)) {
                    hit = true;
                    if (!this.inverted) {
                        matches.include(target);
                    }
                }
            }
            if (hit != this.inverted) {
                matches.include(layer);
                found = true;
            }
        }
        return found;
    }

    // throws Exception
    private function selectPair() : Bool {
        final matches : GDInstanceSelection = this.state.picks(this.resultNode);
        matches.reset();
        final targets : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(1), targets);
        for (jforeachN188809 in jre.lang.JavaIterable.of(this.selection)) {
            var layer : GDGameLayer = jforeachN188809;
            matches.consider(layer);
        }
        for (jforeachN188892 in jre.lang.JavaIterable.of(targets)) {
            var layer : GDGameLayer = jforeachN188892;
            matches.consider(layer);
        }
        var found : Bool = false;
        for (jforeachN188999 in jre.lang.JavaIterable.of(this.selection)) {
            var source : GDGameLayer = jforeachN188999;
            if (source.isDestroyed()) {
                continue;
            }
            var blocked : Bool = false;
            for (jforeachN189064 in jre.lang.JavaIterable.of(targets)) {
                var target : GDGameLayer = jforeachN189064;
                if (source == target || target.isDestroyed()) {
                    continue;
                }
                final a : GDObject = source.gdObject;
                final b : GDObject = target.gdObject;
                final x : Float = a.X() - jre.lang.JavaNumber.promoted(a.boxOriginX * jre.lang.JavaMath.abs(a.scaleX));
                final y : Float = a.Y() - jre.lang.JavaNumber.promoted(a.boxOriginY * jre.lang.JavaMath.abs(a.scaleY));
                final u : Float = b.X() - jre.lang.JavaNumber.promoted(b.boxOriginX * jre.lang.JavaMath.abs(b.scaleX));
                final v : Float = b.Y() - jre.lang.JavaNumber.promoted(b.boxOriginY * jre.lang.JavaMath.abs(b.scaleY));
                if (jre.lang.JavaNumber.promoted(x + a.width <= u) || x >= u + b.width || jre.lang.JavaNumber.promoted(y + a.height <= v) || y >= v + b.height) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if (jre.lang.JavaNumber.promoted(this.pairFrame == this.state.frameIndex()) && jre.lang.JavaNumber.promoted(this.previousPairX == a.X()) && jre.lang.JavaNumber.promoted(this.previousPairY == a.Y())) {
                        throw new IllegalStateException("Collision loop did not move " + jre.lang.JavaField.text(a.name));
                    }
                    this.pairFrame = this.state.frameIndex();
                    this.previousPairX = a.X();
                    this.previousPairY = a.Y();
                }
                matches.include(source);
                matches.include(target);
                return true;
            }
            if (this.inverted && !blocked) {
                matches.include(source);
                found = true;
            }
        }
        return found;
    }

    private function saveActionPair(source : GDGameLayer, target : GDGameLayer) : Void {
        this.collisionContext[0] = source;
        this.collisionContext[1] = target;
        this.pick(this.collisionContext, source);
        final targetIndex : Int = this.collisionActionOffset + this.collisionSlot;
        if (this.collisionSlot >= 0 && targetIndex < this.collisionContext.length) {
            this.collisionContext[targetIndex] = target;
        }
    }

    // throws Exception
    private function filteredContact(source : GDGameLayer, target : GDGameLayer) : Bool {
        final a : GDObject = source.gdObject;
        final b : GDObject = target.gdObject;
        if (this.parameters.length > 4 && jre.lang.JavaNumber.promoted(a.Angle() == 0) && jre.lang.JavaNumber.promoted(b.Angle() == 0)) {
            final tolerance : Int = (("yes" == this.p(4)) ? 1 : 0);
            return jre.lang.JavaNumber.promoted(a.X() + a.width >= b.X() + tolerance) && jre.lang.JavaNumber.promoted(b.X() + b.width >= a.X() + tolerance) && jre.lang.JavaNumber.promoted(a.Y() + a.height >= b.Y() + tolerance) && jre.lang.JavaNumber.promoted(b.Y() + b.height >= a.Y() + tolerance);
        }
        return GDInstruction.intersects(source, target);
    }

    // throws Exception
    private function collisionSelection(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final targets : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(1), targets);
        final filter : Bool = (this.type == "CollisionNP");
        final selection : GDInstanceSelection = this.state.picks(this.resultNode);
        if (filter) {
            selection.reset();
        }
        var matched : Bool = false;
        for (jforeachN191838 in jre.lang.JavaIterable.of(this.selection)) {
            var source : GDGameLayer = jforeachN191838;
            if (source.isDestroyed()) {
                continue;
            }
            var overlap : Bool = false;
            for (jforeachN191903 in jre.lang.JavaIterable.of(targets)) {
                var target : GDGameLayer = jforeachN191903;
                if (source == target || target.isDestroyed()) {
                    continue;
                }
                overlap = (filter ? this.filteredContact(source, target) : GDInstruction.intersects(source, target));
                if (overlap) {
                    if (filter && !matched && !this.inverted && this.collisionActionOffset >= 0) {
                        this.saveActionPair(source, target);
                    }
                    break;
                }
            }
            if (filter) {
                selection.consider(source);
                if (this.inverted != overlap) {
                    if (!matched) {
                        this.pick(picked, source);
                        this.pick(this.createSource, source);
                    }
                    selection.include(source);
                    matched = true;
                }
            } else if (overlap != (this.type == "AllCollide")) {
                return this.inverted;
            }
        }
        return (filter ? matched : !this.inverted);
    }

    // throws Exception
    private function colliding(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final candidates : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(1), candidates);
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < picked.length) {
            final iteration : GDGameLayer = picked[this.collisionSlot];
            if (!candidates.contains(iteration)) {
                return this.inverted;
            }
            candidates.clear();
            candidates.add(iteration);
        }
        if (this.targetCollision >= 0) {
            final hits : GDInstanceSelection = this.state.picks(this.targetCollision);
            hits.reset();
            var found : Bool = false;
            for (jforeachN193190 in jre.lang.JavaIterable.of(candidates)) {
                var second : GDGameLayer = jforeachN193190;
                hits.consider(second);
                if (second.isDestroyed()) {
                    continue;
                }
                var contact : Bool = false;
                for (jforeachN193286 in jre.lang.JavaIterable.of(this.selection)) {
                    var first : GDGameLayer = jforeachN193286;
                    if (first != second && !first.isDestroyed() && this.filteredContact(first, second)) {
                        contact = true;
                        if (this.collisionActionOffset >= 0) {
                            this.saveActionPair(first, second);
                        } else {
                            this.pick(this.collisionContext, first);
                        }
                        if (this.collisionSlot >= 0 && this.collisionSlot < this.collisionContext.length) {
                            this.collisionContext[this.collisionSlot] = second;
                        }
                        break;
                    }
                }
                if (contact != this.inverted) {
                    hits.include(second);
                    found = true;
                }
            }
            return found;
        }
        for (jforeachN193821 in jre.lang.JavaIterable.of(this.selection)) {
            var first : GDGameLayer = jforeachN193821;
            if (first.isDestroyed()) {
                continue;
            }
            for (jforeachN193859 in jre.lang.JavaIterable.of(candidates)) {
                var second : GDGameLayer = jforeachN193859;
                if (first == second || second.isDestroyed()) {
                    continue;
                }
                if (GDInstruction.intersects(first, second)) {
                    if (this.inverted) {
                        return false;
                    }
                    if (this.collisionActionOffset >= 0) {
                        this.saveActionPair(first, second);
                    }
                    this.pick(picked, first);
                    if (this.collisionSlot >= 0 && this.collisionSlot < picked.length) {
                        picked[this.collisionSlot] = second;
                    }
                    return true;
                }
            }
        }
        return this.inverted;
    }

    private var cameraPointer : Int;
    private var previousPointerX : Int = 0;
    private var previousPointerY : Int = 0;
    // throws Exception
    private function dragCamera() : Void {
        if (this.state.startedTouches() > 0 && !this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = this.state.startedId(0);
            this.previousPointerX = this.state.touchCoordinate(this.cameraPointer, true);
            this.previousPointerY = this.state.touchCoordinate(this.cameraPointer, false);
        }
        if (!this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = -1;
            return;
        }
        final name : String = this.s(2);
        final direction : String = this.s(3);
        final x : Int = this.state.touchCoordinate(this.cameraPointer, true);
        final y : Int = this.state.touchCoordinate(this.cameraPointer, false);
        final dx : Int = ((direction == "vertical") ? 0 : this.previousPointerX - x);
        final dy : Int = ((direction == "horizontal") ? 0 : this.previousPointerY - y);
        this.previousPointerX = x;
        this.previousPointerY = y;
        if (this.roomView) {
            final zoom : Float = jre.lang.JavaNumber.toFloat(this.state.cameraZoom(name));
            this.state.centerWorldView(name, this.state.cameraLeft(name) + (jre.lang.JavaMath.roundD(dx / zoom)).low, this.state.cameraTop(name) + (jre.lang.JavaMath.roundD(dy / zoom)).low);
            return;
        }
        this.setCameraOrigin(name, this.state.cameraLeft(name) + dx, this.state.cameraTop(name) + dy);
    }

    private var distanceTargets : Bool = false;
    public function withDistanceTargets(output : Int) : GDInstruction {
        this.distanceTargets = true;
        this.resultNode = output;
        return this;
    }

    // throws Exception
    private function selectDistanceTargets() : Bool {
        final result : GDInstanceSelection = this.state.picks(this.resultNode);
        result.reset();
        this.collect(this.p(1), this.selection);
        final nearest : GDGameLayer = this.state.nearestByNode.get(this.nearestNode);
        var matched : Bool = false;
        {
            this.selected = 0;
            while (this.selected < this.selection.size()) {
                // continue skips the update below
            final target : GDGameLayer = this.selection.get(this.selected);
            result.consider(target);
            if (nearest == null || nearest == target || nearest.isDestroyed() || target.isDestroyed()) {
                { this.selected++; continue; }
            }
            final dx : Float = target.gdObject.CenterX() - nearest.gdObject.CenterX();
            final dy : Float = target.gdObject.CenterY() - nearest.gdObject.CenterY();
            if (this.inverted != (jre.lang.JavaMath.hypot(dx, dy)
             < this.n(2))) {
                result.include(target);
                matched = true;
            }
                this.selected++;
            }
        }
        return matched;
    }

    public function withNearestNode(node : Int) : GDInstruction {
        this.nearestNode = node;
        return this;
    }

    public function withObjectSlot(slot : Int) : GDInstruction {
        this.objectSlot = slot;
        return this;
    }

    private function pick(picked : haxe.ds.Vector<GDGameLayer>, layer : GDGameLayer) : Void {
        if (this.objectSlot >= 0 && this.objectSlot < picked.length) {
            picked[this.objectSlot] = layer;
        }
    }

    // throws Exception
    private function objects(name : String, index : Int, picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final sceneIndex : Bool = index >= 0 && (name == this.pointerSelection) && !(name.length == 0);
        if (Std.isOfType(this.arguments.get(name), GDGameLayer)) {
            this.selection.add((cast this.arguments.get(name) : GDGameLayer));
        } else if (sceneIndex) {
            this.collectScene(name, this.selection);
        } else {
            this.collect(name, this.selection);
        }
        if (((this.type == "VarObjet") && this.p(3).contains(".Variable(") && !jre.lang.JavaString.startsWith(this.p(3), name + ".")) || this.platformCollisionSelection || (this.type == "Raycast") || (this.type == "RaycastToPosition") || (this.type == "CollisionPoint") || (this.type == "PickRandomInstance") || (this.type == "AjoutHasard") || StringTools.startsWith(this.type, "ObjectStack::Contains") || (this.type == "ObjectStack::HasOnTop")) {
        } else if (this.objectSlot >= 0 && this.objectSlot < picked.length) {
            final layer : GDGameLayer = picked[this.objectSlot];
            if (layer != null && this.instanceFilters.length > 0 && (name == layer.gdObject.name) && !this.selection.contains(layer)) {
                return false;
            }
            if (layer != null && ((name == layer.gdObject.name) || this.selection.contains(layer))) {
                this.selection.clear();
                this.selection.add(layer);
            }
        } else {
            for (jforeachN197827 in jre.lang.JavaIterable.of(picked)) {
                var layer : GDGameLayer = jforeachN197827;
                if (layer != null && this.instanceFilters.length > 0 && (name == layer.gdObject.name) && !this.selection.contains(layer)) {
                    return false;
                }
                if (layer != null && ((name == layer.gdObject.name) || this.selection.contains(layer))) {
                    this.selection.clear();
                    this.selection.add(layer);
                    break;
                }
            }
        }
        if (this.createdOrbitTarget && index < 0 && this.selection.size() > 1) {
            this.selection.subList(0, this.selection.size() - 1).clear();
        }
        if (index >= 0) {
            if (index >= this.selection.size()) {
                this.selection.clear();
            } else {
                final layer : GDGameLayer = this.selection.get(index);
                this.selection.clear();
                if (!sceneIndex || this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                    this.selection.add(layer);
                    if (sceneIndex) {
                        for (jforeachN199051 in jre.lang.JavaIterable.of(this.instanceFilters)) {
                            var node : Int = jforeachN199051;
                            this.state.picks(node).restrict(this.selection);
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            final action : GDExtensionExpression = (cast this.behaviorExpressions.get(this.type) : GDExtensionExpression);
            for (i in 0...Std.int(this.selection.size())) {
                this.selected = i;
                action.applyTo(this, this.selection.get(i), this.healthDefaults);
            }
            return true;
        }
        if (this.pairSelection) {
            return this.selectPair();
        }
        if (this.resultNode >= 0 && ((this.type == "Physics2::Collision") || (this.type == "Physics2::CollisionStarted"))) {
            return this.selectPhysicsPairs();
        }
        if ((this.type == "NoneCollide") || (this.type == "AllCollide") || ((this.type == "CollisionNP") && this.resultNode >= 0)) {
            return this.collisionSelection(picked);
        }
        if ((this.type == "CollisionNP")) {
            return this.colliding(picked);
        }
        if ((this.type == "RaycastToPosition") || (this.type == "Raycast")) {
            if (this.resultNode >= 0) {
                this.state.picks(this.resultNode).reset();
            }
            return this.raycast(picked);
        }
        if (this.resultNode >= 0 || (this.type == "PickRandomInstance") || (this.type == "AjoutHasard") || (this.type == "EstTourne")) {
            final matches : GDInstanceSelection = this.state.picks(this.resultNode);
            matches.reset();
            if ((this.type == "PickRandomInstance") || (this.type == "AjoutHasard")) {
                final chosen : Bool = matches.choose(this.selection, this.state.instanceRandom);
                if (chosen && !this.inverted) {
                    matches.restrict(this.selection);
                    this.pick(picked, this.selection.get(0));
                }
                return this.inverted != chosen;
            }
            if ((this.type == "EstTourne")) {
                final targets : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(1), targets);
                return matches.facing(this.selection, targets, this.n(2), this.inverted);
            }
            var found : Bool = false;
            {
                this.selected = 0;
                while (this.selected < this.selection.size()) {
                final layer : GDGameLayer = this.selection.get(this.selected);
                matches.consider(layer);
                if (!layer.isDestroyed() && this.inverted != this.test(layer)) {
                    matches.include(layer);
                    if (!found) {
                        if (("CollisionPoint" == this.type)) {
                            this.pick(picked, layer);
                        }
                        this.pick(this.createSource, layer);
                    }
                    found = true;
                }
                    this.selected++;
                }
            }
            return found;
        }
        if ((this.type == "PickNearest")) {
            this.state.nearestByNode.remove(this.nearestNode);
            if (this.selection.isEmpty()) {
                return false;
            }
            final x : Float = this.n(1);
            final y : Float = this.n(2);
            var nearest : GDGameLayer = this.selection.get(0);
            var best : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(jre.lang.JavaNumber.toFloat(nearest.gdObject.CenterX()) -x, jre.lang.JavaNumber.toFloat(nearest.gdObject.CenterY()) -y)
            );
            for (jforeachN201611 in jre.lang.JavaIterable.of(this.selection)) {
                var candidate : GDGameLayer = jforeachN201611;
                final distance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(jre.lang.JavaNumber.toFloat(candidate.gdObject.CenterX()) -x, jre.lang.JavaNumber.toFloat(candidate.gdObject.CenterY()) -y)
            );
                if ((this.inverted ? distance > best : distance < best)) {
                    nearest = candidate;
                    best = distance;
                }
            }
            this.pick(picked, nearest);
            if (jre.lang.JavaNumber.promoted(this.nearestNode >= 0)) {
                this.state.nearestByNode.put(this.nearestNode, nearest);
            }
            return true;
        }
        if (jre.lang.JavaNumber.promoted(this.nearestNode >= 0) && this.selection.contains(this.state.nearestByNode.get(this.nearestNode))) {
            this.selection.clear();
            this.selection.add(this.state.nearestByNode.get(this.nearestNode));
        }
        if ((this.type == "PickedInstancesCount")) {
            return this.inverted != this.matches(this.pickedCount(name, this.selection), 1);
        }
        final action : Bool = (StringTools.startsWith(this.type, "LevelSelector::LevelSelector::") && !StringTools.endsWith(this.type, "::IsAnyLevelChosen")) || this.orbitDefaults != GDInstruction.NO_ORBIT || (this.type == "ObjectStack::ObjectStack::AddOnTop") || (this.type == "ObjectStack::ObjectStack::Remove") || (this.type == "ObjectStack::ObjectStack::Clear") || StringTools.startsWith(this.type, "Recolorizer::") || (this.type == "PlayingCard::PlayingCard::SetCardId") || (this.type == "GamepadTester::GamepadTester::SetPlayerId") || (this.type == "CancellableDraggable::CancellableDraggable::CancelLastDragging") || (this.type == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || (this.type == "Sticker::Sticker::Unstick") || (this.type == "ObjectStack::ObjectStack::MoveInto") || (this.type == "ObjectStack::ObjectStack::Shuffle") || (this.type == "ThreeDFlip::ThreeDFlip::Flip") || (this.type == "Territory::Territory::Initialize") || (this.type == "PathPainter::PathPainter::Abort") || (this.type == "PathPainter::PathPainter::Reset") || (this.type == "PathPainter::PathPainter::DrawPathOnField") || (this.type == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (StringTools.startsWith(this.type, "Turret::Turret::") && !(this.type == "Turret::Turret::IsMoving")) || (this.type == "ThreeDFlip::ThreeDFlip::FlipToSecond") || (StringTools.startsWith(this.type, "Flash::Flash") && !StringTools.endsWith(this.type, "::IsFlashing")) || (this.type == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || StringTools.startsWith(this.type, "VideoAction::") || (this.type == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || (this.type == "ObjectSpawner::ObjectSpawner::SpawnObject") || (StringTools.startsWith(this.type, "MarchingSquares::MarchingSquaresBehavior::") && !StringTools.endsWith(this.type, "::ContainsPoint") && !StringTools.endsWith(this.type, "::CheckFieldValue") && !StringTools.endsWith(this.type, "::CheckFillOutside")) || StringTools.startsWith(this.type, "PrimitiveDrawing::") || (StringTools.startsWith(this.type, "Physics2::Add") && StringTools.contains(this.type, "Joint")) || (this.type == "Physics2::SetFixedRotation") || (this.type == "Physics2::SetDynamic") || (this.type == "Physics2::ApplyImpulse") || (this.type == "Physics2::ApplyForceTowardPosition") || (this.type == "Physics2::SetStatic") || (this.type == "Physics2::LinearVelocityX") || (this.type == "Physics2::LinearVelocityY") || (this.type == "Physics2::LinearVelocityAngle") || (this.type == "Physics2::LinearDamping") || (this.type == "Physics2::ApplyForce") || (this.type == "Physics2::ApplyImpulseTowardPosition") || (this.type == "Physics2::ApplyPolarImpulse") || (this.type == "Physics2::ApplyPolarForce") || (this.type == "Physics2::ApplyTorque") || (this.type == "ModVarObjet") || (this.type == "OpacityCapability::OpacityBehavior::SetValue") || (this.type == "Player::PlayerBehavior::PutBomb") || (this.type == "Player::PlayerBehavior::AllowToWalkOnBomb") || (this.type == "Player::PlayerBehavior::SeparateFromBomb") || (this.type == "PauseObjectTimer") || (this.type == "UnPauseObjectTimer") || (this.type == "RemoveObjectTimer") || (this.type == "Delete") || (this.type == "ResetObjectTimer") || (this.type == "SetNumberObjectVariable") || (this.type == "Tween::TweenBehavior::AddObjectPositionTween2") || (this.type == "Tween::TweenBehavior::AddObjectOpacityTween2") || (this.type == "Tween::AddObjectOpacityTween") || (this.type == "Tween::AddObjectScaleTween") || (this.type == "Tween::AddObjectAngleTween") || (this.type == "Tween::AddObjectPositionTween") || (this.type == "Tween::AddObjectPositionXTween") || (this.type == "Tween::AddObjectPositionYTween") || (this.type == "Tween::TweenBehavior::AddObjectPositionXTween2") || (this.type == "Tween::TweenBehavior::AddObjectPositionYTween2") || (this.type == "Tween::TweenBehavior::AddObjectScaleTween2") || (this.type == "SetCenter") || (this.type == "SetCenterX") || (this.type == "SetCenterY") || (this.type == "FlippableCapability::FlippableBehavior::FlipY") || (this.type == "FlippableCapability::FlippableBehavior::FlipX") || (this.type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || (this.type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || (this.type == "ActivateBehavior") || StringTools.startsWith(this.type, "TopDownMovementBehavior::Simulate") || (this.type == "AdvancedJump::HorizontalDash::SimulateDashKey") || (this.type == "AdvancedJump::DiveDash::SimulateDiveKey") || StringTools.startsWith(this.type, "HedgehogPlatformer::HedgehogCharacter::Simulate") || (this.type == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || (this.type == "PlatformBehavior::SimulateLeftKey") || (this.type == "PlatformBehavior::SimulateRightKey") || (this.type == "PlatformBehavior::SimulateJumpKey") || (this.type == "PlatformBehavior::SimulateUpKey") || (this.type == "PlatformBehavior::SimulateDownKey") || (this.type == "PlatformBehavior::SimulateLadderKey") || (this.type == "TextContainerCapability::TextContainerBehavior::SetValue") || (this.type == "TextInput::TextInputObject::SetText") || (this.type == "TextInput::TextInputObject::Focus") || (this.type == "TextObject::String") || (this.type == "EnableEffect") || (this.type == "SetEffectStringParameter") || (this.type == "SetEffectDoubleParameter") || (this.type == "SnapToGrid::SnapObjectToVirtualGrid") || (this.type == "SetStringObjectVariable") || (this.type == "SetBooleanObjectVariable") || (this.type == "SetObjectVariableAsBoolean") || (this.type == "Sticker::Sticker::Stick") || (this.type == "ToggleObjectVariableAsBoolean") || (this.type == "PushStringToObjectVariable") || (this.type == "PushNumberToObjectVariable") || (this.type == "ObjectVariableRemoveAt") || (this.type == "PlatformBehavior::SetCanJump") || (this.type == "PlatformBehavior::JumpSpeed") || (this.type == "PlatformBehavior::SimulateControl") || (this.type == "PlatformBehavior::JumpSustainTime") || (this.type == "PlatformBehavior::Gravity") || (this.type == "PlatformBehavior::MaxFallingSpeed") || (this.type == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || (this.type == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || (this.type == "SetX") || (this.type == "SetY") || (this.type == "Show") || (this.type == "Hide") || (this.type == "BehaviorRemapper::RemapForPlatformer::SetCustom") || (this.type == "PauseAnimation") || (this.type == "PlayAnimation") || (this.type == "AnimatableCapability::AnimatableBehavior::PauseAnimation") || (this.type == "AnimatableCapability::AnimatableBehavior::PlayAnimation") || (this.type == "BBText::SetWrappingWidth") || (this.type == "BBText::SetColor") || (this.type == "TextObject::Text::SetFontSize") || (this.type == "TextObject::Scale") || (this.type == "TextObject::WrappingWidth") || (this.type == "ResourceBar::ResourceBar::SetValue") || (this.type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || (this.type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || (this.type == "Tween::StopTween") || (this.type == "Tween::TweenBehavior::AddObjectVariableTween3") || (this.type == "Tween::TweenBehavior::AddObjectOpacityTween3") || (StringTools.startsWith(this.type, "AbilityBar::AbilityBar::") && !StringTools.endsWith(this.type, "::WasTriggered")) || (this.type == "ScoreCounter::ScoreCounter::SetScore") || (this.type == "PanelSpriteButton::PanelSpriteButton::SetLabelText") || (this.type == "PanelSpriteButton::PanelSpriteButton::SetOpacity") || (this.type == "PanelSpriteButton::PanelSpriteButton::Activate") || (this.type == "TopDownMovementBehavior::MaxSpeed") || (this.type == "TopDownMovementBehavior::Deceleration") || StringTools.startsWith(this.type, "TileMap::Set") || (this.type == "TopDownMovementBehavior::IgnoreDefaultControls") || (this.type == "ChangeLayer") || (this.type == "ChangeScaleWidth") || (this.type == "ChangeScaleHeight") || (this.type == "SetXY") || (this.type == "MettreXY") || (this.type == "MettreX") || (this.type == "MettreY") || (this.type == "Health::Health::Hit") || (this.type == "Health::Health::SetHealth") || (this.type == "MagneticEffect::MagneticEffect::Attraction") || (this.type == "MagneticEffect::MagneticEffect::StopAttraction") || (StringTools.startsWith(this.type, "RectangleMovement::RectangleMovement::") && !StringTools.contains(this.type, "::Is")) || (this.type == "CurvedMovement::SpeedPathMovement::SetPath") || (this.type == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || (this.type == "CurvedMovement::SpeedPathMovement::AccelarateAt") || (this.type == "AddForceVers") || (this.type == "AddForceTowardObject") || (this.type == "PutAroundPosition") || (this.type == "PutAroundObject") || (this.type == "AddForceAL") || (this.type == "AddForceXY") || (this.type == "ChangeScale") || (this.type == "ChangePlan") || (this.type == "SetZOrder") || (this.type == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || (this.type == "SpineObject::SpineObject::SetAnimation") || (this.type == "ChangeAnimationSpeedScale") || (this.type == "PlatformBehavior::MaxSpeed") || (this.type == "FlipX") || (this.type == "AnimatableCapability::AnimatableBehavior::SetName") || StringTools.startsWith(this.type, "Bounce::Bounce::BounceOff") || (this.type == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (this.type == "DraggablePhysics::DraggablePhysics::SetMaxForce") || (this.type == "DraggablePhysics::DraggablePhysics::SetMouseButton") || (this.type == "DraggablePhysics::DraggablePhysics::SetFrequency") || (this.type == "DraggablePhysics::DraggablePhysics::SetDamping") || (this.type == "DraggablePhysics::DraggablePhysics::ReleaseDrag") || (this.type == "PanelSpriteSlider::PanelSpriteSlider::SetValue") || (this.type == "PanelSpriteSlider::PanelSpriteSlider::Activate") || (this.type == "ScalableCapability::ScalableBehavior::SetX") || (this.type == "ScalableCapability::ScalableBehavior::SetY") || (this.type == "ResizableCapability::ResizableBehavior::SetWidth") || (this.type == "ResizableCapability::ResizableBehavior::SetHeight") || (this.type == "FaceForward::FaceForward::SetRotationSpeed") || (this.type == "Checkbox::Checkbox::SetChecked") || (this.type == "DraggableSliderControl::DraggableSliderControl::SetValue") || (this.type == "DraggableSliderControl::DraggableSliderControl::SetValueMax") || (this.type == "BitmapText::SetTint") || (this.type == "BitmapText::BitmapTextObject::SetText") || (this.type == "BitmapText::BitmapTextObject::SetOpacity") || (this.type == "ScalableCapability::ScalableBehavior::SetValue") || (this.type == "ChangeColor") || (this.type == "Opacity") || (this.type == "Rotate") || (this.type == "RotateTowardPosition") || (this.type == "TourneVersPos") || (this.type == "TourneVers") || (this.type == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || (this.type == "RotateTowardAngle") || (this.type == "TiledUnitsBar::TiledUnitsBar::SetValue") || (this.type == "TiledSpriteObject::Width") || (this.type == "TiledSpriteObject::SetOpacity") || (this.type == "TiledSpriteObject::XOffset") || (this.type == "TiledSpriteObject::YOffset") || (this.type == "SeparateFromObjects") || (this.type == "AddForceTowardPosition") || (this.type == "PathfindingBehavior::MaxSpeed") || (this.type == "PathfindingBehavior::SetDestination") || (this.type == "NavMeshPathfinding::MoveTo") || (this.type == "CharacterMovement::ChooseAnimationDirection") || (this.type == "DrawPathfinding::DrawPathfinding::DrawPathfinding") || (this.type == "SetAngle") || (this.type == "ChangeDirection") || (this.type == "Arreter") || (this.type == "ClearForces") || (this.type == "ChangeSprite") || (this.type == "ChangeAnimation") || (this.type == "SetAnimationName") || (this.type == "AnimatableCapability::AnimatableBehavior::SetIndex");
        final end : Int = this.selection.size();
        {
            this.selected = 0;
            while (this.selected < end) {
                // continue skips the update below
            final layer : GDGameLayer = this.selection.get(this.selected);
            if (action) {
                if (!(this.buttonFilter.length == 0) && this.buttonInverted == this.buttonMatches(layer, this.buttonFilter)) {
                    { this.selected++; continue; }
                }
                if (this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject) && this.matchesCaptions(layer)) {
                    this.change(layer);
                }
            } else if (this.pointerFilter && !this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                { this.selected++; continue; }
            } else if (this.inverted != this.test(layer)) {
                this.pick(picked, layer);
                return true;
            }
                this.selected++;
            }
        }
        return action;
    }

    // throws Exception
    private function test(layer : GDGameLayer) : Bool {
        if (("GamepadTester::GamepadTester::PlayerId" == this.type)) {
            return layer.gamepadTester.length > 0 && this.matches(layer.gamepadTester[0].player, 1);
        }
        if (("ResizableCapability::ResizableBehavior::Width" == this.type)) {
            return this.matches((jre.lang.JavaNumber.promoted(layer.strokeSurface == GDStrokeSurface.EMPTY) ? layer.gdObject.width : layer.strokeSurface.width()), 2);
        }
        if (("ResizableCapability::ResizableBehavior::Height" == this.type)) {
            return this.matches((jre.lang.JavaNumber.promoted(layer.strokeSurface == GDStrokeSurface.EMPTY) ? layer.gdObject.height : layer.strokeSurface.height()), 2);
        }
        if (StringTools.startsWith(this.type, "PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false;
            }
            final path : GDFieldPath = this.state.fieldPaths.get(layer);
            final x : Float = jre.lang.JavaNumber.toFloat(this.number("CursorX()"));
            final y : Float = jre.lang.JavaNumber.toFloat(this.number("CursorY()"));
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y);
            }
            if (StringTools.endsWith(this.type, "::HasIntersectionWithBall")) {
                final fields : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), fields);
                for (jforeachN211120 in jre.lang.JavaIterable.of(fields)) {
                    var field : GDGameLayer = jforeachN211120;
                    if (!field.isDestroyed() && path.intersects(field.field, x, y)) {
                        return true;
                    }
                }
                return false;
            }
            return path.condition(this.type);
        }
        final anyType : GDObject = layer.gdObject;
        if (StringTools.startsWith(this.type, "PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, this.type, this.p(1), this.p(2));
        }
        if (("ObjectStack::ObjectStack::CheckHeight" == this.type)) {
            return this.state.stack(layer).size() == this.n(2);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == this.type)) {
            return layer.field.contains(this.n(2), this.n(3));
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == this.type)) {
            return layer.field.valueAt(this.n(2), this.n(3)) > this.n(4);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == this.type)) {
            return jre.lang.JavaNumber.promoted(layer.field.fillOutside() == this.copySetting(2));
        }
        if (("ToggleSwitch::ToggleSwitch::IsChecked" == this.type)) {
            return layer.control().checked();
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == this.type)) {
            return this.state.justSwitched(layer, this.state.checked(layer));
        }
        if (("PanelSpriteButton::PanelSpriteButton::IsActivated" == this.type)) {
            return this.state.enabled(layer, "ButtonFSM");
        }
        if ((StringTools.startsWith(this.type, "ButtonStates::ButtonFSM::") || StringTools.startsWith(this.type, "PanelSpriteButton::PanelSpriteButton::")) && (StringTools.endsWith(this.type, "::IsIdle") || StringTools.endsWith(this.type, "::IsClicked") || StringTools.endsWith(this.type, "::IsPressed") || StringTools.endsWith(this.type, "::IsPressedOutside") || StringTools.endsWith(this.type, "::IsHovered"))) {
            final buttonBehavior : String = (StringTools.startsWith(this.type, "PanelSpriteButton::") ? "ButtonFSM" : this.p(1));
            return this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type);
        }
        if ((this.type == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner(layer).spawned;
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == this.type)) {
            return this.state.checked(layer);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == this.type)) {
            return this.state.justSwitched(layer, true);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == this.type)) {
            return this.state.justSwitched(layer, false);
        }
        if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == this.type)) {
            return layer.isVisible() && this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        }
        if (("DraggablePhysics::DraggablePhysics::IsBeingDragged" == this.type)) {
            return this.state.physics().dragging(layer);
        }
        if (("MultitouchJoystick::MultitouchJoystick::IsPressed" == this.type) || ("MultitouchJoystick::MultitouchButton::IsPressed" == this.type)) {
            return this.state.pressing(layer);
        }
        if (("MultitouchJoystick::MultitouchButton::IsReleased" == this.type)) {
            return this.state.clicked(layer);
        }
        if (("ObjectStack::ObjectStack::Height" == this.type)) {
            return this.matches(this.state.stack(layer).size(), 2);
        }
        if (("ObjectStack::ObjectStack::IsEmpty" == this.type)) {
            return this.state.stack(layer).isEmpty();
        }
        if (("ObjectStack::Contains" == this.type) || ("ObjectStack::ContainsAt" == this.type) || ("ObjectStack::HasOnTop" == this.type) || ("ObjectStack::ContainsBetween" == this.type)) {
            final owners : ArrayList<GDGameLayer> = new ArrayList();
            this.collect(this.p(1), owners);
            for (jforeachN213620 in jre.lang.JavaIterable.of(this.context)) {
                var candidate : GDGameLayer = jforeachN213620;
                if (candidate != null && owners.contains(candidate)) {
                    owners.clear();
                    owners.add(candidate);
                    break;
                }
            }
            final interval : Bool = (this.type == "ObjectStack::ContainsBetween");
            final at : Bool = (this.type == "ObjectStack::ContainsAt");
            final low : Int = (interval || at ? jre.lang.JavaMath.d2i(this.n(4)) : 0);
            final high : Int = (interval ? jre.lang.JavaMath.d2i(this.n(5)) : (at ? low : Integer.MAX_VALUE));
            for (jforeachN214090 in jre.lang.JavaIterable.of(owners)) {
                var owner : GDGameLayer = jforeachN214090;
                final stack : ArrayList<GDGameLayer> = this.state.stack(owner);
                final position : Int = stack.indexOf(layer);
                if (position < 0) {
                    continue;
                }
                if ((this.type == "ObjectStack::HasOnTop")) {
                    if (position == jre.lang.JavaNumber.toInt(stack.size() - 1)) {
                        return true;
                    }
                } else if (position >= low && position <= high) {
                    return true;
                }
            }
            return false;
        }
        if (("ThreeDFlip::ThreeDFlip::IsFlipped" == this.type)) {
            return this.state.flipped(layer);
        }
        if (("AdvancedJump::AdvancedJump::CanCoyoteJump" == this.type)) {
            return this.state.platforms.canCoyoteJump(layer);
        }
        if (("AbilityBar::AbilityBar::WasTriggered" == this.type)) {
            return layer.abilities.triggered(this.s(1));
        }
        if (("ScoreCounter::ScoreCounter::Score" == this.type)) {
            return this.matches(layer.score(), 1);
        }
        if ((this.type == "Swipe::Swipe::IsDone")) {
            final gesture : GDInstructionState_Swipe = this.state.objectSwipe;
            gesture.enabled = true;
            return jre.lang.JavaNumber.promoted(gesture.endFrame == this.state.frameIndex()) && jre.lang.JavaNumber.promoted(gesture.end - gesture.start <= this.swipeSeconds * 1000.0) && jre.lang.JavaNumber.promoted(gesture.measure("Length") >= this.swipeDistance);
        }
        if (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == this.type) && this.state.hasViewControl(layer)) {
            return this.state.draggingControl(layer);
        }
        if (StringTools.startsWith(this.type, "RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(this.type.substring(this.type.lastIndexOf(String.fromCharCode(":".code)) + 1));
        }
        if (StringTools.startsWith(this.type, "Flash::Flash") && StringTools.endsWith(this.type, "::IsFlashing")) {
            final kind : String = this.type.substring(7, this.type.lastIndexOf("::"));
            return this.state.flash(layer, this.p(1), kind, 0.1).running();
        }
        if ((this.type == "CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2);
        }
        if ((this.type == "Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer);
        }
        if (this.behaviorExpressions.containsKey(this.type)) {
            final node : GDNode = this.behaviorExpressions.get(this.type);
            final args : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.parameters.length + 1) null]);
            args[1] = layer;
            args[2] = this.p(1);
            final others : ArrayList<GDGameLayer> = new ArrayList();
            for (p in 2...this.parameters.length) {
                this.collect(this.p(p), others);
                args[p + 1] = (others.isEmpty() ? cast this.s(p) : others.get(0));
            }
            node.processExtensionParams(args, haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...args.length) 0.0]));
            final result : Any = node.getReturnValue();
            if (Std.isOfType(result, String) && this.parameters.length >= 4) {
                return GDInstructionOperands.compare(Reflect.compare(((cast result : String)), this.s(3)), this.p(2), 0);
            }
            if (jre.lang.JavaObject.isNumber(result) && this.parameters.length >= 4 && (("=" == this.p(2)) || ("!=" == this.p(2)) || jre.lang.JavaString.startsWith(this.p(2), "<") || jre.lang.JavaString.startsWith(this.p(2), ">"))) {
                return this.matches(jre.lang.JavaObject.doubleValue(((cast result : Dynamic))), 2);
            }
            return jre.lang.JavaObject.equals(true, result);
        }
        { final jswitch_N216892 = this.type; var jcase_N216892 : Int = 1000000;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Tween::Exists" || jswitch_N216892 == "Tween::HasFinished")) jcase_N216892 = 0;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Tween::IsPlaying")) jcase_N216892 = 1;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "CompareObjectTimer")) jcase_N216892 = 2;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "AnimatableCapability::AnimatableBehavior::Index")) jcase_N216892 = 3;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "OpacityCapability::OpacityBehavior::Value")) jcase_N216892 = 4;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" || jswitch_N216892 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way")) jcase_N216892 = 5;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround")) jcase_N216892 = 6;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TopDownMovementBehavior::IsMoving")) jcase_N216892 = 7;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Distance")) jcase_N216892 = 8;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ZOrder" || jswitch_N216892 == "Plan")) jcase_N216892 = 9;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TileMap::TilemapJsonFile")) jcase_N216892 = 10;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TileMap::DisplayMode")) jcase_N216892 = 11;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TileMap::LayerIndex")) jcase_N216892 = 12;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Sprite")) jcase_N216892 = 13;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround")) jcase_N216892 = 14;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PathfindingBehavior::Speed")) jcase_N216892 = 15;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "BehaviorActivated")) jcase_N216892 = 16;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "CharacterMovement::IsMoving")) jcase_N216892 = 17;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "NavMeshPathfinding::DestinationReached")) jcase_N216892 = 18;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "NavMeshPathfinding::PathFound")) jcase_N216892 = 19;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Physics2::IsSleeping")) jcase_N216892 = 20;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Physics2::JointFirstObject")) jcase_N216892 = 21;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PathfindingBehavior::PathFound")) jcase_N216892 = 22;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ScalableCapability::ScalableBehavior::X")) jcase_N216892 = 23;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ScalableCapability::ScalableBehavior::Y")) jcase_N216892 = 24;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ResizableCapability::ResizableBehavior::Width")) jcase_N216892 = 25;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ResizableCapability::ResizableBehavior::Height")) jcase_N216892 = 26;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ScaleWidth")) jcase_N216892 = 27;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "BBText::IsWrappingWidth")) jcase_N216892 = 28;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::ToggleRequested")) jcase_N216892 = 29;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::WasPlaying")) jcase_N216892 = 30;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::WasPaused")) jcase_N216892 = 31;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::Play")) jcase_N216892 = 32;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::Pause")) jcase_N216892 = 33;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::Mute")) jcase_N216892 = 34;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::Loop")) jcase_N216892 = 35;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::Volume")) jcase_N216892 = 36;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Video::CurrentTime")) jcase_N216892 = 37;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Opacity" || jswitch_N216892 == "CompareOpacity" || jswitch_N216892 == "TextObject::Opacity")) jcase_N216892 = 38;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PosX")) jcase_N216892 = 39;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PosY")) jcase_N216892 = 40;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ObjectVariableChildCount")) jcase_N216892 = 41;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "BooleanObjectVariable")) jcase_N216892 = 42;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ObjectVariableAsBoolean")) jcase_N216892 = 43;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TextInput::TextInputObject::IsInputSubmitted")) jcase_N216892 = 44;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TextInput::TextInputObject::Focused")) jcase_N216892 = 45;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "CompareObjectText" || jswitch_N216892 == "TextInput::TextInputObject::Text")) jcase_N216892 = 46;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TextContainerCapability::TextContainerBehavior::Value")) jcase_N216892 = 47;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "VarObjet")) jcase_N216892 = 48;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "NumberObjectVariable")) jcase_N216892 = 49;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "StringObjectVariable")) jcase_N216892 = 50;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "IsEffectEnabled")) jcase_N216892 = 51;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Checkbox::Checkbox::IsChecked")) jcase_N216892 = 52;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged")) jcase_N216892 = 53;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "LevelSelector::LevelSelector::IsAnyLevelChosen")) jcase_N216892 = 54;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TopDownMovementBehavior::XVelocity")) jcase_N216892 = 55;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "TopDownMovementBehavior::YVelocity")) jcase_N216892 = 56;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Visible")) jcase_N216892 = 57;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Invisible")) jcase_N216892 = 58;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Arret")) jcase_N216892 = 59;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Animation")) jcase_N216892 = 60;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::CanJump")) jcase_N216892 = 61;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::IsJumping")) jcase_N216892 = 62;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Turret::Turret::IsMoving")) jcase_N216892 = 63;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::IsMoving")) jcase_N216892 = 64;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) jcase_N216892 = 65;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::IsFalling")) jcase_N216892 = 66;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::IsOnLadder")) jcase_N216892 = 67;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PlatformBehavior::IsOnFloor")) jcase_N216892 = 68;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PanelSpriteButton::PanelSpriteButton::IsClicked" || jswitch_N216892 == "ButtonStates::ButtonFSM::IsClicked")) jcase_N216892 = 69;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ObjectTimerPaused")) jcase_N216892 = 70;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ObjectTimer")) jcase_N216892 = 71;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "ButtonStates::ButtonFSM::IsHovered")) jcase_N216892 = 72;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "PanelSpriteButton::PanelSpriteButton::IsPressed" || jswitch_N216892 == "ButtonStates::ButtonFSM::IsPressed")) jcase_N216892 = 73;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "FlippableCapability::FlippableBehavior::FlippedX")) jcase_N216892 = 74;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "FlippableCapability::FlippableBehavior::FlippedY")) jcase_N216892 = 75;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "HasNoForces")) jcase_N216892 = 76;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "DraggableBehavior::Dragged")) jcase_N216892 = 77;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled")) jcase_N216892 = 78;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "DraggableBehavior::Dropped")) jcase_N216892 = 79;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Physics2::IsStatic")) jcase_N216892 = 80;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Physics2::LinearVelocityLength")) jcase_N216892 = 81;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "Physics2::CollisionStarted" || jswitch_N216892 == "Physics2::Collision")) jcase_N216892 = 82;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "CollisionPoint")) jcase_N216892 = 83;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "SpineObject::SpineObject::Animation")) jcase_N216892 = 84;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "AnimatableCapability::AnimatableBehavior::Name")) jcase_N216892 = 85;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "AnimationName")) jcase_N216892 = 86;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "SourisSurObjet" || jswitch_N216892 == "IsCursorOnObject")) jcase_N216892 = 87;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded")) jcase_N216892 = 88;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "AnimationEnded" || jswitch_N216892 == "AnimationEnded2")) jcase_N216892 = 89;
            if (jcase_N216892 == 1000000 && (jswitch_N216892 == "AngleOfDisplacement" || jswitch_N216892 == "IsTotalForceAngleAround")) jcase_N216892 = 90;
            if (jcase_N216892 == 1000000) jcase_N216892 = 91;
            do {
                if (jcase_N216892 <= 0) {
                return this.state.tweens.finished(layer, this.s(2));
                }
                if (jcase_N216892 <= 1) {
                return this.state.tweens.playing(layer, this.s(2));
                }
                if (jcase_N216892 <= 2) {
                return this.matches(this.state.objectSeconds(layer, this.s(1)), 2);
                }
                if (jcase_N216892 <= 3) {
                return this.matches(anyType.animation, 2);
                }
                if (jcase_N216892 <= 4) {
                return this.matches(anyType.opacity, 2);
                }
                if (jcase_N216892 <= 5) {
                if (!(Std.isOfType(anyType, SoftJoystickInterface)) || !this.state.pointerDown()) {
                    return false;
                }
                final stick : SoftJoystickInterface = (cast anyType : SoftJoystickInterface);
                if (!this.state.hasPointer(stick.getId())) {
                    return false;
                }
                final stickX : Float = jre.lang.JavaNumber.toFloat(stick.StickForceX());
                final stickY : Float = jre.lang.JavaNumber.toFloat(stick.StickForceY());
                if (jre.lang.JavaMath.dmax(jre.lang.JavaMath.dabs(stickX), jre.lang.JavaMath.dabs(stickY)) < 0.1) {
                    return false;
                }
                if (StringTools.endsWith(this.type, "8Way")) {
                    final vertical : String = (jre.lang.JavaMath.dabs(stickY) > 0.4142 * jre.lang.JavaMath.dabs(stickX) ? ((stickY < 0.0 ? "Down" : "Up")) : "");
                    final horizontal : String = (jre.lang.JavaMath.dabs(stickX) > 0.4142 * jre.lang.JavaMath.dabs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : "");
                    return jre.lang.JavaString.equalsIgnoreCase((vertical + horizontal), this.s(1));
                }
                final pushed : String = (jre.lang.JavaMath.dabs(stickX) > jre.lang.JavaMath.dabs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")));
                return (pushed.toLowerCase() == this.s(1).toLowerCase());
                }
                if (jcase_N216892 <= 6) {
                return this.state.topDown.movingAround(layer, this.n(2), this.n(3));
                }
                if (jcase_N216892 <= 7) {
                return this.state.topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0;
                }
                if (jcase_N216892 <= 8) {
                final distanceTargets : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(1), distanceTargets);
                final limit : Float = this.n(2);
                for (jforeachN218680 in jre.lang.JavaIterable.of(distanceTargets)) {
                    var otherLayer : GDGameLayer = jforeachN218680;
                    if (layer != otherLayer && !otherLayer.isDestroyed() && jre.lang.JavaMath.hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY())
             < limit) {
                        return true;
                    }
                }
                return false;
                }
                if (jcase_N216892 <= 9) {
                return this.matches(anyType.zOrder - anyType.placementDepthBase, 1);
                }
                if (jcase_N216892 <= 10) {
                return jre.lang.JavaObject.equals(layer.tiledScene.file, this.p(1));
                }
                if (jcase_N216892 <= 11) {
                return jre.lang.JavaObject.equals(layer.tiledScene.mode, this.s(1));
                }
                if (jcase_N216892 <= 12) {
                return this.matches(layer.tiledScene.index, 1);
                }
                if (jcase_N216892 <= 13) {
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1);
                }
                if (jcase_N216892 <= 14) {
                return this.state.paths.movingAround(layer, this.n(2), this.n(3));
                }
                if (jcase_N216892 <= 15) {
                return this.matches(this.state.paths.speed(layer), 2);
                }
                if (jcase_N216892 <= 16) {
                return this.state.enabled(layer, this.p(1));
                }
                if (jcase_N216892 <= 17) {
                return this.state.topDown.moving(layer) || this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
                }
                if (jcase_N216892 <= 18) {
                return this.state.navigation.reached(layer);
                }
                if (jcase_N216892 <= 19) {
                return this.state.navigation.found(layer);
                }
                if (jcase_N216892 <= 20) {
                return this.state.physics().sleeping(layer);
                }
                if (jcase_N216892 <= 21) {
                return this.state.physics().firstJointBody(layer, jre.lang.JavaMath.d2i(this.n(2)));
                }
                if (jcase_N216892 <= 22) {
                return this.state.paths.found(layer);
                }
                if (jcase_N216892 <= 23) {
                return this.matches(anyType.scaleX, 2);
                }
                if (jcase_N216892 <= 24) {
                return this.matches(anyType.scaleY, 2);
                }
                if (jcase_N216892 <= 25) {
                return this.matches(anyType.width, 2);
                }
                if (jcase_N216892 <= 26) {
                return this.matches(anyType.height, 2);
                }
                if (jcase_N216892 <= 27) {
                return this.matches(anyType.scaleX, 1);
                }
                if (jcase_N216892 <= 28) {
                return this.matches(layer.textStyle().wrap, 1);
                }
                if (jcase_N216892 <= 29) {
                {
                    if (!this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                        return anyType.video.toggleRequested(false);
                    }
                    if (this.state.held("Space")) {
                        return anyType.video.toggleRequested(true);
                    }
                    if (!this.state.pointerReleased("Left")) {
                        return anyType.video.toggleRequested(false);
                    }
                    final videoControls : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(1), videoControls);
                    for (jforeachN220729 in jre.lang.JavaIterable.of(videoControls)) {
                        var button : GDGameLayer = jforeachN220729;
                        if (this.state.clicked(button)) {
                            return anyType.video.toggleRequested(true);
                        }
                    }
                    this.collect(this.p(2), videoControls);
                    for (jforeachN220898 in jre.lang.JavaIterable.of(videoControls)) {
                        var control : GDGameLayer = jforeachN220898;
                        if (this.state.clicked(control)) {
                            return anyType.video.toggleRequested(false);
                        }
                    }
                    return anyType.video.toggleRequested(this.state.clicked(layer));
                }
                }
                if (jcase_N216892 <= 30) {
                return anyType.video.wasPlaying();
                }
                if (jcase_N216892 <= 31) {
                return !anyType.video.wasPlaying();
                }
                if (jcase_N216892 <= 32) {
                return anyType.video.playing();
                }
                if (jcase_N216892 <= 33) {
                return !anyType.video.playing();
                }
                if (jcase_N216892 <= 34) {
                return anyType.video.muted();
                }
                if (jcase_N216892 <= 35) {
                return anyType.video.looping();
                }
                if (jcase_N216892 <= 36) {
                return this.matches(anyType.video.volume(), 1);
                }
                if (jcase_N216892 <= 37) {
                return this.matches(anyType.video.time(), 1);
                }
                if (jcase_N216892 <= 38) {
                return this.matches(anyType.opacity, 1);
                }
                if (jcase_N216892 <= 39) {
                return this.matches(anyType.X(), 1);
                }
                if (jcase_N216892 <= 40) {
                return this.matches(anyType.Y(), 1);
                }
                if (jcase_N216892 <= 41) {
                return this.matches(this.variables.count(anyType, this.structurePath(this.p(1))), 2);
                }
                if (jcase_N216892 <= 42) {
                final booleanPath : String = (this.p(1).contains("[") ? this.structurePath(this.p(1)) : this.p(1));
                return jre.lang.JavaNumber.promoted((this.variables.has(anyType, booleanPath) && jre.lang.JavaObject.equals(true, this.variables.get(anyType, booleanPath))) == (this.p(2).toLowerCase() == "true"));
                }
                if (jcase_N216892 <= 43) {
                return jre.lang.JavaNumber.promoted(jre.lang.JavaObject.equals(true, this.variables.get(anyType, this.p(1))) == (this.p(2).toLowerCase() == "true"));
                }
                if (jcase_N216892 <= 44) {
                return this.isSubmitted(layer);
                }
                if (jcase_N216892 <= 45) {
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus();
                }
                if (jcase_N216892 <= 46) {
                return GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(layer.Text(), this.s(2)), this.p(1), 0);
                }
                if (jcase_N216892 <= 47) {
                return GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(layer.Text(), this.s(3)), this.p(2), 0);
                }
                if (jcase_N216892 <= 48) {
                if (this.p(3).contains(".Variable(") || Std.isOfType(this.variables.get(anyType, this.p(1)), String)) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                }
                }
                if (jcase_N216892 <= 49) {
                final objectNumber : Any = this.variables.get(anyType, this.p(1));
                return this.matches((jre.lang.JavaObject.isNumber(objectNumber) ? jre.lang.JavaObject.doubleValue(((cast objectNumber : Dynamic))) : 0), 2);
                }
                if (jcase_N216892 <= 50) {
                final value : String = (this.variables.has(anyType, this.p(1)) ? Std.string(this.variables.get(anyType, this.p(1))) : "");
                return GDInstructionOperands.compare(Reflect.compare(value, this.s(3)), this.p(2), 0);
                }
                if (jcase_N216892 <= 51) {
                final effect : String = this.s(1);
                return anyType.hasEffect(effect) && !("false" == this.state.effects(layer).get(effect));
                }
                if (jcase_N216892 <= 52) {
                return layer.control().checked();
                }
                if (jcase_N216892 <= 53) {
                return this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer);
                }
                if (jcase_N216892 <= 54) {
                return layer.selector.chosen > 0;
                }
                if (jcase_N216892 <= 55) {
                return this.matches(this.state.topDown.velocity(layer, true), 2);
                }
                if (jcase_N216892 <= 56) {
                return this.matches(this.state.topDown.velocity(layer, false), 2);
                }
                if (jcase_N216892 <= 57) {
                return layer.isVisible();
                }
                if (jcase_N216892 <= 58) {
                return !layer.isVisible();
                }
                if (jcase_N216892 <= 59) {
                return jre.lang.JavaNumber.promoted(layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0) && jre.lang.JavaNumber.promoted(layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0) && jre.lang.JavaNumber.promoted(layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0);
                }
                if (jcase_N216892 <= 60) {
                return this.matches(anyType.animation, 1);
                }
                if (jcase_N216892 <= 61) {
                return this.state.platforms.canJump(layer);
                }
                if (jcase_N216892 <= 62) {
                return this.state.platforms.jumping(layer);
                }
                if (jcase_N216892 <= 63) {
                return layer.gdObject.turret(this.p(1)).moving();
                }
                if (jcase_N216892 <= 64) {
                return this.state.platforms.moving(layer);
                }
                if (jcase_N216892 <= 65) {
                return this.state.platforms.movingEvenALittle(layer);
                }
                if (jcase_N216892 <= 66) {
                return this.state.platforms.falling(layer);
                }
                if (jcase_N216892 <= 67) {
                return this.state.platforms.onLadder(layer);
                }
                if (jcase_N216892 <= 68) {
                return this.state.platforms.grounded(layer);
                }
                if (jcase_N216892 <= 69) {
                return this.state.clicked(layer);
                }
                if (jcase_N216892 <= 70) {
                return this.state.objectTimerPaused(layer, this.s(1));
                }
                if (jcase_N216892 <= 71) {
                return this.state.objectTimerReached(layer, this.s(1), this.n(2));
                }
                if (jcase_N216892 <= 72) {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
                }
                if (jcase_N216892 <= 73) {
                return this.state.pressing(layer);
                }
                if (jcase_N216892 <= 74) {
                return anyType.scaleX < 0;
                }
                if (jcase_N216892 <= 75) {
                return anyType.scaleY < 0;
                }
                if (jcase_N216892 <= 76) {
                return jre.lang.JavaNumber.promoted(this.state.eventForces.speed(layer) == 0) && jre.lang.JavaNumber.promoted(layer.isMovingX() == 0) && jre.lang.JavaNumber.promoted(layer.isMovingY() == 0);
                }
                if (jcase_N216892 <= 77) {
                return this.state.dragging(layer, this.p(1));
                }
                if (jcase_N216892 <= 78) {
                return this.state.dragCancelled(layer);
                }
                if (jcase_N216892 <= 79) {
                return this.state.dropped(layer);
                }
                if (jcase_N216892 <= 80) {
                return this.state.physics().stationary(layer);
                }
                if (jcase_N216892 <= 81) {
                return this.matches(jre.lang.JavaMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false))
            , 2);
                }
                if (jcase_N216892 <= 82) {
                final colliders : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), colliders);
                return this.state.physics().touching(layer, colliders, ("Physics2::CollisionStarted" == this.type));
                }
                if (jcase_N216892 <= 83) {
                return this.state.platforms.contains(layer, (jre.lang.JavaMath.roundD(this.n(1) + jre.lang.JavaNumber.promoted(this.originX* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(anyType.scaleX))))).low, (jre.lang.JavaMath.roundD(this.n(2) + jre.lang.JavaNumber.promoted(this.originY* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(anyType.scaleY))))).low);
                }
                if (jcase_N216892 <= 84) {
                return GDInstructionOperands.compare(anyType.animationMixingDuration, this.p(1), this.n(2));
                }
                if (jcase_N216892 <= 85) {
                return GDInstructionOperands.compare(jre.lang.JavaObject.compareTo(anyType.getAnimationFromIndex(anyType.animation), this.s(3)), this.p(2), 0);
                }
                if (jcase_N216892 <= 86) {
                return jre.lang.JavaObject.equals(this.s(1), anyType.getAnimationFromIndex(anyType.animation));
                }
                if (jcase_N216892 <= 87) {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
                }
                if (jcase_N216892 <= 88) {
                return layer.singleFrameEnded() || layer.hasAnimationEnded();
                }
                if (jcase_N216892 <= 89) {
                return layer.hasAnimationEnded();
                }
                if (jcase_N216892 <= 90) {
                final vx : Float = jre.lang.JavaNumber.toFloat(layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled());
                final vy : Float = jre.lang.JavaNumber.toFloat(layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled());
                final angle : Float = (this.state.eventForces.speed(layer) > 0 ? this.state.eventForces.angle(layer) : ((Math.atan2(jre.lang.JavaNumber.toFloat(vy), jre.lang.JavaNumber.toFloat(vx))) * 180 / Math.PI));
                if (("AngleOfDisplacement" == this.type)) {
                    return jre.lang.JavaMath.dabs(this.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))) < this.n(2) / 2.0;
                }
                return GDInstruction.around(angle, this.n(1), this.n(2));
                }
                if (jcase_N216892 <= 91) {
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1);
                }
            } while (false);
            throw new jre.lang.IllegalStateException("unreachable");
        }
    }

    public static function around(angle : Float, target : Float, tolerance : Float) : Bool {
        return jre.lang.JavaNumber.promoted(jre.lang.JavaMath.abs(jre.lang.JavaMath.IEEEremainder(angle - target, 360)
            ) <= tolerance);
    }

    // throws Exception
    private function centerPosition(position : Int, size : Int, op : Int) : Int {
        final center : Float = position + size * 0.5;
        final value : Float = this.n(op + 1);
        switch (this.p(op)) {
            case switchValue if (switchValue == "+"):
                return position + jre.lang.JavaMath.d2i(value);
            case switchValue if (switchValue == "-"):
                return position - jre.lang.JavaMath.d2i(value);
            case switchValue if (switchValue == "*"):
                return jre.lang.JavaMath.d2i((center * value - size * 0.5));
            case switchValue if (switchValue == "/"):
                return (value == 0.0 ? position : jre.lang.JavaMath.d2i((center / value - size * 0.5)));
            default:
                return jre.lang.JavaMath.d2i((value - size * 0.5));
        }
    }

    // throws Exception
    public function reflect(factory : GDExtensionObjectList) : Bool {
        this.collect(this.p(5), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        final surface : Int = this.selection.get(0).getYP();
        this.collect(this.p(2), this.selection);
        {
            this.selected = 0;
            while (this.selected < this.selection.size()) {
                // continue skips the update below
            final source : GDGameLayer = this.selection.get(this.selected);
            if (source.isDestroyed()) {
                { this.selected++; continue; }
            }
            if (!this.state.reflections.containsKey(source)) {
                this.state.reflections.put(source, new HashMap());
            }
            final copies : HashMap<String, GDGameLayer> = this.state.reflections.get(source);
            final target : String = this.p(1);
            final x : Int = source.getXP();
            final y : Int = jre.lang.JavaNumber.toInt(2 * surface - source.getYP() - source.gdObject.height + jre.lang.JavaMath.d2i(this.n(3)));
            if (!copies.containsKey(target) || copies.get(target).isDestroyed()) {
                copies.put(target, factory.create(this.state, x, y, this.s(7)));
            }
            final mirror : GDGameLayer = copies.get(target);
            if (("yes" == this.p(8)) || ("true" == this.p(8))) {
                mirror.setDestroyed(true);
                copies.remove(target);
                { this.selected++; continue; }
            }
            mirror.setVisible(source.isVisible() && y >= source.getYP() + this.n(9));
            mirror.reflect(source, x, y, jre.lang.JavaMath.d2i(this.n(4)));
                this.selected++;
            }
        }
        return true;
    }

    // throws Exception
    private function bounce(layer : GDGameLayer) : Void {
        final obstacles : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(this.p(2), obstacles);
        for (jforeachN229339 in jre.lang.JavaIterable.of(obstacles)) {
            var obstacle : GDGameLayer = jforeachN229339;
            if (obstacle == layer || obstacle.isDestroyed()) {
                continue;
            }
            if (obstacle.field != GDMarchingField.EMPTY) {
                final shift : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) 0.0]);
                if (!GDInstruction.fieldContact(obstacle.field, layer, shift)) {
                    continue;
                }
                final horizontal : Bool = shift[0] != 0.0;
                final sign : Int = (((horizontal ? shift[0] : shift[1])) < 0.0 ? -1 : 1);
                if (horizontal) {
                    final value : haxe.Int64 = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * jre.lang.JavaNumber.toInt(jre.lang.JavaMath.abs(value)));
                } else {
                    final value : haxe.Int64 = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * jre.lang.JavaNumber.toInt(jre.lang.JavaMath.abs(value)));
                }
                this.state.eventForces.reflect(layer, horizontal, sign);
                layer.setPosition(layer.getXP() + jre.lang.JavaMath.d2i(shift[0]), layer.getYP() + jre.lang.JavaMath.d2i(shift[1]), layer.getZP());
                layer.gdObject.forceAngle = layer.linearVelocityAngle();
                layer.updateGDObject(0);
                break;
            }
            if (obstacle.gdObject.orbitSurface && jre.lang.JavaNumber.promoted(layer.gdObject.Angle() == 0) && this.state.eventForces.speed(layer) > 0 && (this.type == "Bounce::Bounce::BounceOff")) {
                final contact : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...3) 0.0]);
                if (!GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                    continue;
                }
                this.state.eventForces.reflectNormal(layer, contact[0], contact[1]);
                layer.setPosition(layer.getXP() + (jre.lang.JavaMath.roundD(contact[0] * contact[2])).low, layer.getYP() + (jre.lang.JavaMath.roundD(contact[1] * contact[2])).low, layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            final dx : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.min(layer.getX2(), obstacle.getX2()) - jre.lang.JavaMath.max(layer.getXP(), obstacle.getXP()));
            final dy : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.min(layer.getY2(), obstacle.getY2()) - jre.lang.JavaMath.max(layer.getYP(), obstacle.getYP()));
            if (dx < 0 || dy < 0) {
                continue;
            }
            final horizontal : Bool = StringTools.endsWith(this.type, "Horizontally") || (!StringTools.endsWith(this.type, "Vertically") && dx < dy);
            final x : Int = layer.getXP();
            final y : Int = layer.getYP();
            if (horizontal) {
                final sign : Int = (x + layer.getX2() < obstacle.getXP() + obstacle.getX2() ? -1 : 1);
                final value : haxe.Int64 = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * jre.lang.JavaNumber.toInt(jre.lang.JavaMath.abs(value)));
                this.state.eventForces.reflect(layer, true, sign);
                layer.setPosition(x + sign * (dx + 1), y, layer.getZP());
            } else {
                final sign : Int = (y + layer.getY2() < obstacle.getYP() + obstacle.getY2() ? -1 : 1);
                final value : haxe.Int64 = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * jre.lang.JavaNumber.toInt(jre.lang.JavaMath.abs(value)));
                this.state.eventForces.reflect(layer, false, sign);
                layer.setPosition(x, y + sign * (dy + 1), layer.getZP());
            }
            layer.gdObject.forceAngle = layer.linearVelocityAngle();
            layer.updateGDObject(0);
            break;
        }
    }

    // throws Exception
    public function speedValue(current : Float, operator_ : Int) : Float {
        final operand : Float = this.n(operator_ + 1);
        switch (this.p(operator_)) {
            case switchValue if (switchValue == "+"):
                return current + operand;
            case switchValue if (switchValue == "-"):
                return current - operand;
            case switchValue if (switchValue == "*"):
                return current * operand;
            case switchValue if (switchValue == "/"):
                return (operand == 0.0 ? current : current / operand);
            default:
                return operand;
        }
    }

    private final spawnTarget : haxe.ds.Vector<GDExtensionObjectList>;
    // throws Exception
    public function spawn(index : Int, picked : haxe.ds.Vector<GDGameLayer>, target : GDExtensionObjectList) : Bool {
        this.spawnTarget[0] = target;
        return this.execute(index, picked);
    }

    public static function moveStackRange(destination : ArrayList<GDGameLayer>, height : Int, source : ArrayList<GDGameLayer>, lower : Int, upper : Int) : Void {
        final first : Int = jre.lang.JavaMath.imax(0, lower);
        final last : Int = jre.lang.JavaMath.imin(upper, source.size() - 1);
        if (first > last) {
            return;
        }
        final position : Int = (height < 0 ? jre.lang.JavaMath.imax(0, destination.size() + height) : jre.lang.JavaMath.imin(height, destination.size()));
        final moved : ArrayList<GDGameLayer> = new ArrayList(source.subList(first, last + 1));
        source.subList(first, last + 1).clear();
        destination.addAll(jre.lang.JavaMath.imin(position, destination.size()), moved);
    }

    // throws Exception
    private function change(layer : GDGameLayer) : Void {
        if (layer.strokeSurface != GDStrokeSurface.EMPTY && StringTools.startsWith(this.type, "PrimitiveDrawing::")) {
            final surface : GDStrokeSurface = layer.strokeSurface;
            { final jswitch_N233971 = this.type; var jcase_N233971 : Int = 1000000;
                if (jcase_N233971 == 1000000 && (jswitch_N233971 == "PrimitiveDrawing::Drawer::ClearShapes")) jcase_N233971 = 0;
                if (jcase_N233971 == 1000000 && (jswitch_N233971 == "PrimitiveDrawing::OutlineColor" || jswitch_N233971 == "PrimitiveDrawing::FillColor")) jcase_N233971 = 1;
                if (jcase_N233971 == 1000000 && (jswitch_N233971 == "PrimitiveDrawing::LineV2")) jcase_N233971 = 2;
                if (jcase_N233971 == 1000000 && (jswitch_N233971 == "PrimitiveDrawing::Circle")) jcase_N233971 = 3;
                if (jcase_N233971 == 1000000) jcase_N233971 = 4;
                do {
                    if (jcase_N233971 <= 0) {
                    surface.clear();
                    return;
                    }
                    if (jcase_N233971 <= 1) {
                    surface.setColor(GDRichText.rgb(this.s(1)));
                    return;
                    }
                    if (jcase_N233971 <= 2) {
                    {
                        final x : Float = this.n(3);
                        final y : Float = this.n(4);
                        final start : Bool = jre.lang.JavaNumber.promoted(surface.width() == 0) && this.state.pressNumber() > 0;
                        final priorX : Float = (start ? x : this.n(1));
                        final priorY : Float = (start ? y : this.n(2));
                        surface.stroke(priorX- jre.lang.JavaNumber.toFloat(layer.getXP()), priorY- jre.lang.JavaNumber.toFloat(layer.getYP()), x- jre.lang.JavaNumber.toFloat(layer.getXP()), y- jre.lang.JavaNumber.toFloat(layer.getYP()), this.n(5));
                        return;
                    }
                    }
                    if (jcase_N233971 <= 3) {
                    final centerX : Float = this.n(1)- jre.lang.JavaNumber.toFloat(layer.getXP());
                    final centerY : Float = this.n(2)- jre.lang.JavaNumber.toFloat(layer.getYP());
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3));
                    return;
                    }
                    if (jcase_N233971 <= 4) {
                    break;
                    }
                } while (false);
            }
        }
        if (this.fieldCellWidth > 0 && jre.lang.JavaNumber.promoted(layer.field == GDMarchingField.EMPTY)) {
            layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight);
            layer.field.setInterpolated(true);
            layer.field.setFill(255, 255, 255, 255);
        }
        if (StringTools.startsWith(this.type, "Flash::Flash")) {
            final kind : String = this.type.substring(7, this.type.lastIndexOf("::"));
            final flash : GDFlash = this.state.flash(layer, this.p(1), kind, 0.1);
            if (StringTools.endsWith(this.type, "::Stop")) {
                flash.stop(layer, this.state);
            } else if (StringTools.endsWith(this.type, "::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2));
            } else if (StringTools.endsWith(this.type, "::Flash")) {
                final opacity : Bool = (kind == "FlashOpacity");
                flash.start(layer, this.state, this.n((opacity ? 3 : 2)), ((kind == "FlashColor") ? this.util.createTint(GDInstruction.tintColor(this.s(3))) : layer.gdObject.basicColor), (opacity ? this.n(4) : 0), ((kind == "FlashEffect") ? this.s(3) : ""));
            }
            return;
        }
        { final jswitch_N235871 = this.type; var jcase_N235871 : Int = 1000000;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlayingCard::PlayingCard::SetCardId")) jcase_N235871 = 0;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "GamepadTester::GamepadTester::SetPlayerId")) jcase_N235871 = 1;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Player::PlayerBehavior::PutBomb")) jcase_N235871 = 2;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Player::PlayerBehavior::AllowToWalkOnBomb")) jcase_N235871 = 3;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Player::PlayerBehavior::SeparateFromBomb")) jcase_N235871 = 4;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectStack::ObjectStack::MoveInto")) jcase_N235871 = 5;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectStack::ObjectStack::AddOnTop")) jcase_N235871 = 6;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectStack::ObjectStack::Remove")) jcase_N235871 = 7;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectStack::ObjectStack::Clear")) jcase_N235871 = 8;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectStack::ObjectStack::Shuffle")) jcase_N235871 = 9;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ThreeDFlip::ThreeDFlip::Flip")) jcase_N235871 = 10;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ThreeDFlip::ThreeDFlip::FlipToSecond")) jcase_N235871 = 11;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) jcase_N235871 = 12;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) jcase_N235871 = 13;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectSpawner::ObjectSpawner::SpawnObject")) jcase_N235871 = 14;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "FlipX")) jcase_N235871 = 15;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "FlippableCapability::FlippableBehavior::FlipX" || jswitch_N235871 == "FlippableCapability::FlippableBehavior::FlipY")) jcase_N235871 = 16;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::ClearField")) jcase_N235871 = 17;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth")) jcase_N235871 = 18;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight")) jcase_N235871 = 19;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside")) jcase_N235871 = 20;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::SetThreshold")) jcase_N235871 = 21;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::MergeField")) jcase_N235871 = 22;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::TransformField")) jcase_N235871 = 23;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::FloodFrom" || jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom")) jcase_N235871 = 24;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Territory::Territory::Initialize")) jcase_N235871 = 25;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PathPainter::PathPainter::DrawPathOnField")) jcase_N235871 = 26;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PathPainter::PathPainter::Abort" || jswitch_N235871 == "PathPainter::PathPainter::Reset")) jcase_N235871 = 27;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) jcase_N235871 = 28;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::ClampField")) jcase_N235871 = 29;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::SetGridValue")) jcase_N235871 = 30;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::AddHill")) jcase_N235871 = 31;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::AddLine")) jcase_N235871 = 32;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::AddDisk" || jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::MaskDisk")) jcase_N235871 = 33;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::DrawField")) jcase_N235871 = 34;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes")) jcase_N235871 = 35;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SnapToGrid::SnapObjectToVirtualGrid")) jcase_N235871 = 36;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PrimitiveDrawing::OutlineOpacity")) jcase_N235871 = 37;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PrimitiveDrawing::OutlineSize")) jcase_N235871 = 38;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PrimitiveDrawing::Rectangle")) jcase_N235871 = 39;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PrimitiveDrawing::FillOpacity")) jcase_N235871 = 40;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PrimitiveDrawing::OutlineColor" || jswitch_N235871 == "PrimitiveDrawing::FillColor" || jswitch_N235871 == "PrimitiveDrawing::LineV2" || jswitch_N235871 == "PrimitiveDrawing::Line" || jswitch_N235871 == "PrimitiveDrawing::Circle")) jcase_N235871 = 41;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::AddDistanceJoint" || jswitch_N235871 == "Physics2::AddRevoluteJointBetweenTwoBodies" || jswitch_N235871 == "Physics2::AddPrismaticJoint" || jswitch_N235871 == "Physics2::AddPulleyJoint" || jswitch_N235871 == "Physics2::AddGearJoint" || jswitch_N235871 == "Physics2::AddWheelJoint" || jswitch_N235871 == "Physics2::AddWeldJoint" || jswitch_N235871 == "Physics2::AddRopeJoint" || jswitch_N235871 == "Physics2::AddFrictionJoint" || jswitch_N235871 == "Physics2::AddMotorJoint")) jcase_N235871 = 42;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::AddMouseJoint")) jcase_N235871 = 43;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::AddRevoluteJoint")) jcase_N235871 = 44;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::SetFixedRotation")) jcase_N235871 = 45;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::SetDynamic")) jcase_N235871 = 46;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::SetStatic")) jcase_N235871 = 47;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::LinearVelocityX" || jswitch_N235871 == "Physics2::LinearVelocityY")) jcase_N235871 = 48;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::LinearVelocityAngle")) jcase_N235871 = 49;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::LinearDamping")) jcase_N235871 = 50;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::ApplyForce")) jcase_N235871 = 51;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::ApplyPolarImpulse" || jswitch_N235871 == "Physics2::ApplyPolarForce")) jcase_N235871 = 52;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::ApplyTorque")) jcase_N235871 = 53;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::ApplyImpulse")) jcase_N235871 = 54;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::ApplyImpulseTowardPosition")) jcase_N235871 = 55;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Physics2::ApplyForceTowardPosition")) jcase_N235871 = 56;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ActivateBehavior")) jcase_N235871 = 57;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PanelSpriteButton::PanelSpriteButton::Activate")) jcase_N235871 = 58;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) jcase_N235871 = 59;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) jcase_N235871 = 60;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TileMap::SetAnimationSpeedScale")) jcase_N235871 = 61;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TileMap::SetDisplayMode")) jcase_N235871 = 62;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TileMap::SetLayerIndex")) jcase_N235871 = 63;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TileMap::SetTilemapJsonFile")) jcase_N235871 = 64;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::IgnoreDefaultControls")) jcase_N235871 = 65;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::MaxSpeed" || jswitch_N235871 == "TopDownMovementBehavior::Deceleration")) jcase_N235871 = 66;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::SimulateLeftKey")) jcase_N235871 = 67;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::SimulateRightKey")) jcase_N235871 = 68;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::SimulateUpKey")) jcase_N235871 = 69;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::SimulateDownKey")) jcase_N235871 = 70;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TopDownMovementBehavior::SimulateControl")) jcase_N235871 = 71;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AdvancedJump::HorizontalDash::SimulateDashKey")) jcase_N235871 = 72;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AdvancedJump::DiveDash::SimulateDiveKey")) jcase_N235871 = 73;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey")) jcase_N235871 = 74;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey")) jcase_N235871 = 75;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" || jswitch_N235871 == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) jcase_N235871 = 76;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateLeftKey")) jcase_N235871 = 77;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateRightKey")) jcase_N235871 = 78;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateUpKey")) jcase_N235871 = 79;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateDownKey")) jcase_N235871 = 80;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateLadderKey")) jcase_N235871 = 81;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateJumpKey")) jcase_N235871 = 82;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::StopTween")) jcase_N235871 = 83;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::TweenBehavior::AddObjectVariableTween3")) jcase_N235871 = 84;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::TweenBehavior::AddObjectOpacityTween3")) jcase_N235871 = 85;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::TweenBehavior::AddObjectOpacityTween2" || jswitch_N235871 == "Tween::AddObjectOpacityTween")) jcase_N235871 = 86;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::TweenBehavior::AddObjectScaleTween2" || jswitch_N235871 == "Tween::AddObjectScaleTween")) jcase_N235871 = 87;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::AddObjectAngleTween")) jcase_N235871 = 88;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::TweenBehavior::AddObjectPositionTween2" || jswitch_N235871 == "Tween::AddObjectPositionTween")) jcase_N235871 = 89;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::TweenBehavior::AddObjectPositionXTween2" || jswitch_N235871 == "Tween::TweenBehavior::AddObjectPositionYTween2")) jcase_N235871 = 90;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Tween::AddObjectPositionXTween" || jswitch_N235871 == "Tween::AddObjectPositionYTween")) jcase_N235871 = 91;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SetCenter" || jswitch_N235871 == "SetCenterX" || jswitch_N235871 == "SetCenterY")) jcase_N235871 = 92;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::MaxSpeed")) jcase_N235871 = 93;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SpineObject::SpineObject::SetAnimation")) jcase_N235871 = 94;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeAnimationSpeedScale" || jswitch_N235871 == "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) jcase_N235871 = 95;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Show" || jswitch_N235871 == "Hide")) jcase_N235871 = 96;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PauseAnimation" || jswitch_N235871 == "AnimatableCapability::AnimatableBehavior::PauseAnimation")) jcase_N235871 = 97;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlayAnimation" || jswitch_N235871 == "AnimatableCapability::AnimatableBehavior::PlayAnimation")) jcase_N235871 = 98;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeSprite")) jcase_N235871 = 99;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeAnimation" || jswitch_N235871 == "AnimatableCapability::AnimatableBehavior::SetIndex")) jcase_N235871 = 100;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AnimatableCapability::AnimatableBehavior::SetName" || jswitch_N235871 == "SetAnimationName")) jcase_N235871 = 101;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TextContainerCapability::TextContainerBehavior::SetValue")) jcase_N235871 = 102;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TextInput::TextInputObject::Focus")) jcase_N235871 = 103;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TextInput::TextInputObject::SetText" || jswitch_N235871 == "TextObject::String")) jcase_N235871 = 104;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::JumpSpeed")) jcase_N235871 = 105;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::Gravity")) jcase_N235871 = 106;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::MaxFallingSpeed")) jcase_N235871 = 107;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::JumpSustainTime")) jcase_N235871 = 108;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) jcase_N235871 = 109;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) jcase_N235871 = 110;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PrimitiveDrawing::Drawer::ClearShapes")) jcase_N235871 = 111;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SetCanJump")) jcase_N235871 = 112;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PlatformBehavior::SimulateControl")) jcase_N235871 = 113;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeLayer")) jcase_N235871 = 114;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SetXY" || jswitch_N235871 == "MettreXY")) jcase_N235871 = 115;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SetX" || jswitch_N235871 == "SetY" || jswitch_N235871 == "MettreX" || jswitch_N235871 == "MettreY")) jcase_N235871 = 116;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "VideoAction::Play")) jcase_N235871 = 117;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "VideoAction::Pause")) jcase_N235871 = 118;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "VideoAction::Mute")) jcase_N235871 = 119;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "VideoAction::Loop")) jcase_N235871 = 120;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "VideoAction::SetVolume")) jcase_N235871 = 121;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "VideoAction::SetTime")) jcase_N235871 = 122;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ModVarObjet" || jswitch_N235871 == "SetNumberObjectVariable")) jcase_N235871 = 123;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Bounce::Bounce::BounceOff" || jswitch_N235871 == "Bounce::Bounce::BounceOffHorizontally" || jswitch_N235871 == "Bounce::Bounce::BounceOffVertically")) jcase_N235871 = 124;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) jcase_N235871 = 125;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) jcase_N235871 = 126;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ResourceBar::ResourceBar::SetValue")) jcase_N235871 = 127;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AbilityBar::AbilityBar::AddAbility")) jcase_N235871 = 128;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AbilityBar::AbilityBar::SetLocked")) jcase_N235871 = 129;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AbilityBar::AbilityBar::SetHighlighted")) jcase_N235871 = 130;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AbilityBar::AbilityBar::ResetAllCooldowns")) jcase_N235871 = 131;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ScoreCounter::ScoreCounter::SetScore")) jcase_N235871 = 132;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PanelSpriteButton::PanelSpriteButton::SetLabelText")) jcase_N235871 = 133;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TextObject::Text::SetFontSize")) jcase_N235871 = 134;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TextObject::Scale")) jcase_N235871 = 135;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TextObject::WrappingWidth")) jcase_N235871 = 136;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "BBText::SetWrappingWidth")) jcase_N235871 = 137;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "BBText::SetColor")) jcase_N235871 = 138;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" || jswitch_N235871 == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" || jswitch_N235871 == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" || jswitch_N235871 == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" || jswitch_N235871 == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" || jswitch_N235871 == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects")) jcase_N235871 = 139;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ScalableCapability::ScalableBehavior::SetY" || jswitch_N235871 == "ChangeScaleHeight")) jcase_N235871 = 140;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ScalableCapability::ScalableBehavior::SetX" || jswitch_N235871 == "ChangeScaleWidth")) jcase_N235871 = 141;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeScale")) jcase_N235871 = 142;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "LevelSelector::LevelSelector::SetUnlockedLevelCount")) jcase_N235871 = 143;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "LevelSelector::LevelSelector::SetStarsFromArray")) jcase_N235871 = 144;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "LevelSelector::LevelSelector::GoToPageOfLevel")) jcase_N235871 = 145;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SetZOrder" || jswitch_N235871 == "ChangePlan")) jcase_N235871 = 146;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Health::Health::Hit")) jcase_N235871 = 147;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Health::Health::SetHealth")) jcase_N235871 = 148;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Turret::Turret::MoveClockwise")) jcase_N235871 = 149;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Turret::Turret::MoveCounterClockwise")) jcase_N235871 = 150;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Turret::Turret::MoveToward")) jcase_N235871 = 151;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Turret::Turret::SetAimingAngleToward")) jcase_N235871 = 152;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Turret::Turret::SetAimingAngle")) jcase_N235871 = 153;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PutAroundObject")) jcase_N235871 = 154;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PutAroundPosition")) jcase_N235871 = 155;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MagneticEffect::MagneticEffect::StopAttraction")) jcase_N235871 = 156;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MagneticEffect::MagneticEffect::Attraction")) jcase_N235871 = 157;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "RectangleMovement::RectangleMovement::ToogleClockwise")) jcase_N235871 = 158;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "RectangleMovement::RectangleMovement::TeleportToCorner")) jcase_N235871 = 159;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "RectangleMovement::RectangleMovement::SetLeft" || jswitch_N235871 == "RectangleMovement::RectangleMovement::SetRight" || jswitch_N235871 == "RectangleMovement::RectangleMovement::SetTop" || jswitch_N235871 == "RectangleMovement::RectangleMovement::SetBottom" || jswitch_N235871 == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" || jswitch_N235871 == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration")) jcase_N235871 = 160;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "CurvedMovement::SpeedPathMovement::SetPath")) jcase_N235871 = 161;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) jcase_N235871 = 162;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "CurvedMovement::SpeedPathMovement::AccelarateAt")) jcase_N235871 = 163;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TourneVers" || jswitch_N235871 == "AddForceTowardObject" || jswitch_N235871 == "AddForceVers")) jcase_N235871 = 164;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AddForceAL")) jcase_N235871 = 165;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AddForceXY")) jcase_N235871 = 166;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Delete")) jcase_N235871 = 167;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PauseObjectTimer" || jswitch_N235871 == "UnPauseObjectTimer")) jcase_N235871 = 168;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "RemoveObjectTimer")) jcase_N235871 = 169;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ResetObjectTimer")) jcase_N235871 = 170;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "DrawPathfinding::DrawPathfinding::DrawPathfinding")) jcase_N235871 = 171;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PathfindingBehavior::MaxSpeed")) jcase_N235871 = 172;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "CharacterMovement::ChooseAnimationDirection")) jcase_N235871 = 173;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "NavMeshPathfinding::MoveTo")) jcase_N235871 = 174;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PathfindingBehavior::SetDestination")) jcase_N235871 = 175;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) jcase_N235871 = 176;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "RotateTowardAngle")) jcase_N235871 = 177;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TiledUnitsBar::TiledUnitsBar::SetValue")) jcase_N235871 = 178;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TiledSpriteObject::XOffset")) jcase_N235871 = 179;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TiledSpriteObject::YOffset")) jcase_N235871 = 180;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SeparateFromObjects")) jcase_N235871 = 181;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "AddForceTowardPosition")) jcase_N235871 = 182;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TourneVersPos" || jswitch_N235871 == "RotateTowardPosition")) jcase_N235871 = 183;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) jcase_N235871 = 184;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "DraggablePhysics::DraggablePhysics::SetMouseButton")) jcase_N235871 = 185;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "DraggablePhysics::DraggablePhysics::ReleaseDrag")) jcase_N235871 = 186;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "DraggablePhysics::DraggablePhysics::SetMaxForce" || jswitch_N235871 == "DraggablePhysics::DraggablePhysics::SetFrequency" || jswitch_N235871 == "DraggablePhysics::DraggablePhysics::SetDamping")) jcase_N235871 = 187;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "FaceForward::FaceForward::SetRotationSpeed")) jcase_N235871 = 188;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PanelSpriteSlider::PanelSpriteSlider::SetValue")) jcase_N235871 = 189;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PanelSpriteSlider::PanelSpriteSlider::Activate")) jcase_N235871 = 190;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Checkbox::Checkbox::SetChecked")) jcase_N235871 = 191;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "DraggableSliderControl::DraggableSliderControl::SetValue")) jcase_N235871 = 192;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "DraggableSliderControl::DraggableSliderControl::SetValueMax")) jcase_N235871 = 193;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "BitmapText::SetTint")) jcase_N235871 = 194;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "BitmapText::BitmapTextObject::SetText")) jcase_N235871 = 195;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "BehaviorRemapper::RemapForPlatformer::SetCustom")) jcase_N235871 = 196;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Recolorizer::SpriteRecolorizer::Recolorize" || jswitch_N235871 == "Recolorizer::PanelSpriteRecolorizer::Recolorize" || jswitch_N235871 == "Recolorizer::TiledSpriteRecolorizer::Recolorize")) jcase_N235871 = 197;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Recolorizer::SpriteRecolorizer::ResetColor" || jswitch_N235871 == "Recolorizer::PanelSpriteRecolorizer::ResetColor" || jswitch_N235871 == "Recolorizer::TiledSpriteRecolorizer::ResetColor")) jcase_N235871 = 198;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeColor")) jcase_N235871 = 199;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ResizableCapability::ResizableBehavior::SetWidth" || jswitch_N235871 == "ResizableCapability::ResizableBehavior::SetHeight")) jcase_N235871 = 200;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "TiledSpriteObject::Width")) jcase_N235871 = 201;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "OpacityCapability::OpacityBehavior::SetValue" || jswitch_N235871 == "TiledSpriteObject::SetOpacity" || jswitch_N235871 == "PanelSpriteButton::PanelSpriteButton::SetOpacity" || jswitch_N235871 == "BitmapText::BitmapTextObject::SetOpacity" || jswitch_N235871 == "Opacity")) jcase_N235871 = 202;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ScalableCapability::ScalableBehavior::SetValue")) jcase_N235871 = 203;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Rotate")) jcase_N235871 = 204;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ChangeDirection" || jswitch_N235871 == "SetAngle")) jcase_N235871 = 205;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Arreter" || jswitch_N235871 == "ClearForces")) jcase_N235871 = 206;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SetStringObjectVariable")) jcase_N235871 = 207;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "CancellableDraggable::CancellableDraggable::CancelLastDragging" || jswitch_N235871 == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) jcase_N235871 = 208;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Sticker::Sticker::Unstick")) jcase_N235871 = 209;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "Sticker::Sticker::Stick")) jcase_N235871 = 210;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "SetObjectVariableAsBoolean" || jswitch_N235871 == "SetBooleanObjectVariable")) jcase_N235871 = 211;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ToggleObjectVariableAsBoolean")) jcase_N235871 = 212;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PushStringToObjectVariable")) jcase_N235871 = 213;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "ObjectVariableRemoveAt")) jcase_N235871 = 214;
            if (jcase_N235871 == 1000000 && (jswitch_N235871 == "PushNumberToObjectVariable")) jcase_N235871 = 215;
            if (jcase_N235871 == 1000000) jcase_N235871 = 216;
            do {
                if (jcase_N235871 <= 0) {
                this.setCardId(layer, this.p(1), this.n(2));
                break;
                }
                if (jcase_N235871 <= 1) {
                final priorId : Int = (layer.gamepadTester.length == 0 ? 1 : layer.gamepadTester[0].player);
                final playerId : Int = jre.lang.JavaMath.d2i(this.adjusted_double_int(priorId, 1));
                layer.gamepadTester = haxe.ds.Vector.fromArrayCopy(([new GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)] : Array<GDGamepadTester>));
                layer.setTextGeometry(this.testerWidth, this.testerHeight);
                break;
                }
                if (jcase_N235871 <= 2) {
                this.putBomb(layer);
                break;
                }
                if (jcase_N235871 <= 3) {
                this.bombContact(layer, true);
                break;
                }
                if (jcase_N235871 <= 4) {
                this.bombContact(layer, false);
                break;
                }
                if (jcase_N235871 <= 5) {
                {
                    final sources : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(3), sources);
                    final height : Int = jre.lang.JavaMath.d2i(this.n(2));
                    final lower : Int = jre.lang.JavaMath.d2i(this.n(5));
                    final upper : Int = jre.lang.JavaMath.d2i(this.n(6));
                    for (jforeachN236771 in jre.lang.JavaIterable.of(sources)) {
                        var source : GDGameLayer = jforeachN236771;
                        GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper);
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 6) {
                final additions : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), additions);
                if (this.newestStackMember && additions.size() > 1) {
                    additions.subList(0, additions.size() - 1).clear();
                }
                final stack : ArrayList<GDGameLayer> = this.state.stack(layer);
                for (jforeachN237238 in jre.lang.JavaIterable.of(additions)) {
                    var addition : GDGameLayer = jforeachN237238;
                    if (!stack.contains(addition)) {
                        stack.add(addition);
                    }
                }
                break;
                }
                if (jcase_N235871 <= 7) {
                final removals : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), removals);
                this.state.stack(layer).removeAll(removals);
                break;
                }
                if (jcase_N235871 <= 8) {
                this.state.stack(layer).clear();
                break;
                }
                if (jcase_N235871 <= 9) {
                {
                    final cards : ArrayList<GDGameLayer> = this.state.stack(layer);
                    {
                        var i : Int = jre.lang.JavaNumber.toInt(cards.size() - 1);
                        while (i > 0) {
                        final otherIndex : Int = jre.lang.JavaMath.d2i((Math.random() * (i + 1)));
                        final card : GDGameLayer = cards.get(i);
                        cards.set(i, cards.get(otherIndex));
                        cards.set(otherIndex, card);
                            i--;
                        }
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 10) {
                layer.gdObject.scaleX = -layer.gdObject.scaleX;
                break;
                }
                if (jcase_N235871 <= 11) {
                this.state.flip(layer, ("yes" == this.p(2)) || ("true" == this.p(2)));
                break;
                }
                if (jcase_N235871 <= 12) {
                final owner : GDObjectSpawner = this.state.spawner(layer);
                owner.capacityField = jre.lang.JavaMath.d2i(this.adjusted(owner.capacityField, 2));
                break;
                }
                if (jcase_N235871 <= 13) {
                jre.lang.JavaField.op(this.state.spawner(layer).periodField = jre.lang.JavaMath.dmax(0, this.n(2)));
                break;
                }
                if (jcase_N235871 <= 14) {
                this.state.spawner(layer).spawn(this.state, layer, this.spawnTarget[0]);
                break;
                }
                if (jcase_N235871 <= 15) {
                final legacyFlip : Bool = ("yes" == this.p(1)) || ("oui" == this.p(1)) || (this.p(1).toLowerCase() == "true");
                layer.gdObject.scaleX = cast (jre.lang.JavaNumber.promoted(jre.lang.JavaMath.abs(layer.gdObject.scaleX) * ((legacyFlip ? -1 : 1))));
                break;
                }
                if (jcase_N235871 <= 16) {
                final flip : Bool = ("yes" == this.p(2)) || ("oui" == this.p(2)) || (this.p(2).toLowerCase() == "true");
                if (StringTools.endsWith(this.type, "FlipY")) {
                    layer.gdObject.scaleY = cast (jre.lang.JavaNumber.promoted(jre.lang.JavaMath.abs(layer.gdObject.scaleY) * ((flip ? -1 : 1))));
                } else {
                    layer.gdObject.scaleX = cast (jre.lang.JavaNumber.promoted(jre.lang.JavaMath.abs(layer.gdObject.scaleX) * ((flip ? -1 : 1))));
                }
                break;
                }
                if (jcase_N235871 <= 17) {
                layer.field.clear();
                break;
                }
                if (jcase_N235871 <= 18) {
                layer.field.setCellSize(this.n(2), layer.field.cellHeight());
                break;
                }
                if (jcase_N235871 <= 19) {
                layer.field.setCellSize(layer.field.cellWidth(), this.n(2));
                break;
                }
                if (jcase_N235871 <= 20) {
                layer.field.setFillOutside(this.copySetting(2));
                break;
                }
                if (jcase_N235871 <= 21) {
                layer.field.setThreshold(this.n(2));
                break;
                }
                if (jcase_N235871 <= 22) {
                {
                    final fields : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(2), fields);
                    final operation : String = this.s(4);
                    for (jforeachN239852 in jre.lang.JavaIterable.of(fields)) {
                        var field : GDGameLayer = jforeachN239852;
                        if (!field.isDestroyed()) {
                            layer.field.merge(field.field, operation);
                        }
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 23) {
                layer.field.transform(this.n(2), this.n(3));
                break;
                }
                if (jcase_N235871 <= 24) {
                layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), (this.p(6).isEmpty() ? 0 : this.n(6)), StringTools.endsWith(this.type, "::UpsidedownFloodFrom"));
                break;
                }
                if (jcase_N235871 <= 25) {
                layer.field.initializeTerritory(19);
                break;
                }
                if (jcase_N235871 <= 26) {
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    final fields : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(2), fields);
                    for (jforeachN240527 in jre.lang.JavaIterable.of(fields)) {
                        var field : GDGameLayer = jforeachN240527;
                        if (!field.isDestroyed()) {
                            this.state.fieldPaths.get(layer).deposit(field.field);
                        }
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 27) {
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    final path : GDFieldPath = this.state.fieldPaths.get(layer);
                    final cursorX : Float = jre.lang.JavaNumber.toFloat(this.number("CursorX()"));
                    final cursorY : Float = jre.lang.JavaNumber.toFloat(this.number("CursorY()"));
                    path.reset(StringTools.endsWith(this.type, "::Reset") && this.state.pointerDown("Left"), cursorX, cursorY);
                    path.display(layer, cursorX, cursorY);
                    break;
                }
                }
                if (jcase_N235871 <= 28) {
                this.state.setSwitch(layer, !this.state.checked(layer));
                break;
                }
                if (jcase_N235871 <= 29) {
                layer.field.clamp(this.n(2), this.n(3));
                break;
                }
                if (jcase_N235871 <= 30) {
                layer.field.setGridValue(jre.lang.JavaMath.d2i(this.n(2)), jre.lang.JavaMath.d2i(this.n(3)), this.n(4));
                break;
                }
                if (jcase_N235871 <= 31) {
                layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8));
                break;
                }
                if (jcase_N235871 <= 32) {
                layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false);
                break;
                }
                if (jcase_N235871 <= 33) {
                final diskX : Float = this.n(2);
                final diskY : Float = this.n(3);
                layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), StringTools.endsWith(this.type, "MaskDisk"), StringTools.endsWith(this.type, "AddDisk") && ("Addition" == this.s(6)));
                break;
                }
                if (jcase_N235871 <= 34) {
                layer.field.draw();
                break;
                }
                if (jcase_N235871 <= 35) {
                layer.field.updateHitboxes();
                break;
                }
                if (jcase_N235871 <= 36) {
                {
                    final cellWidth : Float = this.n(2);
                    final cellHeight : Float = this.n(3);
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break;
                    }
                    final offsetX : Float = this.n(4);
                    final offsetY : Float = this.n(5);
                    final x : Int = (jre.lang.JavaMath.roundD(cellWidth * Math.ffloor((jre.lang.JavaNumber.toFloat(layer.gdObject.X()) -offsetX) / cellWidth + 0.5) + offsetX)).low;
                    final y : Int = (jre.lang.JavaMath.roundD(cellHeight * Math.ffloor((jre.lang.JavaNumber.toFloat(layer.gdObject.Y()) -offsetY) / cellHeight + 0.5) + offsetY)).low;
                    layer.setPosition(x, y, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
                }
                if (jcase_N235871 <= 37) {
                if (Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing)) {
                    final outline : GDPrimitiveDrawing = (cast layer.primitiveDrawing : GDPrimitiveDrawing);
                    outline.outlineOpacity = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, jre.lang.JavaMath.d2i(this.adjusted(outline.outlineOpacity, 1))));
                }
                break;
                }
                if (jcase_N235871 <= 38) {
                if (this.drawingStyle && Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing)) {
                    final outlines : GDPrimitiveDrawing = (cast layer.primitiveDrawing : GDPrimitiveDrawing);
                    outlines.outlineSize = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.adjusted(outlines.outlineSize, 1)));
                    break;
                }
                layer.control().thickness = jre.lang.JavaMath.imax(0, (jre.lang.JavaMath.roundD(this.adjusted(layer.control().thickness, 1))).low);
                break;
                }
                if (jcase_N235871 <= 39) {
                if (this.drawingStyle && Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing)) {
                    final rectangles : GDPrimitiveDrawing = (cast layer.primitiveDrawing : GDPrimitiveDrawing);
                    final ox : Int = (rectangles.absolute ? layer.getXP() : 0);
                    final oy : Int = (rectangles.absolute ? layer.getYP() : 0);
                    rectangles.rectangle(jre.lang.JavaMath.d2i(this.n(1)) - ox, jre.lang.JavaMath.d2i(this.n(2)) - oy, jre.lang.JavaMath.d2i(this.n(3)) - ox, jre.lang.JavaMath.d2i(this.n(4)) - oy);
                    break;
                }
                this.state.addViewControl(layer);
                final absolute : Bool = Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing) && ((cast layer.primitiveDrawing : GDPrimitiveDrawing)).absolute;
                final shiftX : Int = (absolute ? layer.getXP() : 0);
                final shiftY : Int = (absolute ? layer.getYP() : 0);
                layer.control().rectangle(jre.lang.JavaMath.d2i(this.n(1)) - shiftX, jre.lang.JavaMath.d2i(this.n(2)) - shiftY, jre.lang.JavaMath.d2i(this.n(3)) - shiftX, jre.lang.JavaMath.d2i(this.n(4)) - shiftY, layer.control().outline);
                break;
                }
                if (jcase_N235871 <= 40) {
                if (layer.field != GDMarchingField.EMPTY) {
                    layer.field.setFillOpacity(jre.lang.JavaMath.d2i(this.adjusted(layer.field.fillOpacity(), 1)));
                }
                if (Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing)) {
                    final painter : GDPrimitiveDrawing = (cast layer.primitiveDrawing : GDPrimitiveDrawing);
                    painter.fillOpacity = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, jre.lang.JavaMath.d2i(this.adjusted(painter.fillOpacity, 1))));
                }
                break;
                }
                if (jcase_N235871 <= 41) {
                if (layer.field != GDMarchingField.EMPTY && (this.type == "PrimitiveDrawing::FillColor")) {
                    layer.field.setFillColor(GDRichText.rgb(this.s(1)));
                    break;
                }
                if (Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing)) {
                    final drawing : GDPrimitiveDrawing = (cast layer.primitiveDrawing : GDPrimitiveDrawing);
                    if (StringTools.endsWith(this.type, "Color")) {
                        final rgb : String = this.s(1);
                        drawing.color(StringTools.endsWith(this.type, "FillColor"), ((";;" == rgb) ? 0 : GDRichText.rgb(rgb)));
                    } else {
                        final originX : Int = (drawing.absolute ? layer.getXP() : 0);
                        final originY : Int = (drawing.absolute ? layer.getYP() : 0);
                        final circle : Bool = StringTools.endsWith(this.type, "Circle");
                        drawing.draw(circle, (jre.lang.JavaMath.roundD(this.n(1))).low - originX, (jre.lang.JavaMath.roundD(this.n(2))).low - originY, (circle ? 0 : (jre.lang.JavaMath.roundD(this.n(3))).low - originX), (circle ? 0 : (jre.lang.JavaMath.roundD(this.n(4))).low - originY), (jre.lang.JavaMath.roundD(this.n((circle ? 3 : 5)))).low);
                    }
                }
                break;
                }
                if (jcase_N235871 <= 42) {
                var jointId : Int = 0;
                if (("Physics2::AddGearJoint" == this.type)) {
                    jointId = this.state.physics().gear(this);
                } else {
                    final partners : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p((("Physics2::AddMotorJoint" == this.type) ? 2 : 4)), partners);
                    if (partners.isEmpty()) {
                        break;
                    }
                    jointId = this.state.physics().connect(this.type, layer, this.sourceLayer(partners), this);
                }
                final output : String = this.p(this.parameters.length - 1);
                if (jointId > 0 && !(output.length == 0)) {
                    this.variables.set(this.scene, output, jointId);
                }
                break;
                }
                if (jcase_N235871 <= 43) {
                final handle : Int = this.state.physics().mouse(layer, this.n(2), this.n(3), (this.p(4).isEmpty() ? 500 : this.n(4)), (this.p(5).isEmpty() ? 10 : this.n(5)), (this.p(6).isEmpty() ? 1 : this.n(6)));
                if (!this.p(7).isEmpty()) {
                    this.variables.set(this.scene, this.p(7), handle);
                }
                break;
                }
                if (jcase_N235871 <= 44) {
                if (!this.state.physics().ready()) {
                    this.state.afterSeconds(0, new GDInstruction_Anon_change_1(this));
                    break;
                }
                final joint : Int = this.state.physics().pivot(layer, this.n(2), this.n(3), ("yes" == this.p(4)), this.n(5), this.n(6), this.n(7), ("yes" == this.p(8)), this.n(9), this.n(10));
                if (!this.p(11).isEmpty()) {
                    this.variables.set(this.scene, this.p(11), joint);
                }
                break;
                }
                if (jcase_N235871 <= 45) {
                this.state.physics().fixedRotation(layer, ("yes" == this.p(2)) || (this.p(2).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 46) {
                this.state.physics().dynamic_(layer);
                break;
                }
                if (jcase_N235871 <= 47) {
                this.state.physics().stationaryMode(layer);
                break;
                }
                if (jcase_N235871 <= 48) {
                final physics : GDPhysicsWorld = this.state.physics();
                final velocityX : Bool = StringTools.endsWith(this.type, "X");
                final v : Float = this.speedValue(physics.velocity(layer, velocityX), 2);
                physics.velocity(layer, (velocityX ? v : physics.velocity(layer, true)), (velocityX ? physics.velocity(layer, false) : v));
                break;
                }
                if (jcase_N235871 <= 49) {
                final radians : Float = ((this.n(2)) * Math.PI / 180);
                final velocity : Float = this.n(3);
                this.state.physics().velocity(layer, velocity * Math.cos(radians), velocity * Math.sin(radians));
                break;
                }
                if (jcase_N235871 <= 50) {
                this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2));
                break;
                }
                if (jcase_N235871 <= 51) {
                this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
                }
                if (jcase_N235871 <= 52) {
                final forceAngleRadians : Float = ((this.n(2)) * Math.PI / 180);
                final magnitude : Float = this.n(3);
                if ((this.type == "Physics2::ApplyPolarImpulse")) {
                    this.state.physics().impulseAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                } else {
                    this.state.physics().forceAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                }
                break;
                }
                if (jcase_N235871 <= 53) {
                this.state.physics().torque(layer, this.n(2));
                break;
                }
                if (jcase_N235871 <= 54) {
                this.state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
                }
                if (jcase_N235871 <= 55) {
                this.state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
                }
                if (jcase_N235871 <= 56) {
                this.state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
                }
                if (jcase_N235871 <= 57) {
                final enabled : Bool = ("yes" == this.p(2)) || ("oui" == this.p(2)) || (this.p(2).toLowerCase() == "true");
                if (("PlatformerObject" == this.p(1))) {
                    this.state.platforms.active(layer, enabled);
                } else {
                    this.state.enableBehavior(layer, this.p(1), enabled);
                }
                break;
                }
                if (jcase_N235871 <= 58) {
                this.state.enableBehavior(layer, "ButtonFSM", ("yes" == this.p(1)) || ("oui" == this.p(1)) || (this.p(1).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 59) {
                this.state.enableBehavior(layer, "Joystick", ("yes" == this.p(1)) || (this.p(1).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 60) {
                if (Std.isOfType(layer.gdObject, SoftJoystickInterface) && this.state.startedTouches() > 0) {
                    final id : Int = this.state.startedId(0);
                    ((cast layer.gdObject : SoftJoystickInterface)).setId(id);
                    layer.setPosition(cast (this.state.touchCoordinate(id, true) - jre.lang.JavaNumber.divide(layer.gdObject.width, 2)), cast (this.state.touchCoordinate(id, false) - jre.lang.JavaNumber.divide(layer.gdObject.height, 2)), layer.getZP());
                    layer.updateGDObject(0);
                    this.state.enableBehavior(layer, "Joystick", true);
                }
                break;
                }
                if (jcase_N235871 <= 61) {
                layer.tiledScene.speed = this.adjusted(layer.tiledScene.speed, 1);
                break;
                }
                if (jcase_N235871 <= 62) {
                layer.tiledScene.mode = this.s(1);
                break;
                }
                if (jcase_N235871 <= 63) {
                layer.tiledScene.index = jre.lang.JavaMath.d2i(this.adjusted(layer.tiledScene.index, 1));
                break;
                }
                if (jcase_N235871 <= 64) {
                layer.tiledScene.file = this.p(1);
                break;
                }
                if (jcase_N235871 <= 65) {
                this.state.topDown.ignoreDefaultControls(layer, ("yes" == this.p(2)) || ("true".toLowerCase() == this.p(2).toLowerCase()));
                break;
                }
                if (jcase_N235871 <= 66) {
                final speedSetting : Bool = StringTools.endsWith(this.type, "::MaxSpeed");
                final motionSetting : Float = jre.lang.JavaNumber.toFloat(this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting));
                this.state.topDown.configure(layer, speedSetting, this.adjusted_double_int(motionSetting, 2));
                break;
                }
                if (jcase_N235871 <= 67) {
                this.state.topDown.control(layer, "Left");
                break;
                }
                if (jcase_N235871 <= 68) {
                this.state.topDown.control(layer, "Right");
                break;
                }
                if (jcase_N235871 <= 69) {
                this.state.topDown.control(layer, "Up");
                break;
                }
                if (jcase_N235871 <= 70) {
                this.state.topDown.control(layer, "Down");
                break;
                }
                if (jcase_N235871 <= 71) {
                this.state.topDown.control(layer, this.s(2));
                break;
                }
                if (jcase_N235871 <= 72) {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dash(layer);
                }
                break;
                }
                if (jcase_N235871 <= 73) {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dive(layer);
                }
                break;
                }
                if (jcase_N235871 <= 74) {
                this.state.hedgehog.control(layer, "Left");
                break;
                }
                if (jcase_N235871 <= 75) {
                this.state.hedgehog.control(layer, "Right");
                break;
                }
                if (jcase_N235871 <= 76) {
                this.state.hedgehog.control(layer, "Jump");
                break;
                }
                if (jcase_N235871 <= 77) {
                this.state.platforms.control(layer, "Left");
                break;
                }
                if (jcase_N235871 <= 78) {
                this.state.platforms.control(layer, "Right");
                break;
                }
                if (jcase_N235871 <= 79) {
                this.state.platforms.control(layer, "Up");
                break;
                }
                if (jcase_N235871 <= 80) {
                this.state.platforms.control(layer, "Down");
                break;
                }
                if (jcase_N235871 <= 81) {
                this.state.platforms.control(layer, "Ladder");
                break;
                }
                if (jcase_N235871 <= 82) {
                this.state.platforms.control(layer, "Jump");
                break;
                }
                if (jcase_N235871 <= 83) {
                this.state.tweens.stop(layer, this.s(2), ("yes" == this.p(3)) || (this.p(3).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 84) {
                this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), jre.lang.JavaMath.d2l((1000.0 * this.n(6))), ("yes" == this.p(7)) || (this.p(7).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 85) {
                this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), jre.lang.JavaMath.d2l((1000.0 * this.n(6))), ("yes" == this.p(7)) || (this.p(7).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 86) {
                this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), jre.lang.JavaMath.d2l((this.n(5) * ((StringTools.endsWith(this.type, "Tween2") ? 1000 : 1)))), ("yes" == this.p(6)) || ("oui" == this.p(6)) || (this.p(6).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 87) {
                this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), jre.lang.JavaMath.roundD(this.n(6) * ((StringTools.endsWith(this.type, "Tween2") ? 1000 : 1))), ("yes" == this.p(7)) || ("oui" == this.p(7)) || (this.p(7).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 88) {
                this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), jre.lang.JavaMath.d2l(this.n(5)), ("yes" == this.p(6)) || ("oui" == this.p(6)));
                break;
                }
                if (jcase_N235871 <= 89) {
                this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), jre.lang.JavaMath.d2l((this.n(6) * ((StringTools.endsWith(this.type, "Tween2") ? 1000 : 1)))), ("yes" == this.p(7)) || ("oui" == this.p(7)));
                break;
                }
                if (jcase_N235871 <= 90) {
                this.state.tweens.start(layer, this.s(2), StringTools.endsWith(this.type, "XTween2"), this.n(3), this.s(4), this.state.sceneTime(), jre.lang.JavaMath.d2l((this.n(5) * 1000.0)), ("yes" == this.p(6)) || ("oui" == this.p(6)) || (this.p(6).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 91) {
                this.state.tweens.start(layer, this.s(2), StringTools.endsWith(this.type, "XTween"), this.n(3), this.s(4), this.state.sceneTime(), jre.lang.JavaMath.d2l(this.n(5)), ("yes" == this.p(6)) || ("oui" == this.p(6)));
                break;
                }
                if (jcase_N235871 <= 92) {
                final x : Int = ((this.type == "SetCenterY") ? layer.getXP() : this.centerPosition(layer.getXP(), layer.gdObject.width, 1));
                final y : Int = ((this.type == "SetCenterX") ? layer.getYP() : this.centerPosition(layer.getYP(), layer.gdObject.height, ((this.type == "SetCenter") ? 3 : 1)));
                layer.setPosition(x, y, layer.getZP());
                layer.updateGDObject(0);
                break;
                }
                if (jcase_N235871 <= 93) {
                this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2));
                break;
                }
                if (jcase_N235871 <= 94) {
                final duration : Float = this.adjusted(layer.gdObject.animationMixingDuration, 1);
                if (Math.isFinite(duration)) {
                    layer.gdObject.animationMixingDuration = jre.lang.JavaMath.dmax(0.0, duration);
                }
                break;
                }
                if (jcase_N235871 <= 95) {
                layer.gdObject.timeScale = this.speedValue(layer.gdObject.timeScale, (("ChangeAnimationSpeedScale" == this.type) ? 1 : 2));
                break;
                }
                if (jcase_N235871 <= 96) {
                layer.setVisible((this.type == "Show"));
                break;
                }
                if (jcase_N235871 <= 97) {
                layer.pauseAnimation();
                break;
                }
                if (jcase_N235871 <= 98) {
                layer.animationPaused = false;
                break;
                }
                if (jcase_N235871 <= 99) {
                layer.changeFrame(jre.lang.JavaMath.d2i(this.n(2)));
                break;
                }
                if (jcase_N235871 <= 100) {
                final animationOperand : Int = (("ChangeAnimation" == this.type) ? 2 : 3);
                if (("=" == this.p(animationOperand - 1)) && jre.lang.JavaString.startsWith(this.p(animationOperand), "\"")) {
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation();
                    }
                    break;
                }
                final oldAnimation : Int = layer.gdObject.animation;
                final change : Int = jre.lang.JavaMath.d2i(this.n(animationOperand));
                var nextAnimation : Int = 0;
                switch (this.p(animationOperand - 1)) {
                    case switchValue if (switchValue == "+"):
                        nextAnimation = oldAnimation + change;
                        
                    case switchValue if (switchValue == "-"):
                        nextAnimation = oldAnimation - change;
                        
                    case switchValue if (switchValue == "*"):
                        nextAnimation = oldAnimation * change;
                        
                    case switchValue if (switchValue == "/"):
                        if (change == 0) {
                            return;
                        }
                        nextAnimation = jre.lang.JavaMath.idiv(oldAnimation, change);
                        
                    default:
                        nextAnimation = change;
                }
                if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation();
                }
                break;
                }
                if (jcase_N235871 <= 101) {
                final nameIndex : Int = ((this.type == "SetAnimationName") ? 1 : 3);
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation();
                }
                break;
                }
                if (jcase_N235871 <= 102) {
                layer.setText(this.s(3));
                break;
                }
                if (jcase_N235871 <= 103) {
                GDTextInputFocus.getInstance().focus(layer);
                break;
                }
                if (jcase_N235871 <= 104) {
                layer.setText((("+" == this.p(1)) ? layer.Text() + this.s(2) : this.s(2)));
                break;
                }
                if (jcase_N235871 <= 105) {
                this.state.platforms.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2));
                break;
                }
                if (jcase_N235871 <= 106) {
                this.state.platforms.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2));
                break;
                }
                if (jcase_N235871 <= 107) {
                this.state.platforms.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2));
                break;
                }
                if (jcase_N235871 <= 108) {
                this.state.platforms.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2));
                break;
                }
                if (jcase_N235871 <= 109) {
                this.state.platforms.jumpHeight(layer, this.n(2));
                break;
                }
                if (jcase_N235871 <= 110) {
                {
                    final jumpPainters : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(2), jumpPainters);
                    for (jforeachN258136 in jre.lang.JavaIterable.of(jumpPainters)) {
                        var jumpPainter : GDGameLayer = jforeachN258136;
                        if (Std.isOfType(jumpPainter.primitiveDrawing, GDPrimitiveDrawing)) {
                            this.state.platforms.drawJump(layer, (cast jumpPainter.primitiveDrawing : GDPrimitiveDrawing));
                        }
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 111) {
                if (Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing)) {
                    ((cast layer.primitiveDrawing : GDPrimitiveDrawing)).clearShapes();
                }
                break;
                }
                if (jcase_N235871 <= 112) {
                this.state.platforms.allowJump(layer);
                break;
                }
                if (jcase_N235871 <= 113) {
                this.state.platforms.control(layer, this.s(2));
                break;
                }
                if (jcase_N235871 <= 114) {
                {
                    final destination : String = this.s(1);
                    final anyType : GDObject = layer.gdObject;
                    if ((destination == anyType.gdLayerName)) {
                        break;
                    }
                    final offset : Int = this.state.layerDepthOffset(destination);
                    anyType.gdLayerName = destination;
                    if (offset > 200 || anyType.placementDepthBase > 200) {
                        final logical : Int = jre.lang.JavaNumber.toInt(anyType.zOrder - anyType.placementDepthBase);
                        anyType.placementDepthBase = offset;
                        anyType.zOrder = logical + offset;
                        if (layer.getZP() != anyType.zOrder) {
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder);
                            this.state.updateDepth(layer);
                        }
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 115) {
                if (("+" == this.p(1)) && ("+" == this.p(3))) {
                    this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    break;
                }
                final nextX : Int = jre.lang.JavaMath.d2i((jre.lang.JavaNumber.promoted(this.n(2) * ((("*" == this.p(1)) ? layer.gdObject.X() : 1)))));
                final nextY : Int = jre.lang.JavaMath.d2i((jre.lang.JavaNumber.promoted(this.n(4) * ((("*" == this.p(3)) ? layer.gdObject.Y() : 1)))));
                layer.gdObject.setX(nextX);
                layer.gdObject.setY(nextY);
                layer.updatePosition();
                break;
                }
                if (jcase_N235871 <= 116) {
                final horizontal : Bool = (this.type == "MettreX") || (this.type == "SetX");
                final current : Int = (horizontal ? layer.gdObject.X() : layer.gdObject.Y());
                final operand : Float = this.n(2);
                var result : Int = 0;
                switch (this.p(1)) {
                    case switchValue if (switchValue == "=" || switchValue == ""):
                        result = jre.lang.JavaMath.d2i(operand);
                        
                    case switchValue if (switchValue == "+"):
                        result = jre.lang.JavaMath.d2i((current + operand));
                        
                    case switchValue if (switchValue == "-"):
                        result = jre.lang.JavaMath.d2i((current - operand));
                        
                    case switchValue if (switchValue == "*"):
                        result = jre.lang.JavaMath.d2i((current * operand));
                        
                    case switchValue if (switchValue == "/"):
                        if (operand == 0.0) {
                            return;
                        }
                        result = jre.lang.JavaMath.d2i((current / operand));
                        
                    default:
                        throw new IllegalArgumentException(this.p(1));
                }
                if (horizontal) {
                    layer.gdObject.setX(result);
                } else {
                    layer.gdObject.setY(result);
                }
                layer.updatePosition();
                break;
                }
                if (jcase_N235871 <= 117) {
                layer.gdObject.video.play();
                break;
                }
                if (jcase_N235871 <= 118) {
                layer.gdObject.video.pause();
                break;
                }
                if (jcase_N235871 <= 119) {
                layer.gdObject.video.mute(("yes".toLowerCase() == this.p(1).toLowerCase()) || ("true".toLowerCase() == this.p(1).toLowerCase()));
                break;
                }
                if (jcase_N235871 <= 120) {
                layer.gdObject.video.loop(("yes".toLowerCase() == this.p(1).toLowerCase()) || ("true".toLowerCase() == this.p(1).toLowerCase()));
                break;
                }
                if (jcase_N235871 <= 121) {
                layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1));
                break;
                }
                if (jcase_N235871 <= 122) {
                layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1));
                break;
                }
                if (jcase_N235871 <= 123) {
                final field : String = (this.p(1).contains("[") ? this.structurePath(this.p(1)) : this.p(1));
                final number : Float = this.n(3);
                final priorNumber : Float = (("=" == this.p(2)) || !this.variables.has(layer.gdObject, field) ? 0 : jre.lang.JavaObject.doubleValue(((cast this.variables.get(layer.gdObject, field) : Dynamic))));
                var updated : Float = 0.0;
                switch (this.p(2)) {
                    case switchValue if (switchValue == "+"):
                        updated = priorNumber + number;
                        
                    case switchValue if (switchValue == "-"):
                        updated = priorNumber - number;
                        
                    case switchValue if (switchValue == "*"):
                        updated = priorNumber * number;
                        
                    case switchValue if (switchValue == "/"):
                        if (number == 0.0) {
                            return;
                        }
                        updated = priorNumber / number;
                        
                    default:
                        updated = number;
                }
                this.variables.set(layer.gdObject, field, updated);
                break;
                }
                if (jcase_N235871 <= 124) {
                this.bounce(layer);
                break;
                }
                if (jcase_N235871 <= 125) {
                layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1));
                break;
                }
                if (jcase_N235871 <= 126) {
                if (layer.viewControl.isMeter()) {
                    layer.control().setValue(this.adjusted(layer.control().value(), 1));
                    break;
                }
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
                }
                if (jcase_N235871 <= 127) {
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
                }
                if (jcase_N235871 <= 128) {
                layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), jre.lang.JavaMath.d2i(this.n(6)));
                break;
                }
                if (jcase_N235871 <= 129) {
                layer.abilities.lock(this.s(1), ("yes" == this.p(2)) || ("oui" == this.p(2)) || (this.p(2).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 130) {
                layer.abilities.highlight(this.s(1), ("yes" == this.p(2)) || ("oui" == this.p(2)) || (this.p(2).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 131) {
                layer.abilities.reset();
                break;
                }
                if (jcase_N235871 <= 132) {
                layer.setScore(this.adjusted(layer.score(), 1));
                break;
                }
                if (jcase_N235871 <= 133) {
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(1)))) {
                    layer.resetAnimation();
                }
                break;
                }
                if (jcase_N235871 <= 134) {
                layer.textStyle().fontPixels = this.adjusted(layer.textStyle().fontPixels, 1);
                layer.textStyle().refreshDimensions();
                break;
                }
                if (jcase_N235871 <= 135) {
                layer.textStyle().fontScale = jre.lang.JavaMath.dabs(this.adjusted(layer.textStyle().fontScale, 1));
                layer.textStyle().refreshDimensions();
                break;
                }
                if (jcase_N235871 <= 136) {
                layer.textStyle().naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1);
                layer.textStyle().refreshDimensions();
                break;
                }
                if (jcase_N235871 <= 137) {
                layer.textStyle().wrap = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.adjusted(layer.textStyle().wrap, 1)));
                break;
                }
                if (jcase_N235871 <= 138) {
                jre.lang.JavaField.op(layer.textStyle().colorField = GDRichText.rgb(this.s(1)));
                break;
                }
                if (jcase_N235871 <= 139) {
                this.orbit(layer);
                break;
                }
                if (jcase_N235871 <= 140) {
                layer.gdObject.scaleY = jre.lang.JavaMath.dmax(0, this.adjusted(layer.gdObject.scaleY, ((this.type == "ChangeScaleHeight") ? 1 : 2)));
                layer.setScalable();
                layer.updateGDObject(0);
                layer.updateSize();
                break;
                }
                if (jcase_N235871 <= 141) {
                layer.setScaleWidth(jre.lang.JavaMath.dmax(0, this.adjusted(layer.gdObject.scaleX, ((this.type == "ChangeScaleWidth") ? 1 : 2))));
                break;
                }
                if (jcase_N235871 <= 142) {
                final scaleValue : Float = this.n(2);
                layer.gdObject.scaleX = scaleValue;
                layer.gdObject.scaleY = scaleValue;
                layer.updateSize();
                break;
                }
                if (jcase_N235871 <= 143) {
                layer.selector.unlocked = jre.lang.JavaMath.d2i(this.adjusted(layer.selector.unlocked, 1));
                break;
                }
                if (jcase_N235871 <= 144) {
                final starPath : String = this.structurePath(this.p(1));
                final stars : Any = this.variables.get(this.owner(starPath), starPath);
                if (jre.lang.JavaObject.isArray(stars)) {
                    layer.selector.setStars((cast stars : haxe.ds.Vector<Any>));
                }
                break;
                }
                if (jcase_N235871 <= 145) {
                layer.selector.goToLevel(jre.lang.JavaMath.d2i(this.n(1)));
                break;
                }
                if (jcase_N235871 <= 146) {
                final operandZ : Float = this.n(2);
                layer.gdObject.zOrder = jre.lang.JavaNumber.toInt(((("+" == this.p(1)) ? layer.gdObject.zOrder + operandZ : (("-" == this.p(1)) ? jre.lang.JavaNumber.toFloat(layer.gdObject.zOrder) -operandZ : operandZ))));
                if (("=" == this.p(1))) {
                    jre.lang.JavaField.op(layer.gdObject.zOrder += layer.gdObject.placementDepthBase);
                }
                if (layer.getZP() != layer.gdObject.zOrder) {
                    layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP());
                    this.state.updateDepth(layer);
                }
                break;
                }
                if (jcase_N235871 <= 147) {
                final hitArgs : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy(([this.healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4)] : Array<Any>));
                this.behaviorExpressions.get(this.type).processExtensionParams(hitArgs, haxe.ds.Vector.fromArrayCopy([for (index in 0...6) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...6) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...6) 0.0]));
                break;
                }
                if (jcase_N235871 <= 148) {
                final healthArgs : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy((["", layer, this.p(1), this.n(2)] : Array<Any>));
                this.behaviorExpressions.get(this.type).processExtensionParams(healthArgs, haxe.ds.Vector.fromArrayCopy([for (index in 0...4) 0]), haxe.ds.Vector.fromArrayCopy([for (index in 0...4) haxe.Int64.ofInt(0)]), haxe.ds.Vector.fromArrayCopy([for (index in 0...4) 0.0]));
                break;
                }
                if (jcase_N235871 <= 149) {
                layer.gdObject.turret(this.p(1)).moveClockwise();
                break;
                }
                if (jcase_N235871 <= 150) {
                layer.gdObject.turret(this.p(1)).moveCounterClockwise();
                break;
                }
                if (jcase_N235871 <= 151) {
                layer.gdObject.turret(this.p(1)).moveToward(layer.gdObject, this.n(2), this.n(3), this.n(4));
                break;
                }
                if (jcase_N235871 <= 152) {
                layer.gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3));
                break;
                }
                if (jcase_N235871 <= 153) {
                layer.gdObject.turret(this.p(1)).aim(layer, this.n(2));
                break;
                }
                if (jcase_N235871 <= 154) {
                {
                    final centers : ArrayList<GDGameLayer> = new ArrayList();
                    this.collect(this.p(1), centers);
                    if (centers.isEmpty()) {
                        break;
                    }
                    final pivot : GDObject = this.sourceLayer(centers).gdObject;
                    final radius : Float = this.n(2);
                    final bearing : Float = ((this.n(3)) * Math.PI / 180);
                    layer.setPosition(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(pivot.CenterX() + radius * Math.cos(bearing))) - jre.lang.JavaNumber.divide(layer.gdObject.width, 2), jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(pivot.CenterY() + radius * Math.sin(bearing))) - jre.lang.JavaNumber.divide(layer.gdObject.height, 2), layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
                }
                if (jcase_N235871 <= 155) {
                {
                    final radius : Float = this.n(3);
                    final bearing : Float = ((this.n(4)) * Math.PI / 180);
                    layer.setPosition(cast ((jre.lang.JavaMath.roundD(this.n(1) + radius * Math.cos(bearing))).low - jre.lang.JavaNumber.divide(layer.gdObject.width, 2)), cast ((jre.lang.JavaMath.roundD(this.n(2) + radius * Math.sin(bearing))).low - jre.lang.JavaNumber.divide(layer.gdObject.height, 2)), layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
                }
                if (jcase_N235871 <= 156) {
                this.state.attracted.remove(layer);
                break;
                }
                if (jcase_N235871 <= 157) {
                final magnets : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), magnets);
                if (magnets.isEmpty()) {
                    break;
                }
                final magnet : GDGameLayer = this.sourceLayer(magnets);
                final magneticX : Float = magnet.gdObject.CenterX() - layer.gdObject.CenterX();
                final magneticY : Float = magnet.gdObject.CenterY() - layer.gdObject.CenterY();
                final separation : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(magneticX, magneticY)
            );
                if (separation < this.n(3)) {
                    this.state.attracted.put(layer, true);
                }
                if (this.state.attracted.containsKey(layer)) {
                    if (separation == 0.0 || GDInstruction.intersects(layer, magnet)) {
                        this.state.eventForces.stop(layer);
                    } else {
                        final speed : Float = this.n(4);
                        if (Math.isFinite(speed)) {
                            this.state.eventForces.impulse(layer, ((Math.atan2(jre.lang.JavaNumber.toFloat(magneticY), jre.lang.JavaNumber.toFloat(magneticX))) * 180 / Math.PI), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                        }
                    }
                    if (!("yes" == this.p(5)) && !(this.p(5).toLowerCase() == "true") && separation >= this.n(3)) {
                        this.state.attracted.remove(layer);
                    }
                }
                break;
                }
                if (jcase_N235871 <= 158) {
                layer.rectanglePath.toggle();
                break;
                }
                if (jcase_N235871 <= 159) {
                layer.rectanglePath.corner(this.s(2));
                break;
                }
                if (jcase_N235871 <= 160) {
                layer.rectanglePath.set(this.type.substring(this.type.lastIndexOf(String.fromCharCode(":".code)) + 1), this.n(2));
                break;
                }
                if (jcase_N235871 <= 161) {
                this.state.curves.assign(layer, this.s(2), ("yes" == this.p(4)) || ("true" == this.p(4)));
                break;
                }
                if (jcase_N235871 <= 162) {
                this.state.curves.position(layer, this.n(3));
                break;
                }
                if (jcase_N235871 <= 163) {
                this.state.curves.accelerate(layer, this.n(2), this.n(3));
                break;
                }
                if (jcase_N235871 <= 164) {
                final destinations : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(1), destinations);
                if (destinations.isEmpty()) {
                    break;
                }
                final target : GDObject = destinations.get(0).gdObject;
                final heading : Float = ((Math.atan2(jre.lang.JavaNumber.toFloat(target.CenterY() - layer.gdObject.CenterY()), jre.lang.JavaNumber.toFloat(target.CenterX() - layer.gdObject.CenterX()))) * 180 / Math.PI);
                if (("TourneVers" == this.type)) {
                    if (target.CenterX() != layer.gdObject.CenterX() || target.CenterY() != layer.gdObject.CenterY()) {
                        layer.gdObject.setAngle(((((jre.lang.JavaMath.roundD(heading)).low) << 16) >> 16), layer);
                    }
                    break;
                }
                if (this.n(3) == 0.0) {
                    this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else if ((this.type == "AddForceTowardObject") && ("1" == this.p(3))) {
                    this.state.eventForces.add(layer, heading, this.n(2));
                } else {
                    layer.AFUPC_double_double_double_1sswr50(heading, this.n(2), this.n(3));
                }
                break;
                }
                if (jcase_N235871 <= 165) {
                if ((this.accumulatedForce || this.createdOrbitTarget || this.p(2).contains(".Value(")) && this.n(3) != 0.0) {
                    this.state.eventForces.add(layer, this.n(1), this.n(2));
                } else if (this.n(3) == 0.0 && !this.p(1).contains("LinearVelocityAngle(")) {
                    this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else {
                    layer.AddForceUsingPolarCoordinates((this.p(1).contains("LinearVelocityAngle(") ? layer.linearVelocityAngle() : this.n(1)), this.n(2), this.n(3));
                }
                break;
                }
                if (jcase_N235871 <= 166) {
                final forceX : Float = this.n(1);
                final forceY : Float = this.n(2);
                if (("1" == this.p(3))) {
                    this.state.eventForces.setVelocity(layer, forceX, forceY);
                } else {
                    this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex());
                }
                break;
                }
                if (jcase_N235871 <= 167) {
                if (this.unlinkOnDelete) {
                    GDInstruction.unlinkAll(layer);
                }
                this.state.forgetStroke(layer);
                this.state.flock.remove(layer);
                layer.setDestroyed(true);
                break;
                }
                if (jcase_N235871 <= 168) {
                this.state.pauseObjectTimer(layer, this.s(1), ("PauseObjectTimer" == this.type));
                break;
                }
                if (jcase_N235871 <= 169) {
                this.state.removeObjectTimer(layer, this.s(1));
                break;
                }
                if (jcase_N235871 <= 170) {
                this.state.resetObjectTimer(layer, this.s(1));
                break;
                }
                if (jcase_N235871 <= 171) {
                layer.pathOverlay = this.state.paths;
                break;
                }
                if (jcase_N235871 <= 172) {
                this.state.paths.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2));
                break;
                }
                if (jcase_N235871 <= 173) {
                final walking : Bool = this.state.topDown.moving(layer);
                final navigating : Bool = this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
                this.state.enableBehavior(layer, this.p(4), walking);
                this.state.enableBehavior(layer, this.p(5), navigating);
                if (!walking && !navigating && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))) {
                    layer.resetAnimation();
                }
                break;
                }
                if (jcase_N235871 <= 174) {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.navigation.destination(layer, (jre.lang.JavaMath.roundD(this.n(2))).low, (jre.lang.JavaMath.roundD(this.n(3))).low);
                }
                break;
                }
                if (jcase_N235871 <= 175) {
                this.state.paths.destination(layer, jre.lang.JavaMath.d2i(this.n(3)), jre.lang.JavaMath.d2i(this.n(4)));
                break;
                }
                if (jcase_N235871 <= 176) {
                if (!this.creationBindings.isEmpty()) {
                    this.state.activateJoystick(layer, this.creationBindings.get(0));
                }
                break;
                }
                if (jcase_N235871 <= 177) {
                final fromAngle : Float = jre.lang.JavaNumber.toFloat(layer.gdObject.Angle());
                final angleDistance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(this.n(1) - fromAngle, 360)
            );
                final turnLimit : Float = (this.n(2) == 0.0 ? 180 : jre.lang.JavaNumber.promoted(jre.lang.JavaMath.dabs(this.n(2))* jre.lang.JavaNumber.toFloat(this.util.TimeDelta())));
                layer.gdObject.setAngle(((((jre.lang.JavaMath.roundD(fromAngle + jre.lang.JavaMath.dmax(-turnLimit, jre.lang.JavaMath.dmin(turnLimit, angleDistance)))).low) << 16) >> 16), layer);
                break;
                }
                if (jcase_N235871 <= 178) {
                layer.setUnits(this.n(2));
                break;
                }
                if (jcase_N235871 <= 179) {
                layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1);
                break;
                }
                if (jcase_N235871 <= 180) {
                layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1);
                break;
                }
                if (jcase_N235871 <= 181) {
                final barriers : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(1), barriers);
                for (jforeachN273535 in jre.lang.JavaIterable.of(barriers)) {
                    var barrier : GDGameLayer = jforeachN273535;
                    if (barrier != layer && !barrier.isDestroyed()) {
                        if (this.state.navigation.containsObstacle(barrier)) {
                            this.state.topDown.useNavigationCollision(layer);
                        } else {
                            this.state.topDown.separate(layer, barrier);
                        }
                    }
                }
                break;
                }
                if (jcase_N235871 <= 182) {
                final aimX : Float = this.n(1)- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterX());
                final aimY : Float = this.n(2)- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterY());
                if (aimX != 0.0 || aimY != 0.0) {
                    final targetHeading : Float = ((Math.atan2(jre.lang.JavaNumber.toFloat(aimY), jre.lang.JavaNumber.toFloat(aimX))) * 180 / Math.PI);
                    if (("1" == this.p(4))) {
                        this.state.eventForces.add(layer, targetHeading, this.n(3));
                    } else {
                        this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
                break;
                }
                if (jcase_N235871 <= 183) {
                final dx : Float = this.n(1)- jre.lang.JavaNumber.toFloat(layer.gdObject.X()) - jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(layer.gdObject.width) *0.5);
                final dy : Float = this.n(2)- jre.lang.JavaNumber.toFloat(layer.gdObject.Y()) - jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(layer.gdObject.height) *0.5);
                if (dx != 0.0 || dy != 0.0) {
                    final destination : Float = ((Math.atan2(jre.lang.JavaNumber.toFloat(dy), jre.lang.JavaNumber.toFloat(dx))) * 180 / Math.PI);
                    final speed : Float = jre.lang.JavaMath.dabs(this.n(3));
                    final limit : Float = (speed == 0.0 ? 180 : jre.lang.JavaNumber.promoted(speed* jre.lang.JavaNumber.toFloat(this.util.TimeDelta())));
                    final rotation : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(cast (destination- jre.lang.JavaNumber.toFloat(layer.gdObject.Angle())), 360)
            );
                    final angle : Float = layer.gdObject.Angle() + jre.lang.JavaMath.dmax(-limit, jre.lang.JavaMath.dmin(limit, rotation));
                    layer.gdObject.setAngle(((((jre.lang.JavaMath.roundD(angle)).low) << 16) >> 16), layer);
                }
                break;
                }
                if (jcase_N235871 <= 184) {
                final setting : String = (this.parameters.length > 2 && !this.p(2).isEmpty() ? this.p(2) : this.p(1));
                this.state.setSwitch(layer, ("yes".toLowerCase() == setting.toLowerCase()) || (setting.toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 185) {
                this.state.physics().dragButton(layer, this.s(3));
                break;
                }
                if (jcase_N235871 <= 186) {
                this.state.physics().release(layer);
                break;
                }
                if (jcase_N235871 <= 187) {
                this.state.physics().dragSetting(layer, this.type.substring(this.type.lastIndexOf("::") + 2), this.n(3));
                break;
                }
                if (jcase_N235871 <= 188) {
                this.variables.set(layer.gdObject, "__behavior." + this.p(1) + ".RotationSpeed", this.n(2));
                break;
                }
                if (jcase_N235871 <= 189) {
                this.state.panelControls.set(layer, this.n(2));
                break;
                }
                if (jcase_N235871 <= 190) {
                this.state.enableBehavior(layer, "PanelSpriteSlider", ("yes" == this.p(1)) || ("oui" == this.p(1)) || (this.p(1).toLowerCase() == "true"));
                break;
                }
                if (jcase_N235871 <= 191) {
                layer.control().setChecked(this.copySetting(2));
                break;
                }
                if (jcase_N235871 <= 192) {
                final inputValue : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(this.n(2), this.state.sliderMaximum.getOrDefault(layer, 1.7976931348623157E308)));
                this.state.sliderValues.put(layer, inputValue);
                if (this.state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue);
                }
                break;
                }
                if (jcase_N235871 <= 193) {
                {
                    final maximum : Float = this.n(2);
                    this.state.sliderMaximum.put(layer, maximum);
                    this.state.sliderValues.put(layer, jre.lang.JavaMath.min(maximum, this.state.sliderValues.getOrDefault(layer, 0.0)));
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum);
                    }
                    break;
                }
                }
                if (jcase_N235871 <= 194) {
                layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)));
                break;
                }
                if (jcase_N235871 <= 195) {
                layer.bitmapText.setText(((("+" == this.p(1)) ? layer.bitmapText.text() : "")) + this.s(2));
                break;
                }
                if (jcase_N235871 <= 196) {
                this.state.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6));
                break;
                }
                if (jcase_N235871 <= 197) {
                this.recolor(layer);
                break;
                }
                if (jcase_N235871 <= 198) {
                layer.recolorizer = GDRecolorizer.EMPTY;
                break;
                }
                if (jcase_N235871 <= 199) {
                final tint : Int = (this.p(1).contains("RandomColor::") ? (0xff000000 | this.util.Random(0xffffff)) : GDInstruction.tintColor(this.s(1)));
                layer.gdObject.basicColor = this.util.createTint(tint);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
                }
                if (jcase_N235871 <= 200) {
                final changeWidth : Bool = StringTools.endsWith(this.type, "::SetWidth");
                final dimension : Int = jre.lang.JavaMath.imax(0, (jre.lang.JavaMath.roundD(this.adjusted((changeWidth ? layer.gdObject.width : layer.gdObject.height), 2))).low);
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension));
                layer.updateSize();
                break;
                }
                if (jcase_N235871 <= 201) {
                layer.gdObject.updateSize(jre.lang.JavaMath.imax(0, (jre.lang.JavaMath.roundD(this.adjusted(layer.gdObject.width, 1))).low), layer.gdObject.height);
                layer.updateSize();
                break;
                }
                if (jcase_N235871 <= 202) {
                final operatorIndex : Int = ((this.type == "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                final value : Float = this.n(operatorIndex + 1);
                var opacity : Float = 0.0;
                switch (this.p(operatorIndex)) {
                    case switchValue if (switchValue == "+"):
                        opacity = layer.gdObject.opacity + value;
                        
                    case switchValue if (switchValue == "-"):
                        opacity = jre.lang.JavaNumber.toFloat(layer.gdObject.opacity) -value;
                        
                    case switchValue if (switchValue == "*"):
                        opacity = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(layer.gdObject.opacity) *value);
                        
                    case switchValue if (switchValue == "/"):
                        opacity = (value == 0.0 ? layer.gdObject.opacity : jre.lang.JavaNumber.toFloat(layer.gdObject.opacity) /value);
                        
                    default:
                        opacity = value;
                }
                layer.gdObject.opacity = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(255, opacity));
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
                }
                if (jcase_N235871 <= 203) {
                final scale : Float = this.adjusted(layer.gdObject.scaleX, 2);
                layer.gdObject.scaleX = scale;
                layer.gdObject.scaleY = scale;
                layer.setScalable();
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
                }
                if (jcase_N235871 <= 204) {
                this.state.eventForces.rotate(layer, jre.lang.JavaNumber.promoted(this.n(1)* jre.lang.JavaNumber.toFloat(this.util.TimeDelta())));
                break;
                }
                if (jcase_N235871 <= 205) {
                final delta : Float = this.n(2);
                final previous : Int = layer.gdObject.Angle();
                layer.gdObject.setAngle((((jre.lang.JavaMath.d2i(((("+" == this.p(1)) ? previous + delta : (("-" == this.p(1)) ? previous - delta : delta))))) << 16) >> 16), layer);
                break;
                }
                if (jcase_N235871 <= 206) {
                this.state.eventForces.stop(layer);
                break;
                }
                if (jcase_N235871 <= 207) {
                final prefix : String = (("+" == this.p(2)) && this.variables.has(layer.gdObject, this.p(1)) ? Std.string(this.variables.get(layer.gdObject, this.p(1))) : "");
                this.variables.set(layer.gdObject, this.p(1), prefix + this.s(3));
                break;
                }
                if (jcase_N235871 <= 208) {
                if (this.selection.size() == 1 || this.state.dropped(layer)) {
                    final milliseconds : Float = this.n(2) * ((StringTools.endsWith(this.type, "DraggingS") ? 1000 : 1));
                    this.state.cancelDrag(layer, jre.lang.JavaMath.roundD(milliseconds), this.s(3));
                }
                break;
                }
                if (jcase_N235871 <= 209) {
                this.state.unstick(layer);
                break;
                }
                if (jcase_N235871 <= 210) {
                final bases : ArrayList<GDGameLayer> = new ArrayList();
                this.collect(this.p(2), bases);
                if (!bases.isEmpty()) {
                    var base : GDGameLayer = this.sourceLayer(bases);
                    if (this.instanceFilters.length > 0 && bases.size() > 1) {
                        for (jforeachN280517 in jre.lang.JavaIterable.of(bases)) {
                            var candidate : GDGameLayer = jforeachN280517;
                            if (GDInstruction.intersects(layer, candidate)) {
                                base = candidate;
                                break;
                            }
                        }
                    }
                    this.state.stick(layer, base);
                }
                break;
                }
                if (jcase_N235871 <= 211) {
                if (("Toggle".toLowerCase() == this.p(2).toLowerCase())) {
                    this.toggle(layer.gdObject, this.p(1));
                } else {
                    this.variables.set(layer.gdObject, this.p(1), (this.p(2).toLowerCase() == "true") || ("yes" == this.p(2)));
                }
                break;
                }
                if (jcase_N235871 <= 212) {
                this.toggle(layer.gdObject, this.p(1));
                break;
                }
                if (jcase_N235871 <= 213) {
                this.variables.pushString(layer.gdObject, this.p(1), this.s(2));
                break;
                }
                if (jcase_N235871 <= 214) {
                this.variables.resize(layer.gdObject, this.p(1), jre.lang.JavaMath.d2i(this.n(2)), 0, false);
                break;
                }
                if (jcase_N235871 <= 215) {
                this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true);
                break;
                }
                if (jcase_N235871 <= 216) {
                final effect : String = this.s(1);
                if (!layer.gdObject.hasEffect(effect)) {
                    return;
                }
                final effects : HashMap<String, String> = this.state.effects(layer);
                if ((this.type == "EnableEffect")) {
                    effects.put(effect, Std.string(("yes" == this.p(2)) || ("oui" == this.p(2))));
                } else {
                    effects.put(effect + "/" + this.s(2), ((this.type == "SetEffectDoubleParameter") ? Std.string(this.n(3)) : this.s(3)));
                }
                this.applyEffectColor(layer, effect, effects);
                }
            } while (false);
        }
    }

    public static function tintColor(color : String) : Int {
        if (color.length == 7 && StringTools.startsWith(color, "#")) {
            return 0xff000000 | jre.lang.Integer.parseInt(color.substring(1), 16);
        }
        final first : Int = color.indexOf(String.fromCharCode(";".code));
        final last : Int = color.lastIndexOf(String.fromCharCode(";".code));
        if (first < 1 || last <= first) {
            throw new NumberFormatException(color);
        }
        return BasicColorUtil.getInstance().getARGB(255, jre.lang.Integer.parseInt(StringTools.trim(color.substring(0, first))), jre.lang.Integer.parseInt(StringTools.trim(color.substring(first + 1, last))), jre.lang.Integer.parseInt(StringTools.trim(color.substring(last + 1))));
    }

    private function applyEffectColor(layer : GDGameLayer, effect : String, effects : HashMap<String, String>) : Void {
        final color : String = effects.getOrDefault(effect + "/color", "");
        if (("false" == effects.get(effect))) {
            if ((effect == effects.get("/activeColor")) && this.state.originalColors.containsKey(layer)) {
                layer.gdObject.basicColor = this.state.originalColors.remove(layer);
                layer.setBasicColor(layer.gdObject.basicColor);
                effects.remove("/activeColor");
            }
            return;
        }
        if ((color.length == 0)) {
            return;
        }
        var argb : Int = 0;
        try {
            argb = GDInstruction.tintColor(color);
        } catch (invalidColor : NumberFormatException) {
            return;
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor);
        }
        effects.put("/activeColor", effect);
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb);
        layer.setBasicColor(layer.gdObject.basicColor);
    }

    public static function clamp(offset : Int, min : Int, max : Int, size : Int) : Int {
        if (max - min < size) {
            return min + Std.int((max - min - size) / 2);
        }
        return jre.lang.JavaMath.max(min, jre.lang.JavaMath.imin(offset, max - size));
    }

    public override function expressionProperty(anyType : GDObject, name : String) : Float {
        if (("ClampCamera" == this.type) || ("SetCameraCenterX" == this.type) || ("SetCameraCenterY" == this.type)) {
            if (("X" == name)) {
                return anyType.X() + this.state.cameraLeft(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, true);
            }
            if (("Y" == name)) {
                return anyType.Y() + this.state.cameraTop(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, false);
            }
        }
        return jre.lang.JavaNumber.toFloat(super.expressionProperty(anyType, name));
    }

    private function pickedViewLayer() : GDGameLayer {
        for (jforeachN284280 in jre.lang.JavaIterable.of(this.context)) {
            var layer : GDGameLayer = jforeachN284280;
            if (layer != null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return this.selection.get(0);
    }

    // throws Exception
    private function clampCamera() : Void {
        final name : String = this.s(5);
        final width : Int = this.util.SceneWindowWidth();
        final height : Int = this.util.SceneWindowHeight();
        final zoom : Float = jre.lang.JavaNumber.toFloat(this.state.cameraZoom(name));
        final visibleWidth : Int = jre.lang.JavaMath.imax(1, (jre.lang.JavaMath.roundD(width / zoom)).low);
        final visibleHeight : Int = jre.lang.JavaMath.imax(1, (jre.lang.JavaMath.roundD(height / zoom)).low);
        final dx : Int = Std.int((width - visibleWidth) / 2);
        final dy : Int = Std.int((height - visibleHeight) / 2);
        final left : Int = jre.lang.JavaMath.d2i(this.n(1)) - dx;
        final top : Int = jre.lang.JavaMath.d2i(this.n(2)) - dy;
        final right : Int = jre.lang.JavaMath.d2i(this.n(3)) - dx;
        final bottom : Int = jre.lang.JavaMath.d2i(this.n(4)) - dy;
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight);
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight));
    }

    // throws Exception
    public function moveCamera(horizontal : Bool) : Bool {
        final name : String = this.s(3);
        final left : Int = this.state.cameraLeft(name);
        final top : Int = this.state.cameraTop(name);
        final halfSize : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide(((horizontal ? this.util.SceneWindowWidth() : this.util.SceneWindowHeight())), 2));
        final center : Int = ((horizontal ? left : top)) + halfSize;
        final operand : Float = this.n(2);
        var next : Int = 0;
        switch (this.p(1)) {
            case switchValue if (switchValue == "+"):
                next = jre.lang.JavaMath.d2i((center + operand));
                
            case switchValue if (switchValue == "-"):
                next = jre.lang.JavaMath.d2i((center - operand));
                
            case switchValue if (switchValue == "*"):
                next = jre.lang.JavaMath.d2i((center * operand));
                
            case switchValue if (switchValue == "/"):
                if (operand == 0.0) {
                    return false;
                }
                next = jre.lang.JavaMath.d2i((center / operand));
                
            case switchValue if (switchValue == "=" || switchValue == ""):
                next = jre.lang.JavaMath.d2i(operand);
                
            default:
                throw new IllegalArgumentException("Camera operator " + this.p(1));
        }
        if (this.roomView) {
            this.state.centerWorldView(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        } else {
            this.setCameraOrigin(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        }
        return true;
    }

    // throws Exception
    private function setCameraOrigin(name : String, nextX : Int, nextY : Int) : Void {
        if (this.state.hasPhysics() || this.state.platforms.hasBodies()) {
            this.state.centerWorldView(name, nextX, nextY);
            return;
        }
        final deltaX : Int = jre.lang.JavaNumber.toInt(this.state.cameraLeft(name) - nextX);
        final deltaY : Int = jre.lang.JavaNumber.toInt(this.state.cameraTop(name) - nextY);
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        final manager : AllBinaryGameLayerManager = this.state.layerManager;
        if (manager != null) {
            for (i in 0...Std.int(manager.getSize())) {
                if (Std.isOfType(manager.getLayerAt(i), GDGameLayer)) {
                    final layer : GDGameLayer = (cast manager.getLayerAt(i) : GDGameLayer);
                    if ((name == layer.gdObject.gdLayerName)) {
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP());
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
            }
        }
        this.state.cameraX.put(name, nextX);
        this.state.cameraY.put(name, nextY);
    }

    public static function hit(x : Float, y : Float, dx : Float, dy : Float, left : Float, top : Float, right : Float, bottom : Float, far : Bool) : Float {
        var enter : Float = 0.0;
        var exit : Float = 1.0;
        if (dx == 0.0) {
            if (x < left || x > right) {
                return jre.lang.JavaNumber.toFloat(Math.NaN);
            }
        } else {
            enter = jre.lang.JavaMath.dmax(enter, (((dx > 0.0 ? left : right)) - x) / dx);
            exit = jre.lang.JavaMath.dmin(exit, (((dx > 0.0 ? right : left)) - x) / dx);
        }
        if (dy == 0.0) {
            if (y < top || y > bottom) {
                return jre.lang.JavaNumber.toFloat(Math.NaN);
            }
        } else {
            enter = jre.lang.JavaMath.dmax(enter, (((dy > 0.0 ? top : bottom)) - y) / dy);
            exit = jre.lang.JavaMath.dmin(exit, (((dy > 0.0 ? bottom : top)) - y) / dy);
        }
        return (enter > exit ? Math.NaN : (far ? exit : enter));
    }

    public static function boxHit(state : GDInstructionState, distance : Float, left : Float, top : Float, right : Float, bottom : Float, z : Float, depth : Float) : Float {
        final dx : Float = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(state.rayDX) *distance);
        final dy : Float = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(state.rayDY) *distance);
        var entry : Float = jre.lang.JavaNumber.toFloat(GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false));
        var exit : Float = jre.lang.JavaNumber.toFloat(GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true));
        final dz : Float = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(state.rayDZ) *distance);
        if (dz == 0.0) {
            if (state.rayZ < z || state.rayZ > z + depth) {
                return jre.lang.JavaNumber.toFloat(Math.NaN);
            }
        } else {
            entry = jre.lang.JavaMath.dmax(entry, (((dz > 0.0 ? z : z + depth))- jre.lang.JavaNumber.toFloat(state.rayZ)) / dz);
            exit = jre.lang.JavaMath.dmin(exit, (((dz > 0.0 ? z + depth : z))- jre.lang.JavaNumber.toFloat(state.rayZ)) / dz);
        }
        return (entry <= exit ? entry * distance : Math.NaN);
    }

    // throws Exception
    private function castViewRay(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        if (!this.state.hasViewRay) {
            throw new IllegalStateException("Camera view ray unavailable");
        }
        final range : Float = this.n(2);
        if (!(range > 0.0)) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        var best : Int = -1;
        var nearest : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
        for (index in 0...Std.int(this.selection.size())) {
            final layer : GDGameLayer = this.selection.get(index);
            if (layer.isDestroyed()) {
                continue;
            }
            final anyType : GDObject = layer.gdObject;
            if (!this.variables.has(anyType, "ProjectionDepth")) {
                continue;
            }
            final z : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast this.variables.get(anyType, "ProjectionZ") : Dynamic))));
            final depth : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast this.variables.get(anyType, "ProjectionDepth") : Dynamic))));
            final hit : Float = jre.lang.JavaNumber.toFloat(GDInstruction.boxHit(this.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth));
            if (hit < nearest) {
                nearest = hit;
                best = index;
            }
        }
        if (best < 0) {
            return false;
        }
        this.state.intersectionX = this.state.rayX + jre.lang.JavaNumber.promoted(nearest* jre.lang.JavaNumber.toFloat(this.state.rayDX));
        this.state.intersectionY = this.state.rayY + jre.lang.JavaNumber.promoted(nearest* jre.lang.JavaNumber.toFloat(this.state.rayDY));
        this.pick(picked, this.selection.get(best));
        return true;
    }

    private static final NO_MASKS : haxe.ds.Vector<GDInstruction_RayMask> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private var rayMasks : haxe.ds.Vector<GDInstruction_RayMask>;
    public function withRayMask(name : String, animation : Int, polygons : haxe.ds.Vector<haxe.ds.Vector<Float>>) : GDInstruction {
        final masks : haxe.ds.Vector<GDInstruction_RayMask> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.rayMasks.length + 1) null]);
        haxe.ds.Vector.blit(this.rayMasks, 0, masks, 0, this.rayMasks.length);
        masks[this.rayMasks.length] = new GDInstruction_RayMask(name, animation, polygons);
        this.rayMasks = masks;
        return this;
    }

    public static function hitPolygon(points : haxe.ds.Vector<Float>, x : Float, y : Float, dx : Float, dy : Float, far : Bool) : Float {
        var best : Float = jre.lang.JavaNumber.toFloat(Math.NaN);
        {
            var i : Int = 0;
            while (i < points.length) {
                // continue skips the update below
            final next : Int = jre.lang.JavaMath.irem((i + 2), points.length);
            final edgeX : Float = points[next] - points[i];
            final edgeY : Float = points[next + 1] - points[i + 1];
            final cross : Float = dx * edgeY - dy * edgeX;
            if (jre.lang.JavaMath.dabs(cross) < 1e-10) {
                { i += 2; continue; }
            }
            final px : Float = points[i] - x;
            final py : Float = points[i + 1] - y;
            final t : Float = (px * edgeY - py * edgeX) / cross;
            final u : Float = (px * dy - py * dx) / cross;
            if (u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0) {
                { i += 2; continue; }
            }
            if (Math.isNaN(best) || ((far ? t > best : t < best))) {
                best = t;
            }
                i += 2;
            }
        }
        return best;
    }

    private function spriteHit(anyType : GDObject, x : Float, y : Float, dx : Float, dy : Float, far : Bool) : Float {
        for (jforeachN293201 in jre.lang.JavaIterable.of(this.rayMasks)) {
            var mask : GDInstruction_RayMask = jforeachN293201;
            if (!jre.lang.JavaObject.equals(mask.name, anyType.name) || mask.animation != anyType.animation) {
                continue;
            }
            if (jre.lang.JavaNumber.promoted(anyType.scaleX == 0) || jre.lang.JavaNumber.promoted(anyType.scaleY == 0)) {
                return jre.lang.JavaNumber.toFloat(Math.NaN);
            }
            final originX : Float = (anyType.scaleX < 0 ? anyType.X2() : anyType.X());
            final originY : Float = (anyType.scaleY < 0 ? anyType.Y2() : anyType.Y());
            var best : Float = jre.lang.JavaNumber.toFloat(Math.NaN);
            for (jforeachN293620 in jre.lang.JavaIterable.of(mask.polygons)) {
                var polygon : haxe.ds.Vector<Float> = jforeachN293620;
                final t : Float = jre.lang.JavaNumber.toFloat(GDInstruction.hitPolygon(polygon, (x - originX)/ jre.lang.JavaNumber.toFloat(anyType.scaleX), (y - originY)/ jre.lang.JavaNumber.toFloat(anyType.scaleY), dx/ jre.lang.JavaNumber.toFloat(anyType.scaleX), dy/ jre.lang.JavaNumber.toFloat(anyType.scaleY), far));
                if (Math.isNaN(best) || ((far ? t > best : t < best))) {
                    best = t;
                }
            }
            return best;
        }
        return jre.lang.JavaNumber.toFloat(GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far));
    }

    // throws Exception
    private function raycast(picked : haxe.ds.Vector<GDGameLayer>) : Bool {
        final x : Float = this.n(1);
        final y : Float = this.n(2);
        final polar : Bool = (this.type == "Raycast");
        final first : Float = this.n(3);
        final second : Float = this.n(4);
        final dx : Float = (polar ? Math.cos(((first) * Math.PI / 180)) * second : first - x);
        final dy : Float = (polar ? Math.sin(((first) * Math.PI / 180)) * second : second - y);
        final far : Bool = this.inverted;
        var best : Float = (far ? -1 : 2);
        var found : Int = -1;
        for (i in 0...Std.int(this.selection.size())) {
            final anyType : GDObject = this.selection.get(i).gdObject;
            final radians : Float = (((polar ? anyType.Angle() : 0)) * Math.PI / 180);
            final cos : Float = Math.cos(radians);
            final sin : Float = Math.sin(radians);
            final ox : Float = x + jre.lang.JavaNumber.promoted(this.originX* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(anyType.scaleX)))- jre.lang.JavaNumber.toFloat(anyType.CenterX());
            final oy : Float = y + jre.lang.JavaNumber.promoted(this.originY* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.abs(anyType.scaleY)))- jre.lang.JavaNumber.toFloat(anyType.CenterY());
            final fraction : Float = this.spriteHit(anyType, anyType.CenterX() + ox * cos + oy * sin, jre.lang.JavaNumber.toFloat(anyType.CenterY() + oy * cos) -ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far);
            if ((far ? fraction >= best : fraction <= best)) {
                best = fraction;
                found = i;
            }
        }
        if (found < 0) {
            return false;
        }
        this.variables.set(this.scene, this.p(5), x + best * dx);
        this.variables.set(this.scene, this.p(6), y + best * dy);
        if (this.resultNode >= 0) {
            final hits : GDInstanceSelection = this.state.picks(this.resultNode);
            for (jforeachN296272 in jre.lang.JavaIterable.of(this.selection)) {
                var target : GDGameLayer = jforeachN296272;
                hits.consider(target);
            }
            hits.include(this.selection.get(found));
        }
        this.pick(picked, this.selection.get(found));
        return true;
    }

}


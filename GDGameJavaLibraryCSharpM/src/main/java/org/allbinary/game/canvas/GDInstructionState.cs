// Generated Code Do Not Modify

using System;
using System.Linq;
using System.Runtime.CompilerServices;
using ByteArrayOutputStream = java.io.ByteArrayOutputStream;
using InputStream = java.io.InputStream;
using OutputStream = java.io.OutputStream;
using HttpURLConnection = java.net.HttpURLConnection;
using URL = java.net.URL;
using java.util;
using Random = java.util.Random;
using java.util.concurrent;
using Canvas = javax.microedition.lcdui.Canvas;
using JSONPersistance = org.allbinary.game.configuration.persistance.JSONPersistance;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDStrokeSurface = org.allbinary.game.layer.GDStrokeSurface;
using GDLightMap = org.allbinary.game.layer.GDLightMap;
using GDRichText = org.allbinary.game.layer.GDRichText;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using GDViewControl = org.allbinary.game.layer.GDViewControl;
using GDUtil = org.allbinary.game.layout.GDUtil;
using GDObject = org.allbinary.game.layout.GDObject;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;
using GDButtonEffect = org.allbinary.game.layer.GDButtonEffect;
using GDBitmapText = org.allbinary.game.layer.GDBitmapText;
using GDNode = org.allbinary.game.layout.GDNode;
using GDPointer = org.allbinary.game.layout.GDPointer;
using GPoint = org.allbinary.graphics.GPoint;
using RectangleCollisionUtil = org.allbinary.math.RectangleCollisionUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
using JSONObject = org.json.me.JSONObject;
using JSONTokener = org.json.me.JSONTokener;

namespace org.allbinary.game.canvas;

// Mutable state shared by the instruction nodes of one scene. 
public class GDInstructionState
{
    public readonly GDDialogueTree dialogue = new GDDialogueTree();
    public AllBinaryGameLayerManager layerManager = AllBinaryGameLayerManager.getNullInstance();
    public readonly GDInstructionVariables variables = new GDInstructionVariables();
    public readonly GDQuestUI quests = new GDQuestUI();
    public readonly HashMap<string, double?> layerTimeScale = new HashMap<string, double?>();
    private readonly HashMap<string, double?> cameraZooms = new HashMap<string, double?>();
    public readonly HashSet<string> dungeonLayers = new HashSet<string>();
    public virtual double cameraZoom(string layer)
    {
        return ((double) this.cameraZooms.getOrDefault(layer, 1.0));
    }

    public virtual void setCameraZoom(string layer, double zoom)
    {
        if (zoom > 0.0 && double.IsFinite(zoom)) {
            this.cameraZooms.put(layer, zoom);
            if (this.dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer));
            }
        }
    }

    public readonly HashMap<string, double?> cameraAngles = new HashMap<string, double?>();
    public virtual void copyCameraAngle(string source, string destination)
    {
        this.cameraAngles.put(destination, this.cameraAngles.getOrDefault(source, 0.0));
    }

    public readonly HashMap<string, int?> cameraX = new HashMap<string, int?>();
    public readonly HashMap<string, int?> cameraY = new HashMap<string, int?>();
    public virtual int cameraLeft(string layer)
    {
        return ((int) this.cameraX.getOrDefault(layer, 0));
    }

    public virtual int cameraTop(string layer)
    {
        return ((int) this.cameraY.getOrDefault(layer, 0));
    }

    public readonly WeakHashMap<GDGameLayer, BasicColor> originalColors = new WeakHashMap<GDGameLayer, BasicColor>();
    public readonly WeakHashMap<GDGameLayer, HashMap<string, string>> effectsField = new WeakHashMap<GDGameLayer, HashMap<string, string>>();
    private readonly HashMap<string, JSONObject> storage = new HashMap<string, JSONObject>();
    private readonly HashSet<int?> down = new HashSet<int?>();
    private readonly HashSet<int?> pressed = new HashSet<int?>();
    private readonly HashSet<int?> released = new HashSet<int?>();
    private readonly HashSet<int?> releasedControllers = new HashSet<int?>();
    public GDVoiceRecognition voiceRecognition = new GDVoiceRecognition();
    public virtual void installVoiceRecognition(GDVoiceRecognition service)
    {
        this.voiceRecognition = service;
    }

    private readonly HashMap<int?, HashSet<string>> controllerPresses = new HashMap<int?, HashSet<string>>();
    private readonly HashMap<int?, HashSet<string>> controllerReleases = new HashMap<int?, HashSet<string>>();
    private readonly HashMap<int?, HashSet<string>> heldButtons = new HashMap<int?, HashSet<string>>();
    private readonly HashMap<int?, HashSet<int?>> controllerDown = new HashMap<int?, HashSet<int?>>();
    public bool sceneStarted = false;
    private readonly ArrayList<Fade> fades = new ArrayList<Fade>();
    private readonly ConcurrentLinkedQueue<Response> responses = new ConcurrentLinkedQueue<Response>();
    private readonly HashSet<int?> heldEvents = new HashSet<int?>();
    public virtual bool firstMatch(int @event, bool active)
    {
        if (active) {
            return this.heldEvents.add(@event);
        }
        this.heldEvents.remove(@event);
        return false;
    }

    private bool opened = false;
    public bool resumed = false;
    public virtual bool booleanArgument(object[] values, int[] numbers, int index)
    {
        if (values != null && index < values.Length && values[index] != null) {
            string value = JavaText.toString(values[index]);
            return JavaOps.parseBoolean(value) || "1".Equals(value) || string.Equals("yes", value, StringComparison.OrdinalIgnoreCase);
        }
        return numbers != null && index < numbers.Length && numbers[index] != 0;
    }

    public bool touchStarted = false;
    public readonly WeakHashMap<GDGameLayer, bool?> attracted = new WeakHashMap<GDGameLayer, bool?>();
    public readonly GDCurvePath curves = new GDCurvePath();
    public readonly Swipe swipe = new Swipe();
    public readonly Swipe objectSwipe = new Swipe();
    public virtual int swipePoint(string expression)
    {
        return ((int) this.objectSwipe.measure(expression));
    }

    // The SwipeGesture extension tracks a single left button or touch in scene time.
    public class Swipe
    {
        public bool enabled = false;
        public bool active = false;
        public int pointer = 0;
        public long start;
        public long end = 0L;
        public long endFrame = unchecked(((long) (-1)));
        public int x;
        public int y;
        public int lastX;
        public int lastY;
        public string layer = "";
        public virtual void begin(int pointer, GPoint point, long now)
        {
            if (!this.enabled || this.active) {
                return;
            }
            this.active = true;
            this.pointer = pointer;
            this.start = now;
            this.x = point.getX();
            this.y = point.getY();
            this.lastX = this.x;
            this.lastY = this.y;
        }

        public virtual void move(int pointer, GPoint point, bool ended, long now, long frame)
        {
            if (!this.active || pointer != this.pointer) {
                return;
            }
            this.lastX = point.getX();
            this.lastY = point.getY();
            if (ended) {
                this.active = false;
                this.end = now;
                this.endFrame = frame;
            }
        }

        public virtual double measure(string expression)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            double length = Math.Ceiling(global::java.lang.JavaMath.hypot(dx, dy));
            switch (expression.Substring(expression.lastIndexOf(':') + 1).Replace("this.gdUtil.", "").Replace("()", "")) {
                case "StartPointX":
                    return ((double) this.x);
                case "StartPointY":
                    return ((double) this.y);
                case "EndPointX":
                    return this.lastX;
                case "EndPointY":
                    return this.lastY;
                case "DirectionX":
                    return ((double) dx);
                case "DirectionY":
                    return ((double) dy);
                case "DirectionNormX":
                    return (length == 0.0 ? 0 : ((double) dx) / length);
                case "DirectionNormY":
                    return (length == 0.0 ? 0 : ((double) dy) / length);
                case "Length":
                    return length;
                case "Angle":
                    return ((Math.Atan2(dy, dx)) * 57.29577951308232);
                default:
                    throw new ArgumentException(expression);
            }
        }

        public virtual string average(bool diagonal)
        {
            int index = global::java.lang.JavaMath.floorMod(((int) Math.Floor(this.measure("Angle") / ((double) ((diagonal ? 45 : 90))) + 0.5)), (diagonal ? 8 : 4));
            return (diagonal ? new string[] { "RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT" }[index] : new string[] { "RIGHT", "DOWN", "LEFT", "UP" }[index]);
        }

        public virtual double value(string function, long now)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            switch (function.Substring(function.lastIndexOf(':') + 1).Replace("this.gdUtil.", "")) {
                case "StartX":
                    return ((double) this.x);
                case "StartY":
                    return ((double) this.y);
                case "EndX":
                    return (this.active ? 0 : this.lastX);
                case "EndY":
                    return (this.active ? 0 : this.lastY);
                case "DistanceX":
                    return JavaOps.abs(dx);
                case "DistanceY":
                    return JavaOps.abs(dy);
                case "Distance":
                    return Math.Sqrt(((double) dx) * ((double) dx) + ((double) dy) * ((double) dy));
                case "Angle":
                    return ((Math.Atan2(dy, dx)) * 57.29577951308232);
                case "Duration":
                    return (((this.active ? now : this.end)) - this.start) * 0.001;
                default:
                    throw new ArgumentException(function);
            }
        }

        public virtual bool direction(string expected)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            return expected.Equals((JavaOps.abs(dx) > JavaOps.abs(dy) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))));
        }

    }
    private readonly ArrayList<int?> touchStarts = new ArrayList<int?>();
    private readonly HashSet<int?> touchEnds = new HashSet<int?>();
    public readonly HashMap<string, BasicArrayList> layerListMap = new HashMap<string, BasicArrayList>();
    private readonly HashMap<int?, GPoint> touchPoints = new HashMap<int?, GPoint>();
    public readonly HashMap<string, string> structureStrings = new HashMap<string, string>();
    public string clickedObject = "";
    private readonly HashMap<int?, GPoint> pressedPoints = new HashMap<int?, GPoint>();
    private readonly ArrayList<GPoint> clickStarts = new ArrayList<GPoint>();
    private readonly ArrayList<GPoint> clickEnds = new ArrayList<GPoint>();
    private readonly HashMap<string, bool?> layersVisible = new HashMap<string, bool?>();
    public virtual bool layerVisible(string name)
    {
        return ((bool) this.layersVisible.getOrDefault(name, true));
    }

    public virtual void setLayerVisible(string name, bool visible)
    {
        this.layersVisible.put(name, visible);
    }

    public virtual void initiallyHidden(string name)
    {
        this.layersVisible.putIfAbsent(name, false);
    }

    private bool inside(GDGameLayer layer, GPoint point)
    {
        return this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false));
    }

    private bool inside(GDGameLayer layer, int x, int y)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false));
    }

    private readonly WeakHashMap<GDGameLayer, HashSet<string>> disabledBehaviors = new WeakHashMap<GDGameLayer, HashSet<string>>();
    public virtual void enableBehavior(GDGameLayer layer, string behavior, bool enabled)
    {
        if (enabled) {
            if (this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.get(layer).remove(behavior);
            }
        } else {
            if (!this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.put(layer, new HashSet<string>());
            }
            this.disabledBehaviors.get(layer).add(behavior);
        }
    }

    public readonly ArrayList<GDGameLayer> bombCandidates = new ArrayList<GDGameLayer>();
    // throws Exception
    public virtual void initializeBombPlayer(GDGameLayer layer, string behavior, double id, double capacity, double range, string bombKey)
    {
        string prefix = "__behavior." + JavaText.of(behavior) + ".";
        this.variables.set(layer.gdObject, JavaText.of(prefix) + "Id", id);
        this.variables.set(layer.gdObject, JavaText.of(prefix) + "InitialBombCapacity", capacity);
        this.variables.set(layer.gdObject, JavaText.of(prefix) + "InitialBombRange", range);
        this.variables.set(layer.gdObject, JavaText.of(prefix) + "BombCapacity", capacity);
        this.variables.set(layer.gdObject, JavaText.of(prefix) + "BombRange", range);
        this.variables.set(layer.gdObject, JavaText.of(prefix) + "IsDead", false);
        if (!(bombKey.Length == 0)) {
            this.variables.set(layer.gdObject, "Keys.Bomb", bombKey);
        }
    }

    public virtual bool enabled(GDGameLayer layer, string behavior)
    {
        return !this.disabledBehaviors.containsKey(layer) || !this.disabledBehaviors.get(layer).contains(behavior);
    }

    private readonly WeakHashMap<GDGameLayer, ArrayList<GDGameLayer>> stacks = new WeakHashMap<GDGameLayer, ArrayList<GDGameLayer>>();
    private readonly WeakHashMap<GDGameLayer, string[]> flipNames = new WeakHashMap<GDGameLayer, string[]>();
    // throws Exception
    public virtual ArrayList<GDGameLayer> stack(GDGameLayer owner)
    {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, new ArrayList<GDGameLayer>());
        }
        ArrayList<GDGameLayer> stack = this.stacks.get(owner);
        for (int i = stack.size() - 1; i >= 0; i--) {
            if (stack.get(i).isDestroyed()) {
                stack.remove(i);
            }
        }
        return stack;
    }

    public virtual void configureFlip(GDGameLayer layer, string front, string back)
    {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, new string[] { front, back });
        }
    }

    public virtual bool flipped(GDGameLayer layer)
    {
        return this.flipNames.containsKey(layer) && this.flipNames.get(layer)[1].Equals(layer.gdObject.getAnimationFromIndex(layer.gdObject.animation));
    }

    // throws Exception
    public virtual void flip(GDGameLayer layer, bool back)
    {
        if (this.flipNames.containsKey(layer)) {
            string name = this.flipNames.get(layer)[(back ? 1 : 0)];
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation();
            }
        }
    }

    private readonly HashMap<string, int[]> spritePoints = new HashMap<string, int[]>();
    public virtual bool needsSpritePoints()
    {
        return this.spritePoints.isEmpty();
    }

    public virtual void registerPoint(string name, int animation, string point, int x, int y)
    {
        this.registerPoint(name, animation, point, x, y, 0, 0);
    }

    public virtual void registerPoint(string name, int animation, string point, int x, int y, int originX, int originY)
    {
        this.spritePoints.put(JavaText.of(name) + "/" + animation + "/" + JavaText.of(point), new int[] { x, y, originX, originY });
    }

    public virtual bool hasOffsetOrigin(GDObject anyType, string point)
    {
        int[] xy = this.spritePoints.get(JavaText.of(anyType.name) + "/" + JavaText.of(anyType.animation) + "/" + JavaText.of(point));
        return xy != null && (xy[2] != 0 || xy[3] != 0);
    }

    public virtual int spriteWorldPoint(GDObject anyType, string point, bool horizontal)
    {
        int[] xy = this.spritePoints.get(JavaText.of(anyType.name) + "/" + JavaText.of(anyType.animation) + "/" + JavaText.of(point));
        int @base = (horizontal ? anyType.X() : anyType.Y());
        if (xy == null) {
            return @base;
        }
        double x = (xy[0] - xy[2]) * anyType.scaleX;
        double y = (xy[1] - xy[3]) * anyType.scaleY;
        double angle = ((anyType.Angle()) * 0.017453292519943295);
        double offset = (horizontal ? x * Math.Cos(angle) - y * Math.Sin(angle) : JavaOps.plus(x * Math.Sin(angle), y * Math.Cos(angle)));
        return @base + ((int) global::java.lang.JavaMath.round(offset));
    }

    public virtual int pointOffset(GDGameLayer layer, string point, int axis, int fallback)
    {
        if (this.spritePoints.isEmpty()) {
            return fallback;
        }
        string key = JavaText.of(layer.gdObject.name) + "/" + JavaText.of(layer.gdObject.animation) + "/" + JavaText.of(point);
        return (this.spritePoints.containsKey(key) ? this.spritePoints.get(key)[axis] : fallback);
    }

    public readonly WeakHashMap<GDGameLayer, HashMap<string, GDGameLayer>> reflections = new WeakHashMap<GDGameLayer, HashMap<string, GDGameLayer>>();
    private int pressedButton = 1;
    public virtual bool pointerDown(string name)
    {
        int code = (string.Equals("Right", name, StringComparison.OrdinalIgnoreCase) ? 3 : (string.Equals("Middle", name, StringComparison.OrdinalIgnoreCase) ? 2 : 1));
        return this.pointerDown() && this.pressedButton == code;
    }

    private long pressNumberField = 0L;
    public virtual long pressNumber()
    {
        return this.pressNumberField;
    }

    public virtual bool touchBeganOnSide(bool left, int width)
    {
        foreach (int? id in this.touchStarts) {
            if (this.pressedPoints.containsKey(id) && (this.pressedPoints.get(id).getX() < width / 2) == left) {
                return true;
            }
        }
        return false;
    }

    public virtual bool pointerDown()
    {
        return !this.pressedPoints.isEmpty();
    }

    private int randomIndexField = 0;
    public virtual int randomIndex()
    {
        return this.randomIndexField;
    }

    // throws Exception
    public virtual bool chooseRandom(BasicArrayList layers, int visibility)
    {
        int count = 0;
        this.randomIndexField = 0;
        for (int index = 0; index < layers.size(); index++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(index));
            if (layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())) {
                continue;
            }
            count++;
            if (global::java.lang.JavaMath.random() * count < 1) {
                this.randomIndexField = index;
            }
        }
        return count > 0;
    }

    public virtual int pressedCenter(BasicArrayList objects, bool horizontal, int fallback)
    {
        for (int index = 0; index < objects.size(); index++) {
            GDGameLayer layer = ((GDGameLayer) objects.get(index));
            if (this.pressing(layer)) {
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
            }
        }
        return fallback;
    }

    private long selectorStart = unchecked(((long) (-1)));
    public virtual bool startingSelectors()
    {
        return this.selectorStart >= 0L && this.selectorStart == this.frameIndexField;
    }

    public virtual void updateSelector(GDGameLayer layer)
    {
        if (this.selectorStart < 0L) {
            this.selectorStart = this.frameIndexField;
        }
        layer.selector.chosen = 0;
        for (int index = 0; index < this.clickEnds.size(); index++) {
            GPoint point = this.clickEnds.get(index);
            if (this.inside(layer, this.clickStarts.get(index)) && this.inside(layer, point)) {
                layer.selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP());
            }
        }
    }

    public virtual bool pressingAny(BasicArrayList objects)
    {
        for (int i = 0; i < objects.size(); i++) {
            if (this.pressing(((GDGameLayer) objects.get(i)))) {
                return true;
            }
        }
        return false;
    }

    public virtual bool hasPointerInput()
    {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty();
    }

    private readonly WeakHashMap<GDGameLayer, bool?> switches = new WeakHashMap<GDGameLayer, bool?>();
    private readonly WeakHashMap<GDGameLayer, bool?> previousSwitches = new WeakHashMap<GDGameLayer, bool?>();
    public string selectedTool = "None";
    public readonly HashMap<GDGameLayer, GDShadowClones> shadows = new HashMap<GDGameLayer, GDShadowClones>();
    // throws Exception
    public virtual void updateSwitch(GDGameLayer layer, bool initial)
    {
        bool value = ((bool) this.switches.getOrDefault(layer, initial));
        this.previousSwitches.put(layer, value);
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value);
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value);
        }
    }

    // throws Exception
    public virtual void setSwitch(GDGameLayer layer, bool @checked)
    {
        this.switches.put(layer, @checked);
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((@checked ? 1 : 0)))) {
            layer.resetAnimation();
        }
    }

    public virtual bool @checked(GDGameLayer layer)
    {
        return ((bool) this.switches.getOrDefault(layer, false));
    }

    public virtual bool justSwitched(GDGameLayer layer, bool value)
    {
        return this.@checked(layer) == value && this.previousSwitches.getOrDefault(layer, false) != value;
    }

    public readonly GDPanelControls panelControls = new GDPanelControls();
    public readonly GDEventForces eventForces = new GDEventForces();
    private readonly HashMap<GDGameLayer, GDGameLayer> joystickPads = new HashMap<GDGameLayer, GDGameLayer>();
    private readonly HashMap<GDGameLayer, double?> stickAngles = new HashMap<GDGameLayer, double?>();
    private readonly HashMap<string, BasicArrayList> touchSticks = new HashMap<string, BasicArrayList>();
    public virtual void registerTouchStick(int player, string identifier, BasicArrayList layers)
    {
        this.touchSticks.put(player + ":" + JavaText.of(identifier), layers);
    }

    public virtual double touchStick(int player, string identifier, bool angle)
    {
        BasicArrayList layers = this.touchSticks.get(player + ":" + JavaText.of(identifier));
        if (layers == null || layers.size() == 0) {
            return 0.0;
        }
        for (int index = 0; index < layers.size(); index++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(index));
            if (this.stickPosition(layer) != this.idlePoint) {
                return this.joystick(layer, angle);
            }
        }
        return (angle ? this.joystick(((GDGameLayer) layers.get(0)), true) : 0);
    }

    private GPoint stickPosition(GDGameLayer layer)
    {
        foreach (int? id in this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                return this.touchPoints.get(id);
            }
        }
        return this.idlePoint;
    }

    private readonly GPoint idlePoint = new GPoint(0, 0, 0);
    public virtual double joystick(GDGameLayer layer, bool angle)
    {
        GPoint point = this.stickPosition(layer);
        if (point == this.idlePoint) {
            return (angle ? ((double) this.stickAngles.getOrDefault(layer, 0.0)) : 0);
        }
        double x = point.getX() - layer.gdObject.CenterX();
        double y = point.getY() - layer.gdObject.CenterY();
        double radius = Math.Max(1, Math.Min(layer.gdObject.width, layer.gdObject.height) * 0.5);
        if (x != 0.0 || y != 0.0) {
            this.stickAngles.put(layer, ((Math.Atan2(y, x)) * 57.29577951308232));
        }
        return (angle ? ((double) this.stickAngles.getOrDefault(layer, 0.0)) : Math.Min(1, global::java.lang.JavaMath.hypot(x, y) / radius));
    }

    // throws Exception
    public virtual void activateJoystick(GDGameLayer layer, GDExtensionObjectList pad)
    {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName));
        }
        GDGameLayer handle = this.joystickPads.get(layer);
        double radians = ((this.joystick(layer, true)) * 0.017453292519943295);
        double distance = this.joystick(layer, false) * Math.Min(layer.gdObject.width, layer.gdObject.height) * 0.5;
        int x = layer.gdObject.CenterX() - handle.gdObject.width / 2 + ((int) global::java.lang.JavaMath.round(distance * Math.Cos(radians)));
        int y = layer.gdObject.CenterY() - handle.gdObject.height / 2 + ((int) global::java.lang.JavaMath.round(distance * Math.Sin(radians)));
        handle.setPosition(x, y, layer.getZP() + 1);
        handle.updateGDObject(0);
    }

    public virtual int pressingX(GDGameLayer layer)
    {
        foreach (int? id in this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                GPoint point = this.touchPoints.get(id);
                return layer.sliderCoordinate(point.getX(), point.getY(), true);
            }
        }
        return layer.getXP();
    }

    public virtual bool pressedOutside(GDGameLayer layer)
    {
        foreach (int? id in this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id) && !this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }

    public virtual bool pressing(GDGameLayer layer)
    {
        foreach (int? id in this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }

    public virtual bool overPointer(GDGameLayer layer, int x, int y)
    {
        foreach (GPoint point in this.clickEnds) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false;
        }
        return this.hovered(layer, x, y);
    }

    public virtual bool hovered(GDGameLayer layer, int x, int y)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        foreach (GPoint point in this.touchPoints.values()) {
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
    public virtual int clickedIndex(BasicArrayList layers)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i;
            }
        }
        return -1;
    }

    public virtual void updateInputFocus(GDGameLayer layer)
    {
        if (!this.clickEnds.isEmpty()) {
            int last = this.clickEnds.size() - 1;
            bool focused = layer.isVisible() && layer.sceneLayerVisible && this.inside(layer, this.clickStarts.get(last)) && this.inside(layer, this.clickEnds.get(last));
            GDTextInputFocus.getInstance().click(layer, focused);
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, this.clickEnds.get(last).getX() - layer.getXP());
            }
        }
    }

    private static bool insideChoice(GDGameLayer layer, GPoint point, int[] bounds, int start)
    {
        int x = (point.getX() - layer.getXP()) * bounds[0];
        int y = (point.getY() - layer.getYP()) * bounds[1];
        int width = layer.gdObject.width;
        int height = layer.gdObject.height;
        return x >= bounds[start] * width && x < (bounds[start] + bounds[start + 2]) * width && y >= bounds[start + 1] * height && y < (bounds[start + 1] + bounds[start + 3]) * height;
    }

    public readonly GDSettingsDialog.Values dialogs = new GDSettingsDialog.Values();
    public virtual int dialogCoordinate(GDGameLayer layer, bool horizontal)
    {
        if (this.clickEnds.isEmpty()) {
            return -1;
        }
        int index = this.clickEnds.size() - 1;
        GPoint start = this.clickStarts.get(index);
        if (start.getX() < layer.getXP() || start.getX() >= layer.getX2() || start.getY() < layer.getYP() || start.getY() >= layer.getY2()) {
            return -1;
        }
        GPoint end = this.clickEnds.get(index);
        return (horizontal ? end.getX() - layer.getXP() : end.getY() - layer.getYP());
    }

    public readonly HashMap<string, string> titleClicks = new HashMap<string, string>();
    public virtual int titleHit(GDGameLayer layer, int[] bounds)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; start + 3 < bounds.Length; start += 4) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return (start - 2) / 4;
                }
            }
        }
        return -1;
    }

    public virtual bool choiceClicked(GDGameLayer layer, int[] bounds)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; start + 3 < bounds.Length; start += 4) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return true;
                }
            }
        }
        return false;
    }

    public virtual bool hasDialogueClick()
    {
        return !this.clickEnds.isEmpty();
    }

    public virtual bool clicked(GDGameLayer layer)
    {
        for (int i = 0; i < this.clickEnds.size(); i++) {
            if (this.inside(layer, this.clickStarts.get(i)) && this.inside(layer, this.clickEnds.get(i))) {
                this.clickedObject = layer.gdObject.name;
                return true;
            }
        }
        return false;
    }

    public class Orbit
    {
        public double quantity = 0.0;
        public double speed = 0.0;
        public double radiusX = 0.0;
        public double radiusY = 0.0;
        public double spin = 0.0;
        public double angle = 0.0;
        public int depth = 0;
        public bool fillGap = false;
        public readonly WeakHashMap<GDGameLayer, double?> offsets = new WeakHashMap<GDGameLayer, double?>();
        // throws Exception
        public virtual void animate(GDInstructionState state, GDGameLayer center, GDExtensionObjectList factory, double seconds)
        {
            ArrayList<GDGameLayer> children = new ArrayList<GDGameLayer>();
            for (int index_swtLocal0 = 0; index_swtLocal0 < factory.instances.size(); index_swtLocal0++) {
                GDGameLayer child_swtLocal2 = ((GDGameLayer) factory.instances.get(index_swtLocal0));
                if (!child_swtLocal2.isDestroyed() && center.linkedGDGameLayerList.contains(child_swtLocal2)) {
                    children.add(child_swtLocal2);
                }
            }
            int count = Math.Max(0, ((int) this.quantity));
            bool changed = count != children.size();
            while (children.size() > count) {
                GDGameLayer removed = children.remove(children.size() - 1);
                center.linkedGDGameLayerList.remove(removed);
                removed.linkedGDGameLayerList.remove(center);
                this.offsets.remove(removed);
                removed.setDestroyed(true);
            }
            while (children.size() < count) {
                GDGameLayer child_swtLocal3 = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName);
                center.linkedGDGameLayerList.add(child_swtLocal3);
                child_swtLocal3.linkedGDGameLayerList.add(center);
                children.add(child_swtLocal3);
            }
            this.angle = (this.angle + this.speed * seconds) % 360.0;
            for (int index_swtLocal1 = 0; index_swtLocal1 < count; index_swtLocal1++) {
                GDGameLayer child_swtLocal4 = children.get(index_swtLocal1);
                if (!this.offsets.containsKey(child_swtLocal4) || (changed && this.fillGap)) {
                    this.offsets.put(child_swtLocal4, 360.0 * ((double) (index_swtLocal1 + 1)) / ((double) count));
                }
                double radians = ((this.angle + ((double) this.offsets.get(child_swtLocal4))) * 0.017453292519943295);
                int x = center.getXP() + ((int) global::java.lang.JavaMath.round(JavaOps.plus((center.gdObject.width - child_swtLocal4.gdObject.width) * 0.5, this.radiusX * Math.Cos(radians))));
                int y = center.getYP() + ((int) global::java.lang.JavaMath.round(JavaOps.plus((center.gdObject.height - child_swtLocal4.gdObject.height) * 0.5, this.radiusY * Math.Sin(radians))));
                int z = center.getZP() + this.depth;
                bool reorder = child_swtLocal4.getZP() != z;
                child_swtLocal4.setPosition(x, y, z);
                child_swtLocal4.gdObject.zOrder = z;
                child_swtLocal4.updateGDObject(0);
                if (reorder) {
                    state.updateDepth(child_swtLocal4);
                }
                if (this.spin != 0.0) {
                    state.eventForces.rotate(child_swtLocal4, this.spin * seconds);
                }
            }
        }

    }
    public readonly WeakHashMap<GDGameLayer, HashMap<string, Orbit>> orbits = new WeakHashMap<GDGameLayer, HashMap<string, Orbit>>();
    public readonly HashMap<string, double?> sceneFractions = new HashMap<string, double?>();
    public readonly HashMap<string, double?> eventNumbers = new HashMap<string, double?>();
    private int groupCoordinate(GDGameLayer layer, int pixel, bool horizontal)
    {
        string name = layer.gdObject.gdLayerName;
        if (!this.groupCamera || !this.followedViews.containsKey(name)) {
            return pixel;
        }
        GDUtil util = GDUtil.getInstance();
        int center = ((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) / 2;
        return this.projectedOrigin(name, horizontal) + center + ((int) global::java.lang.JavaMath.round(((double) (pixel - center)) / this.cameraZoom(name)));
    }

    // throws Exception
    public virtual bool overNamedObjects(GDSceneGlobals scene, GDGlobals game, string name, GPoint point)
    {
        ArrayList<GDGameLayer> members = new ArrayList<GDGameLayer>();
        this.variables.collect(scene, name, members);
        if (members.isEmpty()) {
            this.variables.collect(game, name, members);
        }
        foreach (GDGameLayer item in members) {
            if (item.isDestroyed() || !item.isVisible() || !this.layerVisible(item.gdObject.gdLayerName)) {
                continue;
            }
            int x = this.groupCoordinate(item, point.getX(), true);
            int y = this.groupCoordinate(item, point.getY(), false);
            if (item.viewControl != GDViewControl.EMPTY) {
                if (item.viewControl.contains(x - item.getXP(), y - item.getYP())) {
                    return true;
                }
            } else if (x >= item.getXP() && x < item.getX2() && y >= item.getYP() && y < item.getY2()) {
                return true;
            }
        }
        return false;
    }

    private bool groupCamera = false;
    public virtual bool usesGroupCamera(string layer)
    {
        return this.groupCamera && this.followedViews.containsKey(layer);
    }

    public class Drag
    {
        public readonly GDGameLayer layer;
        public readonly string behavior;
        public readonly int offsetX;
        public readonly int offsetY;
        public Drag(GDGameLayer layer, string behavior, int x, int y)
        {
            this.layer = layer;
            this.behavior = behavior;
            this.offsetX = x - layer.getXP();
            this.offsetY = y - layer.getYP();
        }

    }
    private readonly HashMap<int?, Drag> drags = new HashMap<int?, Drag>();
    private readonly HashSet<GDGameLayer> droppedField = new HashSet<GDGameLayer>();
    private const string RETURN_TWEEN = "__CancellableDraggable";
    public class DragOrigin
    {
        public readonly GDObject anyType;
        public readonly string behavior;
        public readonly int x;
        public readonly int y;
        public DragOrigin(GDGameLayer layer, string behavior)
        {
            this.anyType = layer.gdObject;
            this.behavior = behavior;
            this.x = layer.getXP();
            this.y = layer.getYP();
        }

    }
    private readonly WeakHashMap<GDGameLayer, DragOrigin> dragOrigins = new WeakHashMap<GDGameLayer, DragOrigin>();
    private readonly HashMap<GDGameLayer, DragOrigin> dragReturns = new HashMap<GDGameLayer, DragOrigin>();
    private readonly HashSet<GDGameLayer> cancelledDrags = new HashSet<GDGameLayer>();
    public virtual bool dragCancelled(GDGameLayer layer)
    {
        return this.cancelledDrags.contains(layer);
    }

    // throws Exception
    public virtual void cancelDrag(GDGameLayer layer, long duration, string easing)
    {
        DragOrigin origin = this.dragOrigins.get(layer);
        if (origin == null || origin.anyType != layer.gdObject || layer.isDestroyed() || this.dragging(layer, origin.behavior) || this.dragReturns.containsKey(layer)) {
            return;
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.x, origin.y, easing, this.sceneTime(), Math.Max(0, duration), false);
        this.enableBehavior(layer, origin.behavior, false);
        this.dragReturns.put(layer, origin);
        this.dragOrigins.remove(layer);
    }

    // throws Exception
    private void finishDragReturns()
    {
        if (this.dragReturns.isEmpty()) {
            return;
        }
        Iterator<GDGameLayer> layers = this.dragReturns.keySet().iterator();
        while (layers.hasNext()) {
            GDGameLayer layer = layers.next();
            DragOrigin origin = this.dragReturns.get(layer);
            if (layer.isDestroyed() || layer.gdObject != origin.anyType) {
                layers.remove();
            } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.behavior, true);
                this.cancelledDrags.add(layer);
                layers.remove();
            }
        }
    }

    public virtual bool dragging(GDGameLayer layer, string behavior)
    {
        foreach (Drag drag in this.drags.values()) {
            if (drag.layer == layer && behavior.Equals(drag.behavior)) {
                return true;
            }
        }
        return false;
    }

    public virtual bool dropped(GDGameLayer layer)
    {
        return this.droppedField.contains(layer);
    }

    // throws Exception
    public virtual void beginDrag(int id, BasicArrayList candidates, string behavior, double originX, double originY)
    {
        if (!this.pressedPoints.containsKey(id)) {
            return;
        }
        GPoint point = this.pressedPoints.get(id);
        int selected = this.pickAt(candidates, point.getX() + ((int) global::java.lang.JavaMath.round(originX)), point.getY() + ((int) global::java.lang.JavaMath.round(originY)));
        if (selected < 0) {
            return;
        }
        GDGameLayer layer = ((GDGameLayer) candidates.get(selected));
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return;
        }
        if (this.drags.containsKey(id) && this.drags.get(id).layer.getZP() > layer.getZP()) {
            return;
        }
        foreach (Drag active in this.drags.values()) {
            if (active.layer == layer) {
                return;
            }
        }
        this.dragOrigins.put(layer, new DragOrigin(layer, behavior));
        this.drags.put(id, new Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)));
    }

    // throws Exception
    public virtual void startTouch(int id, GPoint point)
    {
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
    public virtual void moveTouch(int id, GPoint point, bool ended)
    {
        this.controlInput(id, point, false, ended);
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndexField);
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndexField);
        if (this.drags.containsKey(id)) {
            Drag drag = this.drags.get(id);
            if (!drag.layer.isDestroyed() && this.enabled(drag.layer, drag.behavior)) {
                GPoint previous = this.touchPoints.getOrDefault(id, point);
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
    public virtual void updateButton(GDGameLayer layer, string type, string asset, string idle, string focused, string pressed, string easeIn, string easeOut, long fadeIn, long fadeOut, int thickness, string outline, int x, int y)
    {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            return;
        }
        if (layer.bitmapText != GDBitmapText.EMPTY && layer.bitmapText.width() > 0 && layer.bitmapText.height() > 0 && (layer.gdObject.width != layer.bitmapText.width() || layer.gdObject.height != layer.bitmapText.height() || layer.getWidth() != layer.bitmapText.width() || layer.getHeight() != layer.bitmapText.height())) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height());
        }
        bool down = this.pressing(layer);
        bool over = !this.pressedOutside(layer) && this.hovered(layer, x, y);
        bool active = down || over;
        if (layer.bitmapText != GDBitmapText.EMPTY) {
            string effect = (down ? pressed : (over ? focused : idle));
            if (type.endsWith("ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline(((effect.Length == 0) ? 0 : thickness), outline);
            } else if (type.endsWith("ButtonColorTintTween") && !(effect.Length == 0)) {
                layer.bitmapText.setTint(GDRichText.rgb(effect));
            }
            return;
        }
        if (layer.buttonEffect == GDButtonEffect.EMPTY) {
            layer.buttonEffect = new GDButtonEffect(type, asset, thickness, outline);
        }
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut));
    }

    private readonly WeakHashMap<GDGameLayer, GDObjectSpawner> spawners = new WeakHashMap<GDGameLayer, GDObjectSpawner>();
    public virtual GDObjectSpawner spawner(GDGameLayer layer)
    {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, new GDObjectSpawner());
        }
        return this.spawners.get(layer);
    }

    public readonly WeakHashMap<GDGameLayer, GDLinkedGrid.Motion> linkMotion = new WeakHashMap<GDGameLayer, GDLinkedGrid.Motion>();
    // throws Exception
    public virtual void stepLinkedPaths(BasicArrayList layers, string behavior, long elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer actor = ((GDGameLayer) layers.get(i));
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor);
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                this.linkMotion.get(actor).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }

    // throws Exception
    public virtual void stepTurrets(BasicArrayList layers, string name, long elapsed)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed));
            }
        }
    }

    // throws Exception
    public virtual void updateAbilities(GDGameLayer layer)
    {
        layer.abilities.begin(this.sceneTime());
        if (layer.isDestroyed() || !layer.sceneLayerVisible || !layer.isVisible()) {
            return;
        }
        if (layer.abilities.keys()) {
            for (int index_swtLocal5 = 0; index_swtLocal5 < layer.abilities.count(); index_swtLocal5++) {
                string key = layer.abilities.key(index_swtLocal5);
                if (!(key.Length == 0)) {
                    layer.abilities.input(index_swtLocal5, this.held(key), this.justPressed(key));
                }
            }
        }
        for (int index_swtLocal6 = 0; index_swtLocal6 < this.clickStarts.size(); index_swtLocal6++) {
            GPoint down = this.clickStarts.get(index_swtLocal6);
            GPoint up = this.clickEnds.get(index_swtLocal6);
            layer.abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP());
        }
    }

    // throws Exception
    public virtual void updateScroll(GDGameLayer layer)
    {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            layer.scrollView.end();
            return;
        }
        int x = layer.getXP();
        int y = layer.getYP();
        foreach (int id in this.pressedPoints.keySet()) {
            GPoint start_swtLocal7 = this.pressedPoints.get(id);
            if (this.touchPoints.containsKey(id)) {
                layer.scrollView.drag(id, start_swtLocal7.getX() - x, start_swtLocal7.getY() - y, this.touchPoints.get(id).getY() - y, false);
            }
        }
        for (int i = 0; i < this.clickStarts.size(); i++) {
            GPoint start_swtLocal8 = this.clickStarts.get(i);
            layer.scrollView.drag(0, start_swtLocal8.getX() - x, start_swtLocal8.getY() - y, this.clickEnds.get(i).getY() - y, true);
        }
        if (this.pressedPoints.isEmpty()) {
            layer.scrollView.end();
        }
    }

    public virtual bool pinching()
    {
        return this.touchPoints.size() == 2;
    }

    public virtual double pinchCenter(bool horizontal, string layer)
    {
        if (!this.pinching()) {
            return 0.0;
        }
        double sum = 0.0;
        foreach (GPoint point in this.touchPoints.values()) {
            sum += (horizontal ? point.getX() : point.getY());
        }
        return sum / 2.0 + ((double) ((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer))));
    }

    public virtual int startedTouches()
    {
        return this.touchStarts.size();
    }

    public virtual bool hasPointer(int id)
    {
        return this.touchPoints.containsKey(id);
    }

    public virtual int startedId(int index)
    {
        if (index < 0 || index >= this.touchStarts.size()) {
            return -1;
        }
        return ((int) this.touchStarts.get(index));
    }

    public virtual bool hasTouchEnded()
    {
        return !this.touchEnds.isEmpty();
    }

    public virtual bool ended(int id)
    {
        return this.touchEnds.contains(id);
    }

    public virtual int touchCoordinate(int id, bool horizontal)
    {
        if (!this.touchPoints.containsKey(id)) {
            return 0;
        }
        GPoint point = this.touchPoints.get(id);
        return (horizontal ? point.getX() : point.getY());
    }

    public readonly WeakHashMap<GDGameLayer, double?> sliderValues = new WeakHashMap<GDGameLayer, double?>();
    public readonly WeakHashMap<GDGameLayer, double?> sliderMaximum = new WeakHashMap<GDGameLayer, double?>();
    private readonly ArrayList<GDGameLayer> viewControls = new ArrayList<GDGameLayer>();
    private readonly HashMap<int?, GDGameLayer> controlPointers = new HashMap<int?, GDGameLayer>();
    public virtual bool draggingControl(GDGameLayer layer)
    {
        return this.controlPointers.containsValue(layer);
    }

    public virtual bool hasViewControl(GDGameLayer layer)
    {
        return this.viewControls.contains(layer);
    }

    public virtual void addViewControl(GDGameLayer layer)
    {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer);
        }
    }

    // throws Exception
    private void controlInput(int id, GPoint point, bool press, bool ended)
    {
        if (press) {
            this.controlPointers.remove(id);
            foreach (GDGameLayer control_swtLocal9 in this.viewControls) {
                if (control_swtLocal9.isVisible() && !control_swtLocal9.isDestroyed() && this.layerVisible(control_swtLocal9.gdObject.gdLayerName) && control_swtLocal9.viewControl.contains(point.getX() - control_swtLocal9.getXP(), point.getY() - control_swtLocal9.getYP())) {
                    this.controlPointers.put(id, control_swtLocal9);
                    break;
                }
            }
        }
        if (this.controlPointers.containsKey(id)) {
            GDGameLayer control_swtLocal10 = this.controlPointers.get(id);
            control_swtLocal10.viewControl.input(point.getX() - control_swtLocal10.getXP(), press);
            this.sliderValues.put(control_swtLocal10, control_swtLocal10.viewControl.value());
            if (ended) {
                this.controlPointers.remove(id);
            }
        }
    }

    private int sampledX = 0;
    private int sampledY = 0;
    private int sampledColor = 0;
    private bool sampled = false;
    private readonly ArrayList<GDGameLayer> strokeLayers = new ArrayList<GDGameLayer>();
    private int strokeBackground = 0;
    public virtual void addStrokeSurface(GDGameLayer layer, int width, int height, int background, int color)
    {
        if (width <= 0 || height <= 0) {
            return;
        }
        layer.strokeSurface = new GDStrokeSurface(width, height);
        layer.strokeSurface.setColor(color);
        this.strokeBackground = unchecked((int) 0xff000000) | background;
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer);
        }
    }

    // throws Exception
    public virtual bool renderStroke(GDGameLayer source, GDGameLayer target)
    {
        if (source.strokeSurface.width() == 0 || source == target) {
            return false;
        }
        GDStrokeSurface copy = source.strokeSurface.snapshot();
        target.strokeSurface = copy;
        target.gdObject.setX(JavaOps.plus(source.getXP(), source.strokeSurface.left()));
        target.gdObject.setY(JavaOps.plus(source.getYP(), source.strokeSurface.top()));
        target.gdObject.updateSize(copy.width(), copy.height());
        target.updateSize();
        target.updatePosition();
        this.strokeLayers.remove(target);
        this.strokeLayers.add(target);
        return true;
    }

    public virtual void forgetStroke(GDGameLayer layer)
    {
        if (layer.strokeSurface != GDStrokeSurface.EMPTY) {
            this.strokeLayers.remove(layer);
        }
    }

    // throws Exception
    private int strokePixel(int x, int y)
    {
        int color = this.strokeBackground;
        int depth = int.MinValue;
        for (int i = this.strokeLayers.size() - 1; i >= 0; i--) {
            GDGameLayer layer = this.strokeLayers.get(i);
            if (layer.isDestroyed() || layer.strokeSurface == GDStrokeSurface.EMPTY) {
                this.strokeLayers.remove(i);
                continue;
            }
            if (!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName) || layer.getZP() <= depth) {
                continue;
            }
            int sample = layer.strokeSurface.pixel(x - layer.getXP(), y - layer.getYP());
            if ((sample >>> 24) != 0) {
                color = sample;
                depth = layer.getZP();
            }
        }
        return color;
    }

    private bool displayImageUnavailable = false;
    // throws Exception
    public virtual int channel(string function, int x, int y)
    {
        if (!this.strokeLayers.isEmpty()) {
            int component = (function.endsWith("Alpha") ? 24 : (function.endsWith("Red") ? 16 : (function.endsWith("Green") ? 8 : 0)));
            return (this.strokePixel(x, y) >>> component) & 255;
        }
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            object frame = null;
            try {
                object device = global::System.JavaDesktopReflection.forName("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(null);
                object display = device.GetType().getMethod("getDeviceDisplay").invoke(device);
                frame = display.GetType().getMethod("getDisplayImage").invoke(display);
            } catch (global::System.TypeLoadException unavailable_swtLocal11) {
                this.displayImageUnavailable = true;
                return 0;
            } catch (global::System.MissingMethodException unavailable_swtLocal12) {
                this.displayImageUnavailable = true;
                return 0;
            }
            object image = frame.GetType().getField("image").get(frame);
            object data = image.GetType().getMethod("getImageData").invoke(image);
            Type type = data.GetType();
            if (x < 0 || y < 0 || x >= type.getField("width").getInt(data) || y >= type.getField("height").getInt(data)) {
                return 0;
            }
            int pixel = ((int) ((int?) type.getMethod("getPixel", typeof(int), typeof(int)).invoke(data, x, y)));
            object palette = type.getField("palette").get(data);
            object rgb = palette.GetType().getMethod("getRGB", typeof(int)).invoke(palette, pixel);
            int alpha = ((int) ((int?) type.getMethod("getAlpha", typeof(int), typeof(int)).invoke(data, x, y)));
            this.sampledColor = (alpha << 24) | (rgb.GetType().getField("red").getInt(rgb) << 16) | (rgb.GetType().getField("green").getInt(rgb) << 8) | rgb.GetType().getField("blue").getInt(rgb);
            this.sampledX = x;
            this.sampledY = y;
            this.sampled = true;
        }
        int shift = (function.endsWith("Alpha") ? 24 : (function.endsWith("Red") ? 16 : (function.endsWith("Green") ? 8 : 0)));
        return (this.sampledColor >>> shift) & 255;
    }

    public readonly GDNoise2D noise = new GDNoise2D();
    public readonly WeakHashMap<GDGameLayer, GDFieldPath> fieldPaths = new WeakHashMap<GDGameLayer, GDFieldPath>();
    public virtual void addFieldPath(GDGameLayer layer, double width, double height, double minimumLength)
    {
        this.fieldPaths.put(layer, new GDFieldPath(width, height, minimumLength));
    }

    public readonly HashMap<string, double?> noiseFrequencies = new HashMap<string, double?>();
    public readonly HashMap<string, int?> noiseOctaves = new HashMap<string, int?>();
    public readonly HashMap<string, double?> noisePersistence = new HashMap<string, double?>();
    public readonly HashMap<string, double?> noiseLacunarity = new HashMap<string, double?>();
    public virtual double noise2d(string generator, double x, double y)
    {
        double frequency = ((double) this.noiseFrequencies.getOrDefault(generator, 1.0));
        double persistence = ((double) this.noisePersistence.getOrDefault(generator, 0.5));
        double lacunarity = ((double) this.noiseLacunarity.getOrDefault(generator, 2.0));
        int octaves = ((int) this.noiseOctaves.getOrDefault(generator, 1));
        double amplitude = 1.0;
        double weights = 0.0;
        double total = 0.0;
        for (int i = 0; i < octaves; i++) {
            total += amplitude * this.noise.value(x * frequency, y * frequency);
            weights += JavaOps.abs(amplitude);
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return (weights == 0.0 ? 0 : total / weights);
    }

    public double rayX = 0.0;
    public double rayY = 0.0;
    public double rayZ = 0.0;
    public double rayDX = 0.0;
    public double rayDY = 0.0;
    public double rayDZ = 0.0;
    public double intersectionX = 0.0;
    public double intersectionY = 0.0;
    public bool hasViewRay = false;
    public virtual void setViewRay(double x, double y, double z, double dx, double dy, double dz)
    {
        double length = Math.Sqrt(dx * dx + dy * dy + dz * dz);
        if (!(length > 0.0) || !double.IsFinite(length)) {
            throw new ArgumentException("Invalid view direction");
        }
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        this.rayDX = dx / length;
        this.rayDY = dy / length;
        this.rayDZ = dz / length;
        this.hasViewRay = true;
    }

    public double cameraPitch = 0.0;
    public double cameraYaw = 0.0;
    public readonly GDRelativePointer relativePointer = new GDRelativePointer();
    public double timeScale = 1.0;
    public double dialogueDelta = 0.0;
    public class OrientationSource
    {
        public virtual void update(GDInstructionState state, bool listening)
        {
        }

    }
    public static OrientationSource orientationSource = new OrientationSource();
    private bool orientationListening = false;
    private bool orientationAvailable = false;
    private bool orientationFromDevice = false;
    private double alpha = 0.0;
    private double beta = 0.0;
    private double gamma = 0.0;
    public virtual void listenForOrientation(bool enabled)
    {
        this.orientationListening = enabled;
        if (!enabled) {
            this.orientationAvailable = false;
            this.orientationFromDevice = false;
            this.alpha = 0.0;
            this.beta = 0.0;
            this.gamma = 0.0;
        }
    }

    public virtual bool orientationActive()
    {
        return this.orientationListening && this.orientationAvailable;
    }

    public virtual void orientationSample(double heading, double pitch, double roll)
    {
        if (!this.orientationListening || !double.IsFinite(heading) || !double.IsFinite(pitch) || !double.IsFinite(roll)) {
            return;
        }
        this.orientationFromDevice = true;
        this.alpha = ((heading % 360.0) + 360.0) % 360.0;
        this.beta = pitch;
        this.gamma = roll;
        this.orientationAvailable = true;
    }

    private void keyboardOrientation(long elapsed)
    {
        if (!this.orientationListening || this.orientationFromDevice) {
            return;
        }
        int spin = ((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0));
        int roll = ((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0));
        int pitch = ((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0));
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable = true;
        }
        this.alpha = (this.alpha + 360.0 + spin * Math.Min(100L, elapsed) * 0.12) % 360;
        this.beta = ((double) (20 * pitch));
        this.gamma = ((double) (20 * roll));
    }

    public virtual double orientationAlpha()
    {
        return this.alpha;
    }

    public virtual double orientationBeta()
    {
        return this.beta;
    }

    public virtual double orientationGamma()
    {
        return this.gamma;
    }

    public readonly GDSceneSave saves = new GDSceneSave();
    public readonly GDFlock flock = new GDFlock();
    public readonly GDDeviceVibration vibration = new GDDeviceVibration();
    private long sceneMillis = 0L;
    public class ObjectTimer
    {
        public long start;
        public long pausedAt = unchecked(((long) (-1)));
        public ObjectTimer(long now)
        {
            this.start = now;
        }

        public virtual long elapsed(long now)
        {
            return ((this.pausedAt < 0L ? now : this.pausedAt)) - this.start;
        }

    }
    private readonly WeakHashMap<GDObject, HashMap<string, ObjectTimer>> objectTimers = new WeakHashMap<GDObject, HashMap<string, ObjectTimer>>();
    private ObjectTimer objectTimer(GDGameLayer layer, string name)
    {
        if (!this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.put(layer.gdObject, new HashMap<string, ObjectTimer>());
        }
        HashMap<string, ObjectTimer> clocks = this.objectTimers.get(layer.gdObject);
        if (!clocks.containsKey(name)) {
            clocks.put(name, new ObjectTimer(this.sceneMillis));
        }
        return clocks.get(name);
    }

    public virtual void resetObjectTimer(GDGameLayer layer, string name)
    {
        ObjectTimer clock = this.objectTimer(layer, name);
        clock.start = this.sceneMillis;
        if (clock.pausedAt >= 0) {
            clock.pausedAt = clock.start;
        }
    }

    public virtual void pauseObjectTimer(GDGameLayer layer, string name, bool paused)
    {
        ObjectTimer clock = this.objectTimer(layer, name);
        if (paused && clock.pausedAt < 0) {
            clock.pausedAt = this.sceneMillis;
        } else if (!paused && clock.pausedAt >= 0) {
            clock.start += this.sceneMillis - clock.pausedAt;
            clock.pausedAt = -1;
        }
    }

    private bool hasObjectTimer(GDGameLayer layer, string name)
    {
        return this.objectTimers.containsKey(layer.gdObject) && this.objectTimers.get(layer.gdObject).containsKey(name);
    }

    public virtual bool objectTimerPaused(GDGameLayer layer, string name)
    {
        return this.hasObjectTimer(layer, name) && this.objectTimers.get(layer.gdObject).get(name).pausedAt >= 0;
    }

    public virtual bool objectTimerReached(GDGameLayer layer, string name, double seconds)
    {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name);
            return false;
        }
        return this.objectSeconds(layer, name) >= seconds;
    }

    public virtual double readObjectTimer(GDGameLayer layer, string name)
    {
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0);
    }

    public virtual void removeObjectTimer(GDGameLayer layer, string name)
    {
        if (this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.get(layer.gdObject).remove(name);
        }
    }

    public virtual double objectSeconds(GDGameLayer layer, string name)
    {
        return this.objectTimer(layer, name).elapsed(this.sceneMillis) * 0.001;
    }

    public readonly GDPositionTweens tweens = new GDPositionTweens();
    public virtual long sceneTime()
    {
        return this.sceneMillis;
    }

    private long cursorSampleFrame = unchecked(((long) (-1)));
    private long lastCursorMotion = 0L;
    private int cursorX = 0;
    private int cursorY = 0;
    private bool movedCursor = false;
    public virtual bool cursorMoving(int x, int y)
    {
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

    public virtual bool cursorStill(int x, int y, double seconds)
    {
        return !this.cursorMoving(x, y) && ((double) (this.sceneMillis - this.lastCursorMotion)) >= seconds * 1000.0;
    }

    private readonly ArrayList<DeferredCall> deferred = new ArrayList<DeferredCall>();
    public class DeferredCall
    {
        public readonly long due;
        public readonly global::java.lang.Runnable action;
        public DeferredCall(long due, global::java.lang.Runnable action)
        {
            this.due = due;
            this.action = action;
        }

    }
    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void afterSeconds(double seconds, global::java.lang.Runnable action)
    {
        this.deferred.add(new DeferredCall(this.sceneMillis + Math.Max(0L, global::java.lang.JavaMath.round(seconds * 1000.0)), action));
    }

    public virtual void afterSeconds(double seconds, GDNode action)
    {
        this.afterSeconds(seconds, new __SwtClosure_N120944((__swtSelf_N120944) => {
                try {
                    action.process();
                } catch (Exception failure) when (failure.isException()) {
                    throw new InvalidOperationException(JavaText.of(failure), failure);
                }
            }));
    }

    private void resumeDueCalls()
    {
        ArrayList<DeferredCall> ready = null;
        lock (this) {
            if (this.deferred.isEmpty()) {
                return;
            }
            ready = new ArrayList<DeferredCall>();
            for (int i = 0; i < this.deferred.size(); ) {
                if (this.deferred.get(i).due <= this.sceneMillis) {
                    ready.add(this.deferred.remove(i));
                } else {
                    i++;
                }
            }
        }
        foreach (DeferredCall call in ready) {
            call.action.run();
        }
    }

    private readonly HashMap<string, long?> timerStarts = new HashMap<string, long?>();
    private readonly HashMap<string, long?> pausedTimers = new HashMap<string, long?>();
    public virtual void removeTimer(string timer)
    {
        this.timerStarts.remove(timer);
        this.pausedTimers.remove(timer);
    }

    public virtual bool timerPaused(string timer)
    {
        return this.pausedTimers.containsKey(timer);
    }

    public virtual void pauseTimer(string timer, bool paused)
    {
        if (paused) {
            this.pausedTimers.putIfAbsent(timer, this.sceneMillis);
        } else if (this.pausedTimers.containsKey(timer)) {
            long duration = this.sceneMillis - ((long) this.pausedTimers.remove(timer));
            this.timerStarts.put(timer, ((long) this.timerStarts.getOrDefault(timer, 0L)) + duration);
        }
    }

    public virtual void resetTimer(string timer)
    {
        this.pausedTimers.remove(timer);
        this.timerStarts.put(timer, this.sceneMillis);
    }

    public virtual bool repeatEvery(string timer, double interval)
    {
        this.timerStarts.putIfAbsent(timer, this.sceneMillis);
        if (this.timerSeconds(timer) < interval) {
            return false;
        }
        this.resetTimer(timer);
        return true;
    }

    public virtual double timerSeconds(string timer)
    {
        return (((long) this.pausedTimers.getOrDefault(timer, this.sceneMillis)) - ((long) this.timerStarts.getOrDefault(timer, 0L))) * 0.001;
    }

    private double sceneRemainder = 0.0;
    private readonly HashMap<string, double?> layerRemainders = new HashMap<string, double?>();
    private readonly HashMap<string, long?> layerDeltas = new HashMap<string, long?>();
    private readonly ArrayDeque<long?> frameTimes = new ArrayDeque<long?>();
    private double framesPerSecond = 0.0;
    public virtual void recordFrame(long now)
    {
        if (!this.frameTimes.isEmpty() && now < this.frameTimes.getLast()) {
            this.frameTimes.clear();
        }
        long duration = (this.frameTimes.isEmpty() ? 0 : now - ((long) this.frameTimes.getFirst()));
        if (duration > 0L) {
            this.framesPerSecond = ((double) this.frameTimes.size()) * 1000.0 / ((double) duration);
        }
        while (!this.frameTimes.isEmpty() && this.frameTimes.getFirst() < now - 1000L) {
            this.frameTimes.removeFirst();
        }
        this.frameTimes.addLast(now);
    }

    public virtual double frameRate()
    {
        return this.framesPerSecond;
    }

    // throws Exception
    public virtual void showFrameRate(BasicArrayList labels, string prefix, int decimals)
    {
        double factor = Math.Pow(10, Math.Max(0, decimals));
        double rounded = global::java.lang.JavaMath.round(this.framesPerSecond * factor) / factor;
        string value = (decimals <= 0 ? (((long) rounded)).ToString() : JavaText.valueOf(rounded));
        if (decimals > 0 && value.indexOf('.') >= 0) {
            while (value.Length - value.indexOf('.') - 1 < decimals) {
                value = JavaText.of(value) + "0";
            }
        }
        string text = JavaText.of(prefix) + JavaText.of(value);
        for (int i = 0; i < labels.size(); i++) {
            GDGameLayer label = ((GDGameLayer) labels.get(i));
            if (!text.Equals(label.Text())) {
                label.setText(text);
            }
        }
    }

    private long frameIndexField = 0L;
    public virtual long frameIndex()
    {
        return this.frameIndexField;
    }

    public virtual long beginFrame(long elapsed)
    {
        return this.beginFrame(elapsed, 0);
    }

    public virtual long beginFrame(long elapsed, int minimumFPS)
    {
        this.frameIndexField++;
        this.dialogueDelta = Math.Max(0, Math.Min(elapsed, 100)) / 1000.0;
        foreach (GDGameLayer control in this.viewControls) {
            control.viewControl.beginFrame();
        }
        this.sampled = false;
        this.layerDeltas.clear();
        double bounded = (minimumFPS > 0 ? Math.Min(elapsed, 1000.0 / ((double) minimumFPS)) : elapsed);
        double scaled = bounded * this.timeScale + this.sceneRemainder;
        long delta = ((long) scaled);
        this.sceneRemainder = scaled - ((double) delta);
        this.sceneMillis += delta;
        this.vibration.advance(elapsed);
        GDInstructionState.orientationSource.update(this, this.orientationListening);
        this.keyboardOrientation(elapsed);
        return delta;
    }

    public virtual long layerDelta(string layer, long elapsed)
    {
        if (!this.layerTimeScale.containsKey(layer)) {
            return elapsed;
        }
        if (!this.layerDeltas.containsKey(layer)) {
            double scaled = elapsed * ((double) this.layerTimeScale.get(layer)) + ((double) this.layerRemainders.getOrDefault(layer, 0.0));
            long delta = ((long) scaled);
            this.layerRemainders.put(layer, scaled - ((double) delta));
            this.layerDeltas.put(layer, delta);
        }
        return ((long) this.layerDeltas.get(layer));
    }

    private int generation;
    public virtual void open()
    {
        GDPointer.getInstance().watchButtons();
        this.sceneStarted = !this.opened;
        this.resumed = this.opened;
        this.opened = true;
    }

    public readonly GDLightMap lights = new GDLightMap();
    public readonly GDTopDownMotion topDown = new GDTopDownMotion();
    public readonly GDRoomCamera roomCamera = new GDRoomCamera();
    public readonly GDRtsSelection unitSelection = new GDRtsSelection();
    public readonly HashMap<string, double?> sliderNumbers = new HashMap<string, double?>();
    public readonly GDPathMotion paths = new GDPathMotion();
    public readonly GDPathMotion navigation = new GDPathMotion();
    private readonly WeakHashMap<GDGameLayer, HashMap<string, GDFlash>> flashes = new WeakHashMap<GDGameLayer, HashMap<string, GDFlash>>();
    public virtual GDFlash flash(GDGameLayer layer, string behavior, string kind, double period)
    {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, new HashMap<string, GDFlash>());
        }
        HashMap<string, GDFlash> group = this.flashes.get(layer);
        if (!group.containsKey(behavior)) {
            group.put(behavior, new GDFlash(kind, period));
        }
        return group.get(behavior);
    }

    // throws Exception
    public virtual void updateFlash(GDGameLayer layer, string behavior, string kind, double period, long delta)
    {
        this.flash(layer, behavior, kind, period).step(layer, this, delta);
    }

    // throws Exception
    public virtual string[] childKeys(GDSceneGlobals scene, string path)
    {
        return this.variables.childKeys(scene, path);
    }

    // throws Exception
    public virtual bool bindNestedChild(GDSceneGlobals scene, string path, string key, string keyVariable, string valueVariable)
    {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable);
    }

    // throws Exception
    public virtual string[] structureKeys(object structure, string[] declared)
    {
        return this.variables.structureKeys(structure, declared);
    }

    // throws Exception
    public virtual int childCount(GDSceneGlobals scene, string name)
    {
        return this.variables.count(scene, name);
    }

    // throws Exception
    public virtual bool bindArrayChild(GDSceneGlobals scene, string name, int index, string keyVariable, string valueVariable)
    {
        object children = this.variables.get(scene, name);
        string key = (index).ToString();
        if (!this.variables.has(children, key)) {
            return false;
        }
        if (!(keyVariable.Length == 0)) {
            this.variables.set(scene, keyVariable, index);
        }
        if (!(valueVariable.Length == 0)) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key));
        }
        return true;
    }

    // throws Exception
    public virtual bool bindChild(GDSceneGlobals scene, object structure, string key, string keyVariable, string valueVariable)
    {
        if (!this.variables.has(structure, key)) {
            return false;
        }
        this.variables.set(scene, keyVariable, key);
        this.variables.set(scene, valueVariable, this.variables.get(structure, key));
        return true;
    }

    public readonly GDPlatformMotion platforms = new GDPlatformMotion();
    public readonly GDHedgehogMotion hedgehog = new GDHedgehogMotion();
    private readonly ArrayList<GDPhysicsWorld> worlds = new ArrayList<GDPhysicsWorld>(1);
    public virtual bool hasPhysics()
    {
        return !this.worlds.isEmpty();
    }

    private readonly WeakHashMap<GDGameLayer, GDJointConnector> jointConnectors = new WeakHashMap<GDGameLayer, GDJointConnector>();
    private int externalX = 0;
    private int externalY = 0;
    public virtual GDJointConnector jointConnector(GDGameLayer marker)
    {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, new GDJointConnector());
        }
        return this.jointConnectors.get(marker);
    }

    // throws Exception
    public virtual void placeExternalLayout(GDSceneGlobals scene, GDGlobals game, GDNode layout, string x, string y)
    {
        int priorX = this.externalX;
        int priorY = this.externalY;
        try {
            this.externalX = ((int) global::java.lang.JavaMath.round(this.readDecimal(scene, game, x)));
            this.externalY = ((int) global::java.lang.JavaMath.round(this.readDecimal(scene, game, y)));
            layout.process();
        } finally {
            this.externalX = priorX;
            this.externalY = priorY;
        }
    }

    public virtual void offsetExternalObject(GDObject anyType)
    {
        anyType.setX(anyType.X() + this.externalX);
        anyType.setY(anyType.Y() + this.externalY);
    }

    public virtual GDPhysicsWorld physics()
    {
        if (this.worlds.isEmpty()) {
            this.worlds.add(new GDPhysicsWorld());
        }
        return this.worlds.get(0);
    }

    public static readonly int NO_PHYSICS_POINTER = int.MinValue;
    private double physicsCoordinate(GDGameLayer layer, GPoint point, bool horizontal)
    {
        int pixel = (horizontal ? point.getX() : point.getY());
        int origin = (horizontal ? layer.viewOriginX : layer.viewOriginY);
        if (layer.viewZoom == 1.0) {
            return ((double) (origin + pixel));
        }
        GDUtil util = GDUtil.getInstance();
        double center = ((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) * 0.5;
        return ((double) origin) + center + (((double) pixel) - center) / layer.viewZoom;
    }

    public virtual int physicsPress(GDGameLayer layer)
    {
        foreach (int? id in this.touchStarts) {
            if (!this.touchPoints.containsKey(id)) {
                continue;
            }
            GPoint start = this.pressedPoints.get(id);
            int x = ((int) global::java.lang.JavaMath.round(this.physicsCoordinate(layer, start, true)));
            int y = ((int) global::java.lang.JavaMath.round(this.physicsCoordinate(layer, start, false)));
            if (this.inside(layer, x, y)) {
                return ((int) id);
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER;
    }

    public virtual bool physicsHeld(int id)
    {
        return this.touchPoints.containsKey(id);
    }

    public virtual double physicsPointer(GDGameLayer layer, int id, bool start, bool horizontal)
    {
        return this.physicsCoordinate(layer, (start ? this.pressedPoints.get(id) : this.touchPoints.get(id)), horizontal);
    }

    public virtual bool pointerReleased(string button)
    {
        int code = (string.Equals("Right", button, StringComparison.OrdinalIgnoreCase) ? 3 : (string.Equals("Middle", button, StringComparison.OrdinalIgnoreCase) ? 2 : 1));
        return this.hasTouchEnded() && this.pressedButton == code;
    }

    private static double followAxis(double current, double desired, double rate, long elapsed)
    {
        double speed = Math.Max(0, Math.Min(1, rate));
        return desired + (current - desired) * Math.Pow(1.0 - speed, ((double) elapsed) * 0.001);
    }

    private readonly HashMap<string, GDWorldImage[]> worldImages = new HashMap<string, GDWorldImage[]>();
    // throws Exception
    public virtual GDWorldImage[] worldImage(string resource)
    {
        if (!this.worldImages.containsKey(resource)) {
            this.worldImages.put(resource, new GDWorldImage[] { new GDWorldImage(resource) });
        }
        return this.worldImages.get(resource);
    }

    // throws Exception
    public virtual void spriteEffect(GDGameLayer layer, string resource, string name, string type, double size, string color)
    {
        GDWorldImage[] @base = this.worldImage(resource);
        if (!JavaOps.parseBoolean(this.effects(layer).getOrDefault(name, "false"))) {
            layer.worldImage = @base;
            return;
        }
        string key = JavaText.of(resource) + "/" + JavaText.of(type) + "/" + JavaText.of(size) + "/" + JavaText.of(color);
        if (!this.worldImages.containsKey(key)) {
            this.worldImages.put(key, new GDWorldImage[] { @base[0].filter(type, ((int) global::java.lang.JavaMath.round(size)), GDInstruction.tintColor(color)) });
        }
        layer.worldImage = this.worldImages.get(key);
    }

    private readonly HashMap<string, double[]> followedViews = new HashMap<string, double[]>();
    private readonly HashMap<string, int[]> followLimits = new HashMap<string, int[]>();
    public virtual void limitFollow(string layer, int left, int top, int right, int bottom, int width, int height)
    {
        if (!this.followLimits.containsKey(layer)) {
            this.followLimits.put(layer, new int[7]);
        }
        int[] limits = this.followLimits.get(layer);
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = unchecked(((int) this.frameIndexField));
    }

    public virtual int projectedOrigin(string layer, bool horizontal)
    {
        if (!this.followedViews.containsKey(layer)) {
            return 0;
        }
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }

    // throws Exception
    public virtual void follow(BasicArrayList layers, int halfWidth, int halfHeight, long elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down)
    {
        if (layers.size() == 0) {
            return;
        }
        GDGameLayer target = ((GDGameLayer) layers.get(0));
        string name = target.gdObject.gdLayerName;
        double x = (horizontal ? target.gdObject.CenterX() + offsetX - halfWidth : 0);
        double y = (vertical ? target.gdObject.CenterY() + offsetY - halfHeight : 0);
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new double[] { x, y });
        }
        double[] view = this.followedViews.get(name);
        view[0] = GDInstructionState.followAxis(view[0], x, (view[0] > x ? left : right), elapsed);
        view[1] = GDInstructionState.followAxis(view[1], y, (view[1] > y ? up : down), elapsed);
        if (this.followLimits.containsKey(name) && this.followLimits.get(name)[6] == unchecked(((int) this.frameIndexField))) {
            int[] limits = this.followLimits.get(name);
            view[0] = GDInstruction.clamp(((int) global::java.lang.JavaMath.round(view[0])), limits[0], limits[2], limits[4]);
            view[1] = GDInstruction.clamp(((int) global::java.lang.JavaMath.round(view[1])), limits[1], limits[3], limits[5]);
        }
        this.projectView(name, ((int) global::java.lang.JavaMath.round(view[0])), ((int) global::java.lang.JavaMath.round(view[1])));
    }

    public virtual void easeView(string name, double left, double top, double targetZoom, double ratio)
    {
        this.groupCamera = true;
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new double[] { ((double) this.cameraLeft(name)), ((double) this.cameraTop(name)) });
        }
        double[] view = this.followedViews.get(name);
        view[0] += (left - view[0]) * ratio;
        view[1] += (top - view[1]) * ratio;
        this.projectView(name, ((int) global::java.lang.JavaMath.round(view[0])), ((int) global::java.lang.JavaMath.round(view[1])));
        double zoom = this.cameraZoom(name);
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio);
    }

    public virtual void centerWorldView(string name, int x, int y)
    {
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new double[2]);
        }
        double[] view = this.followedViews.get(name);
        view[0] = ((double) x);
        view[1] = ((double) y);
        this.projectView(name, x, y);
    }

    private void projectView(string name, int originX, int originY)
    {
        this.cameraX.put(name, originX);
        this.cameraY.put(name, originY);
        for (int index = 0; index < this.layerManager.getSize(); index++) {
            if (this.layerManager.getLayerAt(index) is GDGameLayer) {
                GDGameLayer item = ((GDGameLayer) this.layerManager.getLayerAt(index));
                if (name.Equals(item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX;
                    item.viewOriginY = originY;
                    if (this.dungeonLayers.contains(name)) {
                        item.viewZoom = this.cameraZoom(name);
                    }
                }
            }
        }
    }

    public virtual void reset()
    {
        this.frameIndexField++;
        this.touchSticks.clear();
        this.initialDepthChecked = false;
        this.initialDepthPending = false;
        this.selectorStart = unchecked(((long) (-1)));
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
        this.swipe.x = (this.swipe.lastX = 0);
        this.swipe.y = (this.swipe.lastY = 0);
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
        foreach (GDGameLayer layer in this.originalColors.keySet()) {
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
        this.sceneMillis = 0L;
        this.jointConnectors.clear();
        this.cursorSampleFrame = unchecked(((long) (-1)));
        this.lastCursorMotion = 0L;
        this.cursorX = 0;
        this.cursorY = 0;
        this.frameTimes.clear();
        this.framesPerSecond = 0.0;
        lock (this) {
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

    private int lastPressedCode = 0;
    private bool keySeen = false;
    private int polledLetters = 0;
    public virtual int polledLetterMask()
    {
        return this.polledLetters;
    }

    public virtual string lastPressedKey()
    {
        this.polledLetters = unchecked((unchecked(1 << 26)) - 1);
        if (!this.keySeen) {
            return "";
        }
        if (this.lastPressedCode == Canvas.UP) {
            return "Up";
        }
        if (this.lastPressedCode == Canvas.DOWN) {
            return "Down";
        }
        if (this.lastPressedCode == Canvas.LEFT) {
            return "Left";
        }
        if (this.lastPressedCode == Canvas.RIGHT) {
            return "Right";
        }
        if (this.lastPressedCode == 32) {
            return "Space";
        }
        if (ABToGBUtil.getInstance().abCanvas != null) {
            try {
                return ABToGBUtil.getInstance().abCanvas.getKeyName(this.lastPressedCode);
            } catch (Exception unmapped) when (unmapped.isException()) {
            }
        }
        return JavaText.valueOf(unchecked(((char) this.lastPressedCode)));
    }

    private readonly HashMap<int?, string> controllerNames = new HashMap<int?, string>();
    private readonly HashMap<int?, HashMap<string, string>> controllerButtons = new HashMap<int?, HashMap<string, string>>();
    private readonly HashMap<int?, int?> lastButtonIds = new HashMap<int?, int?>();
    public virtual void gamepadButtonState(int player, string controller, string layout, string button, int id, bool held)
    {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id);
        } else if (this.controllerDown.containsKey(player) && this.controllerDown.get(player).remove(id)) {
            this.releasedControllers.add(player);
            this.heldButtons.get(player).remove(button);
            if (!this.controllerReleases.containsKey(player)) {
                this.controllerReleases.put(player, new HashSet<string>());
            }
            this.controllerReleases.get(player).add(button);
        }
    }

    public virtual int gamepadCount()
    {
        return this.controllerNames.size();
    }

    public virtual bool buttonHeld(int player, string button)
    {
        return this.heldButtons.containsKey(player) && (((button.Length == 0) ? !this.heldButtons.get(player).isEmpty() : this.heldButtons.get(player).contains(button)));
    }

    public virtual bool buttonReleased(int player, string button)
    {
        return this.controllerReleases.containsKey(player) && this.controllerReleases.get(player).contains(button);
    }

    public virtual double stick(int player, string name, bool angle)
    {
        double x = ((double) this.axisValue(player, name, "Horizontal"));
        double y = ((double) this.axisValue(player, name, "Vertical"));
        return (angle ? ((Math.Atan2(y, x)) * 57.29577951308232) : Math.Min(1, Math.Sqrt(x * x + y * y)));
    }

    public virtual bool anyGamepadButtonReleased(int player)
    {
        return this.releasedControllers.contains(player);
    }

    public virtual bool gamepadJustPressed(int player, string button)
    {
        return this.controllerPresses.containsKey(player) && this.controllerPresses.get(player).contains(button);
    }

    private readonly HashMap<int?, float[]> stickPositions = new HashMap<int?, float[]>();
    public virtual void gamepadButton(int player, string controller, string layout, string button, int id)
    {
        this.gamepadButton(player, controller, layout, button);
        this.lastButtonIds.put(player, id);
        if (!this.controllerDown.containsKey(player)) {
            this.controllerDown.put(player, new HashSet<int?>());
        }
        if (this.controllerDown.get(player).add(id)) {
            if (!this.heldButtons.containsKey(player)) {
                this.heldButtons.put(player, new HashSet<string>());
            }
            this.heldButtons.get(player).add(button);
            if (!this.controllerPresses.containsKey(player)) {
                this.controllerPresses.put(player, new HashSet<string>());
            }
            this.controllerPresses.get(player).add(button);
        }
    }

    public virtual int lastButtonId(int player)
    {
        return ((int) this.lastButtonIds.getOrDefault(player, -1));
    }

    public virtual void gamepadStick(int player, string controller, bool right, float x, float y)
    {
        this.controllerNames.put(player, controller);
        if (!this.stickPositions.containsKey(player)) {
            this.stickPositions.put(player, new float[4]);
        }
        float[] axes = this.stickPositions.get(player);
        int index = (right ? 2 : 0);
        axes[index] = Math.Max(-1, Math.Min(1, x));
        axes[index + 1] = Math.Max(-1, Math.Min(1, y));
    }

    public virtual float axisValue(int player, string stick, string direction)
    {
        if (!this.stickPositions.containsKey(player)) {
            return 0f;
        }
        float[] axes = this.stickPositions.get(player);
        int index = (string.Equals("right", stick, StringComparison.OrdinalIgnoreCase) ? 2 : 0);
        if (string.Equals("horizontal", direction, StringComparison.OrdinalIgnoreCase)) {
            return axes[index];
        }
        if (string.Equals("vertical", direction, StringComparison.OrdinalIgnoreCase)) {
            return axes[index + 1];
        }
        if (string.Equals("left", direction, StringComparison.OrdinalIgnoreCase)) {
            return Math.Max(0, -axes[index]);
        }
        if (string.Equals("right", direction, StringComparison.OrdinalIgnoreCase)) {
            return Math.Max(0, axes[index]);
        }
        if (string.Equals("up", direction, StringComparison.OrdinalIgnoreCase)) {
            return Math.Max(0, -axes[index + 1]);
        }
        if (string.Equals("down", direction, StringComparison.OrdinalIgnoreCase)) {
            return Math.Max(0, axes[index + 1]);
        }
        return 0f;
    }

    public virtual void gamepadButton(int player, string controller, string layout, string button)
    {
        this.controllerNames.put(player, controller);
        if (!this.controllerButtons.containsKey(player)) {
            this.controllerButtons.put(player, new HashMap<string, string>());
        }
        this.controllerButtons.get(player).put(layout, button);
    }

    public virtual void disconnectGamepad(int player)
    {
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

    public virtual string gamepadType(int player)
    {
        return this.controllerNames.getOrDefault(player, "");
    }

    public virtual string lastGamepadButton(int player, string layout)
    {
        if (!this.controllerButtons.containsKey(player)) {
            return "";
        }
        return this.controllerButtons.get(player).getOrDefault(layout, "");
    }

    public virtual void updateTextEntries(BasicArrayList entries)
    {
        for (int index = 0; index < entries.size(); index++) {
            GDGameLayer entry = ((GDGameLayer) entries.get(index));
            if (!entry.textEntryActive) {
                entry.textEntryActive = true;
                entry.textEntryValue = "";
                continue;
            }
            foreach (int code in this.pressed) {
                if (code == 8 && !entry.textEntryValue.isEmpty()) {
                    entry.textEntryValue = entry.textEntryValue.substring(0, entry.textEntryValue.length() - 1);
                } else if (code >= 32 && code <= 126) {
                    entry.textEntryValue += unchecked(((char) code));
                }
            }
        }
    }

    public virtual void key(int code, bool held)
    {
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

    public virtual bool justPressed(string name)
    {
        return this.hasKey(this.pressed, name);
    }

    public virtual bool held(string name)
    {
        return this.hasKey(this.down, name);
    }

    public virtual bool anyKeyPressed()
    {
        return !this.down.isEmpty();
    }

    public virtual bool anyKeyReleased()
    {
        return !this.released.isEmpty();
    }

    public virtual bool justReleased(string name)
    {
        return this.hasKey(this.released, name);
    }

    private bool pollsSpace = false;
    private bool pollsControl = false;
    public virtual bool pollsPhysicalKey(int code)
    {
        return (code == 32 && this.pollsSpace) || (code == 17 && this.pollsControl);
    }

    private bool hasKey(HashSet<int?> keys, string name)
    {
        if (name.Length == 1) {
            char letter = global::java.lang.JavaCharacter.toUpperCase(name[0]);
            if (letter >= 'A' && letter <= 'Z') {
                this.polledLetters |= 1 << (letter - 'A');
            }
        }
        if (string.Equals("Add", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(107) || keys.contains(43);
        }
        if (string.Equals("Subtract", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(109) || keys.contains(45);
        }
        if (string.Equals("LShift", name, StringComparison.OrdinalIgnoreCase) || string.Equals("RShift", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(16);
        }
        if (string.Equals("LControl", name, StringComparison.OrdinalIgnoreCase)) {
            this.pollsControl = true;
            return keys.contains(17);
        }
        if (string.Equals("Back", name, StringComparison.OrdinalIgnoreCase) || string.Equals("Backspace", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(8);
        }
        if (name.Length == 4 && name.startsWith("Num") && global::java.lang.JavaCharacter.isDigit(name[3])) {
            return keys.contains(((int) name[3]));
        }
        if (name.Length == 7 && name.startsWith("Numpad") && global::java.lang.JavaCharacter.isDigit(name[6])) {
            return keys.contains(((int) name[6]));
        }
        if (string.Equals("Escape", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(27);
        }
        if (string.Equals("Delete", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(127);
        }
        if (string.Equals("Space", name, StringComparison.OrdinalIgnoreCase)) {
            this.pollsSpace = true;
            return keys.contains(32);
        }
        if (string.Equals("Up", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(Canvas.UP);
        }
        if (string.Equals("Down", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(Canvas.DOWN);
        }
        if (string.Equals("Left", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(Canvas.LEFT);
        }
        if (string.Equals("Right", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(Canvas.RIGHT);
        }
        if (string.Equals("Return", name, StringComparison.OrdinalIgnoreCase) || string.Equals("NumpadReturn", name, StringComparison.OrdinalIgnoreCase) || string.Equals("Fire", name, StringComparison.OrdinalIgnoreCase)) {
            return keys.contains(Canvas.KEY_NUM0);
        }
        foreach (int? code in keys) {
            if (name.Length == 1 && (object) global::java.lang.JavaCharacter.toLowerCase(((char) ((int) code))) == (object) global::java.lang.JavaCharacter.toLowerCase(name[0])) {
                return true;
            }
            if (name.Length == 1 && code >= 32 && code <= 126) {
                continue;
            }
            try {
                if (ABToGBUtil.getInstance().abCanvas != null && string.Equals(name, ABToGBUtil.getInstance().abCanvas.getKeyName(((int) code)), StringComparison.OrdinalIgnoreCase)) {
                    return true;
                }
            } catch (Exception unmapped) when (unmapped.isException()) {
            }
        }
        return false;
    }

    public readonly HashMap<string, GDGameLayer> releasedGroups = new HashMap<string, GDGameLayer>();
    private readonly ArrayDeque<LinkedPress> linkedPresses = new ArrayDeque<LinkedPress>();
    public class LinkedPress
    {
        internal readonly GDGameLayer[] slots;
        internal readonly int sourceSlot;
        internal readonly int targetSlot;
        internal readonly GDGameLayer previousSource;
        internal readonly GDGameLayer previousTarget;
        internal readonly HashMap<string, GDGameLayer> previousPicks;
        internal LinkedPress(GDGameLayer[] slots, int sourceSlot, int targetSlot, HashMap<string, GDGameLayer> picks)
        {
            this.slots = slots;
            this.sourceSlot = sourceSlot;
            this.targetSlot = targetSlot;
            this.previousSource = slots[sourceSlot];
            this.previousTarget = slots[targetSlot];
            this.previousPicks = new HashMap<string, GDGameLayer>(picks);
        }

    }
    // throws Exception
    public virtual bool beginLinkedPress(GDSceneGlobals scene, string sourceName, string targetName, int pointerId, GDGameLayer[] slots, int sourceSlot, int targetSlot)
    {
        if (!this.pressedPoints.containsKey(pointerId) || !this.touchPoints.containsKey(pointerId)) {
            return false;
        }
        ArrayList<GDGameLayer> sources = new ArrayList<GDGameLayer>();
        this.variables.collect(scene, sourceName, sources);
        ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
        this.variables.collect(scene, targetName, targets);
        for (int index = sources.size() - 1; index >= 0; index--) {
            GDGameLayer source = sources.get(index);
            if (source.isDestroyed() || !source.isVisible() || !source.sceneLayerVisible || !this.inside(source, this.pressedPoints.get(pointerId)) || !this.inside(source, this.touchPoints.get(pointerId))) {
                continue;
            }
            foreach (GDGameLayer target in targets) {
                if (target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))) {
                    continue;
                }
                this.linkedPresses.push(new LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups));
                this.releasedGroups.put(sourceName, source);
                this.releasedGroups.put(targetName, target);
                slots[sourceSlot] = source;
                slots[targetSlot] = target;
                return true;
            }
            return false;
        }
        return false;
    }

    public virtual void endLinkedPress()
    {
        LinkedPress saved = this.linkedPresses.pop();
        saved.slots[saved.sourceSlot] = saved.previousSource;
        saved.slots[saved.targetSlot] = saved.previousTarget;
        this.releasedGroups.clear();
        this.releasedGroups.putAll(saved.previousPicks);
    }

    // throws Exception
    public virtual bool pickPressedGroup(GDSceneGlobals scene, GDGlobals game, string group, string button)
    {
        if (!this.pointerDown(button)) {
            return false;
        }
        foreach (GPoint start in this.pressedPoints.values()) {
            if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                return true;
            }
        }
        return false;
    }

    // throws Exception
    public virtual bool pickGroupAt(GDSceneGlobals scene, GDGlobals game, string group, int x, int y)
    {
        ArrayList<GDGameLayer> objects = new ArrayList<GDGameLayer>();
        this.variables.collect(scene, group, objects);
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects);
        }
        RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        for (int index = objects.size() - 1; index >= 0; index--) {
            GDGameLayer anyType = objects.get(index);
            if (!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups.containsKey(group) || this.releasedGroups.get(group).getZP() < anyType.getZP())) {
                this.releasedGroups.put(group, anyType);
            }
        }
        return this.releasedGroups.containsKey(group);
    }

    public virtual GDGameLayer groupPick(string group)
    {
        return this.releasedGroups.get(group);
    }

    public virtual void endGroupPick(string group)
    {
        this.releasedGroups.remove(group);
    }

    // throws Exception
    public virtual bool deleteGroupPick(string group)
    {
        if (!this.releasedGroups.containsKey(group)) {
            return false;
        }
        GDGameLayer picked = this.releasedGroups.get(group);
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true);
        }
        return true;
    }

    // throws Exception
    public virtual int pickAt(BasicArrayList layers, int x, int y)
    {
        RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        int selected = -1;
        int top = int.MinValue;
        for (int i = layers.size() - 1; i >= 0; i--) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (this.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                selected = i;
                top = layer.getZP();
            }
        }
        return selected;
    }

    public readonly HashMap<int?, GDGameLayer> nearestByNode = new HashMap<int?, GDGameLayer>();
    public readonly Random instanceRandom = new Random();
    private readonly HashMap<int?, GDInstanceSelection> instancePicks = new HashMap<int?, GDInstanceSelection>();
    // throws Exception
    public virtual GDGameLayer[] selectedLayers(GDSceneGlobals scene, string name, int node)
    {
        ArrayList<GDGameLayer> layers = new ArrayList<GDGameLayer>();
        this.variables.collect(scene, name, layers);
        this.picks(node).restrict(layers);
        return layers.toArray(new GDGameLayer[0]);
    }

    public virtual GDInstanceSelection picks(int node)
    {
        if (!this.instancePicks.containsKey(node)) {
            this.instancePicks.put(node, new GDInstanceSelection());
        }
        return this.instancePicks.get(node);
    }

    public virtual bool isPicked(int node, GDGameLayer layer)
    {
        return this.picks(node).includes(layer);
    }

    // throws Exception
    public virtual GDGameLayer pickedLayer(GDSceneGlobals scene, string name, int node)
    {
        ArrayList<GDGameLayer> candidates = new ArrayList<GDGameLayer>();
        this.variables.collect(scene, name, candidates);
        foreach (GDGameLayer layer in candidates) {
            if (this.isPicked(node, layer)) {
                return layer;
            }
        }
        throw new InvalidOperationException("No selected instance of " + JavaText.of(name));
    }

    public virtual void finishFrame()
    {
        this.cancelledDrags.clear();
        this.relativePointer.finishFrame();
        this.nearestByNode.clear();
        foreach (GDInstanceSelection selection in this.instancePicks.values()) {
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

    public virtual void setLoopIndex(string key, int index)
    {
        this.eventNumbers.put(key, ((double) index));
    }

    public virtual int eventNumber(string key)
    {
        return global::java.lang.JavaNumber.intValue(this.eventNumbers.getOrDefault(key, 0.0));
    }

    public virtual int structureNumber(string array, string index, string key)
    {
        string path = JavaText.of(array) + "[" + this.eventNumber(index) + "]." + JavaText.of(key);
        return ((int) JavaOps.parseDouble(this.structureStrings.getOrDefault(path, "0")));
    }

    // throws Exception
    public virtual string readText(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return new GDInstructionOperands(scene, game).text(expression);
    }

    // throws Exception
    public virtual int readColor(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return unchecked((int) 0xff000000) | GDRichText.rgb(this.readText(scene, game, expression));
    }

    // throws Exception
    public virtual int readNumber(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return ((int) this.readDecimal(scene, game, expression));
    }

    // throws Exception
    public virtual double readDecimal(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return new GDInstructionOperands(scene, game).number(expression);
    }

    // throws Exception
    public virtual int repeatExtensionCount(GDSceneGlobals scene, GDGlobals game, GDNode expression, string argument)
    {
        GDInstructionOperands operands = new GDInstructionOperands(scene, game);
        object[] args = ((argument.Length == 0) ? new object[1] : new object[] { "", operands.number(argument) });
        expression.processExtensionParams(args, new int[args.Length], new long[args.Length], new float[args.Length]);
        return global::java.lang.JavaNumber.intValue((((object) expression.getReturnValue())));
    }

    // throws Exception
    public virtual int repeatCount(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return ((int) new GDInstructionOperands(scene, game).number(expression));
    }

    private readonly WeakHashMap<GDGameLayer, double[]> oscillations = new WeakHashMap<GDGameLayer, double[]>();
    // throws Exception
    public virtual void sineMotion(BasicArrayList layers, string behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, long elapsed)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue;
            }
            if (!this.oscillations.containsKey(layer)) {
                bool initial = x == 0.0 && y == 0.0;
                this.oscillations.put(layer, new double[] { (initial ? layer.gdObject.X() : x), (initial ? layer.gdObject.Y() : y), phaseX, phaseY });
            }
            double[] location = this.oscillations.get(layer);
            int left = (horizontal == 0.0 ? layer.gdObject.X() : ((int) global::java.lang.JavaMath.round(location[0] + Math.Cos(((location[2]) * 0.017453292519943295)) * horizontal)));
            int top = (vertical == 0.0 ? layer.gdObject.Y() : ((int) global::java.lang.JavaMath.round(location[1] + Math.Sin(((location[3]) * 0.017453292519943295)) * vertical)));
            layer.setPosition(left, top, layer.getZP());
            layer.updateGDObject(0);
            location[2] = (location[2] + speedX * ((double) elapsed) * 0.001) % 360.0;
            location[3] = (location[3] + speedY * ((double) elapsed) * 0.001) % 360.0;
        }
    }

    // throws Exception
    public virtual bool attached(GDGameLayer child, GDGameLayer @base)
    {
        return this.attachments.containsKey(child) && this.attachments.get(child).@base == @base && !@base.isDestroyed();
    }

    public class Attachment
    {
        public readonly GDGameLayer @base;
        public readonly int dx;
        public readonly int dy;
        public readonly int start;
        public readonly int offset;
        public readonly float baseX;
        public readonly float baseY;
        public float lastX;
        public float lastY;
        public Attachment(GDGameLayer child, GDGameLayer @base)
        {
            this.@base = @base;
            this.start = @base.gdObject.Angle();
            this.baseX = Math.Max(0.0001f, JavaOps.abs(@base.gdObject.scaleX));
            this.baseY = Math.Max(0.0001f, JavaOps.abs(@base.gdObject.scaleY));
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            this.offset = child.gdObject.Angle() - this.start;
            this.dx = child.gdObject.CenterX() - @base.gdObject.CenterX();
            this.dy = child.gdObject.CenterY() - @base.gdObject.CenterY();
        }

        // throws Exception
        public virtual void apply(GDGameLayer child)
        {
            int angle = this.@base.gdObject.Angle();
            double radians = ((angle - this.start) * 0.017453292519943295);
            double cos = Math.Cos(radians);
            double sin = Math.Sin(radians);
            float sx = Math.Max(0.0001f, JavaOps.abs(this.@base.gdObject.scaleX));
            float sy = Math.Max(0.0001f, JavaOps.abs(this.@base.gdObject.scaleY));
            double dx = ((double) (((float) this.dx) * sx / this.baseX));
            double dy = ((double) (((float) this.dy) * sy / this.baseY));
            if (sx != this.lastX || sy != this.lastY) {
                child.gdObject.scaleX *= sx / this.lastX;
                child.gdObject.scaleY *= sy / this.lastY;
                child.updateSize();
                this.lastX = sx;
                this.lastY = sy;
            }
            child.setPosition(this.@base.gdObject.CenterX() + ((int) global::java.lang.JavaMath.round(dx * cos - dy * sin)) - child.gdObject.width / 2, this.@base.gdObject.CenterY() + ((int) global::java.lang.JavaMath.round(dx * sin + dy * cos)) - child.gdObject.height / 2, child.getZP());
            child.gdObject.setAngle(unchecked(((short) (angle + this.offset))), child);
            child.updateGDObject(0);
        }

    }
    private readonly WeakHashMap<GDGameLayer, Attachment> attachments = new WeakHashMap<GDGameLayer, Attachment>();
    public virtual void stick(GDGameLayer child, GDGameLayer @base)
    {
        if (child != @base) {
            this.attachments.put(child, new Attachment(child, @base));
        }
    }

    public virtual void unstick(GDGameLayer child)
    {
        this.attachments.remove(child);
    }

    // throws Exception
    public virtual void updateAttachments()
    {
        if (!this.attachments.isEmpty()) {
            foreach (GDGameLayer child in this.attachments.keySet()) {
                Attachment attachment = this.attachments.get(child);
                if (!child.isDestroyed() && !attachment.@base.isDestroyed()) {
                    attachment.apply(child);
                }
            }
        }
    }

    private readonly HashMap<string, int?> depthOffsets = new HashMap<string, int?>();
    private readonly HashMap<string, int?> creationDepths = new HashMap<string, int?>();
    public virtual void registerPlacementDepth(GDObject anyType, int logicalDepth, bool zeroDefault)
    {
        string layer = anyType.gdLayerName;
        int offset = anyType.zOrder - logicalDepth;
        anyType.placementDepthBase = offset;
        this.depthOffsets.put(layer, offset);
        int next = (zeroDefault ? offset : (anyType.zOrder == int.MaxValue ? int.MaxValue : anyType.zOrder + 1));
        if (!this.creationDepths.containsKey(layer) || next > this.creationDepths.get(layer)) {
            this.creationDepths.put(layer, next);
        }
    }

    public virtual int layerDepthOffset(string layer)
    {
        return ((int) this.depthOffsets.getOrDefault(layer, ((layer.Length == 0) ? 200 : 0)));
    }

    public virtual int creationDepth(string layer)
    {
        return ((int) this.creationDepths.getOrDefault(layer, this.layerDepthOffset(layer)));
    }

    private bool initialDepthPending = false;
    private bool initialDepthChecked = false;
    // throws Exception
    public virtual void sortByY(GDGameLayer layer)
    {
        int depth = layer.gdObject.placementDepthBase + layer.getYP();
        if (depth != layer.getZP()) {
            layer.gdObject.zOrder = depth;
            layer.setPosition(layer.getXP(), layer.getYP(), depth);
            this.updateDepth(layer);
        }
    }

    // throws Exception
    public virtual void updateDepth(GDGameLayer layer)
    {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true;
        }
        this.layerManager.update(layer);
    }

    // throws Exception
    private void initializeDepthOrder()
    {
        int count = this.layerManager.getSize();
        if (count == 0) {
            return;
        }
        int previous = int.MaxValue;
        for (int i = 0; i < count; i++) {
            if (this.layerManager.getLayerAt(i) is AllBinaryLayer) {
                AllBinaryLayer item = ((AllBinaryLayer) this.layerManager.getLayerAt(i));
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
    public virtual void update(GDSceneGlobals scene)
    {
        if (!this.shadows.isEmpty()) {
            Iterator<GDShadowClones> trails = this.shadows.values().iterator();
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
        long now = DateTimeOffset.Now.ToUnixTimeMilliseconds();
        for (int i = this.fades.size() - 1; i >= 0; i--) {
            if (this.fades.get(i).step(now)) {
                this.fades.remove(i);
            }
        }
        Response response = null;
        while (((response = this.responses.poll())) != null) {
            if (response.generation == this.generation) {
                this.variables.set(scene, response.destination, response.body);
                foreach (GDNode action in response.continuation) {
                    action.process();
                }
            }
        }
    }

    public class Fade
    {
        internal readonly HashMap<int?, GDGlobals.Channel> channels;
        internal readonly int index;
        internal readonly GDGlobals.Channel channel;
        internal readonly int initial;
        internal readonly int target;
        internal readonly long start = DateTimeOffset.Now.ToUnixTimeMilliseconds();
        internal readonly long duration;
        public Fade(HashMap<int?, GDGlobals.Channel> channels, int index, int target, long duration)
        {
            this.channels = channels;
            this.index = index;
            this.channel = channels.get(index);
            this.initial = this.channel.volume;
            this.target = Math.Max(0, Math.Min(100, target));
            this.duration = duration;
        }

        public virtual bool step(long now)
        {
            if (this.channels.get(this.index) != this.channel) {
                return true;
            }
            double ratio = (this.duration <= 0L ? 1 : Math.Min(1, Math.Max(0, now - this.start) / ((double) this.duration)));
            int volume = ((int) global::java.lang.JavaMath.round(((double) this.initial) + ((double) (this.target - this.initial)) * ratio));
            this.channel.setVolume(volume);
            this.channel.volumeFraction = 0;
            return ratio >= 1.0;
        }

    }
    // throws Exception
    public virtual void channel(GDGlobals game, int index, string action, int volume, double seconds)
    {
        if ("FadeMusicVolume".Equals(action) || "FadeSoundVolume".Equals(action)) {
            HashMap<int?, GDGlobals.Channel> channels = ("FadeSoundVolume".Equals(action) ? game.soundChannels : game.musicChannels);
            if (!channels.containsKey(index)) {
                return;
            }
            for (int j = this.fades.size() - 1; j >= 0; j--) {
                Fade current = this.fades.get(j);
                if (current.channels == channels && current.index == index) {
                    this.fades.remove(j);
                }
            }
            Fade fade = new Fade(channels, index, volume, ((long) (seconds * 1000.0)));
            if (!fade.step(DateTimeOffset.Now.ToUnixTimeMilliseconds())) {
                this.fades.add(fade);
            }
            return;
        }
        bool music = "PauseMusicChannel".Equals(action) || "ResumeMusicChannel".Equals(action);
        GDGlobals.Channel sound = ((music ? game.musicChannels : game.soundChannels)).get(index);
        if (sound == null) {
            return;
        }
        if ("PauseSoundCanal".Equals(action) || "PauseMusicChannel".Equals(action)) {
            if (!sound.paused) {
                sound.player.stop();
                sound.paused = true;
            }
        } else if (sound.paused) {
            long pausedAt = sound.player.getMediaTime();
            if (pausedAt > 0L) {
                sound.player.setMediaTime(pausedAt);
                sound.player.getPlayerP().start();
            } else {
                sound.player.start();
            }
            sound.paused = false;
        }
    }

    public virtual HashMap<string, string> effects(GDGameLayer layer)
    {
        if (!this.effectsField.containsKey(layer)) {
            this.effectsField.put(layer, new HashMap<string, string>());
        }
        return this.effectsField.get(layer);
    }

    // throws Exception
    public virtual void deleteStorage(string name, AbeClientInformationInterface client)
    {
        JSONPersistance storageFile = new JSONPersistance(name);
        storageFile.loadAll(client);
        storageFile.deleteAll(client);
        this.unloadStorage(name);
    }

    public virtual void unloadStorage(string name)
    {
        this.storage.remove(name);
    }

    // throws Exception
    public virtual void storeValue(string name, JSONObject record, string path, object value, AbeClientInformationInterface client)
    {
        JSONObject parent = record;
        int begin = 0;
        int slash = path.indexOf('/');
        while (slash >= 0) {
            string key_swtLocal13 = path.Substring(begin, (slash) - (begin));
            if (!parent.has(key_swtLocal13)) {
                parent.put(key_swtLocal13, new JSONObject());
            }
            parent = parent.getJSONObject(key_swtLocal13);
            begin = slash + 1;
            slash = path.indexOf('/', begin);
        }
        string key_swtLocal14 = path.Substring(begin);
        if (parent.has(key_swtLocal14) && !(parent.get(key_swtLocal14) is JSONObject)) {
            parent.put(key_swtLocal14, value);
        } else {
            if (!parent.has(key_swtLocal14)) {
                parent.put(key_swtLocal14, new JSONObject());
            }
            parent.getJSONObject(key_swtLocal14).put("value", value);
        }
        new JSONPersistance(name).save(client, record.ToString());
        this.refreshStorage(name, record);
    }

    public virtual void refreshStorage(string name, JSONObject record)
    {
        if (this.storage.containsKey(name)) {
            this.storage.put(name, record);
        }
    }

    // throws Exception
    public virtual JSONObject load(string name, AbeClientInformationInterface client, bool cache)
    {
        if (!cache && this.storage.containsKey(name)) {
            return this.storage.get(name);
        }
        JSONPersistance persistence = new JSONPersistance(name);
        persistence.loadAll(client);
        string json = persistence.getJSONAsString();
        JSONObject result = ((json.Length == 0) ? new JSONObject() : ((JSONObject) new JSONTokener(json).nextValue()));
        if (cache) {
            this.storage.put(name, result);
        }
        return result;
    }

    public class Response
    {
        public readonly int generation;
        public readonly string destination;
        public readonly string body;
        public readonly GDNode[] continuation;
        public Response(int generation, string destination, string body, GDNode[] continuation)
        {
            this.continuation = continuation;
            this.generation = generation;
            this.destination = destination;
            this.body = body;
        }

    }
    public virtual void request(string url, string body, string method, string contentType, string result, string error, GDNode[] continuation)
    {
        int token = this.generation;
        global::org.allbinary.thread.NullThread worker = new global::org.allbinary.thread.NullThread(new __SwtClosure_N170500((__swtSelf_N170500) => {
                try {
                    HttpURLConnection connection = ((HttpURLConnection) new URL(url).openConnection());
                    try {
                        connection.setConnectTimeout(10000);
                        connection.setReadTimeout(15000);
                        connection.setRequestMethod((method.Length == 0 ? "GET" : method));
                        connection.setRequestProperty("Content-Type", (contentType.Length == 0 ? "application/x-www-form-urlencoded" : contentType));
                        if (body.Length != 0 && !string.Equals("GET", connection.getRequestMethod(), StringComparison.OrdinalIgnoreCase)) {
                            connection.setDoOutput(true);
                            OutputStream output = connection.getOutputStream();
                            try {
                                output.write(System.Array.ConvertAll(System.Text.Encoding.UTF8.GetBytes(body), value => unchecked((sbyte) value)));
                            } finally {
                                output.close();
                            }
                        }
                        InputStream input = connection.getInputStream();
                        try {
                            ByteArrayOutputStream data = new ByteArrayOutputStream();
                            sbyte[] buffer = new sbyte[4096];
                            int length = 0;
                            while (((length = input.read(buffer))) != -1) {
                                data.write(buffer, 0, length);
                            }
                            this.responses.add(new Response(token, result, data.toString("UTF-8"), continuation));
                        } finally {
                            input.close();
                        }
                    } finally {
                        connection.disconnect();
                    }
                } catch (Exception problem) when (problem.isException()) {
                    this.responses.add(new Response(token, error, JavaText.toString(problem), continuation));
                }
            }), "GD request");
        worker.setDaemon(true);
        worker.start();
    }

    private sealed class __SwtClosure_N120944 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N120944> callback1;

        public __SwtClosure_N120944(global::System.Action<__SwtClosure_N120944> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

    private sealed class __SwtClosure_N170500 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N170500> callback1;

        public __SwtClosure_N170500(global::System.Action<__SwtClosure_N170500> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

}


/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Iterator;
import java.util.HashSet;
import java.util.Random;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;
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

/** Mutable state shared by the instruction nodes of one scene. */
@groovy.transform.CompileStatic
public final class GDInstructionState {
    @groovy.transform.PackageScope final GDDialogueTree dialogue = new GDDialogueTree();

    public AllBinaryGameLayerManager layerManager = AllBinaryGameLayerManager.getNullInstance();

    @groovy.transform.PackageScope final GDInstructionVariables variables = new GDInstructionVariables();

    public final GDQuestUI quests = new GDQuestUI();

    @groovy.transform.PackageScope final HashMap<String, Double> layerTimeScale = new HashMap<>();

    private final HashMap<String, Double> cameraZooms = new HashMap<>();

    @groovy.transform.PackageScope final HashSet<String> dungeonLayers = new HashSet<>();

    public double cameraZoom(final String layer) {
        return this.cameraZooms.getOrDefault(layer, 1.0d);
    }

    public void setCameraZoom(final String layer, final double zoom) {
        if (zoom > 0 && Double.isFinite(zoom)) {
            this.cameraZooms.put(layer, zoom);
            if (this.dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer));
            }
        }
    }

    @groovy.transform.PackageScope final HashMap<String, Double> cameraAngles = new HashMap<>();

    public void copyCameraAngle(final String source, final String destination) {
        this.cameraAngles.put(destination, this.cameraAngles.getOrDefault(source, 0.0d));
    }

    @groovy.transform.PackageScope final HashMap<String, Integer> cameraX = new HashMap<>();

    @groovy.transform.PackageScope final HashMap<String, Integer> cameraY = new HashMap<>();

    public int cameraLeft(final String layer) {
        return this.cameraX.getOrDefault(layer, 0);
    }

    public int cameraTop(final String layer) {
        return this.cameraY.getOrDefault(layer, 0);
    }

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, BasicColor> originalColors = new WeakHashMap<>();

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, HashMap<String, String>> effects = new WeakHashMap<>();

    private final HashMap<String, JSONObject> storage = new HashMap<>();

    private final HashSet<Integer> down = new HashSet<>();

    private final HashSet<Integer> pressed = new HashSet<>();

    private final HashSet<Integer> released = new HashSet<>();

    private final HashSet<Integer> releasedControllers = new HashSet<>();

    @groovy.transform.PackageScope GDVoiceRecognition voiceRecognition = new GDVoiceRecognition();

    public void installVoiceRecognition(final GDVoiceRecognition service) {
        this.@voiceRecognition = service;
    }

    private final HashMap<Integer, HashSet<String>> controllerPresses = new HashMap<>();

    private final HashMap<Integer, HashSet<String>> controllerReleases = new HashMap<>();

    private final HashMap<Integer, HashSet<String>> heldButtons = new HashMap<>();

    private final HashMap<Integer, HashSet<Integer>> controllerDown = new HashMap<>();

    @groovy.transform.PackageScope boolean sceneStarted;

    private final ArrayList<Fade> fades = new ArrayList<>();

    private final ConcurrentLinkedQueue<Response> responses = new ConcurrentLinkedQueue<>();

    private final HashSet<Integer> heldEvents = new HashSet<>();

    public boolean firstMatch(final int event, final boolean active) {
        if (active) {
            return this.heldEvents.add(event);
        }
        this.heldEvents.remove(event);
        return false;
    }

    private boolean opened;

    public boolean resumed;

    public boolean booleanArgument(final Object[] values, final int[] numbers, final int index) {
        if (values != null && index < values.length && values[index] != null) {
            final String value = values[index].toString();
            return Boolean.parseBoolean(value) || '1'.equals(value) || 'yes'.equalsIgnoreCase(value);
        }
        return numbers != null && index < numbers.length && numbers[index] != 0;
    }

    public boolean touchStarted;

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, Boolean> attracted = new WeakHashMap<>();

    public final GDCurvePath curves = new GDCurvePath();

    @groovy.transform.PackageScope final Swipe swipe = new Swipe();

    @groovy.transform.PackageScope final Swipe objectSwipe = new Swipe();

    public int swipePoint(final String expression) {
        return ((int) this.objectSwipe.measure(expression));
    }

    // The SwipeGesture extension tracks a single left button or touch in scene time.
    static final class Swipe {
        @groovy.transform.PackageScope boolean enabled;

        @groovy.transform.PackageScope boolean active;

        @groovy.transform.PackageScope int pointer;

        @groovy.transform.PackageScope long start;

        @groovy.transform.PackageScope long end;

        @groovy.transform.PackageScope long endFrame = -1;

        @groovy.transform.PackageScope int x;

        @groovy.transform.PackageScope int y;

        @groovy.transform.PackageScope int lastX;

        @groovy.transform.PackageScope int lastY;

        @groovy.transform.PackageScope String layer = '';

        @groovy.transform.PackageScope void begin(final int pointer, final GPoint point, final long now) {
            if (!this.enabled || this.active) {
                return;
            }
            this.@active = true;
            this.@pointer = pointer;
            this.@start = now;
            this.@x = point.getX();
            this.@y = point.getY();
            this.@lastX = this.x;
            this.@lastY = this.y;
        }

        @groovy.transform.PackageScope void move(final int pointer, final GPoint point, final boolean ended, final long now, final long frame) {
            if (!this.active || pointer != this.pointer) {
                return;
            }
            this.@lastX = point.getX();
            this.@lastY = point.getY();
            if (ended) {
                this.@active = false;
                this.@end = now;
                this.@endFrame = frame;
            }
        }

        @groovy.transform.PackageScope double measure(final String expression) {
            final int dx = this.lastX - this.x;
            final int dy = this.lastY - this.y;
            final double length = Math.ceil(Math.hypot(dx, dy));
            switch (expression.substring(expression.lastIndexOf(((int) (':' as char))) + 1).replace('this.gdUtil.', '').replace('()', '')) {
                case 'StartPointX':
                    return this.x;
                case 'StartPointY':
                    return this.y;
                case 'EndPointX':
                    return this.lastX;
                case 'EndPointY':
                    return this.lastY;
                case 'DirectionX':
                    return dx;
                case 'DirectionY':
                    return dy;
                case 'DirectionNormX':
                    return length == 0 ? 0 : dx / length;
                case 'DirectionNormY':
                    return length == 0 ? 0 : dy / length;
                case 'Length':
                    return length;
                case 'Angle':
                    return Math.toDegrees(Math.atan2(dy, dx));
                default:
                    throw new IllegalArgumentException(expression);
            }
        }

        @groovy.transform.PackageScope String average(final boolean diagonal) {
            final int index = Math.floorMod(((int) Math.floor(this.measure('Angle') / (diagonal ? 45 : 90) + 0.5d)), diagonal ? 8 : 4);
            return diagonal ? new String[] {'RIGHT', 'DOWN-RIGHT', 'DOWN', 'DOWN-LEFT', 'LEFT', 'UP-LEFT', 'UP', 'UP-RIGHT'}[index] : new String[] {'RIGHT', 'DOWN', 'LEFT', 'UP'}[index];
        }

        @groovy.transform.PackageScope double value(final String function, final long now) {
            final int dx = this.lastX - this.x;
            final int dy = this.lastY - this.y;
            switch (function.substring(function.lastIndexOf(((int) (':' as char))) + 1).replace('this.gdUtil.', '')) {
                case 'StartX':
                    return this.x;
                case 'StartY':
                    return this.y;
                case 'EndX':
                    return this.active ? 0 : this.lastX;
                case 'EndY':
                    return this.active ? 0 : this.lastY;
                case 'DistanceX':
                    return Math.abs(dx);
                case 'DistanceY':
                    return Math.abs(dy);
                case 'Distance':
                    return Math.sqrt(((double) dx) * dx + ((double) dy) * dy);
                case 'Angle':
                    return Math.toDegrees(Math.atan2(dy, dx));
                case 'Duration':
                    return ((this.active ? now : this.end) - this.start) * 0.001d;
                default:
                    throw new IllegalArgumentException(function);
            }
        }

        @groovy.transform.PackageScope boolean direction(final String expected) {
            final int dx = this.lastX - this.x;
            final int dy = this.lastY - this.y;
            return expected.equals(Math.abs(dx) > Math.abs(dy) ? (dx < 0 ? 'Left' : 'Right') : (dy < 0 ? 'Up' : 'Down'));
        }

    }

    private final ArrayList<Integer> touchStarts = new ArrayList<>();

    private final HashSet<Integer> touchEnds = new HashSet<>();

    /** The objects of the scene by name for a platform without reflection such as the browser. */
    public final HashMap<String, BasicArrayList> layerListMap = new HashMap<>();

    private final HashMap<Integer, GPoint> touchPoints = new HashMap<>();

    public final HashMap<String, String> structureStrings = new HashMap<>();

    @groovy.transform.PackageScope String clickedObject = '';

    private final HashMap<Integer, GPoint> pressedPoints = new HashMap<>();

    private final ArrayList<GPoint> clickStarts = new ArrayList<>();

    private final ArrayList<GPoint> clickEnds = new ArrayList<>();

    private final HashMap<String, Boolean> layersVisible = new HashMap<>();

    public boolean layerVisible(final String name) {
        return this.layersVisible.getOrDefault(name, true);
    }

    public void setLayerVisible(final String name, final boolean visible) {
        this.layersVisible.put(name, visible);
    }

    public void initiallyHidden(final String name) {
        this.layersVisible.putIfAbsent(name, false);
    }

    private boolean inside(final GDGameLayer layer, final GPoint point) {
        return this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false));
    }

    private boolean inside(final GDGameLayer layer, final int x, final int y) {
        if (!this.layerVisible(layer.@gdObject.@gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false));
    }

    private final WeakHashMap<GDGameLayer, HashSet<String>> disabledBehaviors = new WeakHashMap<>();

    @groovy.transform.PackageScope void enableBehavior(final GDGameLayer layer, final String behavior, final boolean enabled) {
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

    @groovy.transform.PackageScope final ArrayList<GDGameLayer> bombCandidates = new ArrayList<>();

    /** Bind the instance settings before the scene's player count and bomb-setting events. */
    public void initializeBombPlayer(final GDGameLayer layer, final String behavior, final double id, final double capacity, final double range, final String bombKey) throws Exception {
        final String prefix = '__behavior.' + behavior + '.';
        this.variables.set(layer.@gdObject, prefix + 'Id', id);
        this.variables.set(layer.@gdObject, prefix + 'InitialBombCapacity', capacity);
        this.variables.set(layer.@gdObject, prefix + 'InitialBombRange', range);
        this.variables.set(layer.@gdObject, prefix + 'BombCapacity', capacity);
        this.variables.set(layer.@gdObject, prefix + 'BombRange', range);
        this.variables.set(layer.@gdObject, prefix + 'IsDead', false);
        if (!bombKey.isEmpty()) {
            this.variables.set(layer.@gdObject, 'Keys.Bomb', bombKey);
        }
    }

    @groovy.transform.PackageScope boolean enabled(final GDGameLayer layer, final String behavior) {
        return !this.disabledBehaviors.containsKey(layer) || !this.disabledBehaviors.get(layer).contains(behavior);
    }

    private final WeakHashMap<GDGameLayer, ArrayList<GDGameLayer>> stacks = new WeakHashMap<>();

    private final WeakHashMap<GDGameLayer, String[]> flipNames = new WeakHashMap<>();

    @groovy.transform.PackageScope ArrayList<GDGameLayer> stack(final GDGameLayer owner) throws Exception {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, new ArrayList<>());
        }
        final ArrayList<GDGameLayer> stack = this.stacks.get(owner);
        for (int i = stack.size() - 1; i >= 0; i--) {
            if (stack.get(i).isDestroyed()) {
                stack.remove(i);
            }
        }
        return stack;
    }

    public void configureFlip(final GDGameLayer layer, final String front, final String back) {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, new String[] {front, back});
        }
    }

    @groovy.transform.PackageScope boolean flipped(final GDGameLayer layer) {
        return this.flipNames.containsKey(layer) && this.flipNames.get(layer)[1].equals(layer.@gdObject.getAnimationFromIndex(layer.@gdObject.@animation));
    }

    @groovy.transform.PackageScope void flip(final GDGameLayer layer, final boolean back) throws Exception {
        if (this.flipNames.containsKey(layer)) {
            final String name = this.flipNames.get(layer)[back ? 1 : 0];
            if (layer.@gdObject.setAnimation(layer.@gdObject.getAnimation(name))) {
                layer.resetAnimation();
            }
        }
    }

    private final HashMap<String, int[]> spritePoints = new HashMap<>();

    public boolean needsSpritePoints() {
        return this.spritePoints.isEmpty();
    }

    public void registerPoint(final String name, final int animation, final String point, final int x, final int y) {
        this.registerPoint(name, animation, point, x, y, 0, 0);
    }

    public void registerPoint(final String name, final int animation, final String point, final int x, final int y, final int originX, final int originY) {
        this.spritePoints.put(name + '/' + animation + '/' + point, new int[] {x, y, originX, originY});
    }

    @groovy.transform.PackageScope boolean hasOffsetOrigin(final GDObject anyType, final String point) {
        final int[] xy = this.spritePoints.get(anyType.@name + '/' + anyType.@animation + '/' + point);
        return xy != null && (xy[2] != 0 || xy[3] != 0);
    }

    public int spriteWorldPoint(final GDObject anyType, final String point, final boolean horizontal) {
        final int[] xy = this.spritePoints.get(anyType.@name + '/' + anyType.@animation + '/' + point);
        final int base = horizontal ? anyType.X() : anyType.Y();
        if (xy == null) {
            return base;
        }
        final double x = ((float) ((xy[0] - xy[2]) * anyType.@scaleX));
        final double y = ((float) ((xy[1] - xy[3]) * anyType.@scaleY));
        final double angle = Math.toRadians(anyType.Angle());
        final double offset = horizontal ? x * Math.cos(angle) - y * Math.sin(angle) : x * Math.sin(angle) + y * Math.cos(angle);
        return base + ((int) Math.round(offset));
    }

    @groovy.transform.PackageScope int pointOffset(final GDGameLayer layer, final String point, final int axis, final int fallback) {
        if (this.spritePoints.isEmpty()) {
            return fallback;
        }
        final String key = layer.@gdObject.@name + '/' + layer.@gdObject.@animation + '/' + point;
        return this.spritePoints.containsKey(key) ? this.spritePoints.get(key)[axis] : fallback;
    }

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, HashMap<String, GDGameLayer>> reflections = new WeakHashMap<>();

    private int pressedButton = 1;

    public boolean pointerDown(final String name) {
        final int code = 'Right'.equalsIgnoreCase(name) ? 3 : 'Middle'.equalsIgnoreCase(name) ? 2 : 1;
        return this.pointerDown() && this.pressedButton == code;
    }

    private long pressNumber;

    public long pressNumber() {
        return this.pressNumber;
    }

    @groovy.transform.PackageScope boolean touchBeganOnSide(final boolean left, final int width) {
        for (final Integer id : this.touchStarts) {
            if (this.pressedPoints.containsKey(id) && (this.pressedPoints.get(id).getX() < Math.divideExact(width, 2)) == left) {
                return true;
            }
        }
        return false;
    }

    @groovy.transform.PackageScope boolean pointerDown() {
        return !this.pressedPoints.isEmpty();
    }

    private int randomIndex;

    public int randomIndex() {
        return this.randomIndex;
    }

    public boolean chooseRandom(final BasicArrayList layers, final int visibility) throws Exception {
        int count = 0;
        this.@randomIndex = 0;
        for (int index = 0; index < layers.size(); index++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(index));
            if (layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())) {
                continue;
            }
            count++;
            if (Math.random() * count < 1) {
                this.@randomIndex = index;
            }
        }
        return count > 0;
    }

    public int pressedCenter(final BasicArrayList objects, final boolean horizontal, final int fallback) {
        for (int index = 0; index < objects.size(); index++) {
            final GDGameLayer layer = ((GDGameLayer) objects.get(index));
            if (this.pressing(layer)) {
                return horizontal ? layer.@gdObject.CenterX() : layer.@gdObject.CenterY();
            }
        }
        return fallback;
    }

    private long selectorStart = -1;

    public boolean startingSelectors() {
        return this.selectorStart >= 0 && this.selectorStart == this.frameIndex;
    }

    public void updateSelector(final GDGameLayer layer) {
        if (this.selectorStart < 0) {
            this.@selectorStart = this.frameIndex;
        }
        layer.@selector.@chosen = 0;
        for (int index = 0; index < this.clickEnds.size(); index++) {
            final GPoint point = this.clickEnds.get(index);
            if (this.inside(layer, this.clickStarts.get(index)) && this.inside(layer, point)) {
                layer.@selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP());
            }
        }
    }

    public boolean pressingAny(final BasicArrayList objects) {
        for (int i = 0; i < objects.size(); i++) {
            if (this.pressing(((GDGameLayer) objects.get(i)))) {
                return true;
            }
        }
        return false;
    }

    @groovy.transform.PackageScope boolean hasPointerInput() {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty();
    }

    private final WeakHashMap<GDGameLayer, Boolean> switches = new WeakHashMap<>();

    private final WeakHashMap<GDGameLayer, Boolean> previousSwitches = new WeakHashMap<>();

    @groovy.transform.PackageScope String selectedTool = 'None';

    @groovy.transform.PackageScope final HashMap<GDGameLayer, GDShadowClones> shadows = new HashMap<>();

    public void updateSwitch(final GDGameLayer layer, final boolean initial) throws Exception {
        final boolean value = this.switches.getOrDefault(layer, initial);
        // The layout calls this after its event sheet. Preserve the edge until the next sheet runs.
        this.previousSwitches.put(layer, value);
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value);
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value);
        }
    }

    @groovy.transform.PackageScope void setSwitch(final GDGameLayer layer, final boolean checked) throws Exception {
        this.switches.put(layer, checked);
        if (layer.@gdObject.setAnimation(layer.@gdObject.getAnimationFromIndex(checked ? 1 : 0))) {
            layer.resetAnimation();
        }
    }

    @groovy.transform.PackageScope boolean checked(final GDGameLayer layer) {
        return this.switches.getOrDefault(layer, false);
    }

    @groovy.transform.PackageScope boolean justSwitched(final GDGameLayer layer, final boolean value) {
        return this.checked(layer) == value && this.previousSwitches.getOrDefault(layer, false) != value;
    }

    public final GDPanelControls panelControls = new GDPanelControls();

    public final GDEventForces eventForces = new GDEventForces();

    private final HashMap<GDGameLayer, GDGameLayer> joystickPads = new HashMap<>();

    private final HashMap<GDGameLayer, Double> stickAngles = new HashMap<>();

    private final HashMap<String, BasicArrayList> touchSticks = new HashMap<>();

    public void registerTouchStick(final int player, final String identifier, final BasicArrayList layers) {
        this.touchSticks.put(player + ':' + identifier, layers);
    }

    @groovy.transform.PackageScope double touchStick(final int player, final String identifier, final boolean angle) {
        final BasicArrayList layers = this.touchSticks.get(player + ':' + identifier);
        if (layers == null || layers.size() == 0) {
            return 0;
        }
        for (int index = 0; index < layers.size(); index++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(index));
            if (this.stickPosition(layer) !== this.idlePoint) {
                return this.joystick(layer, angle);
            }
        }
        return angle ? this.joystick(((GDGameLayer) layers.get(0)), true) : 0;
    }

    private GPoint stickPosition(final GDGameLayer layer) {
        for (final Integer id : this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                return this.touchPoints.get(id);
            }
        }
        return this.idlePoint;
    }

    private final GPoint idlePoint = new GPoint(0, 0, 0);

    @groovy.transform.PackageScope double joystick(final GDGameLayer layer, final boolean angle) {
        final GPoint point = this.stickPosition(layer);
        if (point === this.idlePoint) {
            return angle ? this.stickAngles.getOrDefault(layer, 0.0d) : 0;
        }
        final double x = point.getX() - layer.@gdObject.CenterX();
        final double y = point.getY() - layer.@gdObject.CenterY();
        final double radius = Math.max(1, Math.min(layer.@gdObject.@width, layer.@gdObject.@height) * 0.5d);
        if (x != 0 || y != 0) {
            this.stickAngles.put(layer, Math.toDegrees(Math.atan2(y, x)));
        }
        return angle ? this.stickAngles.getOrDefault(layer, 0.0d) : Math.min(1, Math.hypot(x, y) / radius);
    }

    @groovy.transform.PackageScope void activateJoystick(final GDGameLayer layer, final GDExtensionObjectList pad) throws Exception {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.@gdObject.@gdLayerName));
        }
        final GDGameLayer handle = this.joystickPads.get(layer);
        final double radians = Math.toRadians(this.joystick(layer, true));
        final double distance = this.joystick(layer, false) * Math.min(layer.@gdObject.@width, layer.@gdObject.@height) * 0.5d;
        final int x = layer.@gdObject.CenterX() - Math.divideExact(handle.@gdObject.@width, 2) + ((int) Math.round(distance * Math.cos(radians)));
        final int y = layer.@gdObject.CenterY() - Math.divideExact(handle.@gdObject.@height, 2) + ((int) Math.round(distance * Math.sin(radians)));
        handle.setPosition(x, y, layer.getZP() + 1);
        handle.updateGDObject(0);
    }

    @groovy.transform.PackageScope int pressingX(final GDGameLayer layer) {
        for (final Integer id : this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                final GPoint point = this.touchPoints.get(id);
                return layer.sliderCoordinate(point.getX(), point.getY(), true);
            }
        }
        return layer.getXP();
    }

    @groovy.transform.PackageScope boolean pressedOutside(final GDGameLayer layer) {
        for (final Integer id : this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id) && !this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }

    public boolean pressing(final GDGameLayer layer) {
        for (final Integer id : this.pressedPoints.keySet()) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }

    public boolean overPointer(final GDGameLayer layer, final int x, final int y) {
        for (final GPoint point : this.clickEnds) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false;
        }
        return this.hovered(layer, x, y);
    }

    @groovy.transform.PackageScope boolean hovered(final GDGameLayer layer, final int x, final int y) {
        if (!this.layerVisible(layer.@gdObject.@gdLayerName)) {
            return false;
        }
        for (final GPoint point : this.touchPoints.values()) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y);
    }

    public int clickedIndex(final BasicArrayList layers) throws Exception {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i;
            }
        }
        return -1;
    }

    public void updateInputFocus(final GDGameLayer layer) {
        if (!this.clickEnds.isEmpty()) {
            final int last = this.clickEnds.size() - 1;
            final boolean focused = layer.isVisible() && layer.@sceneLayerVisible && this.inside(layer, this.clickStarts.get(last)) && this.inside(layer, this.clickEnds.get(last));
            GDTextInputFocus.getInstance().click(layer, focused);
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, this.clickEnds.get(last).getX() - layer.getXP());
            }
        }
    }

    private static boolean insideChoice(final GDGameLayer layer, final GPoint point, final int[] bounds, final int start) {
        final int x = (point.getX() - layer.getXP()) * bounds[0];
        final int y = (point.getY() - layer.getYP()) * bounds[1];
        final int width = layer.@gdObject.@width;
        final int height = layer.@gdObject.@height;
        return x >= bounds[start] * width && x < (bounds[start] + bounds[start + 2]) * width && y >= bounds[start + 1] * height && y < (bounds[start + 1] + bounds[start + 3]) * height;
    }

    public final GDSettingsDialog.Values dialogs = new GDSettingsDialog.Values();

    @groovy.transform.PackageScope int dialogCoordinate(final GDGameLayer layer, final boolean horizontal) {
        if (this.clickEnds.isEmpty()) {
            return -1;
        }
        final int index = this.clickEnds.size() - 1;
        final GPoint start = this.clickStarts.get(index);
        if (start.getX() < layer.getXP() || start.getX() >= layer.getX2() || start.getY() < layer.getYP() || start.getY() >= layer.getY2()) {
            return -1;
        }
        final GPoint end = this.clickEnds.get(index);
        return horizontal ? end.getX() - layer.getXP() : end.getY() - layer.getYP();
    }

    @groovy.transform.PackageScope final HashMap<String, String> titleClicks = new HashMap<>();

    @groovy.transform.PackageScope int titleHit(final GDGameLayer layer, final int[] bounds) {
        if (!this.layerVisible(layer.@gdObject.@gdLayerName)) {
            return -1;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; start + 3 < bounds.length; start += 4) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return Math.divideExact((start - 2), 4);
                }
            }
        }
        return -1;
    }

    @groovy.transform.PackageScope boolean choiceClicked(final GDGameLayer layer, final int[] bounds) {
        if (!this.layerVisible(layer.@gdObject.@gdLayerName)) {
            return false;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; start + 3 < bounds.length; start += 4) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return true;
                }
            }
        }
        return false;
    }

    @groovy.transform.PackageScope boolean hasDialogueClick() {
        return !this.clickEnds.isEmpty();
    }

    @groovy.transform.PackageScope boolean clicked(final GDGameLayer layer) {
        for (int i = 0; i < this.clickEnds.size(); i++) {
            if (this.inside(layer, this.clickStarts.get(i)) && this.inside(layer, this.clickEnds.get(i))) {
                this.@clickedObject = layer.@gdObject.@name;
                return true;
            }
        }
        return false;
    }

    static final class Orbit {
        @groovy.transform.PackageScope double quantity;

        @groovy.transform.PackageScope double speed;

        @groovy.transform.PackageScope double radiusX;

        @groovy.transform.PackageScope double radiusY;

        @groovy.transform.PackageScope double spin;

        @groovy.transform.PackageScope double angle;

        @groovy.transform.PackageScope int depth;

        @groovy.transform.PackageScope boolean fillGap;

        @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, Double> offsets = new WeakHashMap<>();

        @groovy.transform.PackageScope void animate(final GDInstructionState state, final GDGameLayer center, final GDExtensionObjectList factory, final double seconds) throws Exception {
            final ArrayList<GDGameLayer> children = new ArrayList<>();
            for (int index = 0; index < factory.@instances.size(); index++) {
                final GDGameLayer child = ((GDGameLayer) factory.@instances.get(index));
                if (!child.isDestroyed() && center.@linkedGDGameLayerList.contains(child)) {
                    children.add(child);
                }
            }
            final int count = Math.max(0, ((int) this.quantity));
            final boolean changed = count != children.size();
            while (children.size() > count) {
                final GDGameLayer removed = children.remove(children.size() - 1);
                center.@linkedGDGameLayerList.remove(removed);
                removed.@linkedGDGameLayerList.remove(center);
                this.offsets.remove(removed);
                removed.setDestroyed(true);
            }
            while (children.size() < count) {
                final GDGameLayer child = factory.create(state, center.getXP(), center.getYP(), center.@gdObject.@gdLayerName);
                center.@linkedGDGameLayerList.add(child);
                child.@linkedGDGameLayerList.add(center);
                children.add(child);
            }
            this.@angle = (this.angle + this.speed * seconds) % 360;
            for (int index = 0; index < count; index++) {
                final GDGameLayer child = children.get(index);
                if (!this.offsets.containsKey(child) || (changed && this.fillGap)) {
                    this.offsets.put(child, 360.0d * (index + 1) / count);
                }
                final double radians = Math.toRadians(this.angle + this.offsets.get(child));
                final int x = center.getXP() + ((int) Math.round((center.@gdObject.@width - child.@gdObject.@width) * 0.5d + this.radiusX * Math.cos(radians)));
                final int y = center.getYP() + ((int) Math.round((center.@gdObject.@height - child.@gdObject.@height) * 0.5d + this.radiusY * Math.sin(radians)));
                final int z = center.getZP() + this.depth;
                final boolean reorder = child.getZP() != z;
                child.setPosition(x, y, z);
                child.@gdObject.@zOrder = z;
                child.updateGDObject(0);
                if (reorder) {
                    state.updateDepth(child);
                }
                if (this.spin != 0) {
                    state.@eventForces.rotate(child, this.spin * seconds);
                }
            }
        }

    }

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, HashMap<String, Orbit>> orbits = new WeakHashMap<>();

    @groovy.transform.PackageScope final HashMap<String, Double> sceneFractions = new HashMap<>();

    @groovy.transform.PackageScope final HashMap<String, Double> eventNumbers = new HashMap<>();

    private int groupCoordinate(final GDGameLayer layer, final int pixel, final boolean horizontal) {
        final String name = layer.@gdObject.@gdLayerName;
        if (!this.groupCamera || !this.followedViews.containsKey(name)) {
            return pixel;
        }
        final GDUtil util = GDUtil.getInstance();
        final int center = Math.divideExact((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight()), 2);
        return this.projectedOrigin(name, horizontal) + center + ((int) Math.round((pixel - center) / this.cameraZoom(name)));
    }

    public boolean overNamedObjects(final GDSceneGlobals scene, final GDGlobals game, final String name, final GPoint point) throws Exception {
        final ArrayList<GDGameLayer> members = new ArrayList<>();
        this.variables.collect(scene, name, members);
        if (members.isEmpty()) {
            this.variables.collect(game, name, members);
        }
        for (final GDGameLayer item : members) {
            if (item.isDestroyed() || !item.isVisible() || !this.layerVisible(item.@gdObject.@gdLayerName)) {
                continue;
            }
            final int x = this.groupCoordinate(item, point.getX(), true);
            final int y = this.groupCoordinate(item, point.getY(), false);
            if (item.@viewControl !== GDViewControl.EMPTY) {
                if (item.@viewControl.contains(x - item.getXP(), y - item.getYP())) {
                    return true;
                }
            } else if (x >= item.getXP() && x < item.getX2() && y >= item.getYP() && y < item.getY2()) {
                return true;
            }
        }
        return false;
    }

    private boolean groupCamera;

    @groovy.transform.PackageScope boolean usesGroupCamera(final String layer) {
        return this.groupCamera && this.followedViews.containsKey(layer);
    }

    private static final class Drag {
        @groovy.transform.PackageScope final GDGameLayer layer;

        @groovy.transform.PackageScope final String behavior;

        @groovy.transform.PackageScope final int offsetX;

        @groovy.transform.PackageScope final int offsetY;

        Drag(final GDGameLayer layer, final String behavior, final int x, final int y) {
            this.@layer = layer;
            this.@behavior = behavior;
            this.@offsetX = x - layer.getXP();
            this.@offsetY = y - layer.getYP();
        }

    }

    private final HashMap<Integer, Drag> drags = new HashMap<>();

    private final HashSet<GDGameLayer> dropped = new HashSet<>();

    private static final String RETURN_TWEEN = '__CancellableDraggable';

    private static final class DragOrigin {
        @groovy.transform.PackageScope final GDObject anyType;

        @groovy.transform.PackageScope final String behavior;

        @groovy.transform.PackageScope final int x;

        @groovy.transform.PackageScope final int y;

        DragOrigin(final GDGameLayer layer, final String behavior) {
            this.@anyType = layer.@gdObject;
            this.@behavior = behavior;
            this.@x = layer.getXP();
            this.@y = layer.getYP();
        }

    }

    private final WeakHashMap<GDGameLayer, DragOrigin> dragOrigins = new WeakHashMap<>();

    private final HashMap<GDGameLayer, DragOrigin> dragReturns = new HashMap<>();

    private final HashSet<GDGameLayer> cancelledDrags = new HashSet<>();

    @groovy.transform.PackageScope boolean dragCancelled(final GDGameLayer layer) {
        return this.cancelledDrags.contains(layer);
    }

    @groovy.transform.PackageScope void cancelDrag(final GDGameLayer layer, final long duration, final String easing) throws Exception {
        final DragOrigin origin = this.dragOrigins.get(layer);
        if (origin == null || origin.@anyType !== layer.@gdObject || layer.isDestroyed() || this.dragging(layer, origin.@behavior) || this.dragReturns.containsKey(layer)) {
            return;
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.@x, origin.@y, easing, this.sceneTime(), Math.max(0, duration), false);
        this.enableBehavior(layer, origin.@behavior, false);
        this.dragReturns.put(layer, origin);
        this.dragOrigins.remove(layer);
    }

    private void finishDragReturns() throws Exception {
        if (this.dragReturns.isEmpty()) {
            return;
        }
        final Iterator<GDGameLayer> layers = this.dragReturns.keySet().iterator();
        while (layers.hasNext()) {
            final GDGameLayer layer = layers.next();
            final DragOrigin origin = this.dragReturns.get(layer);
            if (layer.isDestroyed() || layer.@gdObject !== origin.@anyType) {
                layers.remove();
            } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.@behavior, true);
                this.cancelledDrags.add(layer);
                layers.remove();
            }
        }
    }

    @groovy.transform.PackageScope boolean dragging(final GDGameLayer layer, final String behavior) {
        for (final Drag drag : this.drags.values()) {
            if (drag.@layer === layer && behavior.equals(drag.@behavior)) {
                return true;
            }
        }
        return false;
    }

    @groovy.transform.PackageScope boolean dropped(final GDGameLayer layer) {
        return this.dropped.contains(layer);
    }

    public void beginDrag(final int id, final BasicArrayList candidates, final String behavior, final double originX, final double originY) throws Exception {
        if (!this.pressedPoints.containsKey(id)) {
            return;
        }
        final GPoint point = this.pressedPoints.get(id);
        final int selected = this.pickAt(candidates, point.getX() + ((int) Math.round(originX)), point.getY() + ((int) Math.round(originY)));
        if (selected < 0) {
            return;
        }
        final GDGameLayer layer = ((GDGameLayer) candidates.get(selected));
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return;
        }
        if (this.drags.containsKey(id) && this.drags.get(id).@layer.getZP() > layer.getZP()) {
            return;
        }
        for (final Drag active : this.drags.values()) {
            if (active.@layer === layer) {
                return;
            }
        }
        this.dragOrigins.put(layer, new DragOrigin(layer, behavior));
        this.drags.put(id, new Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)));
    }

    public void startTouch(final int id, final GPoint point) throws Exception {
        this.relativePointer.pressed(id, point);
        this.drags.remove(id);
        this.@pressedButton = GDPointer.getInstance().latestButton();
        if (this.pressedButton == 1) {
            this.controlInput(id, point, true, false);
        }
        this.pressNumber++;
        this.@touchStarted = true;
        if (this.pressedButton == 1) {
            this.swipe.begin(id, point, this.sceneMillis);
            this.objectSwipe.begin(id, point, this.sceneMillis);
        }
        this.touchStarts.add(id);
        this.pressedPoints.put(id, point);
        this.touchPoints.put(id, point);
    }

    public void moveTouch(final int id, final GPoint point, final boolean ended) throws Exception {
        this.controlInput(id, point, false, ended);
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndex);
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndex);
        if (this.drags.containsKey(id)) {
            final Drag drag = this.drags.get(id);
            if (!drag.@layer.isDestroyed() && this.enabled(drag.@layer, drag.@behavior)) {
                // A release at the last pointer position must preserve event adjustments such as grid snapping.
                final GPoint previous = this.touchPoints.getOrDefault(id, point);
                if (!ended || previous.getX() != point.getX() || previous.getY() != point.getY()) {
                    drag.@layer.setPosition(this.groupCoordinate(drag.@layer, point.getX(), true) - drag.@offsetX, this.groupCoordinate(drag.@layer, point.getY(), false) - drag.@offsetY, drag.@layer.getZP());
                    drag.@layer.updateGDObject(0);
                }
                if (ended) {
                    this.dropped.add(drag.@layer);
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

    public void updateButton(final GDGameLayer layer, final String type, final String asset, final String idle, final String focused, final String pressed, final String easeIn, final String easeOut, final long fadeIn, final long fadeOut, final int thickness, final String outline, final int x, final int y) throws Exception {
        if (!layer.@sceneLayerVisible || layer.isDestroyed()) {
            return;
        }
        // Bitmap labels share one font sheet. Centering and hit tests must use the laid-out glyphs.
        if (layer.@bitmapText !== GDBitmapText.EMPTY && layer.@bitmapText.width() > 0 && layer.@bitmapText.height() > 0 && (layer.@gdObject.@width != layer.@bitmapText.width() || layer.@gdObject.@height != layer.@bitmapText.height() || layer.getWidth() != layer.@bitmapText.width() || layer.getHeight() != layer.@bitmapText.height())) {
            layer.setTextGeometry(layer.@bitmapText.width(), layer.@bitmapText.height());
        }
        final boolean down = this.pressing(layer);
        final boolean over = !this.pressedOutside(layer) && this.hovered(layer, x, y);
        final boolean active = down || over;
        if (layer.@bitmapText !== GDBitmapText.EMPTY) {
            final String effect = down ? pressed : over ? focused : idle;
            if (type.endsWith('ButtonObjectEffects')) {
                layer.@bitmapText.buttonOutline(effect.isEmpty() ? 0 : thickness, outline);
            } else if (type.endsWith('ButtonColorTintTween') && !effect.isEmpty()) {
                layer.@bitmapText.setTint(GDRichText.rgb(effect));
            }
            return;
        }
        if (layer.@buttonEffect === GDButtonEffect.EMPTY) {
            layer.@buttonEffect = new GDButtonEffect(type, asset, thickness, outline);
        }
        layer.@buttonEffect.update(layer, down ? 'Pressed' : over ? 'Focused' : 'Idle', down ? pressed : over ? focused : idle, this.sceneTime(), active ? easeIn : easeOut, active ? fadeIn : fadeOut);
    }

    private final WeakHashMap<GDGameLayer, GDObjectSpawner> spawners = new WeakHashMap<>();

    public GDObjectSpawner spawner(final GDGameLayer layer) {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, new GDObjectSpawner());
        }
        return this.spawners.get(layer);
    }

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, GDLinkedGrid.Motion> linkMotion = new WeakHashMap<>();

    public void stepLinkedPaths(final BasicArrayList layers, final String behavior, final long elapsed, final double acceleration, final double maximum, final boolean rotate, final double rotationSpeed, final double offset) throws Exception {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer actor = ((GDGameLayer) layers.get(i));
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor);
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                this.linkMotion.get(actor).step(actor, this.layerDelta(actor.@gdObject.@gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }

    public void stepTurrets(final BasicArrayList layers, final String name, final long elapsed) throws Exception {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                layer.@gdObject.turret(name).step(layer, this.layerDelta(layer.@gdObject.@gdLayerName, elapsed));
            }
        }
    }

    public void updateAbilities(final GDGameLayer layer) throws Exception {
        layer.@abilities.begin(this.sceneTime());
        if (layer.isDestroyed() || !layer.@sceneLayerVisible || !layer.isVisible()) {
            return;
        }
        if (layer.@abilities.keys()) {
            for (int index = 0; index < layer.@abilities.count(); index++) {
                final String key = layer.@abilities.key(index);
                if (!key.isEmpty()) {
                    layer.@abilities.input(index, this.held(key), this.justPressed(key));
                }
            }
        }
        for (int index = 0; index < this.clickStarts.size(); index++) {
            final GPoint down = this.clickStarts.get(index);
            final GPoint up = this.clickEnds.get(index);
            layer.@abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP());
        }
    }

    public void updateScroll(final GDGameLayer layer) throws Exception {
        if (!layer.@sceneLayerVisible || layer.isDestroyed()) {
            layer.@scrollView.end();
            return;
        }
        final int x = layer.getXP();
        final int y = layer.getYP();
        for (final int id : this.pressedPoints.keySet()) {
            final GPoint start = this.pressedPoints.get(id);
            if (this.touchPoints.containsKey(id)) {
                layer.@scrollView.drag(id, start.getX() - x, start.getY() - y, this.touchPoints.get(id).getY() - y, false);
            }
        }
        for (int i = 0; i < this.clickStarts.size(); i++) {
            final GPoint start = this.clickStarts.get(i);
            layer.@scrollView.drag(0, start.getX() - x, start.getY() - y, this.clickEnds.get(i).getY() - y, true);
        }
        if (this.pressedPoints.isEmpty()) {
            layer.@scrollView.end();
        }
    }

    public boolean pinching() {
        return this.touchPoints.size() == 2;
    }

    public double pinchCenter(final boolean horizontal, final String layer) {
        if (!this.pinching()) {
            return 0;
        }
        double sum = 0;
        for (final GPoint point : this.touchPoints.values()) {
            sum += horizontal ? point.getX() : point.getY();
        }
        return sum / 2 + (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }

    public int startedTouches() {
        return this.touchStarts.size();
    }

    @groovy.transform.PackageScope boolean hasPointer(final int id) {
        return this.touchPoints.containsKey(id);
    }

    public int startedId(final int index) {
        if (index < 0 || index >= this.touchStarts.size()) {
            return -1;
        }
        return this.touchStarts.get(index);
    }

    public boolean hasTouchEnded() {
        return !this.touchEnds.isEmpty();
    }

    public boolean ended(final int id) {
        return this.touchEnds.contains(id);
    }

    public int touchCoordinate(final int id, final boolean horizontal) {
        if (!this.touchPoints.containsKey(id)) {
            return 0;
        }
        final GPoint point = this.touchPoints.get(id);
        return horizontal ? point.getX() : point.getY();
    }

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, Double> sliderValues = new WeakHashMap<>();

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, Double> sliderMaximum = new WeakHashMap<>();

    private final ArrayList<GDGameLayer> viewControls = new ArrayList<>();

    private final HashMap<Integer, GDGameLayer> controlPointers = new HashMap<>();

    @groovy.transform.PackageScope boolean draggingControl(final GDGameLayer layer) {
        return this.controlPointers.containsValue(layer);
    }

    @groovy.transform.PackageScope boolean hasViewControl(final GDGameLayer layer) {
        return this.viewControls.contains(layer);
    }

    public void addViewControl(final GDGameLayer layer) {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer);
        }
    }

    private void controlInput(final int id, final GPoint point, final boolean press, final boolean ended) throws Exception {
        if (press) {
            this.controlPointers.remove(id);
            for (final GDGameLayer control : this.viewControls) {
                if (control.isVisible() && !control.isDestroyed() && this.layerVisible(control.@gdObject.@gdLayerName) && control.@viewControl.contains(point.getX() - control.getXP(), point.getY() - control.getYP())) {
                    this.controlPointers.put(id, control);
                    break;
                }
            }
        }
        if (this.controlPointers.containsKey(id)) {
            final GDGameLayer control = this.controlPointers.get(id);
            control.@viewControl.input(point.getX() - control.getXP(), press);
            this.sliderValues.put(control, control.@viewControl.value());
            if (ended) {
                this.controlPointers.remove(id);
            }
        }
    }

    private int sampledX;

    private int sampledY;

    private int sampledColor;

    private boolean sampled;

    private final ArrayList<GDGameLayer> strokeLayers = new ArrayList<>();

    private int strokeBackground;

    public void addStrokeSurface(final GDGameLayer layer, final int width, final int height, final int background, final int color) {
        if (width <= 0 || height <= 0) {
            return;
        }
        layer.@strokeSurface = new GDStrokeSurface(width, height);
        layer.@strokeSurface.setColor(color);
        this.@strokeBackground = ((int) 0xff000000L) | background;
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer);
        }
    }

    @groovy.transform.PackageScope boolean renderStroke(final GDGameLayer source, final GDGameLayer target) throws Exception {
        if (source.@strokeSurface.width() == 0 || source === target) {
            return false;
        }
        final GDStrokeSurface copy = source.@strokeSurface.snapshot();
        target.@strokeSurface = copy;
        target.@gdObject.setX(source.getXP() + source.@strokeSurface.left());
        target.@gdObject.setY(source.getYP() + source.@strokeSurface.top());
        target.@gdObject.updateSize(copy.width(), copy.height());
        target.updateSize();
        target.updatePosition();
        this.strokeLayers.remove(target);
        this.strokeLayers.add(target);
        return true;
    }

    @groovy.transform.PackageScope void forgetStroke(final GDGameLayer layer) {
        if (layer.@strokeSurface !== GDStrokeSurface.EMPTY) {
            this.strokeLayers.remove(layer);
        }
    }

    private int strokePixel(final int x, final int y) throws Exception {
        int color = this.strokeBackground;
        int depth = Integer.MIN_VALUE;
        for (int i = this.strokeLayers.size() - 1; i >= 0; i--) {
            final GDGameLayer layer = this.strokeLayers.get(i);
            if (layer.isDestroyed() || layer.@strokeSurface === GDStrokeSurface.EMPTY) {
                this.strokeLayers.remove(i);
                continue;
            }
            if (!layer.isVisible() || !this.layerVisible(layer.@gdObject.@gdLayerName) || layer.getZP() <= depth) {
                continue;
            }
            final int sample = layer.@strokeSurface.pixel(x - layer.getXP(), y - layer.getYP());
            if ((sample >>> 24) != 0) {
                color = sample;
                depth = layer.getZP();
            }
        }
        return color;
    }

    private boolean displayImageUnavailable;

    // The SWT display image is optional. Keep its classes out of the mobile runtime.
    @groovy.transform.PackageScope int channel(final String function, final int x, final int y) throws Exception {
        if (!this.strokeLayers.isEmpty()) {
            final int component = function.endsWith('Alpha') ? 24 : function.endsWith('Red') ? 16 : function.endsWith('Green') ? 8 : 0;
            return (this.strokePixel(x, y) >>> component) & 255;
        }
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            final Object frame;
            try {
                final Object device = Class.forName('org.microemu.device.DeviceFactory').getMethod('getDevice').invoke(null);
                final Object display = device.getClass().getMethod('getDeviceDisplay').invoke(device);
                frame = display.getClass().getMethod('getDisplayImage').invoke(display);
            } catch (final ClassNotFoundException unavailable) {
                this.@displayImageUnavailable = true;
                return 0;
            } catch (final NoSuchMethodException unavailable) {
                // No readable framebuffer on this backend. A missing sample is transparent.
                this.@displayImageUnavailable = true;
                return 0;
            }
            final Object image = frame.getClass().getField('image').get(frame);
            final Object data = image.getClass().getMethod('getImageData').invoke(image);
            final Class<?> type = data.getClass();
            if (x < 0 || y < 0 || x >= type.getField('width').getInt(data) || y >= type.getField('height').getInt(data)) {
                return 0;
            }
            final int pixel = ((Integer) type.getMethod('getPixel', Integer.TYPE, Integer.TYPE).invoke(data, x, y));
            final Object palette = type.getField('palette').get(data);
            final Object rgb = palette.getClass().getMethod('getRGB', Integer.TYPE).invoke(palette, pixel);
            final int alpha = ((Integer) type.getMethod('getAlpha', Integer.TYPE, Integer.TYPE).invoke(data, x, y));
            this.@sampledColor = (alpha << 24) | (rgb.getClass().getField('red').getInt(rgb) << 16) | (rgb.getClass().getField('green').getInt(rgb) << 8) | rgb.getClass().getField('blue').getInt(rgb);
            this.@sampledX = x;
            this.@sampledY = y;
            this.@sampled = true;
        }
        final int shift = function.endsWith('Alpha') ? 24 : function.endsWith('Red') ? 16 : function.endsWith('Green') ? 8 : 0;
        return (this.sampledColor >>> shift) & 255;
    }

    @groovy.transform.PackageScope final GDNoise2D noise = new GDNoise2D();

    @groovy.transform.PackageScope final WeakHashMap<GDGameLayer, GDFieldPath> fieldPaths = new WeakHashMap<>();

    public void addFieldPath(final GDGameLayer layer, final double width, final double height, final double minimumLength) {
        this.fieldPaths.put(layer, new GDFieldPath(width, height, minimumLength));
    }

    @groovy.transform.PackageScope final HashMap<String, Double> noiseFrequencies = new HashMap<>();

    @groovy.transform.PackageScope final HashMap<String, Integer> noiseOctaves = new HashMap<>();

    @groovy.transform.PackageScope final HashMap<String, Double> noisePersistence = new HashMap<>();

    @groovy.transform.PackageScope final HashMap<String, Double> noiseLacunarity = new HashMap<>();

    @groovy.transform.PackageScope double noise2d(final String generator, final double x, final double y) {
        double frequency = this.noiseFrequencies.getOrDefault(generator, 1.0d);
        final double persistence = this.noisePersistence.getOrDefault(generator, 0.5d);
        final double lacunarity = this.noiseLacunarity.getOrDefault(generator, 2.0d);
        final int octaves = this.noiseOctaves.getOrDefault(generator, 1);
        double amplitude = 1;
        double weights = 0;
        double total = 0;
        for (int i = 0; i < octaves; i++) {
            total += amplitude * this.noise.value(x * frequency, y * frequency);
            weights += Math.abs(amplitude);
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return weights == 0 ? 0 : total / weights;
    }

    @groovy.transform.PackageScope double rayX;

    @groovy.transform.PackageScope double rayY;

    @groovy.transform.PackageScope double rayZ;

    @groovy.transform.PackageScope double rayDX;

    @groovy.transform.PackageScope double rayDY;

    @groovy.transform.PackageScope double rayDZ;

    @groovy.transform.PackageScope double intersectionX;

    @groovy.transform.PackageScope double intersectionY;

    @groovy.transform.PackageScope boolean hasViewRay;

    public void setViewRay(final double x, final double y, final double z, final double dx, final double dy, final double dz) {
        final double length = Math.sqrt(dx * dx + dy * dy + dz * dz);
        if (!(length > 0) || !Double.isFinite(length)) {
            throw new IllegalArgumentException('Invalid view direction');
        }
        this.@rayX = x;
        this.@rayY = y;
        this.@rayZ = z;
        this.@rayDX = dx / length;
        this.@rayDY = dy / length;
        this.@rayDZ = dz / length;
        this.@hasViewRay = true;
    }

    @groovy.transform.PackageScope double cameraPitch;

    @groovy.transform.PackageScope double cameraYaw;

    @groovy.transform.PackageScope final GDRelativePointer relativePointer = new GDRelativePointer();

    public double timeScale = 1;

    @groovy.transform.PackageScope double dialogueDelta;

    public static class OrientationSource {
        public void update(final GDInstructionState state, final boolean listening) {
        }

    }

    public static volatile OrientationSource orientationSource = new OrientationSource();

    private volatile boolean orientationListening;

    private volatile boolean orientationAvailable;

    private volatile boolean orientationFromDevice;

    private volatile double alpha;

    private volatile double beta;

    private volatile double gamma;

    public void listenForOrientation(final boolean enabled) {
        this.@orientationListening = enabled;
        if (!enabled) {
            this.@orientationAvailable = false;
            this.@orientationFromDevice = false;
            this.@alpha = 0;
            this.@beta = 0;
            this.@gamma = 0;
        }
    }

    public boolean orientationActive() {
        return this.orientationListening && this.orientationAvailable;
    }

    // A platform listener supplies the three DeviceOrientation angles in degrees.
    public void orientationSample(final double heading, final double pitch, final double roll) {
        if (!this.orientationListening || !Double.isFinite(heading) || !Double.isFinite(pitch) || !Double.isFinite(roll)) {
            return;
        }
        this.@orientationFromDevice = true;
        this.@alpha = ((heading % 360) + 360) % 360;
        this.@beta = pitch;
        this.@gamma = roll;
        this.@orientationAvailable = true;
    }

    // Until the host delivers a sensor sample, allow keyboard tilt and compass input.
    private void keyboardOrientation(final long elapsed) {
        if (!this.orientationListening || this.orientationFromDevice) {
            return;
        }
        final int spin = (this.held('E') ? 1 : 0) - (this.held('Q') ? 1 : 0);
        final int roll = (this.held('Right') ? 1 : 0) - (this.held('Left') ? 1 : 0);
        final int pitch = (this.held('Down') ? 1 : 0) - (this.held('Up') ? 1 : 0);
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.@orientationAvailable = true;
        }
        this.@alpha = (this.alpha + 360 + spin * Math.min(100L, elapsed) * 0.12d) % 360;
        this.@beta = 20 * pitch;
        this.@gamma = 20 * roll;
    }

    @groovy.transform.PackageScope double orientationAlpha() {
        return this.alpha;
    }

    @groovy.transform.PackageScope double orientationBeta() {
        return this.beta;
    }

    @groovy.transform.PackageScope double orientationGamma() {
        return this.gamma;
    }

    @groovy.transform.PackageScope final GDSceneSave saves = new GDSceneSave();

    public final GDFlock flock = new GDFlock();

    public final GDDeviceVibration vibration = new GDDeviceVibration();

    private volatile long sceneMillis;

    private static final class ObjectTimer {
        @groovy.transform.PackageScope long start;

        @groovy.transform.PackageScope long pausedAt = -1;

        ObjectTimer(final long now) {
            this.@start = now;
        }

        @groovy.transform.PackageScope long elapsed(final long now) {
            return (this.pausedAt < 0 ? now : this.pausedAt) - this.start;
        }

    }

    private final WeakHashMap<GDObject, HashMap<String, ObjectTimer>> objectTimers = new WeakHashMap<>();

    private ObjectTimer objectTimer(final GDGameLayer layer, final String name) {
        if (!this.objectTimers.containsKey(layer.@gdObject)) {
            this.objectTimers.put(layer.@gdObject, new HashMap<String, ObjectTimer>());
        }
        final HashMap<String, ObjectTimer> clocks = this.objectTimers.get(layer.@gdObject);
        if (!clocks.containsKey(name)) {
            clocks.put(name, new ObjectTimer(this.sceneMillis));
        }
        return clocks.get(name);
    }

    @groovy.transform.PackageScope void resetObjectTimer(final GDGameLayer layer, final String name) {
        final ObjectTimer clock = this.objectTimer(layer, name);
        clock.@start = this.sceneMillis;
        if (clock.@pausedAt >= 0) {
            clock.@pausedAt = clock.@start;
        }
    }

    @groovy.transform.PackageScope void pauseObjectTimer(final GDGameLayer layer, final String name, final boolean paused) {
        final ObjectTimer clock = this.objectTimer(layer, name);
        if (paused && clock.@pausedAt < 0) {
            clock.@pausedAt = this.sceneMillis;
        } else if (!paused && clock.@pausedAt >= 0) {
            clock.@start += this.sceneMillis - clock.@pausedAt;
            clock.@pausedAt = -1;
        }
    }

    private boolean hasObjectTimer(final GDGameLayer layer, final String name) {
        return this.objectTimers.containsKey(layer.@gdObject) && this.objectTimers.get(layer.@gdObject).containsKey(name);
    }

    @groovy.transform.PackageScope boolean objectTimerPaused(final GDGameLayer layer, final String name) {
        return this.hasObjectTimer(layer, name) && this.objectTimers.get(layer.@gdObject).get(name).@pausedAt >= 0;
    }

    @groovy.transform.PackageScope boolean objectTimerReached(final GDGameLayer layer, final String name, final double seconds) {
        // The legacy condition creates a missing timer and reports false on that first check.
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name);
            return false;
        }
        return this.objectSeconds(layer, name) >= seconds;
    }

    @groovy.transform.PackageScope double readObjectTimer(final GDGameLayer layer, final String name) {
        return this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0;
    }

    @groovy.transform.PackageScope void removeObjectTimer(final GDGameLayer layer, final String name) {
        if (this.objectTimers.containsKey(layer.@gdObject)) {
            this.objectTimers.get(layer.@gdObject).remove(name);
        }
    }

    @groovy.transform.PackageScope double objectSeconds(final GDGameLayer layer, final String name) {
        return this.objectTimer(layer, name).elapsed(this.sceneMillis) * 0.001d;
    }

    @groovy.transform.PackageScope final GDPositionTweens tweens = new GDPositionTweens();

    @groovy.transform.PackageScope long sceneTime() {
        return this.sceneMillis;
    }

    private long cursorSampleFrame = -1;

    private long lastCursorMotion;

    private int cursorX;

    private int cursorY;

    private boolean movedCursor;

    @groovy.transform.PackageScope boolean cursorMoving(final int x, final int y) {
        if (this.cursorSampleFrame != this.frameIndex) {
            this.@cursorSampleFrame = this.frameIndex;
            this.@movedCursor = this.cursorX != x || this.cursorY != y;
            this.@cursorX = x;
            this.@cursorY = y;
            if (this.movedCursor) {
                this.@lastCursorMotion = this.sceneMillis;
            }
        }
        return this.movedCursor;
    }

    @groovy.transform.PackageScope boolean cursorStill(final int x, final int y, final double seconds) {
        return !this.cursorMoving(x, y) && this.sceneMillis - this.lastCursorMotion >= seconds * 1000;
    }

    private final ArrayList<DeferredCall> deferred = new ArrayList<>();

    private static final class DeferredCall {
        @groovy.transform.PackageScope final long due;

        @groovy.transform.PackageScope final Runnable action;

        DeferredCall(final long due, final Runnable action) {
            this.@due = due;
            this.@action = action;
        }

    }

    /** Resume after elapsed scene time, excluding pauses and respecting the scene scale. */
    public synchronized void afterSeconds(final double seconds, final Runnable action) {
        this.deferred.add(new DeferredCall(this.sceneMillis + Math.max(0L, Math.round(seconds * 1000)), action));
    }

    public void afterSeconds(final double seconds, final GDNode action) {
        this.afterSeconds(seconds, new Runnable() {
                @Override
                public void run() {
                    try {
                        action.process();
                    } catch (final Exception failure) {
                        throw new IllegalStateException(failure);
                    }
                }

            });
    }

    private void resumeDueCalls() {
        final ArrayList<DeferredCall> ready;
        synchronized (this) {
            if (this.deferred.isEmpty()) {
                return;
            }
            ready = new ArrayList<>();
            for (int i = 0; i < this.deferred.size(); ) {
                if (this.deferred.get(i).@due <= this.sceneMillis) {
                    ready.add(this.deferred.remove(i));
                } else {
                    i++;
                }
            }
        }
        for (final DeferredCall call : ready) {
            call.@action.run();
        }
    }

    private final HashMap<String, Long> timerStarts = new HashMap<>();

    private final HashMap<String, Long> pausedTimers = new HashMap<>();

    @groovy.transform.PackageScope void removeTimer(final String timer) {
        this.timerStarts.remove(timer);
        this.pausedTimers.remove(timer);
    }

    @groovy.transform.PackageScope boolean timerPaused(final String timer) {
        return this.pausedTimers.containsKey(timer);
    }

    @groovy.transform.PackageScope void pauseTimer(final String timer, final boolean paused) {
        if (paused) {
            this.pausedTimers.putIfAbsent(timer, this.sceneMillis);
        } else if (this.pausedTimers.containsKey(timer)) {
            final long duration = this.sceneMillis - this.pausedTimers.remove(timer);
            this.timerStarts.put(timer, this.timerStarts.getOrDefault(timer, 0L) + duration);
        }
    }

    public void resetTimer(final String timer) {
        this.pausedTimers.remove(timer);
        this.timerStarts.put(timer, this.sceneMillis);
    }

    @groovy.transform.PackageScope boolean repeatEvery(final String timer, final double interval) {
        this.timerStarts.putIfAbsent(timer, this.sceneMillis);
        if (this.timerSeconds(timer) < interval) {
            return false;
        }
        this.resetTimer(timer);
        return true;
    }

    @groovy.transform.PackageScope double timerSeconds(final String timer) {
        return (this.pausedTimers.getOrDefault(timer, this.sceneMillis) - this.timerStarts.getOrDefault(timer, 0L)) * 0.001d;
    }

    private double sceneRemainder;

    private final HashMap<String, Double> layerRemainders = new HashMap<>();

    private final HashMap<String, Long> layerDeltas = new HashMap<>();

    // Compute once per tick so every object on a layer advances by the same amount.
    private final ArrayDeque<Long> frameTimes = new ArrayDeque<>();

    private double framesPerSecond;

    public void recordFrame(final long now) {
        if (!this.frameTimes.isEmpty() && now < this.frameTimes.getLast()) {
            this.frameTimes.clear();
        }
        final long duration = this.frameTimes.isEmpty() ? 0 : now - this.frameTimes.getFirst();
        if (duration > 0) {
            this.@framesPerSecond = this.frameTimes.size() * 1000.0d / duration;
        }
        while (!this.frameTimes.isEmpty() && this.frameTimes.getFirst() < now - 1000) {
            this.frameTimes.removeFirst();
        }
        this.frameTimes.addLast(now);
    }

    @groovy.transform.PackageScope double frameRate() {
        return this.framesPerSecond;
    }

    public void showFrameRate(final BasicArrayList labels, final String prefix, final int decimals) throws Exception {
        final double factor = Math.pow(10, Math.max(0, decimals));
        final double rounded = Math.round(this.framesPerSecond * factor) / factor;
        String value = decimals <= 0 ? Long.toString(((long) rounded)) : Double.toString(rounded);
        if (decimals > 0 && value.indexOf(((int) ('.' as char))) >= 0) {
            while (value.length() - value.indexOf(((int) ('.' as char))) - 1 < decimals) {
                value += '0';
            }
        }
        final String text = prefix + value;
        for (int i = 0; i < labels.size(); i++) {
            final GDGameLayer label = ((GDGameLayer) labels.get(i));
            if (!text.equals(label.Text())) {
                label.setText(text);
            }
        }
    }

    private long frameIndex;

    public long frameIndex() {
        return this.frameIndex;
    }

    public long beginFrame(final long elapsed) {
        return this.beginFrame(elapsed, 0);
    }

    public long beginFrame(final long elapsed, final int minimumFPS) {
        this.frameIndex++;
        this.@dialogueDelta = Math.max(0, Math.min(elapsed, 100)) / 1000.0d;
        for (final GDGameLayer control : this.viewControls) {
            control.@viewControl.beginFrame();
        }
        this.@sampled = false;
        this.layerDeltas.clear();
        // Match GDevelop's time manager before applying scene and layer scales.
        final double bounded = minimumFPS > 0 ? Math.min(elapsed, 1000.0d / minimumFPS) : elapsed;
        final double scaled = bounded * this.timeScale + this.sceneRemainder;
        final long delta = ((long) scaled);
        this.@sceneRemainder = scaled - delta;
        this.@sceneMillis += delta;
        this.vibration.advance(elapsed);
        GDInstructionState.orientationSource.update(this, this.orientationListening);
        this.keyboardOrientation(elapsed);
        return delta;
    }

    public long layerDelta(final String layer, final long elapsed) {
        if (!this.layerTimeScale.containsKey(layer)) {
            return elapsed;
        }
        if (!this.layerDeltas.containsKey(layer)) {
            final double scaled = elapsed * this.layerTimeScale.get(layer) + this.layerRemainders.getOrDefault(layer, 0.0d);
            final long delta = ((long) scaled);
            this.layerRemainders.put(layer, scaled - delta);
            this.layerDeltas.put(layer, delta);
        }
        return this.layerDeltas.get(layer);
    }

    private int generation;

    public void open() {
        GDPointer.getInstance().watchButtons();
        this.@sceneStarted = !this.opened;
        this.@resumed = this.opened;
        this.@opened = true;
    }

    public final GDLightMap lights = new GDLightMap();

    public final GDTopDownMotion topDown = new GDTopDownMotion();

    @groovy.transform.PackageScope final GDRoomCamera roomCamera = new GDRoomCamera();

    @groovy.transform.PackageScope final GDRtsSelection unitSelection = new GDRtsSelection();

    @groovy.transform.PackageScope final HashMap<String, Double> sliderNumbers = new HashMap<>();

    public final GDPathMotion paths = new GDPathMotion();

    public final GDPathMotion navigation = new GDPathMotion();

    private final WeakHashMap<GDGameLayer, HashMap<String, GDFlash>> flashes = new WeakHashMap<>();

    @groovy.transform.PackageScope GDFlash flash(final GDGameLayer layer, final String behavior, final String kind, final double period) {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, new HashMap<>());
        }
        final HashMap<String, GDFlash> group = this.flashes.get(layer);
        if (!group.containsKey(behavior)) {
            group.put(behavior, new GDFlash(kind, period));
        }
        return group.get(behavior);
    }

    public void updateFlash(final GDGameLayer layer, final String behavior, final String kind, final double period, final long delta) throws Exception {
        this.flash(layer, behavior, kind, period).step(layer, this, delta);
    }

    public String[] childKeys(final GDSceneGlobals scene, final String path) throws Exception {
        return this.variables.childKeys(scene, path);
    }

    public boolean bindNestedChild(final GDSceneGlobals scene, final String path, final String key, final String keyVariable, final String valueVariable) throws Exception {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable);
    }

    public String[] structureKeys(final Object structure, final String[] declared) throws Exception {
        return this.variables.structureKeys(structure, declared);
    }

    public int childCount(final GDSceneGlobals scene, final String name) throws Exception {
        return this.variables.count(scene, name);
    }

    public boolean bindArrayChild(final GDSceneGlobals scene, final String name, final int index, final String keyVariable, final String valueVariable) throws Exception {
        final Object children = this.variables.get(scene, name);
        final String key = Integer.toString(index);
        if (!this.variables.has(children, key)) {
            return false;
        }
        if (!keyVariable.isEmpty()) {
            this.variables.set(scene, keyVariable, index);
        }
        if (!valueVariable.isEmpty()) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key));
        }
        return true;
    }

    public boolean bindChild(final GDSceneGlobals scene, final Object structure, final String key, final String keyVariable, final String valueVariable) throws Exception {
        if (!this.variables.has(structure, key)) {
            return false;
        }
        this.variables.set(scene, keyVariable, key);
        this.variables.set(scene, valueVariable, this.variables.get(structure, key));
        return true;
    }

    public final GDPlatformMotion platforms = new GDPlatformMotion();

    public final GDHedgehogMotion hedgehog = new GDHedgehogMotion();

    private final ArrayList<GDPhysicsWorld> worlds = new ArrayList<>(1);

    @groovy.transform.PackageScope boolean hasPhysics() {
        return !this.worlds.isEmpty();
    }

    private final WeakHashMap<GDGameLayer, GDJointConnector> jointConnectors = new WeakHashMap<>();

    private int externalX;

    private int externalY;

    public GDJointConnector jointConnector(final GDGameLayer marker) {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, new GDJointConnector());
        }
        return this.jointConnectors.get(marker);
    }

    public void placeExternalLayout(final GDSceneGlobals scene, final GDGlobals game, final GDNode layout, final String x, final String y) throws Exception {
        final int priorX = this.externalX;
        final int priorY = this.externalY;
        try {
            this.@externalX = ((int) Math.round(this.readDecimal(scene, game, x)));
            this.@externalY = ((int) Math.round(this.readDecimal(scene, game, y)));
            layout.process();
        } finally {
            this.@externalX = priorX;
            this.@externalY = priorY;
        }
    }

    public void offsetExternalObject(final GDObject anyType) {
        anyType.setX(anyType.X() + this.externalX);
        anyType.setY(anyType.Y() + this.externalY);
    }

    public GDPhysicsWorld physics() {
        if (this.worlds.isEmpty()) {
            this.worlds.add(new GDPhysicsWorld());
        }
        return this.worlds.get(0);
    }

    @groovy.transform.PackageScope static final int NO_PHYSICS_POINTER = Integer.MIN_VALUE;

    // Bodies remain in world space even when the camera follows a different layer.
    private double physicsCoordinate(final GDGameLayer layer, final GPoint point, final boolean horizontal) {
        final int pixel = horizontal ? point.getX() : point.getY();
        final int origin = horizontal ? layer.@viewOriginX : layer.@viewOriginY;
        if (layer.@viewZoom == 1.0d) {
            return origin + pixel;
        }
        final GDUtil util = GDUtil.getInstance();
        final double center = (horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight()) * 0.5d;
        return origin + center + (pixel - center) / layer.@viewZoom;
    }

    @groovy.transform.PackageScope int physicsPress(final GDGameLayer layer) {
        for (final Integer id : this.touchStarts) {
            if (!this.touchPoints.containsKey(id)) {
                continue;
            }
            final GPoint start = this.pressedPoints.get(id);
            final int x = ((int) Math.round(this.physicsCoordinate(layer, start, true)));
            final int y = ((int) Math.round(this.physicsCoordinate(layer, start, false)));
            if (this.inside(layer, x, y)) {
                return id;
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER;
    }

    @groovy.transform.PackageScope boolean physicsHeld(final int id) {
        return this.touchPoints.containsKey(id);
    }

    @groovy.transform.PackageScope double physicsPointer(final GDGameLayer layer, final int id, final boolean start, final boolean horizontal) {
        return this.physicsCoordinate(layer, start ? this.pressedPoints.get(id) : this.touchPoints.get(id), horizontal);
    }

    public boolean pointerReleased(final String button) {
        final int code = 'Right'.equalsIgnoreCase(button) ? 3 : 'Middle'.equalsIgnoreCase(button) ? 2 : 1;
        return this.hasTouchEnded() && this.pressedButton == code;
    }

    private static double followAxis(final double current, final double desired, final double rate, final long elapsed) {
        final double speed = Math.max(0, Math.min(1, rate));
        return desired + (current - desired) * Math.pow(1 - speed, elapsed * 0.001d);
    }

    private final HashMap<String, GDWorldImage[]> worldImages = new HashMap<>();

    public GDWorldImage[] worldImage(final String resource) throws Exception {
        if (!this.worldImages.containsKey(resource)) {
            this.worldImages.put(resource, new GDWorldImage[] {new GDWorldImage(resource)});
        }
        return this.worldImages.get(resource);
    }

    public void spriteEffect(final GDGameLayer layer, final String resource, final String name, final String type, final double size, final String color) throws Exception {
        final GDWorldImage[] base = this.worldImage(resource);
        if (!Boolean.parseBoolean(this.effects(layer).getOrDefault(name, 'false'))) {
            layer.@worldImage = base;
            return;
        }
        final String key = resource + '/' + type + '/' + size + '/' + color;
        if (!this.worldImages.containsKey(key)) {
            this.worldImages.put(key, new GDWorldImage[] {base[0].filter(type, ((int) Math.round(size)), GDInstruction.tintColor(color))});
        }
        layer.@worldImage = this.worldImages.get(key);
    }

    private final HashMap<String, double[]> followedViews = new HashMap<>();

    private final HashMap<String, int[]> followLimits = new HashMap<>();

    @groovy.transform.PackageScope void limitFollow(final String layer, final int left, final int top, final int right, final int bottom, final int width, final int height) {
        if (!this.followLimits.containsKey(layer)) {
            this.followLimits.put(layer, new int[7]);
        }
        final int[] limits = this.followLimits.get(layer);
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = ((int) this.frameIndex);
    }

    @groovy.transform.PackageScope int projectedOrigin(final String layer, final boolean horizontal) {
        if (!this.followedViews.containsKey(layer)) {
            return 0;
        }
        return horizontal ? this.cameraLeft(layer) : this.cameraTop(layer);
    }

    public void follow(final BasicArrayList layers, final int halfWidth, final int halfHeight, final long elapsed, final boolean horizontal, final boolean vertical, final double offsetX, final double offsetY, final double left, final double right, final double up, final double down) throws Exception {
        if (layers.size() == 0) {
            return;
        }
        final GDGameLayer target = ((GDGameLayer) layers.get(0));
        final String name = target.@gdObject.@gdLayerName;
        final double x = horizontal ? target.@gdObject.CenterX() + offsetX - halfWidth : 0;
        final double y = vertical ? target.@gdObject.CenterY() + offsetY - halfHeight : 0;
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new double[] {x, y});
        }
        final double[] view = this.followedViews.get(name);
        view[0] = GDInstructionState.followAxis(view[0], x, view[0] > x ? left : right, elapsed);
        view[1] = GDInstructionState.followAxis(view[1], y, view[1] > y ? up : down, elapsed);
        // Follow runs after ordinary events. Keep any clamp issued this frame in effect.
        if (this.followLimits.containsKey(name) && this.followLimits.get(name)[6] == ((int) this.frameIndex)) {
            final int[] limits = this.followLimits.get(name);
            view[0] = GDInstruction.clamp(((int) Math.round(view[0])), limits[0], limits[2], limits[4]);
            view[1] = GDInstruction.clamp(((int) Math.round(view[1])), limits[1], limits[3], limits[5]);
        }
        this.projectView(name, ((int) Math.round(view[0])), ((int) Math.round(view[1])));
    }

    @groovy.transform.PackageScope void easeView(final String name, final double left, final double top, final double targetZoom, final double ratio) {
        this.@groupCamera = true;
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new double[] {this.cameraLeft(name), this.cameraTop(name)});
        }
        final double[] view = this.followedViews.get(name);
        view[0] += (left - view[0]) * ratio;
        view[1] += (top - view[1]) * ratio;
        this.projectView(name, ((int) Math.round(view[0])), ((int) Math.round(view[1])));
        final double zoom = this.cameraZoom(name);
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio);
    }

    @groovy.transform.PackageScope void centerWorldView(final String name, final int x, final int y) {
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new double[2]);
        }
        final double[] view = this.followedViews.get(name);
        view[0] = x;
        view[1] = y;
        this.projectView(name, x, y);
    }

    private void projectView(final String name, final int originX, final int originY) {
        this.cameraX.put(name, originX);
        this.cameraY.put(name, originY);
        // Keep the bodies in physics world coordinates. Only offset their rendering.
        for (int index = 0; index < this.layerManager.getSize(); index++) {
            if (this.layerManager.getLayerAt(index) instanceof GDGameLayer) {
                final GDGameLayer item = ((GDGameLayer) this.layerManager.getLayerAt(index));
                if (name.equals(item.@gdObject.@gdLayerName)) {
                    item.@viewOriginX = originX;
                    item.@viewOriginY = originY;
                    if (this.dungeonLayers.contains(name)) {
                        item.@viewZoom = this.cameraZoom(name);
                    }
                }
            }
        }
    }

    public void reset() {
        // A scene restart separates consecutive evaluations of shared Once nodes.
        this.frameIndex++;
        this.touchSticks.clear();
        this.@initialDepthChecked = false;
        this.@initialDepthPending = false;
        this.@selectorStart = -1;
        this.quests.reset();
        this.orbits.clear();
        this.sceneFractions.clear();
        this.attachments.clear();
        this.oscillations.clear();
        this.objectSwipe.@enabled = false;
        this.objectSwipe.@active = false;
        this.objectSwipe.@endFrame = -1;
        this.attracted.clear();
        this.swipe.@enabled = false;
        this.swipe.@active = false;
        this.swipe.@endFrame = -1;
        this.swipe.@start = 0;
        this.swipe.@end = 0;
        this.swipe.@x = ((int) (this.swipe.@lastX = 0));
        this.swipe.@y = ((int) (this.swipe.@lastY = 0));
        this.swipe.@layer = '';
        this.@groupCamera = false;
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
        this.@cameraPitch = 0;
        this.@cameraYaw = 0;
        this.@hasViewRay = false;
        this.switches.clear();
        this.previousSwitches.clear();
        this.@selectedTool = 'None';
        this.shadows.clear();
        this.panelControls.reset();
        this.joystickPads.clear();
        this.stickAngles.clear();
        this.eventForces.reset();
        this.sliderValues.clear();
        this.sliderMaximum.clear();
        this.controlPointers.clear();
        this.viewControls.clear();
        this.@sampled = false;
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
        this.@opened = false;
        this.@resumed = false;
        this.@touchStarted = false;
        this.touchStarts.clear();
        this.touchEnds.clear();
        this.dropped.clear();
        this.eventNumbers.clear();
        this.clickStarts.clear();
        this.clickEnds.clear();
        this.@clickedObject = '';
        this.@timeScale = 1;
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
        this.@sceneStarted = false;
        for (final GDGameLayer layer : this.originalColors.keySet()) {
            layer.@gdObject.@basicColor = this.originalColors.get(layer);
            layer.setBasicColor(layer.@gdObject.@basicColor);
        }
        this.originalColors.clear();
        this.effects.clear();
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
        this.@sceneRemainder = 0;
        this.listenForOrientation(false);
        this.saves.clear();
        this.flock.clear();
        this.titleClicks.clear();
        this.vibration.stop();
        this.@sceneMillis = 0;
        this.jointConnectors.clear();
        this.@cursorSampleFrame = -1;
        this.@lastCursorMotion = 0;
        this.@cursorX = 0;
        this.@cursorY = 0;
        this.frameTimes.clear();
        this.@framesPerSecond = 0;
        synchronized (this) {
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

    private int lastPressedCode;

    private boolean keySeen;

    private int polledLetters;

    @groovy.transform.PackageScope int polledLetterMask() {
        return this.polledLetters;
    }

    @groovy.transform.PackageScope String lastPressedKey() {
        // A remapping screen needs the next letter even if no action is bound to it yet.
        this.@polledLetters = (1 << 26) - 1;
        if (!this.keySeen) {
            return '';
        }
        // Game actions use control codes that SWT would otherwise display as control characters.
        if (this.lastPressedCode == Canvas.UP) {
            return 'Up';
        }
        if (this.lastPressedCode == Canvas.DOWN) {
            return 'Down';
        }
        if (this.lastPressedCode == Canvas.LEFT) {
            return 'Left';
        }
        if (this.lastPressedCode == Canvas.RIGHT) {
            return 'Right';
        }
        if (this.lastPressedCode == 32) {
            return 'Space';
        }
        if (ABToGBUtil.getInstance().@abCanvas != null) {
            try {
                return ABToGBUtil.getInstance().@abCanvas.getKeyName(this.lastPressedCode);
            } catch (final Exception unmapped) {
            }
        }
        return String.valueOf(((char) this.lastPressedCode));
    }

    private final HashMap<Integer, String> controllerNames = new HashMap<>();

    private final HashMap<Integer, HashMap<String, String>> controllerButtons = new HashMap<>();

    private final HashMap<Integer, Integer> lastButtonIds = new HashMap<>();

    public void gamepadButtonState(final int player, final String controller, final String layout, final String button, final int id, final boolean held) {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id);
        } else if (this.controllerDown.containsKey(player) && this.controllerDown.get(player).remove(id)) {
            this.releasedControllers.add(player);
            this.heldButtons.get(player).remove(button);
            if (!this.controllerReleases.containsKey(player)) {
                this.controllerReleases.put(player, new HashSet<>());
            }
            this.controllerReleases.get(player).add(button);
        }
    }

    @groovy.transform.PackageScope int gamepadCount() {
        return this.controllerNames.size();
    }

    @groovy.transform.PackageScope boolean buttonHeld(final int player, final String button) {
        return this.heldButtons.containsKey(player) && (button.isEmpty() ? !this.heldButtons.get(player).isEmpty() : this.heldButtons.get(player).contains(button));
    }

    @groovy.transform.PackageScope boolean buttonReleased(final int player, final String button) {
        return this.controllerReleases.containsKey(player) && this.controllerReleases.get(player).contains(button);
    }

    @groovy.transform.PackageScope double stick(final int player, final String name, final boolean angle) {
        final double x = this.axisValue(player, name, 'Horizontal');
        final double y = this.axisValue(player, name, 'Vertical');
        return angle ? Math.toDegrees(Math.atan2(y, x)) : Math.min(1, Math.sqrt(x * x + y * y));
    }

    @groovy.transform.PackageScope boolean anyGamepadButtonReleased(final int player) {
        return this.releasedControllers.contains(player);
    }

    @groovy.transform.PackageScope boolean gamepadJustPressed(final int player, final String button) {
        return this.controllerPresses.containsKey(player) && this.controllerPresses.get(player).contains(button);
    }

    private final HashMap<Integer, float[]> stickPositions = new HashMap<>();

    public void gamepadButton(final int player, final String controller, final String layout, final String button, final int id) {
        this.gamepadButton(player, controller, layout, button);
        this.lastButtonIds.put(player, id);
        if (!this.controllerDown.containsKey(player)) {
            this.controllerDown.put(player, new HashSet<>());
        }
        if (this.controllerDown.get(player).add(id)) {
            if (!this.heldButtons.containsKey(player)) {
                this.heldButtons.put(player, new HashSet<>());
            }
            this.heldButtons.get(player).add(button);
            if (!this.controllerPresses.containsKey(player)) {
                this.controllerPresses.put(player, new HashSet<>());
            }
            this.controllerPresses.get(player).add(button);
        }
    }

    @groovy.transform.PackageScope int lastButtonId(final int player) {
        return this.lastButtonIds.getOrDefault(player, -1);
    }

    public void gamepadStick(final int player, final String controller, final boolean right, final float x, final float y) {
        this.controllerNames.put(player, controller);
        if (!this.stickPositions.containsKey(player)) {
            this.stickPositions.put(player, new float[4]);
        }
        final float[] axes = this.stickPositions.get(player);
        final int index = right ? 2 : 0;
        axes[index] = Math.max(-1, Math.min(1, x));
        axes[index + 1] = Math.max(-1, Math.min(1, y));
    }

    @groovy.transform.PackageScope float axisValue(final int player, final String stick, final String direction) {
        if (!this.stickPositions.containsKey(player)) {
            return 0;
        }
        final float[] axes = this.stickPositions.get(player);
        final int index = 'right'.equalsIgnoreCase(stick) ? 2 : 0;
        if ('horizontal'.equalsIgnoreCase(direction)) {
            return axes[index];
        }
        if ('vertical'.equalsIgnoreCase(direction)) {
            return axes[index + 1];
        }
        if ('left'.equalsIgnoreCase(direction)) {
            return Math.max(0, -axes[index]);
        }
        if ('right'.equalsIgnoreCase(direction)) {
            return Math.max(0, axes[index]);
        }
        if ('up'.equalsIgnoreCase(direction)) {
            return Math.max(0, -axes[index + 1]);
        }
        if ('down'.equalsIgnoreCase(direction)) {
            return Math.max(0, axes[index + 1]);
        }
        return 0;
    }

    public void gamepadButton(final int player, final String controller, final String layout, final String button) {
        this.controllerNames.put(player, controller);
        if (!this.controllerButtons.containsKey(player)) {
            this.controllerButtons.put(player, new HashMap<>());
        }
        this.controllerButtons.get(player).put(layout, button);
    }

    public void disconnectGamepad(final int player) {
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

    @groovy.transform.PackageScope String gamepadType(final int player) {
        return this.controllerNames.getOrDefault(player, '');
    }

    @groovy.transform.PackageScope String lastGamepadButton(final int player, final String layout) {
        if (!this.controllerButtons.containsKey(player)) {
            return '';
        }
        return this.controllerButtons.get(player).getOrDefault(layout, '');
    }

    // Legacy TextEntry is invisible. A separate text object reads its String() expression.
    public void updateTextEntries(final BasicArrayList entries) {
        for (int index = 0; index < entries.size(); index++) {
            final GDGameLayer entry = ((GDGameLayer) entries.get(index));
            if (!entry.@textEntryActive) {
                entry.@textEntryActive = true;
                entry.@textEntryValue = '';
                continue;
            }
            for (final int code : this.pressed) {
                if (code == 8 && !entry.@textEntryValue.isEmpty()) {
                    entry.@textEntryValue = entry.@textEntryValue.substring(0, entry.@textEntryValue.length() - 1);
                } else if (code >= 32 && code <= 126) {
                    entry.@textEntryValue += ((char) code);
                }
            }
        }
    }

    public void key(final int code, final boolean held) {
        if (held) {
            if (this.down.add(code)) {
                this.pressed.add(code);
                this.@lastPressedCode = code;
                this.@keySeen = true;
            }
        } else {
            if (this.down.remove(code)) {
                this.released.add(code);
            }
        }
    }

    @groovy.transform.PackageScope boolean justPressed(final String name) {
        return this.hasKey(this.pressed, name);
    }

    @groovy.transform.PackageScope boolean held(final String name) {
        return this.hasKey(this.down, name);
    }

    @groovy.transform.PackageScope boolean anyKeyPressed() {
        return !this.down.isEmpty();
    }

    @groovy.transform.PackageScope boolean anyKeyReleased() {
        return !this.released.isEmpty();
    }

    @groovy.transform.PackageScope boolean justReleased(final String name) {
        return this.hasKey(this.released, name);
    }

    // Extensions may poll Space without generating a separate KeyPressed node.
    private boolean pollsSpace;

    private boolean pollsControl;

    @groovy.transform.PackageScope boolean pollsPhysicalKey(final int code) {
        return (code == 32 && this.pollsSpace) || (code == 17 && this.pollsControl);
    }

    private boolean hasKey(final HashSet<Integer> keys, final String name) {
        if (name.length() == 1) {
            final char letter = Character.toUpperCase(name.charAt(0));
            if (letter >= ('A' as char) && letter <= ('Z' as char)) {
                this.@polledLetters |= 1 << (((int) letter) - ((int) ('A' as char)));
            }
        }
        if ('Add'.equalsIgnoreCase(name)) {
            return keys.contains(107) || keys.contains(43);
        }
        if ('Subtract'.equalsIgnoreCase(name)) {
            return keys.contains(109) || keys.contains(45);
        }
        if ('LShift'.equalsIgnoreCase(name) || 'RShift'.equalsIgnoreCase(name)) {
            return keys.contains(16);
        }
        if ('LControl'.equalsIgnoreCase(name)) {
            this.@pollsControl = true;
            return keys.contains(17);
        }
        if ('Back'.equalsIgnoreCase(name) || 'Backspace'.equalsIgnoreCase(name)) {
            return keys.contains(8);
        }
        if (name.length() == 4 && name.startsWith('Num') && Character.isDigit(name.charAt(3))) {
            return keys.contains(((int) name.charAt(3)));
        }
        if (name.length() == 7 && name.startsWith('Numpad') && Character.isDigit(name.charAt(6))) {
            return keys.contains(((int) name.charAt(6)));
        }
        if ('Escape'.equalsIgnoreCase(name)) {
            return keys.contains(27);
        }
        if ('Delete'.equalsIgnoreCase(name)) {
            return keys.contains(127);
        }
        if ('Space'.equalsIgnoreCase(name)) {
            this.@pollsSpace = true;
            return keys.contains(32);
        }
        if ('Up'.equalsIgnoreCase(name)) {
            return keys.contains(Canvas.UP);
        }
        if ('Down'.equalsIgnoreCase(name)) {
            return keys.contains(Canvas.DOWN);
        }
        if ('Left'.equalsIgnoreCase(name)) {
            return keys.contains(Canvas.LEFT);
        }
        if ('Right'.equalsIgnoreCase(name)) {
            return keys.contains(Canvas.RIGHT);
        }
        if ('Return'.equalsIgnoreCase(name) || 'NumpadReturn'.equalsIgnoreCase(name) || 'Fire'.equalsIgnoreCase(name)) {
            return keys.contains(Canvas.KEY_NUM0);
        }
        for (final Integer code : keys) {
            if (name.length() == 1 && Character.toLowerCase(((char) code.intValue())) == Character.toLowerCase(name.charAt(0))) {
                return true;
            }
            // different letter through the canvas can initialize a device before one exists.
            if (name.length() == 1 && code >= 32 && code <= 126) {
                continue;
            }
            try {
                if (ABToGBUtil.getInstance().@abCanvas != null && name.equalsIgnoreCase(ABToGBUtil.getInstance().@abCanvas.getKeyName(code))) {
                    return true;
                }
            } catch (final Exception unmapped) {
            }
        }
        return false;
    }

    /** Return one foreground instance, preferring the most recent on equal Z. */
    @groovy.transform.PackageScope final HashMap<String, GDGameLayer> releasedGroups = new HashMap<>();

    // Create expressions. Restore both contexts even if a child deletes a target.
    private final ArrayDeque<LinkedPress> linkedPresses = new ArrayDeque<>();

    private static final class LinkedPress {
        private final GDGameLayer[] slots;

        private final int sourceSlot;

        private final int targetSlot;

        private final GDGameLayer previousSource;

        private final GDGameLayer previousTarget;

        private final HashMap<String, GDGameLayer> previousPicks;

        private LinkedPress(final GDGameLayer[] slots, final int sourceSlot, final int targetSlot, final HashMap<String, GDGameLayer> picks) {
            this.@slots = slots;
            this.@sourceSlot = sourceSlot;
            this.@targetSlot = targetSlot;
            this.@previousSource = slots[sourceSlot];
            this.@previousTarget = slots[targetSlot];
            this.@previousPicks = new HashMap<>(picks);
        }

    }

    public boolean beginLinkedPress(final GDSceneGlobals scene, final String sourceName, final String targetName, final int pointerId, final GDGameLayer[] slots, final int sourceSlot, final int targetSlot) throws Exception {
        if (!this.pressedPoints.containsKey(pointerId) || !this.touchPoints.containsKey(pointerId)) {
            return false;
        }
        final ArrayList<GDGameLayer> sources = new ArrayList<>();
        this.variables.collect(scene, sourceName, sources);
        final ArrayList<GDGameLayer> targets = new ArrayList<>();
        this.variables.collect(scene, targetName, targets);
        for (int index = sources.size() - 1; index >= 0; index--) {
            final GDGameLayer source = sources.get(index);
            if (source.isDestroyed() || !source.isVisible() || !source.@sceneLayerVisible || !this.inside(source, this.pressedPoints.get(pointerId)) || !this.inside(source, this.touchPoints.get(pointerId))) {
                continue;
            }
            for (final GDGameLayer target : targets) {
                if (target.isDestroyed() || !(source.@linkedGDGameLayerList.contains(target) || target.@linkedGDGameLayerList.contains(source))) {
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

    public void endLinkedPress() {
        final LinkedPress saved = this.linkedPresses.pop();
        saved.@slots[saved.@sourceSlot] = saved.@previousSource;
        saved.@slots[saved.@targetSlot] = saved.@previousTarget;
        this.releasedGroups.clear();
        this.releasedGroups.putAll(saved.@previousPicks);
    }

    public boolean pickPressedGroup(final GDSceneGlobals scene, final GDGlobals game, final String group, final String button) throws Exception {
        if (!this.pointerDown(button)) {
            return false;
        }
        for (final GPoint start : this.pressedPoints.values()) {
            if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                return true;
            }
        }
        return false;
    }

    public boolean pickGroupAt(final GDSceneGlobals scene, final GDGlobals game, final String group, final int x, final int y) throws Exception {
        final ArrayList<GDGameLayer> objects = new ArrayList<>();
        this.variables.collect(scene, group, objects);
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects);
        }
        final RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        for (int index = objects.size() - 1; index >= 0; index--) {
            final GDGameLayer anyType = objects.get(index);
            if (!anyType.isDestroyed() && this.layerVisible(anyType.@gdObject.@gdLayerName) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups.containsKey(group) || this.releasedGroups.get(group).getZP() < anyType.getZP())) {
                this.releasedGroups.put(group, anyType);
            }
        }
        return this.releasedGroups.containsKey(group);
    }

    public GDGameLayer groupPick(final String group) {
        return this.releasedGroups.get(group);
    }

    public void endGroupPick(final String group) {
        this.releasedGroups.remove(group);
    }

    public boolean deleteGroupPick(final String group) throws Exception {
        if (!this.releasedGroups.containsKey(group)) {
            return false;
        }
        final GDGameLayer picked = this.releasedGroups.get(group);
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true);
        }
        return true;
    }

    public int pickAt(final BasicArrayList layers, final int x, final int y) throws Exception {
        final RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        int selected = -1;
        int top = Integer.MIN_VALUE;
        for (int i = layers.size() - 1; i >= 0; i--) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (this.layerVisible(layer.@gdObject.@gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                selected = i;
                top = layer.getZP();
            }
        }
        return selected;
    }

    @groovy.transform.PackageScope final HashMap<Integer, GDGameLayer> nearestByNode = new HashMap<>();

    @groovy.transform.PackageScope final Random instanceRandom = new Random();

    private final HashMap<Integer, GDInstanceSelection> instancePicks = new HashMap<>();

    public GDGameLayer[] selectedLayers(final GDSceneGlobals scene, final String name, final int node) throws Exception {
        final ArrayList<GDGameLayer> layers = new ArrayList<>();
        this.variables.collect(scene, name, layers);
        this.picks(node).restrict(layers);
        return layers.toArray(new GDGameLayer[0]);
    }

    @groovy.transform.PackageScope GDInstanceSelection picks(final int node) {
        if (!this.instancePicks.containsKey(node)) {
            this.instancePicks.put(node, new GDInstanceSelection());
        }
        return this.instancePicks.get(node);
    }

    public boolean isPicked(final int node, final GDGameLayer layer) {
        return this.picks(node).includes(layer);
    }

    public GDGameLayer pickedLayer(final GDSceneGlobals scene, final String name, final int node) throws Exception {
        final ArrayList<GDGameLayer> candidates = new ArrayList<>();
        this.variables.collect(scene, name, candidates);
        for (final GDGameLayer layer : candidates) {
            if (this.isPicked(node, layer)) {
                return layer;
            }
        }
        throw new IllegalStateException('No selected instance of ' + name);
    }

    public void finishFrame() {
        this.cancelledDrags.clear();
        this.relativePointer.finishFrame();
        this.nearestByNode.clear();
        for (final GDInstanceSelection selection : this.instancePicks.values()) {
            selection.reset();
        }
        this.@touchStarted = false;
        this.touchStarts.clear();
        this.touchEnds.clear();
        this.dropped.clear();
        this.eventNumbers.clear();
        this.clickStarts.clear();
        this.clickEnds.clear();
        this.@clickedObject = '';
        this.@resumed = false;
        this.pressed.clear();
        this.released.clear();
        this.releasedControllers.clear();
        this.controllerPresses.clear();
        this.controllerReleases.clear();
        this.@sceneStarted = false;
    }

    public void setLoopIndex(final String key, final int index) {
        this.eventNumbers.put(key, ((double) index));
    }

    public int eventNumber(final String key) {
        return this.eventNumbers.getOrDefault(key, 0.0d).intValue();
    }

    public int structureNumber(final String array, final String index, final String key) {
        final String path = array + '[' + this.eventNumber(index) + '].' + key;
        return ((int) Double.parseDouble(this.structureStrings.getOrDefault(path, '0')));
    }

    public String readText(final GDSceneGlobals scene, final GDGlobals game, final String expression) throws Exception {
        return new GDInstructionOperands(scene, game).text(expression);
    }

    public int readColor(final GDSceneGlobals scene, final GDGlobals game, final String expression) throws Exception {
        return ((int) 0xff000000L) | GDRichText.rgb(this.readText(scene, game, expression));
    }

    public int readNumber(final GDSceneGlobals scene, final GDGlobals game, final String expression) throws Exception {
        return ((int) this.readDecimal(scene, game, expression));
    }

    public double readDecimal(final GDSceneGlobals scene, final GDGlobals game, final String expression) throws Exception {
        return new GDInstructionOperands(scene, game).number(expression);
    }

    public int repeatExtensionCount(final GDSceneGlobals scene, final GDGlobals game, final GDNode expression, final String argument) throws Exception {
        final GDInstructionOperands operands = new GDInstructionOperands(scene, game);
        final Object[] args = argument.isEmpty() ? new Object[1] : new Object[] {'', operands.number(argument)};
        expression.processExtensionParams(args, new int[args.length], new long[args.length], new float[args.length]);
        return (((Number) expression.getReturnValue())).intValue();
    }

    public int repeatCount(final GDSceneGlobals scene, final GDGlobals game, final String expression) throws Exception {
        return ((int) new GDInstructionOperands(scene, game).number(expression));
    }

    private final WeakHashMap<GDGameLayer, double[]> oscillations = new WeakHashMap<>();

    public void sineMotion(final BasicArrayList layers, final String behavior, final double x, final double y, final double horizontal, final double vertical, final double speedX, final double speedY, final double phaseX, final double phaseY, final long elapsed) throws Exception {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue;
            }
            if (!this.oscillations.containsKey(layer)) {
                final boolean initial = x == 0 && y == 0;
                this.oscillations.put(layer, new double[] {initial ? layer.@gdObject.X() : x, initial ? layer.@gdObject.Y() : y, phaseX, phaseY});
            }
            final double[] location = this.oscillations.get(layer);
            final int left = horizontal == 0 ? layer.@gdObject.X() : ((int) Math.round(location[0] + Math.cos(Math.toRadians(location[2])) * horizontal));
            final int top = vertical == 0 ? layer.@gdObject.Y() : ((int) Math.round(location[1] + Math.sin(Math.toRadians(location[3])) * vertical));
            layer.setPosition(left, top, layer.getZP());
            layer.updateGDObject(0);
            location[2] = (location[2] + speedX * elapsed * 0.001d) % 360;
            location[3] = (location[3] + speedY * elapsed * 0.001d) % 360;
        }
    }

    @groovy.transform.PackageScope boolean attached(final GDGameLayer child, final GDGameLayer base) throws Exception {
        return this.attachments.containsKey(child) && this.attachments.get(child).@base === base && !base.isDestroyed();
    }

    private static final class Attachment {
        @groovy.transform.PackageScope final GDGameLayer base;

        @groovy.transform.PackageScope final int dx;

        @groovy.transform.PackageScope final int dy;

        @groovy.transform.PackageScope final int start;

        @groovy.transform.PackageScope final int offset;

        @groovy.transform.PackageScope final float baseX;

        @groovy.transform.PackageScope final float baseY;

        @groovy.transform.PackageScope float lastX;

        @groovy.transform.PackageScope float lastY;

        Attachment(final GDGameLayer child, final GDGameLayer base) {
            this.@base = base;
            this.@start = base.@gdObject.Angle();
            this.@baseX = Math.max(0.0001f, Math.abs(base.@gdObject.@scaleX));
            this.@baseY = Math.max(0.0001f, Math.abs(base.@gdObject.@scaleY));
            this.@lastX = this.baseX;
            this.@lastY = this.baseY;
            this.@offset = child.@gdObject.Angle() - this.start;
            this.@dx = child.@gdObject.CenterX() - base.@gdObject.CenterX();
            this.@dy = child.@gdObject.CenterY() - base.@gdObject.CenterY();
        }

        @groovy.transform.PackageScope void apply(final GDGameLayer child) throws Exception {
            final int angle = this.base.@gdObject.Angle();
            final double radians = Math.toRadians(angle - this.start);
            final double cos = Math.cos(radians);
            final double sin = Math.sin(radians);
            final float sx = Math.max(0.0001f, Math.abs(this.base.@gdObject.@scaleX));
            final float sy = Math.max(0.0001f, Math.abs(this.base.@gdObject.@scaleY));
            final double dx = ((float) (((float) (this.dx * sx)) / this.baseX));
            final double dy = ((float) (((float) (this.dy * sy)) / this.baseY));
            if (sx != this.lastX || sy != this.lastY) {
                child.@gdObject.@scaleX = ((float) (child.@gdObject.@scaleX * ((float) (sx / this.lastX))));
                child.@gdObject.@scaleY = ((float) (child.@gdObject.@scaleY * ((float) (sy / this.lastY))));
                child.updateSize();
                this.@lastX = sx;
                this.@lastY = sy;
            }
            child.setPosition(this.base.@gdObject.CenterX() + ((int) Math.round(dx * cos - dy * sin)) - Math.divideExact(child.@gdObject.@width, 2), this.base.@gdObject.CenterY() + ((int) Math.round(dx * sin + dy * cos)) - Math.divideExact(child.@gdObject.@height, 2), child.getZP());
            child.@gdObject.setAngle(((short) (angle + this.offset)), child);
            child.updateGDObject(0);
        }

    }

    private final WeakHashMap<GDGameLayer, Attachment> attachments = new WeakHashMap<>();

    @groovy.transform.PackageScope void stick(final GDGameLayer child, final GDGameLayer base) {
        if (child !== base) {
            this.attachments.put(child, new Attachment(child, base));
        }
    }

    @groovy.transform.PackageScope void unstick(final GDGameLayer child) {
        this.attachments.remove(child);
    }

    public void updateAttachments() throws Exception {
        if (!this.attachments.isEmpty()) {
            for (final GDGameLayer child : this.attachments.keySet()) {
                final Attachment attachment = this.attachments.get(child);
                if (!child.isDestroyed() && !attachment.@base.isDestroyed()) {
                    attachment.apply(child);
                }
            }
        }
    }

    // Scene placements use separate numeric bands for layers. Events see logical Z values.
    private final HashMap<String, Integer> depthOffsets = new HashMap<>();

    private final HashMap<String, Integer> creationDepths = new HashMap<>();

    public void registerPlacementDepth(final GDObject anyType, final int logicalDepth, final boolean zeroDefault) {
        final String layer = anyType.@gdLayerName;
        final int offset = anyType.@zOrder - logicalDepth;
        anyType.@placementDepthBase = offset;
        this.depthOffsets.put(layer, offset);
        final int next = zeroDefault ? offset : anyType.@zOrder == Integer.MAX_VALUE ? Integer.MAX_VALUE : anyType.@zOrder + 1;
        if (!this.creationDepths.containsKey(layer) || next > this.creationDepths.get(layer)) {
            this.creationDepths.put(layer, next);
        }
    }

    public int layerDepthOffset(final String layer) {
        return this.depthOffsets.getOrDefault(layer, layer.isEmpty() ? 200 : 0);
    }

    @groovy.transform.PackageScope int creationDepth(final String layer) {
        return this.creationDepths.getOrDefault(layer, this.layerDepthOffset(layer));
    }

    private boolean initialDepthPending;

    private boolean initialDepthChecked;

    public void sortByY(final GDGameLayer layer) throws Exception {
        final int depth = layer.@gdObject.@placementDepthBase + layer.getYP();
        if (depth != layer.getZP()) {
            layer.@gdObject.@zOrder = depth;
            layer.setPosition(layer.getXP(), layer.getYP(), depth);
            this.updateDepth(layer);
        }
    }

    @groovy.transform.PackageScope void updateDepth(final GDGameLayer layer) throws Exception {
        if (!this.initialDepthChecked) {
            this.@initialDepthPending = true;
        }
        this.layerManager.update(layer);
    }

    // LayerManager.update inserts into a sorted list, so restore its ordering once at the next tick.
    private void initializeDepthOrder() throws Exception {
        final int count = this.layerManager.getSize();
        if (count == 0) {
            return;
        }
        int previous = Integer.MAX_VALUE;
        for (int i = 0; i < count; i++) {
            if (this.layerManager.getLayerAt(i) instanceof AllBinaryLayer) {
                final AllBinaryLayer item = ((AllBinaryLayer) this.layerManager.getLayerAt(i));
                if (item.getZP() > previous) {
                    this.layerManager.update(item);
                } else {
                    previous = item.getZP();
                }
            }
        }
        this.@initialDepthChecked = true;
        this.@initialDepthPending = false;
    }

    public void update(final GDSceneGlobals scene) throws Exception {
        if (!this.shadows.isEmpty()) {
            final Iterator<GDShadowClones> trails = this.shadows.values().iterator();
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
        final long now = System.currentTimeMillis();
        for (int i = this.fades.size() - 1; i >= 0; i--) {
            if (this.fades.get(i).step(now)) {
                this.fades.remove(i);
            }
        }
        Response response;
        while ((response = this.responses.poll()) != null) {
            if (response.@generation == this.generation) {
                this.variables.set(scene, response.@destination, response.@body);
                for (final GDNode action : response.@continuation) {
                    action.process();
                }
            }
        }
    }

    private static final class Fade {
        private final HashMap<Integer, GDGlobals.Channel> channels;

        private final int index;

        private final GDGlobals.Channel channel;

        private final int initial;

        private final int target;

        private final long start = System.currentTimeMillis();

        private final long duration;

        Fade(final HashMap<Integer, GDGlobals.Channel> channels, final int index, final int target, final long duration) {
            this.@channels = channels;
            this.@index = index;
            this.@channel = channels.get(index);
            this.@initial = this.channel.@volume;
            this.@target = Math.max(0, Math.min(100, target));
            this.@duration = duration;
        }

        @groovy.transform.PackageScope boolean step(final long now) {
            if (this.channels.get(this.index) !== this.channel) {
                return true;
            }
            final double ratio = this.duration <= 0 ? 1 : Math.min(1, Math.max(0, now - this.start) / ((double) this.duration));
            final int volume = ((int) Math.round(this.initial + (this.target - this.initial) * ratio));
            this.channel.setVolume(volume);
            this.channel.@volumeFraction = 0;
            return ratio >= 1;
        }

    }

    @groovy.transform.PackageScope void channel(final GDGlobals game, final int index, final String action, final int volume, final double seconds) throws Exception {
        if ('FadeMusicVolume'.equals(action) || 'FadeSoundVolume'.equals(action)) {
            final HashMap<Integer, GDGlobals.Channel> channels = 'FadeSoundVolume'.equals(action) ? game.@soundChannels : game.@musicChannels;
            if (!channels.containsKey(index)) {
                return;
            }
            for (int j = this.fades.size() - 1; j >= 0; j--) {
                final Fade current = this.fades.get(j);
                if (current.@channels === channels && current.@index == index) {
                    this.fades.remove(j);
                }
            }
            final Fade fade = new Fade(channels, index, volume, ((long) (seconds * 1000)));
            if (!fade.step(System.currentTimeMillis())) {
                this.fades.add(fade);
            }
            return;
        }
        final boolean music = 'PauseMusicChannel'.equals(action) || 'ResumeMusicChannel'.equals(action);
        final GDGlobals.Channel sound = (music ? game.@musicChannels : game.@soundChannels).get(index);
        if (sound == null) {
            return;
        }
        if ('PauseSoundCanal'.equals(action) || 'PauseMusicChannel'.equals(action)) {
            if (!sound.@paused) {
                sound.@player.stop();
                sound.@paused = true;
            }
        } else if (sound.@paused) {
            final long pausedAt = sound.@player.getMediaTime();
            if (pausedAt > 0) {
                // A resume must not be throttled like a new, rapidly repeated sound.
                sound.@player.setMediaTime(pausedAt);
                sound.@player.getPlayerP().start();
            } else {
                sound.@player.start();
            }
            sound.@paused = false;
        }
    }

    @groovy.transform.PackageScope HashMap<String, String> effects(final GDGameLayer layer) {
        if (!this.effects.containsKey(layer)) {
            this.effects.put(layer, new HashMap<String, String>());
        }
        return this.effects.get(layer);
    }

    @groovy.transform.PackageScope void deleteStorage(final String name, final AbeClientInformationInterface client) throws Exception {
        final JSONPersistance storageFile = new JSONPersistance(name);
        // BasicPersitance.deleteAll uses the record IDs collected by this instance.
        storageFile.loadAll(client);
        storageFile.deleteAll(client);
        this.unloadStorage(name);
    }

    @groovy.transform.PackageScope void unloadStorage(final String name) {
        this.storage.remove(name);
    }

    @groovy.transform.PackageScope void storeValue(final String name, final JSONObject record, final String path, final Object value, final AbeClientInformationInterface client) throws Exception {
        JSONObject parent = record;
        int begin = 0;
        int slash = path.indexOf(((int) ('/' as char)));
        while (slash >= 0) {
            final String key = path.substring(begin, slash);
            if (!parent.has(key)) {
                parent.put(key, new JSONObject());
            }
            parent = parent.getJSONObject(key);
            begin = slash + 1;
            slash = path.indexOf(((int) ('/' as char)), begin);
        }
        final String key = path.substring(begin);
        if (parent.has(key) && !(parent.get(key) instanceof JSONObject)) {
            // Retain the legacy flat record shape when updating an existing field.
            parent.put(key, value);
        } else {
            if (!parent.has(key)) {
                parent.put(key, new JSONObject());
            }
            parent.getJSONObject(key).put('value', value);
        }
        new JSONPersistance(name).save(client, record.toString());
        this.refreshStorage(name, record);
    }

    public void refreshStorage(final String name, final JSONObject record) {
        if (this.storage.containsKey(name)) {
            this.storage.put(name, record);
        }
    }

    @groovy.transform.PackageScope JSONObject load(final String name, final AbeClientInformationInterface client, final boolean cache) throws Exception {
        if (!cache && this.storage.containsKey(name)) {
            return this.storage.get(name);
        }
        final JSONPersistance persistence = new JSONPersistance(name);
        persistence.loadAll(client);
        final String json = persistence.getJSONAsString();
        final JSONObject result = json.isEmpty() ? new JSONObject() : ((JSONObject) new JSONTokener(json).nextValue());
        if (cache) {
            this.storage.put(name, result);
        }
        return result;
    }

    private static final class Response {
        @groovy.transform.PackageScope final int generation;

        @groovy.transform.PackageScope final String destination;

        @groovy.transform.PackageScope final String body;

        @groovy.transform.PackageScope final GDNode[] continuation;

        Response(final int generation, final String destination, final String body, final GDNode[] continuation) {
            this.@continuation = continuation;
            this.@generation = generation;
            this.@destination = destination;
            this.@body = body;
        }

    }

    @groovy.transform.PackageScope void request(final String url, final String body, final String method, final String contentType, final String result, final String error, final GDNode[] continuation) {
        final int token = this.generation;
        final Thread worker = new Thread(new Runnable() {
                public void run() {
                    try {
                        final HttpURLConnection connection = ((HttpURLConnection) new URL(url).openConnection());
                        try {
                            connection.setConnectTimeout(10000);
                            connection.setReadTimeout(15000);
                            connection.setRequestMethod(method.length() == 0 ? 'GET' : method);
                            connection.setRequestProperty('Content-Type', contentType.length() == 0 ? 'application/x-www-form-urlencoded' : contentType);
                            if (body.length() != 0 && !'GET'.equalsIgnoreCase(connection.getRequestMethod())) {
                                connection.setDoOutput(true);
                                final OutputStream output = connection.getOutputStream();
                                try {
                                    output.write(body.getBytes('UTF-8'));
                                } finally {
                                    output.close();
                                }
                            }
                            final InputStream input = connection.getInputStream();
                            try {
                                final ByteArrayOutputStream data = new ByteArrayOutputStream();
                                final byte[] buffer = new byte[4096];
                                int length;
                                while ((length = input.read(buffer)) != -1) {
                                    data.write(buffer, 0, length);
                                }
                                GDInstructionState.this.responses.add(new Response(token, result, data.toString('UTF-8'), continuation));
                            } finally {
                                input.close();
                            }
                        } finally {
                            connection.disconnect();
                        }
                    } catch (final Exception problem) {
                        GDInstructionState.this.responses.add(new Response(token, error, problem.toString(), continuation));
                    }
                }

            }, 'GD request');
        worker.setDaemon(true);
        worker.start();
    }

}



package org.allbinary.game.scene3d;

import com.google.gwt.canvas.dom.client.CanvasPixelArray;
import com.google.gwt.canvas.dom.client.Context2d;
import com.google.gwt.canvas.dom.client.ImageData;
import com.google.gwt.dom.client.CanvasElement;
import com.google.gwt.dom.client.Document;
import com.google.gwt.dom.client.ImageElement;
import com.google.gwt.dom.client.Style;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.graphics.webgl.WebGLResources;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import playn.core.CoreKeyboard;
import playn.core.CoreSound;
import playn.core.CoreTouch;
import playn.core.Mouse;
import playn.core.Platform;
import playn.core.Pointer;
import react.Slot;

/** Browser services used by generated native Scene3D events. */
public class GDWebScene extends GDSceneDisplayState<GDWebScene.Actor> implements GDSceneCar3D.World, GDSceneMeshQuery<GDWebScene.Actor> {
    protected final ArrayList<GDSceneTerrainData> terrains = new ArrayList<>();
    private final HashSet<GDSceneTerrainData> editedTerrains = new HashSet<>();

    protected void editTerrain(final String name, final boolean flatten, final double ax, final double ay,
            final double bx, final double by, final double radius, final double value) {
        final GDSceneTerrainData terrain = this.grounds.get(name);
        terrain.edit(flatten, ax, ay, bx, by, radius, value);
        this.editedTerrains.add(terrain);
    }

    protected void placeOnGround(final String terrain, final String name) {
        for (final Actor actor : this.pieces) {
            if (!actor.matches(name) || (this.selection.containsKey(name) && this.selection.get(name) != actor)) { continue; }
            final double height = this.terrainZ(terrain, actor.centerX(), actor.centerY());
            if (Double.isFinite(height)) { actor.z = actor.centeredZ ? height + actor.depth / 2 : height; }
        }
    }
    protected final ArrayList<GDSceneWaveSurface> water = new ArrayList<>();

    protected GDSceneWaveSurface waveSurface(final String map, final String color, final String crest,
            final double[] properties) throws Exception {
        if (map.isEmpty()) {
            return new GDSceneWaveSurface(new GDSceneWaveSurface.Pixels(0, 0), color, crest, properties);
        }
        final String file = map.substring(map.lastIndexOf('/') + 1).toLowerCase();
        final ImageElement source = WebGLResources.getInstance().getImage(file).image.cast();
        final int width = source.getWidth();
        final int height = source.getHeight();
        final CanvasElement canvas = Document.get().createCanvasElement();
        canvas.setWidth(width);
        canvas.setHeight(height);
        final Context2d context = canvas.getContext2d();
        context.drawImage(source, 0, 0);
        final CanvasPixelArray data = context.getImageData(0, 0, width, height).getData();
        final GDSceneWaveSurface.Pixels normals = new GDSceneWaveSurface.Pixels(width, height);
        for (int i = 0; i < normals.argb.length; i++) {
            final int offset = 4 * i;
            normals.argb[i] = (data.get(offset + 3) << 24) | (data.get(offset) << 16)
                    | (data.get(offset + 1) << 8) | data.get(offset + 2);
        }
        return new GDSceneWaveSurface(normals, color, crest, properties);
    }
    private final ArrayList<FloatBuffer> grass = new ArrayList<>();
    private final ArrayList<Actor> vegetation = new ArrayList<>();
    private final GDSceneScatter scatter = new GDSceneScatter();

    protected void addVegetation(final String name, final String model, final String file, final double x,
            final double y, final double width, final double height) throws Exception {
        final JSONObject settings = new JSONObject(WebGLResources.getInstance().getText(file));
        final JSONArray edits = new JSONArray(settings.optString("Edits", "[]"));
        final ArrayList<GDSceneScatter.Values> strokes = new ArrayList<>();
        for (int i = 0; i < edits.length(); i++) { strokes.add(edits.getJSONObject(i)::optString); }
        final boolean collision = settings.optBoolean("TrunkCollisions", false);
        final GDSceneTerrainData ground = this.terrains.get(this.terrains.size() - 1);
        final FloatBuffer layer = this.scatter.populate(name, settings::optString, strokes, ground, model.isEmpty(),
                x, y, width, height, (px, py, z, depth, angle, stem) -> {
                    final Actor item = new Actor(name, model, new String[0], true, false, false,
                            px, py, z, depth, depth, depth, angle, 0);
                    item.modelRotationX = 90;
                    item.collider = stem > 0 && collision;
                    item.trunk = stem;
                    this.vegetation.add(item);
                    this.add(item);
                });
        if (model.isEmpty() && layer.limit() > 0) { this.grass.add(layer); }
    }
    protected double vehicleSpeed;
    protected double steerAngle;

    @Override public ArrayList<Actor> bodies() { return this.pieces; }
    @Override public void contact() { this.contacts++; }
    @Override public void vehicleMotion(final double speed, final double steering) {
        this.vehicleSpeed = speed;
        this.steerAngle = steering;
    }

    protected final GDSceneHeightFields fields = new GDSceneHeightFields();
    protected final HashMap<String, String> unresolved = new HashMap<>();

    protected boolean atCoordinate(final String name, final boolean horizontal, final double value) {
        if (this.fields.has(name)) { return this.fields.pick(name, horizontal, value); }
        return (horizontal ? this.first(name).x : this.first(name).y) == value;
    }

    @Override public double terrainZ(final double x, final double y) {
        double ground = this.fields.empty() ? Double.NEGATIVE_INFINITY : this.fields.ground(x, y, this.spheres.terrain);
        for (final GDSceneTerrainData terrain : this.terrains) {
            ground = Math.max(ground, terrain.ground(x, y, this.spheres.terrain));
        }
        return ground;
    }

    protected GDSceneTerrainData terrain(final String image, final String data, final String type,
            final int seed, final int resolution, final double x, final double y, final double z,
            final double width, final double height, final double depth, final double repeat, final String edits,
            final String[] layers, final String[] colors, final boolean wetShore, final double shoreZ, final double fade) throws Exception {
        final WebGLResources resources = WebGLResources.getInstance();
        final byte[] sculpt = data.isEmpty() ? new byte[0] : resources.getBytes(data);
        if (!data.isEmpty() && sculpt.length == 0) { throw new IllegalArgumentException("Missing terrain " + data); }
        final ArrayList<HashMap<String, String>> strokes = new ArrayList<>();
        if (!edits.isEmpty()) {
            final JSONArray list = new JSONArray(resources.getText(edits));
            for (int i = 0; i < list.length(); i++) {
                final JSONObject source = list.getJSONObject(i);
                final HashMap<String, String> stroke = new HashMap<>();
                for (final String key : GDSceneTerrainBrush.KEYS) {
                    if (source.has(key)) { stroke.put(key, source.get(key).toString()); }
                }
                strokes.add(stroke);
            }
        }
        return new GDSceneTerrainData(image, sculpt, type, seed, resolution, x, y, z, width, height, depth,
                repeat, strokes, layers, colors, wetShore, shoreZ, fade);
    }

    protected void registerBounds(final String name, final double x, final double y, final double width, final double height) {
        this.grounds.put(name, this.terrains.get(this.terrains.size() - 1));
        this.bounds.put(name, new Actor(name, "", new String[0], false, false, false, x, y, 0, width, height, 0, 0, 0));
    }

    @Override protected double terrainZ(final String name, final double x, final double y) {
        if (this.grounds.containsKey(name)) { return this.grounds.get(name).ground(x, y); }
        return Double.NEGATIVE_INFINITY;
    }

    @Override protected Actor first(final String name) {
        for (final Actor light : this.lamps) {
            if (light.name.equals(name)) { return light; }
        }
        if (this.bounds.containsKey(name)) { return this.bounds.get(name); }
        return super.first(name);
    }

    protected String textValue(final String name) {
        if (this.strings.containsKey(name)) { return this.strings.get(name); }
        return this.displayNumber(this.variable(name));
    }

    protected double roundDigits(final double value, final double places) {
        final double scale = Math.pow(10, places);
        return Math.round(value * scale) / scale;
    }
    protected String title = "";
    protected String screenOrientation = "";
    protected String rotationMessage = "";
    protected float[] background = {0, 0, 0};
    protected double fov = 45;
    protected double near = 1;
    protected double far = 10000;
    protected double ambient = 1;
    protected double direct;
    protected double sunElevation;
    protected double sunRotation;
    protected final HashMap<String, String> effects = new HashMap<>();
    protected final HashMap<String, Double> intensity = new HashMap<>();
    protected final HashMap<String, Actor> templates = new HashMap<>();
    private final HashMap<String, HashSet<String>> members = new HashMap<>();
    protected final GDScenePlatformMotion<Actor> platformMotion = new GDScenePlatformMotion<>(this, this.controllers);
    protected final GDScenePlacements<Actor, Button> placements = new GDScenePlacements<>(this,
            this.buttons, this.members.keySet(),
            button -> this.overlayProxy(button.name, button.x, button.y, button.width, button.height),
            (button, shown) -> button.visible = shown);
    private final GDScenePointer pointer = new GDScenePointer();
    private final ArrayList<Actor> grab = new ArrayList<>();
    private final HashSet<String> keys = new HashSet<>();
    private final HashSet<String> keyEdges = new HashSet<>();
    protected boolean rightHeld;
    protected boolean fullscreen;

    protected boolean anyKey() { return !this.keys.isEmpty(); }
    protected boolean keyEdge(final String name) { return this.keyEdges.contains(name.toUpperCase()); }
    protected void turnCamera(final double degrees) { this.yaw += Math.toRadians(degrees); }
    protected void snapRotation(final Actor actor) {
        this.yaw = Math.toRadians((this.targeted ? this.targetAngle : actor.angle) + this.angleOffset);
    }

    protected String substring(final String text, final double offset, final double length) {
        final int begin = Math.max(0, Math.min(text.length(), (int)offset));
        final int count = Math.max(0, Math.min(text.length() - begin, (int)length));
        return text.substring(begin, begin + count);
    }
    private final HashMap<String, ImageElement> stickImages = new HashMap<>();

    @Override public boolean key(final String name) {
        return this.keys.contains(name.toUpperCase());
    }

    protected int count(final String name) {
        int total = 0;
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { total++; }
        }
        return total;
    }

    protected double objectZ(final String name) {
        return this.count(name) == 0 ? 0 : this.first(name).z;
    }

    protected void setZ(final String name, final double z) {
        if (this.selection.containsKey(name)) {
            this.selection.get(name).z = z;
            return;
        }
        for (final Actor lamp : this.lamps) {
            if (lamp.matches(name)) { lamp.z = z; }
        }
        if (this.emitters.containsKey(name)) { this.emitterHeight(name, z); return; }
        for (final Actor actor : this.matching(name)) { actor.z = z; }
    }

    private GDWebScene current = this;
    protected final HashMap<String, Caption> labels = new HashMap<>();
    private final HashMap<Button, Caption> panelText = new HashMap<>();
    private final HashMap<String, ImageElement> panelImages = new HashMap<>();
    private final HashMap<Actor, ArrayList<double[]>> meshContacts = new HashMap<>();
    protected final GDSceneSphereMotion<Actor> spheres =
            new GDSceneSphereMotion<Actor>(this.pieces, this.selection, this);
    private GDWebSceneRenderer triangleRenderer;

    public ArrayList<double[]> meshBounds(final Actor actor) {
        return this.meshContacts.get(actor);
    }

    public ArrayList<double[]> meshTriangles(final Actor actor) {
        if (this.triangleRenderer == null) {
            return new ArrayList<double[]>();
        }
        return this.triangleRenderer.collisionTriangles(actor,actor.asset);
    }
    protected boolean firstFrame = true;
    protected String backdrop = "";
    protected double backgroundOffset;
    protected double backgroundY;
    protected double backgroundZoom = 1;
    protected double cameraRoll;
    protected double fogDensity;
    protected final GDSceneLights lighting = new GDSceneLights();
    protected final ArrayList<Actor> lamps = new ArrayList<>();
    protected boolean litBoxes;
    protected boolean clickFlipped;
    private final HashMap<String, double[]> filters = new HashMap<>();
    private final HashSet<String> activeFilters = new HashSet<>();
    private final HashSet<Actor> contactsNow = new HashSet<>();
    private final HashSet<Actor> contactsBefore = new HashSet<>();
    private boolean hasReticle;
    private boolean followsCursor;
    private double reticleX;
    private double reticleY;
    private String reticleColor = "white";
    private String reticleLayer = "";

    protected void registerLamp(final String name) {
        this.litBoxes = true;
        final Actor light = new Actor(name, "", new String[0], false, false, false, 0, 0, 0, 0, 0, 0, 0, 0);
        GDWebSceneRenderer.connectLamp(this.lighting, light);
        this.lamps.add(light);
    }

    protected void intensity(final String name, final double amount) {
        for (final Actor lamp : this.lamps) {
            if (lamp.matches(name) && (!this.selection.containsKey(name) || this.selection.get(name) == lamp)) {
                lamp.brightness = amount;
            }
        }
        this.lightChanges++;
    }

    protected void registerFilter(final String name, final String type, final double noise, final double size,
            final double glow, final boolean enabled) {
        this.effects.put(name, type);
        this.filters.put(name, new double[]{noise, size, glow});
        this.effect(name, enabled);
    }

    protected void effect(final String name, final boolean enabled) {
        final String type = this.effects.getOrDefault(name, "");
        if (this.filters.containsKey(name)) {
            if (enabled) { this.activeFilters.add(name); } else { this.activeFilters.remove(name); }
        } else if ("Scene3D::LinearFog".equals(type)) {
            this.linearFog = enabled;
        } else if ("Scene3D::ExponentialFog".equals(type)) {
            this.exponentialFog = enabled;
        } else if ("Scene3D::DirectionalLight".equals(type)) {
            this.direct = enabled ? this.intensity.getOrDefault(name, 0.0) : 0;
        } else if ("Scene3D::HemisphereLight".equals(type)) {
            if (!enabled && this.ambient > 0) { this.hemisphere = this.ambient; }
            this.ambient = enabled ? this.intensity.getOrDefault(name, this.hemisphere) : 0;
        }
    }

    protected void baseLayer(final String name) {
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) {
                actor.layer = "";
                actor.overlayFov = 0;
            }
        }
    }

    protected double separation(final String a, final String b) {
        return Math.hypot(this.centerX(a) - this.centerX(b), this.centerY(a) - this.centerY(b));
    }

    protected double distance3D(final String a, final String b) {
        return Math.hypot(this.separation(a, b), this.first(a).centerZ() - this.first(b).centerZ());
    }

    @Override void touch(final Actor other) { this.contactsNow.add(other); }

    protected boolean startedContact(final String a, final String b) {
        for (final GDSceneCharacter3D<Actor> controller : this.controllers) {
            for (final Actor other : this.contactsNow) {
                if (this.contactsBefore.contains(other)) { continue; }
                if (this.selection.containsKey(other.name) && this.selection.get(other.name) != other) { continue; }
                if ((controller.actor.matches(a) && other.matches(b)) || (controller.actor.matches(b) && other.matches(a))) {
                    this.selection.put(other.name, other);
                    return true;
                }
            }
        }
        return false;
    }

    protected double pointerOnLayerX() { return this.previousX; }
    protected double pointerOnLayerY() { return this.previousY; }

    protected void addReticle(final double x, final double y, final String color, final boolean follow, final String layer) {
        this.hasReticle = true;
        this.reticleX = x;
        this.reticleY = y;
        this.reticleLayer = layer;
        this.followsCursor = follow;
        this.reticleColor = "rgb(" + color.replace(';', ',') + ")";
    }
    private final HashMap<String, ImageElement> particleImages = new HashMap<>();
    private double projectedX;
    private double projectedY;

    protected boolean inView(final Actor actor) {
        return this.project(actor.centerX(), actor.centerY(), actor.centerZ()) > 0
                && this.projectedX >= 0 && this.projectedX < this.width
                && this.projectedY >= 0 && this.projectedY < this.height;
    }

    protected double overlayCoordinate(final Actor actor, final boolean horizontal, final double offset) {
        if (this.project(actor.centerX(), actor.centerY(), actor.z + actor.depth + offset) <= 0) { return 0; }
        return horizontal ? this.projectedX : this.projectedY;
    }

    protected boolean cursorRay(final String name, final double length) {
        final double focal = GDScenePointer.focalLength(this.screenWidth, this.screenHeight, this.width, this.height, this.fov);
        if (focal <= 0) { return false; }
        final double dx = (this.previousX / this.width - 0.5) * this.screenWidth / focal;
        final double dy = (this.previousY / this.height - 0.5) * this.screenHeight / focal;
        final double forward = Math.cos(this.pitch) - dy * Math.sin(this.pitch);
        final double scale = 1 / Math.sqrt(1 + dx * dx + dy * dy);
        return GDSceneCharacter3D.cast(this, name, new double[]{this.cameraX, this.cameraY, this.cameraZ},
                new double[]{scale * (forward * Math.cos(this.yaw) - dx * Math.sin(this.yaw)),
                        scale * (forward * Math.sin(this.yaw) + dx * Math.cos(this.yaw)),
                        -scale * (Math.sin(this.pitch) + dy * Math.cos(this.pitch))}, length);
    }

    private double project(final double x, final double y, final double z) {
        final double dx = x - this.cameraX;
        final double dy = y - this.cameraY;
        final double dz = z - this.cameraZ;
        final double lateral = -dx * Math.sin(this.yaw) + dy * Math.cos(this.yaw);
        final double forward = dx * Math.cos(this.yaw) + dy * Math.sin(this.yaw);
        final double down = -forward * Math.sin(this.pitch) - dz * Math.cos(this.pitch);
        final double distance = forward * Math.cos(this.pitch) - dz * Math.sin(this.pitch);
        if (distance <= 0 || this.screenWidth <= 0 || this.screenHeight <= 0) { return 0; }
        final double scale = GDScenePointer.focalLength(this.screenWidth, this.screenHeight, this.width, this.height, this.fov) / distance;
        this.projectedX = this.width * (0.5 + lateral * scale / this.screenWidth);
        this.projectedY = this.height * (0.5 + down * scale / this.screenHeight);
        return scale * this.height / this.screenHeight;
    }

    protected double modulo(final double x, final double y) { return x - y * Math.floor(x / y); }

    protected void setCenter(final String name, final double x, final double y) {
        if (this.emitters.containsKey(name)) { this.emit(name, x, y); return; }
        if (this.labels.containsKey(name)) {
            final Caption label=this.labels.get(name);
            label.x=x;
            label.centered=true;
            label.y=y-label.size*0.5;
            return;
        }
        for (final Button button : this.buttons) {
            if (button.name.equals(name)) {
                button.x=x-button.width*0.5+button.originX;
                button.y=y-button.height*0.5+button.originY;
                return;
            }
        }
        final Actor actor = this.first(name);
        actor.move(actor.x + x - actor.centerX(), actor.y + y - actor.centerY());
    }

    protected void setCenterZ(final String name, final double z) {
        if (this.emitters.containsKey(name)) { this.emitterHeight(name, z); return; }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name) && (!this.selection.containsKey(name) || this.selection.get(name) == actor)) {
                actor.z += z - actor.centerZ();
            }
        }
    }

    protected void moveTowardObject(final String name, final String target, final double speed,
            final boolean persistent, final boolean selected, final double seconds) {
        if (this.count(target) == 0) { return; }
        this.moveToward(name, this.centerX(target), this.centerY(target), speed, persistent, selected, seconds);
    }

    protected boolean inRange(final String name, final String other, final double radius, final boolean beforeNearest) {
        if (this.count(other) == 0 || radius < 0) { return false; }
        final double x = this.centerX(other);
        final double y = this.centerY(other);
        for (final Actor actor : this.pieces) {
            if (!actor.matches(name)) { continue; }
            if (!beforeNearest && this.selection.containsKey(name) && this.selection.get(name) != actor) { continue; }
            final double dx = actor.centerX() - x;
            final double dy = actor.centerY() - y;
            if (dx * dx + dy * dy <= radius * radius) { return true; }
        }
        return false;
    }
    protected float fogNear;
    protected float fogFar;
    protected final HashSet<String> floatingLabels = new HashSet<>();
    private final ArrayList<Caption> popups = new ArrayList<>();
    private final ArrayList<Double> popupTimes = new ArrayList<>();
    private final ArrayList<Double> popupDurations = new ArrayList<>();

    protected void fadeText(final String name, final double duration) {
        for (int index = this.popups.size() - 1; index >= 0; index--) {
            if (name.equals(this.popups.get(index).name)) {
                this.popupDurations.set(index, duration);
                break;
            }
        }
    }

    protected void centerLabel(final String name, final double x) {
        for (final Caption label : this.labels.values()) {
            if (this.belongs(label.name,name)) { label.x=x; label.centered=true; }
        }
        for (final Button button : this.buttons) {
            if (this.belongs(button.name,name)) { button.x=x-button.width*0.5+button.originX; }
        }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name) && actor.depth==0) { actor.x=x-actor.width*0.5; }
        }
    }

    protected void centerOverlay(final String name) {
        for (final Button button : this.buttons) {
            if (name.equals(button.name)) {
                button.centered = true;
                button.x = this.width * 0.5;
                button.y = this.height * 0.5;
            }
        }
    }
    private final HashMap<String, String> tools = new HashMap<>();

    protected void tool(final String name, final String value) { this.tools.put(name, value); }
    protected String tool(final String name) { return this.tools.getOrDefault(name, "None"); }
    protected void snapHex(final String name, final double width, final double height, final double offsetX, final double offsetY) {
        this.first(name).snapHex(width, height, offsetX, offsetY);
    }
    protected float[] fogColor = {1, 1, 1};
    protected boolean justPressed;
    protected boolean stickStarted(final String name, final String side) {
        if (!this.justPressed || this.hovered >= 0) { return false; }
        for (final Stick stick : this.sticks) {
            if (stick.name.equals(name) && stick.enabled) {
                return "Left".equals(side) ? this.previousX < this.width / 2.0 : this.previousX >= this.width / 2.0;
            }
        }
        return false;
    }

    protected void teleport(final String name) {
        final Stick stick = this.stick(name);
        stick.x = this.previousX;
        stick.y = this.previousY;
        stick.held = true;
        stick.visible = true;
        stick.followPointer = true;
        stick.enabled = true;
    }

    protected void activateControl(final String name, final boolean value) {
        this.activatePanel(name, value);
        for (final Stick item : this.sticks) {
            if (name.equals(item.name)) { item.enabled = value; }
        }
    }

    @Override boolean jumpingButton() {
        return this.buttonDown >= 0 && this.buttons.get(this.buttonDown).jumpControl;
    }
    private double restartAt = -1;
    protected int sceneIndex;
    private boolean pushPending;
    private boolean popPending;
    private final ArrayList<GDWebScene> savedScenes = new ArrayList<>();

    protected void pushScene(final int index) {
        this.pendingScene = index;
        this.pushPending = true;
    }

    protected void popScene() { this.popPending = true; }
    private double previousX;
    private double previousY;
    private boolean cursorKnown;

    protected void restartAfter(final double seconds) {
        if (this.restartAt < 0) { this.restartAt = this.elapsed + seconds; }
    }

    protected boolean heldButton(final String name) {
        return this.buttonDown >= 0 && this.buttons.get(this.buttonDown).name.equals(name);
    }

    protected boolean leftOf(final String name, final double x) {
        this.picked.clear();
        for (final Actor actor : this.pieces) {
            if (actor.matches(name) && actor.x < x) { this.picked.add(actor); }
        }
        return !this.picked.isEmpty();
    }

    protected int pickedCount(final String name) {
        int count = 0;
        for (final Actor actor : this.picked) {
            if (actor.matches(name)) { count++; }
        }
        return count;
    }

    protected boolean pickRandom(final String name) {
        if (this.selection.containsKey(name)) { return true; }
        final ArrayList<Actor> candidates = this.matching(name);
        if (candidates.isEmpty()) { return false; }
        this.selection.put(name, candidates.get((int)(Math.random() * candidates.size())));
        return true;
    }

    protected boolean nearest(final String name, final double x, final double y) {
        this.selection.remove(name);
        double best = Double.MAX_VALUE;
        for (final Actor actor : this.pieces) {
            if (!actor.matches(name)) { continue; }
            final double dx = actor.centerX() - x;
            final double dy = actor.centerY() - y;
            final double distance = dx * dx + dy * dy;
            if (distance < best) {
                this.selection.put(name, actor);
                best = distance;
            }
        }
        return this.selection.containsKey(name);
    }

    @Override protected void createObject(final String name, final double x, final double y) {
        if (this.fields.has(name)) { this.fields.create(name, x, y); return; }
        if (this.unresolved.containsKey(name)) {
            throw new IllegalArgumentException("Missing model " + this.unresolved.get(name) + " for " + name);
        }
        if (this.emitters.containsKey(name)) { this.emit(name, x, y); return; }
        if (this.floatingLabels.contains(name)) {
            final Caption base = this.labels.get(name);
            final Caption popup = new Caption(name, x, y, "", base.size, base.rgb, base.text, base.width, base.centered);
            popup.layer = base.layer;
            this.popups.add(popup);
            this.popupTimes.add(this.elapsed);
            this.popupDurations.add(1.0);
            return;
        }
        this.create(name, name, x, y);
        this.selection.put(name, this.last());
    }

    protected void deletePicked(final String name) {
        if (!this.overlays.delete(name)) {
            this.events.remove(name);
            this.placements.removeAbsent();
        }
    }

    protected final WebOverlays overlays = new WebOverlays();
    protected final HashMap<String, WebPrompt> prompts = new HashMap<>();

    protected static final class WebPrompt extends GDScenePromptState<Actor> {
        private final GDWebScene scene;
        private final Caption shortcut;
        private final Caption message;
        private final ArrayList<ImageElement> icons = new ArrayList<>();

        WebPrompt(final GDWebScene scene, final Actor box, final String[] art, final double[][] parts,
                final Caption shortcut, final Caption message, final boolean clickable, final boolean pointer) {
            super(box, art, parts, clickable, pointer);
            this.scene = scene;
            this.shortcut = shortcut;
            this.message = message;
        }

        void load(final GDWebSceneRenderer renderer) {
            for (final String asset : this.art) { this.icons.add(renderer.image(asset)); }
        }

        void anchor(final double x, final double y, final double z, final String text, final double seconds) {
            if (this.scene.project(x, y, z) <= 0) { this.clear(); return; }
            this.place(this.scene.projectedX, this.scene.projectedY);
            this.show(text, true, seconds);
        }

        void show(final String text, final boolean world, final double seconds) {
            this.shortcut.update(this.keyLabel);
            this.message.update(this.disabled && !this.disabledReason.isEmpty() ? this.disabledReason : text);
            this.update(text, world, seconds, this.scene.pointerOnLayerX(), this.scene.pointerOnLayerY(),
                    this.scene.key(this.key), this.scene.keyEdge(this.key), this.scene.pressed, this.scene.justPressed);
        }

        private void part(final Context2d context, final int index, final double ratio) {
            final double[] bounds = this.parts[index];
            if (ratio > 0) {
                context.drawImage(this.icons.get(index), bounds[0], bounds[1], bounds[2] * ratio, bounds[3]);
            }
        }

        void paint(final Context2d context) {
            if (!this.box.visible || !this.scene.visibleLayer(this.box.layer)) { return; }
            context.save();
            context.translate(this.box.x, this.box.y);
            this.part(context, 0, 1);
            this.part(context, 1, 1);
            if (this.duration > 0) {
                this.part(context, 2, 1);
                this.part(context, 3, Math.min(1, this.held / this.duration));
            }
            if (this.anchored && this.pointer) { this.part(context, 4, 1); }
            context.setTextBaseline("middle");
            context.setTextAlign("center");
            context.setFont(this.shortcut.size + "px sans-serif");
            context.setFillStyle("rgb(" + this.shortcut.rgb.replace(';', ',') + ")");
            context.fillText(this.shortcut.text, this.parts[1][0] + this.parts[1][2] / 2,
                    this.parts[1][1] + this.parts[1][3] / 2, this.parts[1][2]);
            context.setTextAlign("left");
            context.setFont(this.message.size + "px sans-serif");
            context.setFillStyle("rgb(" + this.message.rgb.replace(';', ',') + ")");
            context.fillText(this.message.text, this.parts[5][0], this.parts[5][1],
                    Math.max(1, this.box.width - this.parts[5][0] - 6));
            context.restore();
        }
    }
    protected final WebWidgets widgets = new WebWidgets();
    protected final GDSceneRecords records = new GDSceneRecords(this.numbers, this.strings, values -> {
        final JSONArray rows = new JSONArray();
        try {
            for (final HashMap<String, Object> fields : values) {
                final JSONObject row = new JSONObject();
                for (final String name : fields.keySet()) { row.put(name, fields.get(name)); }
                rows.put(row);
            }
            return rows.toString();
        } catch (final Exception failure) {
            throw new IllegalStateException("Cannot serialize scene records", failure);
        }
    });

    protected final class WebWidgets extends GDSceneWidgetState<Actor> {
        private final HashMap<String, Caption> styles = new HashMap<>();
        private final HashMap<String, ImageElement> images = new HashMap<>();
        private final Painter painter = new Painter() {
            @Override void image(final String name, final double x, final double y, final double width, final double height) {
                GDWebScene.this.controls.getContext2d().drawImage(WebWidgets.this.images.get(name), x, y, width, height);
            }

            @Override void label(final String name, final String text, final double x, final double y) {
                final Caption label = WebWidgets.this.styles.get(name);
                final Context2d context = GDWebScene.this.controls.getContext2d();
                context.save();
                context.translate(x, y);
                label.update(text);
                GDWebScene.this.paintCaption(context, label);
                context.restore();
            }
        };

        WebWidgets() { super(GDWebScene.this); }

        @Override boolean dragging(final String name) {
            return this.dragging(name, GDWebScene.this.pointerOnLayerX(), GDWebScene.this.pointerOnLayerY(),
                    GDWebScene.this.pressed, GDWebScene.this.justPressed);
        }

        @Override boolean visibleLayer(final String layer) { return GDWebScene.this.visibleLayer(layer); }

        @Override void label(final String name, final String font, final double size, final String color) throws Exception {
            super.label(name, font, size, color);
            this.styles.put(name, new Caption(name, 0, 0, font, size, color, ""));
        }

        @Override void text(final Actor widget, final String value) {
            final Caption style = this.styles.get(widget.name);
            final Context2d context = GDWebScene.this.controls.getContext2d();
            context.save();
            context.setFont(style.size + "px sans-serif");
            this.text(widget, value, context.measureText(value).getWidth(), style.size * 1.15);
            context.restore();
        }

        void load(final GDWebSceneRenderer renderer) {
            final HashSet<String> assets = new HashSet<>();
            this.collect(assets);
            for (final String name : assets) { this.images.put(name, renderer.image(name)); }
        }
    }
    protected String lastPressedKey = "";
    protected double wheel;
    private final HashMap<Button, Actor> slots = new HashMap<>();

    protected String labelText(final String name) { return this.labels.get(name).text; }

    @Override protected void overlayProxy(final String name, final double x, final double y,
            final double width, final double height) {
        final ArrayList<String> groups = new ArrayList<>();
        for (final String group : this.members.keySet()) {
            if (this.belongs(name, group)) { groups.add(group); }
        }
        final Actor actor = new Actor(name, "", groups.toArray(new String[0]), false, false, false,
                x, y, 0, width, height, 0, 0, 0);
        actor.visible = false;
        actor.hasFace = false;
        this.add(actor);
    }

    protected void addSlot(final String name, final String image, final double x, final double y,
            final double width, final double height, final String layer) {
        this.overlayProxy(name, x, y, width, height);
        final Button button = new Button(name, "", image, x, y, width, height, 0, 0);
        button.layer = layer;
        this.slots.put(button, this.last());
        this.buttons.add(button);
    }

    protected final class WebOverlays extends OverlayState {
        private final HashMap<String, Caption> styles = new HashMap<>();
        private final HashMap<String, ImageElement> images = new HashMap<>();

        void label(final String name, final String font, final double size, final String color) {
            this.labelNames.add(name);
            this.styles.put(name, new Caption(name, 0, 0, font, size, color, ""));
        }

        void load(final GDWebSceneRenderer renderer) {
            for (final String name : this.sprites.keySet()) {
                for (final Frame frame : this.sprites.get(name).values()) {
                    this.images.put(frame.image, renderer.image(frame.image));
                }
            }
        }

        void paint(final Context2d context) {
            for (final Instance item : this.instances) {
                if (!GDWebScene.this.visibleLayer(item.layer)) { continue; }
                final Caption label = this.styles.get(item.name);
                if (label != null) {
                    context.save();
                    context.translate(item.x, item.y);
                    label.update(item.value);
                    GDWebScene.this.paintCaption(context, label);
                    context.restore();
                } else {
                    final Frame frame = this.sprites.get(item.name).get(item.value);
                    if (frame != null) {
                        context.drawImage(this.images.get(frame.image), item.x - frame.x, item.y - frame.y);
                    }
                }
            }
        }
    }
    protected boolean releasedLeft;
    protected final ArrayList<WebDialog> dialogs = new ArrayList<>();

    protected static final class WebDialog extends Dialog {
        private final CanvasElement canvas = Document.get().createCanvasElement();
        private final GDSceneGlyphs metrics;
        private final ImageElement atlas;

        WebDialog(final String name, final String layer, final int x, final int y, final int width, final int height,
                final String background, final int margin, final String buttonArt, final String descriptor, final String font,
                final String message, final int scale, final String yes, final String no, final int[] positive,
                final int[] negative) throws Exception {
            super(name, layer, x, y, width, height, positive, negative);
            final WebGLResources resources = WebGLResources.getInstance();
            this.metrics = new GDSceneGlyphs(resources.getText(WebDialog.fileName(descriptor)));
            this.atlas = resources.getImage(WebDialog.fileName(font)).image.cast();
            this.canvas.setWidth(width);
            this.canvas.setHeight(height);
            final ImageElement panel = resources.getImage(WebDialog.fileName(background)).image.cast();
            final ImageElement button = resources.getImage(WebDialog.fileName(buttonArt)).image.cast();
            this.panel(panel, 0, 0, width, height, margin);
            this.text(message, margin + 2, margin, scale);
            this.drawButton(button, positive, yes);
            this.drawButton(button, negative, no);
        }

        private static String fileName(final String file) {
            final String path = file.replace('\\', '/');
            return path.substring(path.lastIndexOf('/') + 1).toLowerCase();
        }

        private void panel(final ImageElement art, final int x, final int y, final int width, final int height, final int border) {
            final int edge = Math.min(border, Math.min(Math.min(width, height), Math.min(art.getWidth(), art.getHeight())) / 2);
            final int[] u = {0, edge, art.getWidth() - edge, art.getWidth()};
            final int[] v = {0, edge, art.getHeight() - edge, art.getHeight()};
            final int[] dx = {x, x + edge, x + width - edge, x + width};
            final int[] dy = {y, y + edge, y + height - edge, y + height};
            final Context2d context = this.canvas.getContext2d();
            for (int row = 0; row < 3; row++) {
                for (int col = 0; col < 3; col++) {
                    if (u[col] == u[col+1] || v[row] == v[row+1]) { continue; }
                    context.drawImage(art, u[col], v[row], u[col+1]-u[col], v[row+1]-v[row],
                            dx[col], dy[row], dx[col+1]-dx[col], dy[row+1]-dy[row]);
                }
            }
        }

        private void text(final String value, int x, final int y, final int scale) {
            for (int i = 0; i < value.length(); i++) {
                final HashMap<String, Integer> glyph = this.metrics.glyphs.get((int)value.charAt(i));
                if (glyph == null) { continue; }
                final int width = glyph.get("width");
                final int height = glyph.get("height");
                if (width > 0 && height > 0) {
                    this.canvas.getContext2d().drawImage(this.atlas, glyph.get("x"), glyph.get("y"), width, height,
                            x + glyph.get("xoffset") * scale, y + glyph.get("yoffset") * scale, width * scale, height * scale);
                }
                x += glyph.get("xadvance") * scale;
            }
        }

        private void drawButton(final ImageElement image, final int[] box, final String label) {
            this.panel(image, box[0], box[1], box[2], box[3], 10);
            this.text(label, box[0] + (box[2] - this.metrics.measure(label, 1)) / 2,
                    box[1] + (box[3] - this.metrics.lineHeight) / 2, 1);
        }
    }

    protected boolean dialogChoice(final String name, final int choice) {
        for (final WebDialog dialog : this.dialogs) {
            if (dialog.name.equals(name) && this.visibleLayer(dialog.layer) && dialog.choice == choice) { return true; }
        }
        return false;
    }
    private final float[] previewTint = {1, 1, 1};
    protected boolean releasedRight;
    protected boolean pinchEnabled;
    protected boolean pinching;
    private final HashMap<Integer, CoreTouch.Event> contactsById = new HashMap<>();

    protected double pinchCenter(final boolean horizontal) {
        if (!this.pinching) { return horizontal ? this.cursorX : this.cursorY; }
        double x = 0;
        double y = 0;
        for (final CoreTouch.Event contact : this.contactsById.values()) {
            x += contact.x();
            y += contact.y();
        }
        if (!this.pointer.point(x / 2, y / 2)) { return horizontal ? this.cursorX : this.cursorY; }
        return horizontal ? this.pointer.groundX() : this.pointer.groundY();
    }

    private void contacts(final CoreTouch.Event[] events) {
        if (!this.pinchEnabled) { return; }
        for (final CoreTouch.Event event : events) {
            if (event.kind.isEnd) {
                this.contactsById.remove(event.id);
            } else {
                this.contactsById.put(event.id, event);
            }
        }
        this.pinching = this.contactsById.size() == 2;
        if (this.pinching) { this.pressed = false; }
    }
    private final GDSceneSelection rectangleSelection = new GDSceneSelection();
    private final HashMap<Actor, GDSceneGridPath> navigation = new HashMap<>();
    private int paths;

    protected void selectUnits(final String name, final String addKey, final String subtractKey) {
        this.rectangleSelection.update(this.pieces, name, this.pressed, this.cursorX, this.cursorY,
                this.key(addKey), this.key(subtractKey));
    }

    private GDSceneGridPath.Navigation navigationProvider = GDSceneGridPath.GRID;

    protected final void useNavigation(final GDSceneGridPath.Navigation provider) {
        provider.terrain(this.terrains);
        this.navigationProvider = provider;
    }

    protected GDSceneGridPath navigator(final String name) { return this.navigator(this.first(name)); }

    private static final class WebGridCallbacks implements GDSceneHeightQuery, GDSceneTerrainAvailable, Runnable {
        private final GDWebScene scene;

        WebGridCallbacks(final GDWebScene scene) {
            this.scene = scene;
        }

        public double applyAsDouble(final double x, final double y) {
            return this.scene.terrainZ(x, y);
        }

        public boolean getAsBoolean() {
            return !this.scene.terrains.isEmpty();
        }

        public void run() {
            this.scene.paths++;
        }
    }

    protected GDSceneGridPath navigator(final Actor actor) {
        if (!this.navigation.containsKey(actor)) {
            final WebGridCallbacks callbacks = new WebGridCallbacks(this);
            final GDSceneGridPath path = new GDSceneGridPath(this.pieces, actor, callbacks, callbacks, callbacks);
            path.provider(this.navigationProvider);
            this.navigation.put(actor, path);
        }
        return this.navigation.get(actor);
    }
    protected final WebTweens tweens = new WebTweens();

    protected final class WebTweens extends GDSceneTweenTracks<Actor> {
        boolean enabled;
        private final HashMap<Button, Actor> sprites = new HashMap<>();
        private final HashMap<Actor, Caption> captions = new HashMap<>();
        private final CanvasElement tint = Document.get().createCanvasElement();

        void sprite(final Button button, final double width, final double height) {
            GDWebScene.this.overlayProxy(button.name, button.x, button.y, width, height);
            final Actor actor = GDWebScene.this.last();
            this.sprites.put(button, actor);
            this.views.put(actor, new View(width, height));
        }

        void label(final String name, final double x, final double y, final Caption label, final double size) {
            final Context2d context = GDWebScene.this.controls.getContext2d();
            context.setFont(size + "px sans-serif");
            final double width = Math.max(1, context.measureText(label.text).getWidth());
            GDWebScene.this.overlayProxy(name, x, y, width, size);
            final Actor actor = GDWebScene.this.last();
            this.captions.put(actor, label);
            actor.visible=true;
            this.views.put(actor, new View(width, size));
        }

        void text(final String name, final String value) {
            for (final Actor actor : this.captions.keySet()) {
                if (actor.matches(name) && GDWebScene.this.selection.getOrDefault(name, actor) == actor) {
                    this.captions.get(actor).update(value);
                }
            }
        }

        void flag(final String name, final String key, final boolean value) { GDWebScene.this.flag(name, key, value); }

        void drawLabels(final Context2d context) {
            for (final Actor actor : this.captions.keySet()) {
                if (!actor.visible || !GDWebScene.this.visibleLayer(actor.layer) || !GDWebScene.this.pieces.contains(actor)) { continue; }
                final View view = this.views.get(actor);
                context.save();
                context.translate(actor.x, actor.y);
                context.scale(actor.height / view.height, actor.height / view.height);
                context.setGlobalAlpha(view.opacity / 255);
                GDWebScene.this.paintCaption(context, this.captions.get(actor));
                context.restore();
            }
        }

        void drawSprite(final Context2d context, final Button button, final ImageElement icon) {
            final Actor actor = this.sprites.get(button);
            final View view = this.views.get(actor);
            if (actor.width <= 0 || actor.height <= 0 || view.opacity <= 0) { return; }
            context.save();
            context.translate(actor.x + actor.width * 0.5, actor.y + actor.height * 0.5);
            context.rotate(Math.toRadians(actor.angle));
            context.setGlobalAlpha(view.opacity / 255);
            if (view.color[0] == 1 && view.color[1] == 1 && view.color[2] == 1) {
                context.drawImage(icon, -actor.width * 0.5, -actor.height * 0.5, actor.width, actor.height);
            } else {
                if (this.tint.getWidth() != icon.getWidth()) { this.tint.setWidth(icon.getWidth()); }
                if (this.tint.getHeight() != icon.getHeight()) { this.tint.setHeight(icon.getHeight()); }
                final Context2d buffer = this.tint.getContext2d();
                buffer.clearRect(0, 0, icon.getWidth(), icon.getHeight());
                buffer.drawImage(icon, 0, 0);
                final ImageData image = buffer.getImageData(0, 0, icon.getWidth(), icon.getHeight());
                final CanvasPixelArray data = image.getData();
                for (int i = 0; i < data.getLength(); i += 4) {
                    for (int channel = 0; channel < 3; channel++) {
                        data.set(i + channel, Math.round(data.get(i + channel) * view.color[channel]));
                    }
                }
                buffer.putImageData(image, 0, 0);
                context.drawImage(this.tint, -actor.width * 0.5, -actor.height * 0.5, actor.width, actor.height);
            }
            context.restore();
        }

        boolean click(final String group) {
            if (this.enabled && GDWebScene.this.releasedLeft) {
                final double x = GDWebScene.this.pointerOnLayerX();
                final double y = GDWebScene.this.pointerOnLayerY();
                for (final Actor actor : this.views.keySet()) {
                    if (GDWebScene.this.belongs(actor.name, group) && x >= actor.x && x < actor.x + actor.width
                            && y >= actor.y && y < actor.y + actor.height) {
                        GDWebScene.this.selection.put(group, actor);
                        return true;
                    }
                }
                return GDWebScene.this.cursorRay(group, 100000);
            }
            return GDWebScene.this.releasedLeft && GDWebScene.this.belongs(GDWebScene.this.clickName, group);
        }
    }

    @Override boolean belongs(final String member, final String group) {
        return member.equals(group) || this.members.containsKey(group) && this.members.get(group).contains(member);
    }

    protected void addPanel(final String name, final double x, final double y, final double width, final double height,
            final String idle, final String hover, final String pressed, final String label, final double size,
            final String color, final double offset, final double left, final double top, final double right, final double bottom) {
        final Button button = new Button(name, "", idle, x, y, width, height, 0, 0);
        button.hover = hover;
        button.pressedImage = pressed;
        this.buttons.add(button);
        this.panelText.put(button, new Caption(name, x + (width + left - right) / 2, y + (height - size) / 2, "", size, color, label,
                Math.max(1, width - left - right), true));
    }

    protected double objectX(final String name) {
        if (this.labels.containsKey(name)) { return this.labels.get(name).x; }
        for (final Button button : this.buttons) {
            if (button.centered && button.name.equals(name)) { return button.x; }
        }
        return this.first(name).x;
    }

    protected double objectY(final String name) {
        if (this.labels.containsKey(name)) { return this.labels.get(name).y; }
        for (final Button button : this.buttons) {
            if (button.centered && button.name.equals(name)) { return button.y; }
        }
        return this.first(name).y;
    }
    protected void setX(final String name, final double value) {
        if (this.selection.containsKey(name)) { this.first(name).x = value; return; }
        for (final Actor actor : this.pickedCount(name) > 0 ? this.picked : this.pieces) {
            if (actor.matches(name)) { actor.x = value; }
        }
    }

    protected void aimAt(final String name) {
        final double x = this.centerX(name) - this.cameraX;
        final double y = this.centerY(name) - this.cameraY;
        this.yaw = Math.atan2(y, x);
        this.pitch = Math.atan2(this.cameraZ - this.first(name).centerZ(), Math.sqrt(x * x + y * y));
        this.cameraConfigured = true;
    }

    protected void openLayer(final String name, final boolean visible) {
        if (visible) { this.hiddenLayers.remove(name); } else { this.hiddenLayers.add(name); }
    }

    protected boolean visibleLayer(final String name) { return !this.hiddenLayers.contains(name); }

    private void paintCaption(final Context2d context, final Caption caption) {
        if (!caption.visible || this.hiddenLayers.contains(caption.layer)) { return; }
        context.setFillStyle("rgb(" + caption.rgb.replace(';', ',') + ")");
        context.setFont(caption.size + "px sans-serif");
        context.setTextAlign(caption.centered ? "center" : "left");
        context.setTextBaseline("top");
        final double x = caption.x;
        final double available = caption.centered ? 2 * Math.min(x, this.width - x) : this.width - x;
        final double limit = caption.width > 0 ? caption.width : Math.max(1, available);
        double y = caption.y;
        for (final String line : caption.text.split("\n")) {
            context.fillText(line, x, y, limit);
            y += caption.size * 1.15;
        }
    }
    private final HashMap<String, Float> pendingSounds = new HashMap<>();
    private final HashMap<String, CoreSound> sounds = new HashMap<>();
    private double previousTime;

    protected boolean pressed;
    protected double cursorX;
    protected double cursorY;
    private final HashMap<Button, ImageElement> icons = new HashMap<>();
    private final HashSet<Button> labelIcons = new HashSet<>();
    private final GDSceneBody preview = new GDSceneBody("", false, 0);
    private final CanvasElement controls = Document.get().createCanvasElement();
    private int screenWidth;
    private int screenHeight;
    private int hovered = -1;
    private int buttonDown = -1;
    private boolean onGround;

    protected Marker marker(final String name) {
        return this.markers.get(name);
    }

    protected void discard(final String name) {
        for (int i = this.buttons.size() - 1; i >= 0; i--) {
            final Button button = this.buttons.get(i);
            if (this.belongs(button.name, name)) {
                this.icons.remove(button);
                this.panelText.remove(button);
                this.buttons.remove(i);
                this.hovered = -1;
                this.buttonDown = -1;
            }
        }
        for (int i = this.sticks.size() - 1; i >= 0; i--) {
            if (this.belongs(this.sticks.get(i).name, name)) { this.sticks.remove(i); }
        }
        this.labels.remove(name);
        for (int i = this.pieces.size() - 1; i >= 0; i--) {
            if (this.pieces.get(i).matches(name)) { this.pieces.remove(i); }
        }
    }

    protected void outline(final String name, final boolean enabled) {
        for (final Button button : this.buttons) {
            if (name.equals(button.name)) { button.outlined = enabled; }
        }
    }

    protected void visible(final String name, final boolean shown) {
        if (this.placements.visible(name, shown)) { return; }
        if (this.overlays.enabled && this.selection.containsKey(name)) {
            this.selection.get(name).visible = shown;
            return;
        }
        for (final Actor lamp : this.lamps) {
            if (lamp.matches(name)) { lamp.visible = shown; }
        }
        for (final Stick item : this.sticks) {
            if (item.name.equals(name) || item.groups.contains(name)) { item.visible = shown; }
        }
        if (this.labels.containsKey(name)) { this.labels.get(name).visible = shown; }
        if (this.markers.containsKey(name)) { this.marker(name).visible = shown; }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { actor.visible = shown; }
        }
        for (final Button button : this.buttons) {
            if (button.name.equals(name)) { button.visible = shown; }
        }
    }

    protected boolean isShown(final String name) {
        if (this.markers.containsKey(name)) { return this.marker(name).visible; }
        for (final Button button : this.buttons) {
            if (button.name.equals(name) && button.visible && this.visibleLayer(button.layer)) { return true; }
        }
        if (this.labels.containsKey(name)) {
            final Caption label = this.labels.get(name);
            return label.visible && this.visibleLayer(label.layer);
        }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name) && actor.visible && !this.hiddenLayers.contains(actor.layer)) { return true; }
        }
        return false;
    }

    protected void position(final String name, final double x, final double y) {
        if (this.selection.containsKey(name)) {
            this.selection.get(name).move(x, y);
            return;
        }
        for (final Actor lamp : this.lamps) {
            if (lamp.matches(name)) { lamp.move(x, y); }
        }
        if (this.markers.containsKey(name)) {
            this.marker(name).x = x;
            this.marker(name).y = y;
        }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { actor.move(x, y); }
        }
    }

    protected double dimension(final String name, final boolean horizontal) {
        if (this.labels.containsKey(name)) {
            final Caption label=this.labels.get(name);
            if (!horizontal) { return label.size; }
            final Context2d context=this.controls.getContext2d();
            context.setFont(label.size+"px sans-serif");
            return context.measureText(label.text).getWidth();
        }
        if (this.markers.containsKey(name)) {
            final Marker marker = this.marker(name);
            return horizontal ? marker.width : marker.height;
        }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { return horizontal ? actor.width : actor.height; }
        }
        return 0;
    }

    protected double centerX(final String name) {
        if (this.selection.containsKey(name)) { return this.first(name).centerX(); }
        if (this.markers.containsKey(name)) { return this.marker(name).centerX(); }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { return actor.centerX(); }
        }
        return 0;
    }

    protected double centerY(final String name) {
        if (this.selection.containsKey(name)) { return this.first(name).centerY(); }
        if (this.markers.containsKey(name)) { return this.marker(name).centerY(); }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { return actor.centerY(); }
        }
        return 0;
    }

    protected boolean overlaps(final String name, final String group) {
        if (this.bombs.enabled() || this.overlays.enabled) {
            final boolean reverse = this.bombs.enabled() && !this.selection.containsKey(name);
            final Actor actor = this.selection.get(reverse ? group : name);
            final String otherName = reverse ? name : group;
            if (actor != null) {
                for (final Actor other : this.pieces) {
                    if (other != actor && other.matches(otherName) && this.overlapPair(actor, other)) {
                        this.selection.put(otherName, other);
                        return true;
                    }
                }
                return false;
            }
        }
        if (this.fields.has(group)) {
            return Double.isFinite(this.fields.height(group, this.centerX(name), this.centerY(name)));
        }
        if (!this.markers.containsKey(name)) { return this.events.overlap(name, group); }
        if (!this.onGround) { return false; }
        final Marker marker = this.marker(name);
        for (final Actor actor : this.pieces) {
            if (actor.matches(group) && Math.abs(actor.centerX() - marker.centerX()) < (actor.width + marker.width) / 2
                    && Math.abs(actor.centerY() - marker.centerY()) < (actor.height + marker.height) / 2) {
                return true;
            }
        }
        return false;
    }

    protected void create(final String group, final String animation, final double x, final double y) {
        final Actor type = this.templates.get(animation);
        if (type == null || !type.matches(group)) { throw new IllegalArgumentException("Unknown template " + animation); }
        final Actor actor = new Actor(type.name, type.asset, type.groups, type.model, type.draggable, type.repeat,
                x, y, 0, type.width, type.height, type.depth, type.angle, type.rotationY);
        actor.centerAtOrigin = type.centerAtOrigin;
        actor.centeredZ = type.centeredZ;
        actor.modelRotationX = type.modelRotationX;
        actor.modelRotationZ = type.modelRotationZ;
        actor.originX = type.originX;
        actor.originY = type.originY;
        actor.meshShiftY = type.meshShiftY;
        actor.meshShiftZ = type.meshShiftZ;
        actor.tileScale = type.tileScale;
        actor.layer = type.layer;
        actor.solid = type.solid;
        actor.casts = type.casts;
        actor.outsideBorder = type.outsideBorder;
        actor.shotCooldown = type.shotCooldown;
        actor.shotLayer = type.shotLayer;
        actor.rotateShot = type.rotateShot;
        actor.copyPhysics(type);
        for (final GDSceneCar3D control : type.carControllers) {
            actor.carControllers.add(control.copyFor(actor));
        }
        actor.cameraConfig = type.cameraConfig;
        actor.initialStrings.putAll(type.initialStrings);
        actor.variables.putAll(type.variables);
        actor.topTexture = type.topTexture;
        actor.leftTexture = type.leftTexture;
        actor.rightTexture = type.rightTexture;
        actor.front = type.front;
        actor.hasFace = type.hasFace;
        if (this.navigation.containsKey(type)) { this.navigator(actor).copySettings(this.navigator(type)); }
        this.add(actor);
        if (actor.cameraConfig.length > 0) { this.activateCamera(actor, true); }
        this.events.all(animation);
        this.selection.put(animation, actor);
        this.selection.put(group, actor);
    }

    protected boolean overButton(final String name) {
        if (this.widgets.hit(name, this.previousX, this.previousY)) { return true; }
        // Events can target a picked ground-plane control even when its sprite is hidden.
        if (this.selection.containsKey(name)) {
            final Actor selected = this.selection.get(name);
            if (!selected.model && selected.depth == 0) {
                return this.onGround && Math.abs(this.cursorX - selected.centerX()) <= selected.width / 2
                        && Math.abs(this.cursorY - selected.centerY()) <= selected.height / 2;
            }
        }
        return this.hovered >= 0 && this.buttons.get(this.hovered).name.equals(name);
    }

    private boolean updateCursor(final double x, final double y) {
        if (this.screenWidth <= 0 || this.screenHeight <= 0) { return false; }
        final double uiX = x * this.width / this.screenWidth;
        final double uiY = y * this.height / this.screenHeight;
        if (this.cursorKnown) {
            this.deltaX += uiX - this.previousX;
            this.deltaY += uiY - this.previousY;
        }
        this.previousX = uiX;
        this.previousY = uiY;
        this.cursorKnown = true;
        this.hovered = -1;
        for (int i = this.buttons.size() - 1; i >= 0; i--) {
            final Button button = this.buttons.get(i);
            if (!button.visible || !button.interactive || this.hiddenLayers.contains(button.layer)) { continue; }
            if (this.pointerLocked && this.slots.containsKey(button)) { continue; }
            final ImageElement icon = this.icons.get(button);
            if (this.tweens.sprites.containsKey(button)) { continue; }
            final double scaleX = button.width > 0 ? button.width / icon.getWidth() : 1;
            final double scaleY = button.height > 0 ? button.height / icon.getHeight() : 1;
            final double localX = (uiX - button.x) / scaleX + (button.centered ? icon.getWidth() * 0.5 : button.originX);
            final double localY = (uiY - button.y) / scaleY + (button.centered ? icon.getHeight() * 0.5 : button.originY);
            if (localX >= 0 && localY >= 0 && localX < icon.getWidth() && localY < icon.getHeight()) {
                this.hovered = i;
                break;
            }
        }
        this.onGround = this.pointer.point(x, y);
        if (this.onGround) {
            this.cursorX = this.pointer.groundX();
            this.cursorY = this.pointer.groundY();
        }
        return this.onGround;
    }

    private void identifyMatchingIcons() {
        // Distinct choices may share a replacement texture. Compare their pixels once, at load time.
        final HashMap<Button, CanvasPixelArray> samples = new HashMap<>();
        for (final Button button : this.buttons) {
            if (button.animation.isEmpty()) { continue; }
            final ImageElement icon = this.icons.get(button);
            final int w = icon.getWidth();
            final int h = icon.getHeight();
            if (w <= 0 || h <= 0) { continue; }
            this.controls.setWidth(w);
            this.controls.setHeight(h);
            final Context2d context = this.controls.getContext2d();
            context.drawImage(icon, 0, 0);
            final CanvasPixelArray pixels = context.getImageData(0, 0, w, h).getData();
            for (final Button other : samples.keySet()) {
                if (!button.name.equals(other.name) || button.animation.equals(other.animation)
                        || w != this.icons.get(other).getWidth() || h != this.icons.get(other).getHeight()) { continue; }
                final CanvasPixelArray previous = samples.get(other);
                int i = 0;
                while (i < pixels.getLength() && pixels.get(i) == previous.get(i)) { i++; }
                if (i == pixels.getLength()) {
                    this.labelIcons.add(button);
                    this.labelIcons.add(other);
                }
            }
            samples.put(button, pixels);
        }
    }

    private void paintControls() {
        final Context2d context = this.controls.getContext2d();
        context.clearRect(0, 0, this.width, this.height);
        for (final Particle particle : this.particles) {
            final double size = this.project(particle.x, particle.y, particle.z) * particle.emitter.size;
            if (size <= 0 || !this.particleImages.containsKey(particle.emitter.image)) { continue; }
            context.setGlobalAlpha(Math.max(0, 1 - particle.age / particle.life));
            context.drawImage(this.particleImages.get(particle.emitter.image), this.projectedX - size / 2,
                    this.projectedY - size / 2, size, size);
        }
        context.setGlobalAlpha(1);
        if (this.hasReticle && this.visibleLayer(this.reticleLayer)) {
            final double x = this.followsCursor ? this.pointerOnLayerX() : this.reticleX;
            final double y = this.followsCursor ? this.pointerOnLayerY() : this.reticleY;
            context.setFillStyle(this.reticleColor);
            context.fillRect(x - 9, y - 1, 18, 2);
            context.fillRect(x - 1, y - 9, 2, 18);
        }
        for (final Stick stick : this.sticks) {
            if (!stick.visible || this.hiddenLayers.contains(stick.layer)) { continue; }
            final ImageElement base = this.stickImages.get(stick.base);
            final ImageElement thumb = this.stickImages.get(stick.thumb);
            context.drawImage(base, stick.x - base.getWidth() * 0.5, stick.y - base.getHeight() * 0.5);
            context.drawImage(thumb, stick.x + (stick.dx * base.getWidth() - thumb.getWidth()) * 0.5,
                    stick.y + (stick.dy * base.getHeight() - thumb.getHeight()) * 0.5);
        }
        for (final Button button : this.buttons) {
            if (!button.visible || this.hiddenLayers.contains(button.layer)) { continue; }
            final ImageElement icon = this.icons.get(button);
            if (this.tweens.sprites.containsKey(button)) {
                this.tweens.drawSprite(context, button, icon);
                continue;
            }
            final double w = button.width > 0 ? button.width : icon.getWidth();
            final double h = button.height > 0 ? button.height : icon.getHeight();
            final double x = button.x - (button.centered ? w * 0.5 : button.originX * w / icon.getWidth());
            final double y = button.y - (button.centered ? h * 0.5 : button.originY * h / icon.getHeight());
            context.setGlobalAlpha(button.opacity);
            if (!button.checked.isEmpty() && this.tool(button.name).equals(button.animation)) {
                context.drawImage(this.panelImages.get(button.checked), x, y, w, h);
            } else if (this.panelText.containsKey(button)) {
                final String state = this.buttonDown >= 0 && this.buttons.get(this.buttonDown) == button
                        ? button.pressedImage : this.hovered >= 0 && this.buttons.get(this.hovered) == button ? button.hover : "";
                context.drawImage(this.panelImages.containsKey(state) ? this.panelImages.get(state) : icon, x, y, w, h);
                this.paintCaption(context, this.panelText.get(button));
            } else {
                context.drawImage(icon, x, y, w, h);
            }
            if (this.labelIcons.contains(button) && w > 10 && h > 10) {
                context.setFont("bold 15px sans-serif");
                context.setTextBaseline("middle");
                context.setTextAlign("center");
                context.setFillStyle("#ffffff");
                context.fillText(button.animation, x + w / 2, y + h / 2, w - 8);
            }
            if (button.outlined) {
                context.setLineWidth(3);
                context.setStrokeStyle("#ffb633");
                context.strokeRect(x, y, w, h);
            }
            context.setGlobalAlpha(1);
        }
        this.overlays.paint(context);
        this.tweens.drawLabels(context);
        this.widgets.draw(this.widgets.painter);
        for (final WebPrompt prompt : this.prompts.values()) { prompt.paint(context); }
        for (final Caption caption : this.labels.values()) {
            if (!this.floatingLabels.contains(caption.name)) { this.paintCaption(context, caption); }
        }
        for (int index = this.popups.size() - 1; index >= 0; index--) {
            final double age = this.elapsed - this.popupTimes.get(index);
            final double duration = this.popupDurations.get(index);
            if (age >= duration) {
                this.popups.remove(index);
                this.popupTimes.remove(index);
                this.popupDurations.remove(index);
            } else {
                context.save();
                context.setGlobalAlpha(1 - age / duration);
                context.translate(0, this.floatingOffset(this.popups.get(index).name,age));
                this.paintCaption(context, this.popups.get(index));
                context.restore();
            }
        }
        for (final WebDialog dialog : this.dialogs) {
            if (this.visibleLayer(dialog.layer)) { context.drawImage(dialog.canvas, dialog.x, dialog.y); }
        }
        if ("portrait".equals(this.screenOrientation) && this.screenWidth>this.screenHeight
                || "landscape".equals(this.screenOrientation) && this.screenWidth<=this.screenHeight) {
            context.save();
            context.setFillStyle("rgba(0,0,0,0.8)");
            context.fillRect(0,0,this.width,this.height);
            context.setFont("bold 30px sans-serif");
            context.setFillStyle("#ffffff");
            context.setTextAlign("center");
            context.fillText(this.rotationMessage,this.width*0.5,this.height*0.5);
            context.restore();
        }
    }

    protected final class Actor extends GDSceneBody {
        int lampOffset;
        double brightness;
        final String asset;
        final String[] groups;
        final boolean draggable;
        final boolean repeat;
        boolean fit;
        boolean eye;
        boolean casts;
        boolean solid;
        boolean front;
        boolean hasFace = true;
        private final String[] faces = new String[6];

        String[] textures() {
            if (this.depth <= 0 || this.model || !this.solid && this.topTexture.isEmpty()) { return GDWebScene.NO_FACES; }
            final String side = this.topTexture.isEmpty() ? this.asset : this.topTexture;
            this.faces[0] = this.front ? (this.frontTexture.isEmpty() ? this.asset : this.frontTexture) : "";
            this.faces[1] = this.asset;
            this.faces[2] = side;
            this.faces[3] = side;
            this.faces[4] = this.leftTexture.isEmpty() ? side : this.leftTexture;
            this.faces[5] = this.rightTexture.isEmpty() ? side : this.rightTexture;
            return this.faces;
        }
        boolean transparent;
        boolean topRepeat;
        double tileScale = 1;
        String leftTexture = "";
        String rightTexture = "";
        String topTexture = "";
        float[] tint = {1, 1, 1};
        private String zTrack = "";

        Actor(final String name, final String asset, final String[] groups, final boolean model,
                final boolean draggable, final boolean repeat, final double x, final double y, final double z,
                final double width, final double height, final double depth, final double angle, final double rotationY) {
            super(name, model, angle);
            this.asset = asset;
            this.groups = groups;
            this.draggable = draggable;
            this.repeat = repeat;
            this.move(x, y);
            this.z = z;
            this.width = width;
            this.height = height;
            this.depth = depth;
            this.angle = angle;
            this.rotationY = rotationY;
        }

        @Override
        boolean matches(final String target) {
            if (this.name.equals(target)) { return true; }
            for (final String group : this.groups) {
                if (target.equals(group)) { return true; }
            }
            return GDWebScene.this.members.containsKey(target) && GDWebScene.this.members.get(target).contains(this.name);
        }

        void snap(final double dx, final double dy, final double originX, final double originY) {
            this.move(originX + Math.round((this.x - originX) / dx) * dx,
                    originY + Math.round((this.y - originY) / dy) * dy);
        }

        void removeTween(final String key) {
            this.stopValue(key, false);
            GDWebScene.this.tweens.cancel(this, key);
            if (this.zTrack.equals(key)) { this.zTrack = ""; }
        }

        void tweenZ(final String key, final double z, final String easing, final double duration) {
            if (!this.zTrack.isEmpty()) { this.removeTween(this.zTrack); }
            this.zTrack = key;
            GDWebScene.this.tweens.start(this, key, "Z", z, easing, duration);
        }

        boolean hasTween(final String key) {
            return this.valueKey.equals(key) || this.scaleKey.equals(key) || this.zTrack.equals(key);
        }

        boolean finished(final String key) {
            return this.scaleFinished(key) || this.valueFinished(key);
        }

        void finishTween() {
            if (!this.zTrack.isEmpty() && GDWebScene.this.tweens.progress(this, this.zTrack) >= 1) {
                final String key = this.zTrack;
                this.removeTween(key);
                GDWebScene.this.completed(this, key);
            }
        }
    }

    protected static float[] color(final String rgb) {
        final String[] values = rgb.split(";");
        return new float[]{Float.parseFloat(values[0]) / 255f, Float.parseFloat(values[1]) / 255f,
                Float.parseFloat(values[2]) / 255f};
    }

    protected void addToGroup(final String group, final String member) {
        if (!this.members.containsKey(group)) { this.members.put(group, new HashSet<String>()); }
        this.members.get(group).add(member);
    }

    protected void registerIllumination(final String name, final String kind, final double amount) {
        this.effects.put(name, kind);
        this.intensity.put(name, amount);
    }

    protected void light(final double elevation, final double rotation) {
        this.sunElevation = elevation;
        this.sunRotation = rotation;
    }

    protected void fitModel(final Actor piece) { piece.fit = true; }

    protected void camera(final Actor actor) {
        this.cameraConfigured = true;
        actor.eye = true;
        this.cameraX = actor.centerX();
        this.cameraY = actor.centerY();
        this.cameraZ = actor.z;
        this.yaw = Math.toRadians(actor.angle);
        this.pitch = Math.toRadians(actor.rotationY);
    }

    protected double randomStep(final double low, final double high, final double step) {
        if (step <= 0) { return low; }
        return low + step * Math.floor(Math.random() * (1 + Math.floor((high - low) / step)));
    }

    protected void sound(final String file, final double volume, final double rate) {
        final int dot = file.lastIndexOf('.');
        final String stem = (dot < 0 ? file : file.substring(0, dot)).toLowerCase().replace(' ', '_');
        this.pendingSounds.put("wav/" + stem, (float)this.soundLevel(volume));
    }

    protected GDWebScene nextScene(final int index) throws Exception { return this; }
    protected void start() { }
    protected void clicked(final Button button) { }
    protected void frame(final double seconds) { }
    protected void dragged(final Actor picked) { }
    protected void dropped(final Actor picked) { }
    protected void completed(final Actor picked, final String key) { }

    private void input(final Pointer.Event event) {
        if (this.screenWidth <= 0 || this.screenHeight <= 0) { return; }
        final boolean stop = event.kind == Pointer.Event.Kind.END || event.kind == Pointer.Event.Kind.CANCEL;
        for (final Stick stick : this.sticks) {
            if (!stick.held && (!stick.enabled || !stick.visible || this.hiddenLayers.contains(stick.layer))) { continue; }
            final ImageElement base = this.stickImages.get(stick.base);
            final double x = (event.x() * this.width / this.screenWidth - stick.x) * 2 / base.getWidth();
            final double y = (event.y() * this.height / this.screenHeight - stick.y) * 2 / base.getHeight();
            if (stick.move(x, y, event.kind == Pointer.Event.Kind.START, stop)) { return; }
        }
        final boolean hit = this.updateCursor(event.x(), event.y());
        if (event.kind == Pointer.Event.Kind.START) {
            this.justPressed = true;
            this.buttonDown = this.hovered;
            this.pressed = this.hovered < 0 && (hit || !this.controllers.isEmpty());
            if (this.hovered >= 0) { return; }
        } else if (event.kind == Pointer.Event.Kind.END || event.kind == Pointer.Event.Kind.CANCEL) {
            this.releasedLeft = event.kind == Pointer.Event.Kind.END;
            if (this.releasedLeft) {
                for (final WebDialog dialog : this.dialogs) {
                    if (this.visibleLayer(dialog.layer)) { dialog.release(this.previousX, this.previousY); }
                }
            }
            this.pressed = false;
            if (this.buttonDown >= 0) {
                if (event.kind == Pointer.Event.Kind.END && this.buttonDown == this.hovered) {
                    final Button button = this.buttons.get(this.buttonDown);
                    this.clickFlipped = button.flippedX;
                    this.clickName = button.name;
                    this.placements.choose(button);
                    if (this.slots.containsKey(button)) { this.selection.put(button.name, this.slots.get(button)); }
                    if (!button.checked.isEmpty()) {
                        this.tool(button.name, this.tool(button.name).equals(button.animation) ? "None" : button.animation);
                    }
                    this.clicked(this.buttons.get(this.buttonDown));
                }
                this.buttonDown = -1;
                return;
            }
        }
        if (event.kind == Pointer.Event.Kind.START && hit && this.grab.isEmpty()) {
            for (int index = this.pieces.size() - 1; index >= 0; index--) {
                final Actor actor = this.pieces.get(index);
                if (actor.draggable && actor.visible && actor.enabled
                        && this.pointer.grab(actor.x, actor.y, actor.z, actor.width, actor.height, actor.depth)) {
                    this.grab.add(actor);
                    this.dragged(actor);
                    return;
                }
            }
        } else if (!this.grab.isEmpty()) {
            final Actor actor = this.grab.get(0);
            if (hit && event.kind != Pointer.Event.Kind.CANCEL) {
                actor.move(this.pointer.dragX(), this.pointer.dragY());
            }
            if (event.kind.isEnd) {
                this.grab.clear();
                this.dropped(actor);
            }
        }
    }

    private void initialize(final Platform platform, final GDWebSceneRenderer renderer) {
        this.bindStorage(this.title,new GDWebSceneStorage(platform));
        if (this.spheres.customSolver) {
            this.triangleRenderer = renderer;
        }
        for (final Actor tree : this.vegetation) {
            final double scale = tree.depth / Math.max(0.000001, renderer.modelSize(tree.asset, 1));
            tree.width = scale * renderer.modelSize(tree.asset, 0);
            tree.height = scale * renderer.modelSize(tree.asset, 2);
        }
        for (final Actor type : this.templates.values()) {
            if (type.model || type.fit) { renderer.fitModel(type, type.asset, type.fit); }
        }
        for (final Marker marker : this.markers.values()) {
            final ImageElement image = renderer.image(marker.frames.get(marker.animation));
            marker.width = image.getWidth();
            marker.height = image.getHeight();
        }
        if (this.widgets.enabled() || !this.prompts.isEmpty() || this.hasReticle || !this.buttons.isEmpty() || !this.sticks.isEmpty() || !this.labels.isEmpty() || !this.emitters.isEmpty() || !this.dialogs.isEmpty()) {
            for (final WebPrompt prompt : this.prompts.values()) { prompt.load(renderer); }
            for (final Emitter emitter : this.emitters.values()) {
                if (!emitter.image.isEmpty()) { this.particleImages.put(emitter.image, renderer.image(emitter.image)); }
            }
            for (final Stick stick : this.sticks) {
                this.stickImages.put(stick.base, renderer.image(stick.base));
                this.stickImages.put(stick.thumb, renderer.image(stick.thumb));
            }
            this.overlays.load(renderer);
            this.widgets.load(renderer);
            for (final Button button : this.buttons) {
                this.icons.put(button, renderer.image(button.image));
                if (!button.checked.isEmpty()) { this.panelImages.put(button.checked, renderer.image(button.checked)); }
            }
            for (final Button button : this.panelText.keySet()) {
                if (!button.hover.isEmpty()) { this.panelImages.put(button.hover, renderer.image(button.hover)); }
                if (!button.pressedImage.isEmpty()) { this.panelImages.put(button.pressedImage, renderer.image(button.pressedImage)); }
            }
            this.identifyMatchingIcons();
            this.controls.setWidth(this.width);
            this.controls.setHeight(this.height);
            final Style style = this.controls.getStyle();
            style.setPosition(Style.Position.ABSOLUTE);
            style.setLeft(0, Style.Unit.PX);
            style.setTop(0, Style.Unit.PX);
            style.setWidth(100, Style.Unit.PCT);
            style.setHeight(100, Style.Unit.PCT);
            style.setProperty("pointerEvents", "none");
            Document.get().getElementById("playn-root").appendChild(this.controls);
        }
        for (final Actor actor : this.pieces) {
            if (actor.model || actor.fit) { renderer.fitModel(actor, actor.asset, actor.fit); }
            if (actor.sphere && actor.pushable) {
                this.spheres.active = true;
                if (this.spheres.customSolver) { actor.centerAtOrigin = true; }
            }
            if (actor.meshCollider && actor.model) {
                this.meshContacts.put(actor, renderer.collisionFaces(actor, actor.asset));
            }
        }
        if (!this.cameraConfigured) {
            this.cameraX = this.width / 2.0;
            this.cameraY = this.height / 2.0;
            this.cameraZ = this.height / (2 * Math.tan(Math.toRadians(this.fov) / 2));
            this.pitch = Math.PI / 2;
            this.yaw = -Math.PI / 2;
        }
        this.start();
        this.events.save();
        this.previousTime = platform.time();
    }

    private void tick(final Platform platform, final GDWebSceneRenderer renderer) {
        if (this.current.restartAt >= 0 && this.current.elapsed >= this.current.restartAt) {
            this.current.pendingScene = this.current.sceneIndex;
        }
        if (this.current.popPending) {
            this.current.popPending = false;
            if (!this.savedScenes.isEmpty()) {
                this.current.controls.removeFromParent();
                this.current = this.savedScenes.remove(this.savedScenes.size() - 1);
                this.current.previousTime = platform.time();
                this.current.keys.clear();
                Document.get().getElementById("playn-root").appendChild(this.current.controls);
            }
        } else if (this.current.pendingScene >= 0) {
            try {
                final GDWebScene previous = this.current;
                this.current = previous.nextScene(previous.pendingScene);
                this.current.globalVolume=previous.globalVolume;
                this.current.sceneIndex = previous.pendingScene;
                previous.placements.transfer(this.current);
                if (previous.pushPending) { this.savedScenes.add(previous); }
                previous.pushPending = false;
                previous.pendingScene = -1;
                previous.controls.removeFromParent();
                this.current.initialize(platform, renderer);
            } catch (final Exception failure) {
                throw new IllegalStateException("Could not switch WebGL layout", failure);
            }
        }
        this.current.render(platform, renderer);
    }

    public boolean launch(final Platform platform) {
        if (this.pieces.isEmpty() && this.buttons.isEmpty() && this.labels.isEmpty()
                && this.fields.empty() && this.terrains.isEmpty() && this.sticks.isEmpty()) { return false; }
        final GDWebSceneRenderer renderer = new GDWebSceneRenderer(platform.graphics().gl);
        this.initialize(platform, renderer);
        platform.input().touchEvents.connect(new Slot<CoreTouch.Event[]>() {
            @Override public void onEmit(final CoreTouch.Event[] events) {
                GDWebScene.this.current.contacts(events);
            }
        });
        platform.input().keyboardEvents.connect(new CoreKeyboard.KeySlot() {
            @Override public void onEmit(final CoreKeyboard.KeyEvent event) {
                final String name = event.key.name();
                if (event.down) {
                    final char last = name.charAt(name.length() - 1);
                    GDWebScene.this.current.lastPressedKey = Character.isDigit(last) ? "Num" + last : name;
                    if (GDWebScene.this.current.keys.add(name)) { GDWebScene.this.current.keyEdges.add(name); }
                } else {
                    GDWebScene.this.current.keys.remove(name);
                    GDWebScene.this.current.events.release(name.length() == 1 ? name.toLowerCase()
                            : name.substring(0, 1) + name.substring(1).toLowerCase());
                }
            }
        });
        platform.input().mouseEvents.connect(new Mouse.WheelSlot() {
            @Override public void onEmit(final Mouse.WheelEvent event) {
                GDWebScene.this.current.wheel -= event.velocity;
            }
        });
        platform.input().mouseEvents.connect(new Mouse.ButtonSlot() {
            @Override public void onEmit(final Mouse.ButtonEvent event) {
                if (event.button == Mouse.ButtonEvent.Id.RIGHT) {
                    final GDWebScene scene = GDWebScene.this.current;
                    scene.rightHeld = event.down;
                    if (!event.down) { scene.releasedRight = scene.updateCursor(event.x(), event.y()); }
                }
            }
        });
        platform.input().mouseEvents.connect(new Mouse.MotionSlot() {
            @Override public void onEmit(final Mouse.MotionEvent event) {
                GDWebScene.this.current.updateCursor(event.x(), event.y());
            }
        });
        final Pointer events = new Pointer(platform);
        events.events.connect(new Slot<Pointer.Event>() {
            @Override public void onEmit(final Pointer.Event event) { GDWebScene.this.current.input(event); }
        });
        platform.frame.connect(new Slot<Platform>() {
            @Override public void onEmit(final Platform current) { GDWebScene.this.tick(current, renderer); }
        });
        return true;
    }

    private int diagnosticFrame;
    private int diagnosticMovementFrames;

    /** The local smoke test requests a compact reading on the page body. No network or external logging. */
    private void reportJolt() {
        if (!this.spheres.customSolver || !Document.get().getBody().hasAttribute("data-gd-jolt-check")) { return; }
        this.diagnosticFrame++;
        if (this.key("W") || this.key("A") || this.key("S") || this.key("D") || this.key("Up")
                || this.key("Left") || this.key("Down") || this.key("Right") || this.key("Space")) {
            this.diagnosticMovementFrames++;
        }
        if (this.diagnosticFrame%3 != 1) { return; }
        String body="";
        for (final Actor actor : this.pieces) {
            if (actor.physicsActive && (actor.characterBody || !actor.carControllers.isEmpty())) {
                body=" actor="+actor.name+" pos="+Math.round(actor.x)+","+Math.round(actor.y)+","+Math.round(actor.z);
                break;
            }
        }
        Document.get().getBody().setAttribute("data-gd-jolt-reading","frame="+this.diagnosticFrame
                +" movement="+this.diagnosticMovementFrames+" "+this.spheres.statistics()+body
                +(this.navigationProvider==GDSceneGridPath.GRID ? "" : " "+this.navigationProvider.statistics()));
    }

    private void render(final Platform platform, final GDWebSceneRenderer renderer) {
        final double now = platform.time();
        final double delta = this.clockScale * Math.max(0, Math.min(0.1, (now - this.previousTime) / 1000));
        this.previousTime = now;
        this.elapsed += delta;
        this.selection.clear();
        this.picked.clear();
        this.events.update();
        this.placements.begin();
        for (final WebPrompt prompt : this.prompts.values()) { prompt.begin(); }
        if (this.bombs.enabled()) { this.bombs.advance(delta); }
        this.platformMotion.advance(delta);
        this.resumeDue();
        this.fired.clear();
        this.advanceParticles(delta);
        for (int i = this.pieces.size() - 1; i >= 0; i--) {
            final Actor actor = this.pieces.get(i);
            actor.x += actor.persistentX * delta;
            actor.y += actor.persistentY * delta;
            if (actor.outsideBorder >= 0 && this.screenWidth > 0 && this.screenHeight > 0
                    && (this.project(actor.centerX(), actor.centerY(), actor.centerZ()) <= 0
                    || actor.outside(this.projectedX, this.projectedY, this.width, this.height))) {
                this.pieces.remove(i);
                this.expired++;
            }
        }
        if ((this.spheres.active || this.spheres.customSolver) && delta > 0) {
            this.spheres.step(delta, this.hasProjectileBodies, !this.controllers.isEmpty());
        }
        this.tweens.advance(delta);
        this.widgets.update(delta);
        if (this.overlays.enabled || this.widgets.enabled()) {
            for (final Actor actor : this.pieces) {
                actor.advanceScale(delta);
                actor.advanceValue(delta);
            }
        }
        for (final Actor actor : this.pieces) {
            actor.advanceTurn(this.timeFromStart());
            actor.finishTween();
        }
        this.frame(delta);
        this.placements.release();
        this.contactsBefore.clear();
        this.contactsBefore.addAll(this.contactsNow);
        this.contactsNow.clear();
        for (final WebDialog dialog : this.dialogs) { dialog.choice = -1; }
        this.justPressed = false;
        this.keyEdges.clear();
        this.wheel = 0;
        for (final GDSceneCharacter3D<Actor> controller : this.controllers) { controller.update(delta); }
        for (final GDSceneGridPath path : this.navigation.values()) { path.move(delta); }
        for (final Actor actor : this.pieces) {
            if (actor.physicsActive && delta > 0) {
                for (final GDSceneCar3D car : actor.carControllers) { car.update(delta); }
            }
            if (actor.gravity > 0 && delta > 0) {
                actor.advancePlatform(this.pieces, delta);
            } else if (actor.maximum > 0) {
                double x = (this.key("Right") ? 1 : 0) - (this.key("Left") ? 1 : 0);
                double y = (this.key("Down") ? 1 : 0) - (this.key("Up") ? 1 : 0);
                for (final Stick stick : this.sticks) {
                    if (stick.held && !actor.mapper.isEmpty() && (actor.mapper.equals(stick.name) || actor.mapper.equals(stick.identifier))) {
                        x = stick.dx;
                        y = stick.dy;
                    }
                }
                actor.advanceTopDown(x, y, delta);
            }
        }
        this.smoothFollow(delta);
        this.reportJolt();
        this.firstFrame = false;
        this.deltaX = 0;
        this.deltaY = 0;
        this.releasedLeft = false;
        this.releasedRight = false;
        this.clickName = "";
        this.triggered.retainAll(this.events.visited);
        this.events.released.clear();
        if (!this.tracked.isEmpty()) { this.follow(delta); }
        for (final String name : this.pendingSounds.keySet()) {
            if (!this.sounds.containsKey(name)) { this.sounds.put(name, platform.assets().getSound(name)); }
            final CoreSound sound = this.sounds.get(name);
            sound.setVolume(this.pendingSounds.get(name));
            sound.play();
        }
        this.pendingSounds.clear();
        final int w = Math.round(platform.graphics().viewWidth());
        final int h = Math.round(platform.graphics().viewHeight());
        if (w <= 0 || h <= 0) { return; }
        this.screenWidth = w;
        this.adaptViewport((int)w,(int)h);
        this.screenHeight = h;
        final double focal = GDScenePointer.focalLength(w, h, this.width, this.height, this.fov);
        this.pointer.camera(this.cameraX, this.cameraY, this.cameraZ, this.yaw, this.pitch, w, h, focal);
        final double vertical = Math.toDegrees(2 * Math.atan(h / (2 * focal)));
        for (final GDSceneTerrainData terrain : this.editedTerrains) { renderer.invalidateTerrain(terrain); }
        this.editedTerrains.clear();
        renderer.begin(w, h, this.cameraX, this.cameraY, this.cameraZ, this.yaw, this.pitch, vertical, this.near, this.far, this);
        renderer.skybox(this.sky, this.cameraX, this.cameraY, this.cameraZ, this.far);
        renderer.lights(this);
        for (final GDSceneTerrainData terrain : this.terrains) { renderer.drawTerrain(terrain); }
        if (!this.fields.empty()) { this.fields.draw(renderer::drawField); }
        for (final FloatBuffer layer : this.grass) { renderer.drawGrass(layer); }
        for (final Actor actor : this.pieces) {
            if (actor.visible && actor.hasFace && !actor.eye && !this.hiddenLayers.contains(actor.layer)) {
                if (actor.model && !this.tracked.isEmpty() && this.occluded(actor)) { continue; }
                renderer.tint(actor.tint);
                renderer.draw(actor, actor.frontTexture.isEmpty() ? actor.asset : actor.frontTexture, actor.textures(), actor.model, actor.repeat, actor.tileScale);
            }
        }
        renderer.tint(this.previewTint);
        for (final GDSceneWaveSurface surface : this.water) { renderer.drawWater(surface, this.elapsed); }
        if (this.onGround && this.hovered < 0) {
            for (final Marker marker : this.markers.values()) {
                if (!marker.visible) { continue; }
                this.preview.move(marker.x, marker.y);
                this.preview.z = marker.z;
                this.preview.width = marker.width;
                this.preview.height = marker.height;
                this.preview.depth = 0;
                renderer.draw(this.preview, marker.frames.get(marker.animation), GDWebScene.NO_FACES, false, false);
            }
        }
        renderer.end();
        if (this.controls.getParentElement() != null) { this.paintControls(); }
    }

    private static final String[] NO_FACES = new String[0];
}

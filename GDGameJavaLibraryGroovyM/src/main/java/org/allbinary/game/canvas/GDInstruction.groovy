/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import org.allbinary.game.configuration.persistance.GDStructure;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.Map;
import java.util.ArrayList;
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

/** One generated instruction. Parameter indices follow the original JSON, including code-only slots. */
@groovy.transform.CompileStatic
public final class GDInstruction extends GDInstructionOperands {
    private final String type;

    private final String[] parameters;

    private final boolean inverted;

    private final BasicArrayList[] channels;

    private static final GDGameLayer[] NO_PICK = new GDGameLayer[0];

    public GDInstruction(final GDSceneGlobals scene, final GDGlobals game, final BasicArrayList[] channels, final String type, final boolean inverted, final String[] parameters) {
        super(scene, game);
        this.@type = type;
        if ('DialogueTree::KeyPressed'.equals(type) || 'DialogueTree::KeyReleased'.equals(type) || 'KeyFromTextPressed'.equals(type) || 'KeyFromTextReleased'.equals(type) || 'AnyKeyPressed'.equals(type) || 'AnyKeyReleased'.equals(type)) {
            GDGameInputProcessor.registerLetterInput(scene);
        }
        this.@inverted = inverted;
        this.@channels = channels;
        this.@parameters = parameters;
    }

    private int seenSubmissions;

    /** True once for each time Enter was pressed in the text input. */
    private boolean isSubmitted(final GDGameLayer layer) {
        final int submissions = GDTextInputFocus.getInstance().submissions(layer);
        final boolean submitted = submissions > this.seenSubmissions;
        this.@seenSubmissions = submissions;
        return submitted;
    }

    private final ArrayList<GDExtensionObjectList> creationBindings = new ArrayList<>();

    private static final GDInstructionState.Orbit NO_ORBIT = new GDInstructionState.Orbit();

    private GDInstructionState.Orbit orbitDefaults = GDInstruction.NO_ORBIT;

    private final HashMap<String, GDExtensionObjectList> namedObjects = new HashMap<>();

    private final HashMap<String, String> dungeonImages = new HashMap<>();

    public GDInstruction withDungeonObject(final String name, final String image, final GDExtensionObjectList binding) {
        this.dungeonImages.put(name, image);
        return this.withNamedObject(name, binding);
    }

    private final HashMap<String, String> sliceImages = new HashMap<>();

    private static final GDWorldImage[][] NO_RECOLOR_IMAGES = new GDWorldImage[0][0];

    private static final String[][] NO_RECOLOR_NAMES = new String[0][0];

    private GDWorldImage[][] recolorImages = GDInstruction.NO_RECOLOR_IMAGES;

    private String[][] recolorNames = GDInstruction.NO_RECOLOR_NAMES;

    public GDInstruction withRecolorFrames(final String[][] names) {
        this.@recolorNames = names;
        return this;
    }

    private void recolor(final GDGameLayer layer) throws Exception {
        if (this.recolorImages.length == 0) {
            if (this.recolorNames.length == 0) {
                throw new IllegalStateException('Missing Recolorizer frames ' + layer.@gdObject.@name);
            }
            final GDWorldImage[][] images = new GDWorldImage[this.recolorNames.length][];
            for (int i = 0; i < this.recolorNames.length; i++) {
                final String[] names = this.recolorNames[i];
                if (names.length == 0) {
                    throw new IllegalStateException('Empty Recolorizer animation ' + i);
                }
                images[i] = new GDWorldImage[names.length];
                for (int j = 0; j < names.length; j++) {
                    images[i][j] = this.@state.worldImage(names[j])[0];
                }
            }
            this.@recolorImages = images;
        }
        final int from = GDInstruction.tintColor(this.s(2));
        final int to = this.p(3).contains('RandomColor::') ? this.@util.Random(0xffffff) : GDInstruction.tintColor(this.s(3));
        layer.@recolorizer = new GDRecolorizer(layer.@recolorizer, this.recolorImages, new GDRecolorizer.Rule(from, to, this.n(4), this.n(5), this.n(6)));
    }

    public GDInstruction withSliceSource(final String name, final String resource) {
        this.sliceImages.put(name, resource);
        return this;
    }

    private boolean sliceObjects(final GDGameLayer[] picked) throws Exception {
        final GDExtensionObjectList factory = this.namedObjects.get(this.p(2));
        if (factory == null) {
            return false;
        }
        this.collect(this.p(1), this.@selection);
        if (this.@selection.isEmpty()) {
            return false;
        }
        final GDGameLayer source = this.sourceLayer(this.@selection);
        if (source == null || !source.isVisible()) {
            return false;
        }
        final String path = this.sliceImages.get(source.@gdObject.@name);
        if (path == null || path.isEmpty()) {
            return false;
        }
        final Image image = GDWorldImage.load(path);
        final int width = source.@gdObject.@width;
        final int height = source.@gdObject.@height;
        final int columns = Math.max(1, ((int) this.n(3)));
        final int rows = Math.max(1, ((int) this.n(this.p(6).isEmpty() ? 4 : 6)));
        final int dx = Math.max(1, Math.round(((float) (((float) width) / columns))));
        final int dy = Math.max(1, Math.round(((float) (((float) height) / rows))));
        final int[] pixels = new int[image.getWidth() * image.getHeight()];
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        // Draw the sampled colour at the fragment's physical dimensions, even for a one-pixel template.
        final GDWorldImage[] surface = new GDWorldImage[] {new GDWorldImage(Image.createRGBImage(new int[] {((int) 0xffffffffL)}, 1, 1, true))};
        boolean created = false;
        for (int y = 0; y < height; y += dy) {
            final int h = Math.min(height - y, dy);
            final int scan = Math.divideExact((y + Math.divideExact(h, 2)) * image.getHeight(), height) * image.getWidth();
            for (int x = 0; x < width; x += dx) {
                final int w = Math.min(width - x, dx);
                final int pixel = pixels[scan + Math.divideExact((x + Math.divideExact(w, 2)) * image.getWidth(), width)];
                if ((pixel >>> 24) == 0) {
                    continue;
                }
                final GDGameLayer part = factory.create(this.@state, source.@gdObject.X() + x, source.@gdObject.Y() + y, source.@gdObject.@gdLayerName);
                part.@gdObject.updateSize(w, h);
                part.updateSize();
                part.@worldImage = surface;
                part.@gdObject.@basicColor = this.@util.createTint(pixel);
                part.setBasicColor(part.@gdObject.@basicColor);
                part.@linkedGDGameLayerList.add(source);
                source.@linkedGDGameLayerList.add(part);
                this.pick(picked, part);
                created = true;
            }
        }
        return created;
    }

    public GDInstruction withNamedObject(final String name, final GDExtensionObjectList binding) {
        this.namedObjects.put(name, binding);
        return this;
    }

    private int targetCollision = -1;

    private double maskAnchorX;

    private double maskAnchorY;

    public GDInstruction withMaskAnchor(final double x, final double y) {
        this.@maskAnchorX = x;
        this.@maskAnchorY = y;
        return this;
    }

    private GDGameLayer[] collisionContext = GDInstruction.NO_PICK;

    private GDGameLayer[] createSource = GDInstruction.NO_PICK;

    private int collisionActionOffset = -1;

    public GDInstruction withCreateSource(final GDGameLayer[] context) {
        this.@createSource = context;
        return this;
    }

    public GDInstruction withCollisionActionContext(final GDGameLayer[] context, final int secondOffset) {
        this.@collisionContext = context;
        this.@collisionActionOffset = secondOffset;
        return this;
    }

    public GDInstruction withCollisionTargets(final int node, final GDGameLayer[] context) {
        this.@targetCollision = node;
        this.@collisionContext = context;
        return this;
    }

    private int[] choiceBounds = new int[0];

    private String choiceName = '';

    public GDInstruction withChoices(final String name, final int[] bounds) {
        this.@choiceName = name;
        this.@choiceBounds = bounds;
        return this;
    }

    private GDExtensionObjectList[] selectionBoxes = new GDExtensionObjectList[0];

    private int boxColor;

    private boolean drawingStyle;

    public GDInstruction withDrawingStyle() {
        this.@drawingStyle = true;
        return this;
    }

    public GDInstruction withSelectionBox(final GDExtensionObjectList binding, final int color) {
        this.@selectionBoxes = new GDExtensionObjectList[] {binding};
        this.@boxColor = color;
        return this;
    }

    private boolean gridCell() throws Exception {
        final boolean snap = this.type.equals('TileMapTools::SnapOnTile');
        final boolean remove = this.type.equals('TileMapTools::RemoveTileAtObject');
        final int cursorIndex = snap || remove ? 1 : 3;
        this.collect(this.p(cursorIndex), this.@selection);
        final ArrayList<GDGameLayer> maps = new ArrayList<>();
        this.collect(this.p(cursorIndex + 1), maps);
        if (maps.isEmpty() || this.@selection.isEmpty()) {
            return false;
        }
        final GDGameLayer map = maps.get(0);
        final GDGameLayer cursor = this.sourceLayer(this.@selection);
        final int cell = map.@grid.at(map, cursor);
        if (snap) {
            map.@grid.snap(map, cursor, cell);
        } else if (remove) {
            map.@grid.set(map, cell, -1);
        } else if (this.type.equals('TileMapTools::TileIdAtObject')) {
            return this.inverted != (cell >= 0 && this.matches(map.@grid.id(cell), 1));
        } else {
            map.@grid.set(map, cell, ((int) this.adjusted(map.@grid.id(cell), 1)));
        }
        return true;
    }

    private boolean roomView;

    private double initialMotionSetting;

    public GDInstruction withMotionSetting(final double initial) {
        this.@initialMotionSetting = initial;
        return this;
    }

    private GDExtensionObjectList[] floodTiles = new GDExtensionObjectList[0];

    public GDInstruction withRoomView() {
        this.@roomView = true;
        return this;
    }

    public GDInstruction withFloodTiles(final GDExtensionObjectList tiles) {
        this.@floodTiles = new GDExtensionObjectList[] {tiles};
        return this;
    }

    private GDChatBubble bubble = GDChatBubble.NONE;

    private GDExtensionObjectList[] bubbleText = new GDExtensionObjectList[0];

    private String[] bubbleInitial = new String[0];

    public GDInstruction withBubbleText(final GDExtensionObjectList binding, final String initial) {
        final int count = this.bubbleText.length;
        final GDExtensionObjectList[] labels = new GDExtensionObjectList[count + 1];
        final String[] initialValues = new String[count + 1];
        System.arraycopy(this.bubbleText, 0, labels, 0, count);
        System.arraycopy(this.bubbleInitial, 0, initialValues, 0, count);
        labels[count] = binding;
        initialValues[count] = initial;
        this.@bubbleText = labels;
        this.@bubbleInitial = initialValues;
        return this;
    }

    public GDInstruction withBubbleColor(final String background, final String tag) {
        this.@bubble = new GDChatBubble(background, tag);
        return this;
    }

    private String bubbleString(final int index) throws Exception {
        if (index >= this.bubbleText.length) {
            return '';
        }
        final GDExtensionObjectList label = this.bubbleText[index];
        if (label.@instances.size() == 0) {
            final GDGameLayer layer = label.create(this.@state, 0, 0, this.s(5));
            layer.setText(this.bubbleInitial[index]);
        }
        // off-screen. Paint the composite with its visible text instead.
        final GDGameLayer layer = ((GDGameLayer) label.@instances.get(0));
        if (index == 0) {
            layer.@chatBubble = this.bubble;
        } else {
            this.bubble.nameLayer(layer);
            layer.@gdObject.setX(-layer.@gdObject.@width - 32);
            layer.updatePosition();
        }
        return layer.Text();
    }

    public GDInstruction withSatellite(final GDExtensionObjectList binding) {
        this.creationBindings.add(binding);
        return this;
    }

    public GDInstruction withOrbit(final double quantity, final double speed, final double radiusX, final double radiusY, final double spin, final double offset, final double depth, final boolean fillGap) {
        final GDInstructionState.Orbit defaults = new GDInstructionState.Orbit();
        defaults.@quantity = quantity;
        defaults.@speed = speed;
        defaults.@radiusX = radiusX;
        defaults.@radiusY = radiusY;
        defaults.@spin = spin;
        defaults.@angle = offset;
        defaults.@depth = ((int) depth);
        defaults.@fillGap = fillGap;
        this.@orbitDefaults = defaults;
        return this;
    }

    private void orbit(final GDGameLayer layer) throws Exception {
        if (!this.@state.@orbits.containsKey(layer)) {
            this.@state.@orbits.put(layer, new HashMap<String, GDInstructionState.Orbit>());
        }
        final HashMap<String, GDInstructionState.Orbit> behaviors = this.@state.@orbits.get(layer);
        final String name = this.p(1);
        if (!behaviors.containsKey(name)) {
            final GDInstructionState.Orbit defaults = this.orbitDefaults;
            final GDInstructionState.Orbit initial = new GDInstructionState.Orbit();
            initial.@quantity = defaults.@quantity;
            initial.@speed = defaults.@speed;
            initial.@radiusX = defaults.@radiusX;
            initial.@radiusY = defaults.@radiusY;
            initial.@spin = defaults.@spin;
            initial.@angle = defaults.@angle;
            initial.@depth = defaults.@depth;
            initial.@fillGap = defaults.@fillGap;
            behaviors.put(name, initial);
        }
        final GDInstructionState.Orbit orbit = behaviors.get(name);
        switch (this.type.substring(this.type.lastIndexOf('::') + 2)) {
            case 'SetRadiusX':
                orbit.@radiusX = this.adjusted(orbit.@radiusX, 2);
                break;
            case 'SetRadiusY':
                orbit.@radiusY = this.adjusted(orbit.@radiusY, 2);
                break;
            case 'SetQuantity':
                orbit.@quantity = this.adjusted(orbit.@quantity, 2);
                break;
            case 'SetOrbitAngularSpeed':
                orbit.@speed = this.adjusted(orbit.@speed, 2);
                break;
            case 'SetSpiningSpeed':
                orbit.@spin = this.adjusted(orbit.@spin, 2);
                break;
            case 'AnimateOrbitingObjects':
                if (!this.creationBindings.isEmpty()) {
                    orbit.animate(this.@state, layer, this.creationBindings.get(0), this.@util.TimeDelta());
                }
                break;
            default:
                throw new IllegalArgumentException(this.type);
        }
    }

    public GDInstruction withJoystick(final GDExtensionObjectList binding) {
        this.creationBindings.add(binding);
        return this;
    }

    public GDInstruction withPoint(final int x, final int y) {
        this.@pointOffsetX = x;
        this.@pointOffsetY = y;
        return this;
    }

    private int resultNode = -1;

    public GDInstruction withInstanceFilters(final int outputNode, final int[] inputs) {
        if (outputNode >= 0) {
            this.@resultNode = outputNode;
        }
        if (this.@instanceFilters.length == 0) {
            this.@instanceFilters = inputs;
        } else if (inputs.length > 0) {
            // A nested timer predicate may add a narrower selection to the parent's filter.
            final int[] combined = new int[this.@instanceFilters.length + inputs.length];
            System.arraycopy(this.@instanceFilters, 0, combined, 0, this.@instanceFilters.length);
            System.arraycopy(inputs, 0, combined, this.@instanceFilters.length, inputs.length);
            this.@instanceFilters = combined;
        }
        return this;
    }

    public GDInstruction withPositionFilter(final String target, final boolean horizontal, final String op, final String threshold, final boolean inverted) {
        this.addPositionFilter(target, horizontal, op, threshold, inverted);
        return this;
    }

    @groovy.transform.PackageScope int parameterCount() {
        return this.parameters.length;
    }

    @groovy.transform.PackageScope String p(final int index) {
        final String value = index < this.parameters.length ? this.parameters[index] : '';
        if (value.isEmpty() && index < this.behaviorDefaults.length) {
            return this.behaviorDefaults[index];
        }
        return value;
    }

    @groovy.transform.PackageScope double n(final int index) throws Exception {
        return this.number(this.p(index));
    }

    private String s(final int index) throws Exception {
        final String expression = this.p(index);
        if ((expression.startsWith('ObjectVarToJSON(') || expression.startsWith('this.gdUtil.ObjectVarToJSON(')) && expression.endsWith(')')) {
            final int comma = expression.indexOf(((int) (',' as char)));
            if (comma > 0) {
                final String source = this.structurePath(expression.substring(expression.indexOf(((int) ('(' as char))) + 1, comma));
                final String path = this.structurePath(expression.substring(comma + 1, expression.length() - 1));
                final ArrayList<GDGameLayer> layers = new ArrayList<>();
                this.collect(source, layers);
                if (layers.isEmpty()) {
                    return '';
                }
                final GDObject anyType = this.sourceLayer(layers).@gdObject;
                if (!this.@variables.has(anyType, path)) {
                    return '';
                }
                final JSONArray wrapper = new JSONArray();
                wrapper.put(this.storageJson(this.@variables.get(anyType, path)));
                final String encoded = wrapper.toString();
                return encoded.substring(1, encoded.length() - 1);
            }
        }
        if ((expression.startsWith('GlobalVarToJSON(') || expression.startsWith('this.gdUtil.GlobalVarToJSON(')) && expression.endsWith(')')) {
            final String path = this.structurePath(expression.substring(expression.indexOf(((int) ('(' as char))) + 1, expression.length() - 1));
            // Plain values stay unquoted, like GDUtil.GlobalVarToJSON, so the reading side gets the same text back.
            return this.@variables.has(this.@game, path) ? GDInstructionOperands.stringValue(this.storageJson(this.@variables.get(this.@game, path))) : '';
        }
        return this.text(expression);
    }

    public boolean executeAwaited(final GDNode[] continuation) throws Exception {
        this.@state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation);
        return true;
    }

    public boolean execute() throws Exception {
        return this.execute(-1, GDInstruction.NO_PICK);
    }

    public boolean executeIndex(final int index) throws Exception {
        return this.execute(index, GDInstruction.NO_PICK);
    }

    public boolean executePicked(final GDGameLayer[] picked) throws Exception {
        return this.execute(-1, picked);
    }

    // Carry only its named input so previous collision slots cannot replace the caller's pick.
    public boolean executeLinkSource(final GDGameLayer[] picked, final int slot) throws Exception {
        if (slot < 0 || slot >= picked.length || picked[slot] == null || picked[slot].isDestroyed()) {
            return false;
        }
        return this.execute(-1, new GDGameLayer[] {picked[slot]});
    }

    // both object lists here would link every previously created label to every cell.
    public boolean linkCreated(final GDGameLayer created, final GDGameLayer source) throws Exception {
        if (created == null || source == null || created.isDestroyed() || source.isDestroyed()) {
            return false;
        }
        GDInstruction.link(created, source);
        return true;
    }

    public boolean scaleCreatedText(final GDGameLayer[] created) throws Exception {
        this.@context = GDInstruction.NO_PICK;
        this.@selection.clear();
        for (final GDGameLayer layer : created) {
            if (layer != null && !layer.isDestroyed()) {
                this.@selection.add(layer);
            }
        }
        for (this.@selected = 0; this.@selected < this.@selection.size(); this.@selected++) {
            this.change(this.@selection.get(this.@selected));
        }
        return !this.@selection.isEmpty();
    }

    public boolean executeExtension(final String[] names, final Object[] objects, final int[] ints, final long[] longs, final float[] floats) throws Exception {
        this.@arguments.clear();
        // Keep the compact, zero-based API for direct calls without a task slot.
        final int first = names.length > 0 && names[0].isEmpty() ? 1 : 0;
        if (this.type.equals('BuiltinAsync::ResolveAsyncEventsFunction')) {
            if (first == 1 && objects != null && objects.length > 0 && objects[0] instanceof Runnable) {
                (((Runnable) objects[0])).run();
            }
            return true;
        }
        for (int i = first; i < names.length; i++) {
            if (objects != null && i < objects.length && objects[i] != null) {
                final Object argument = objects[i];
                if (this.type.equals('CopyArgumentToVariable2') && argument.getClass().isArray()) {
                    final int length = Array.getLength(argument);
                    final Object copy = Array.newInstance(argument.getClass().getComponentType(), length);
                    System.arraycopy(argument, 0, copy, 0, length);
                    this.@arguments.put(names[i], copy);
                } else {
                    this.@arguments.put(names[i], argument);
                }
            } else if (ints != null && i < ints.length) {
                this.@arguments.put(names[i], ints[i]);
            } else if (floats != null && i < floats.length) {
                this.@arguments.put(names[i], floats[i]);
            } else if (longs != null && i < longs.length) {
                this.@arguments.put(names[i], longs[i]);
            }
        }
        return this.execute();
    }

    public boolean storagePicked(final Object client, final GDGameLayer[] layers) throws Exception {
        this.@context = layers;
        try {
            return this.storage(((AbeClientInformationInterface) client));
        } finally {
            this.@context = GDInstruction.NO_PICK;
        }
    }

    public boolean storageExists(final Object client) throws Exception {
        return this.storagePicked(client, GDInstruction.NO_PICK);
    }

    private static final GDSceneSave.Definition NO_SAVE_BINDINGS = new GDSceneSave.Definition();

    private GDSceneSave.Definition saveBindings = GDInstruction.NO_SAVE_BINDINGS;

    public GDInstruction withSavedVariable(final String name, final boolean global) {
        if (this.saveBindings === GDInstruction.NO_SAVE_BINDINGS) {
            this.@saveBindings = new GDSceneSave.Definition();
        }
        this.saveBindings.variable(name, global);
        return this;
    }

    public GDInstruction withSavedSprite(final String name, final GDExtensionObjectList factory, final boolean standard, final String profiles) {
        if (this.saveBindings === GDInstruction.NO_SAVE_BINDINGS) {
            this.@saveBindings = new GDSceneSave.Definition();
        }
        this.saveBindings.anyType(name, factory, standard, profiles);
        return this;
    }

    public boolean storage(final AbeClientInformationInterface client) throws Exception {
        if ('SaveState::CreateGameSaveStateInStorage'.equals(this.type) || 'SaveState::RestoreGameSaveStateFromStorage'.equals(this.type)) {
            this.@state.@saves.run(this.@state, this.@scene, this.@game, this.saveBindings, this.s(1), this.s(2), 'SaveState::CreateGameSaveStateInStorage'.equals(this.type), client);
            return true;
        }
        if ('DeleteFichier'.equals(this.type)) {
            this.@state.deleteStorage(this.s(0), client);
            return true;
        }
        final boolean cache = this.type.equals('LoadFile');
        final JSONObject record = this.@state.load(this.s(0), client, cache);
        if ('GroupExists'.equals(this.type)) {
            JSONObject current = record;
            String key = this.s(1);
            while (!current.has(key)) {
                final int split = key.indexOf(((int) ('/' as char)));
                if (split < 0) {
                    return false;
                }
                final String group = key.substring(0, split);
                if (!current.has(group) || !(current.get(group) instanceof JSONObject)) {
                    return false;
                }
                current = current.getJSONObject(group);
                key = key.substring(split + 1);
            }
            return true;
        }
        if ('EcrireFichierExp'.equals(this.type)) {
            this.@state.storeValue(this.s(0), record, this.s(1), this.n(2), client);
            return true;
        }
        if ('EcrireFichierTxt'.equals(this.type)) {
            final String text = this.p(2);
            final String serialized;
            if ((text.startsWith('ToJSON(') || text.startsWith('this.gdUtil.ToJSON(')) && text.endsWith(')')) {
                final String path = this.structurePath(text.substring(text.indexOf(((int) ('(' as char))) + 1, text.length() - 1));
                serialized = this.storageJson(this.@variables.get(this.owner(path), path)).toString();
            } else {
                serialized = this.s(2);
            }
            this.@state.storeValue(this.s(0), record, this.s(1), serialized, client);
            return true;
        }
        return cache || this.readNumber(record, this.s(1));
    }

    private Object storageJson(final Object value) throws Exception {
        if (value == null) {
            return 0;
        }
        if (value instanceof Map) {
            final JSONObject fields = new JSONObject();
            for (final Map.Entry<?, ?> entry : (((Map<?, ?>) value)).entrySet()) {
                fields.put(entry.getKey().toString(), this.storageJson(entry.getValue()));
            }
            return fields;
        }
        if (value.getClass().isArray()) {
            final JSONArray items = new JSONArray();
            for (int index = 0; index < Array.getLength(value); index++) {
                items.put(this.storageJson(Array.get(value, index)));
            }
            return items;
        }
        if (value instanceof GDStructure) {
            final JSONObject fields = new JSONObject();
            for (final Field field : value.getClass().getDeclaredFields()) {
                final String key = field.getName();
                if (!Modifier.isPublic(field.getModifiers()) || Modifier.isStatic(field.getModifiers()) || field.isSynthetic() || (key.endsWith('Index') && this.@variables.has(value, key.substring(0, key.length() - 5)))) {
                    continue;
                }
                if (!key.endsWith('JSONObject') && !key.endsWith('JSONArray')) {
                    fields.put(key, this.storageJson(field.get(value)));
                }
            }
            for (final String member : this.@variables.structureKeys(value, new String[0])) {
                if (!fields.has(member)) {
                    fields.put(member, this.storageJson(this.@variables.get(value, member)));
                }
            }
            return fields;
        }
        return value;
    }

    @groovy.transform.PackageScope boolean readNumber(final JSONObject record, final String path) throws Exception {
        JSONObject current = record;
        String key = path;
        // A flat AllBinary record can contain the entire key, including slashes.
        while (!current.has(key)) {
            final int slash = key.indexOf(((int) ('/' as char)));
            if (slash < 0) {
                return false;
            }
            final String segment = key.substring(0, slash);
            if (!current.has(segment) || !(current.get(segment) instanceof JSONObject)) {
                return false;
            }
            current = current.getJSONObject(segment);
            key = key.substring(slash + 1);
        }
        if (current.get(key) instanceof JSONObject) {
            current = current.getJSONObject(key);
            key = 'value';
            if (!current.has(key)) {
                return false;
            }
        }
        final Object value = current.get(key);
        if ('ReadStringFromStorage'.equals(this.type) || 'LireFichierTxt'.equals(this.type)) {
            this.@variables.set(this.owner(this.p(3)), this.p(3), value.toString());
            return true;
        }
        if (!(value instanceof Number) && !(value instanceof String)) {
            return false;
        }
        final double number;
        try {
            number = Double.parseDouble(value.toString());
        } catch (final NumberFormatException invalid) {
            return false;
        }
        if (Double.isNaN(number) || Double.isInfinite(number)) {
            return false;
        }
        this.@variables.set(this.@scene, this.p(3), number);
        return true;
    }

    private static Object copyValue(final Object source) {
        if (source instanceof Map) {
            final HashMap<String, Object> result = new HashMap<>();
            final Map<?, ?> values = ((Map<?, ?>) source);
            for (final Object key : values.keySet()) {
                result.put(key.toString(), GDInstruction.copyValue(values.get(key)));
            }
            return result;
        }
        if (source instanceof ArrayList) {
            final ArrayList<Object> copy = new ArrayList<>();
            for (final Object child : ((ArrayList<?>) source)) {
                copy.add(GDInstruction.copyValue(child));
            }
            return copy;
        }
        if (source.getClass().isArray()) {
            final int length = Array.getLength(source);
            final Class<?> component = source.getClass().getComponentType();
            final Object copy = Array.newInstance(component, length);
            if (component.isPrimitive()) {
                System.arraycopy(source, 0, copy, 0, length);
            } else {
                for (int i = 0; i < length; i++) {
                    final Object child = Array.get(source, i);
                    if (child != null) {
                        Array.set(copy, i, GDInstruction.copyValue(child));
                    }
                }
            }
            return copy;
        }
        return source;
    }

    @SuppressWarnings('unchecked')
    private boolean copyToArgument(final String argument, final String source) throws Exception {
        final Object target = this.@arguments.get(GDInstructionOperands.unquote(argument));
        if (target == null) {
            return false;
        }
        final Object owner = this.type.equals('CopyVariableToArgument') ? this.@scene : this.owner(source);
        if (!this.@variables.has(owner, source)) {
            return false;
        }
        final Object copy = GDInstruction.copyValue(this.@variables.get(owner, source));
        // A scene variable reference is passed by name. A caller may also pass its mutable structure.
        if (target instanceof String) {
            final String path = ((String) target);
            this.@variables.set(this.owner(path), path, copy);
            return true;
        }
        if (target instanceof Map && copy instanceof Map) {
            final Map<Object, Object> destination = ((Map<Object, Object>) target);
            destination.clear();
            destination.putAll(((Map<?, ?>) copy));
            return true;
        }
        if (target instanceof ArrayList && copy instanceof ArrayList) {
            final ArrayList<Object> destination = ((ArrayList<Object>) target);
            destination.clear();
            destination.addAll(((ArrayList<?>) copy));
            return true;
        }
        if (target.getClass() == copy.getClass() && target.getClass().isArray() && Array.getLength(target) == Array.getLength(copy)) {
            System.arraycopy(copy, 0, target, 0, Array.getLength(copy));
            return true;
        }
        return false;
    }

    private double adjusted(final double original) throws Exception {
        return this.adjusted(original, 2);
    }

    private double adjusted(final double original, final int operator) throws Exception {
        final double delta = this.n(operator + 1);
        switch (this.p(operator)) {
            case '+':
                return original + delta;
            case '-':
                return original - delta;
            case '*':
                return original * delta;
            case '/':
                return delta == 0 ? original : original / delta;
            case '=':
                return delta;
            default:
                throw new IllegalArgumentException('Audio operator ' + this.p(operator));
        }
    }

    private boolean adjustAudioChannel() throws Exception {
        final int index = ((int) this.n(1));
        final GDGlobals.Channel channel = ('ModPlayingOffsetSoundChannel'.equals(this.type) || 'SetSoundChannelPitch'.equals(this.type) || 'SetSoundChannelVolume'.equals(this.type) ? this.@game.@soundChannels : this.@game.@musicChannels).get(index);
        if (channel == null) {
            return false;
        }
        if ('ModPitchMusicChannel'.equals(this.type) || 'SetSoundChannelPitch'.equals(this.type)) {
            GDGlobals.applyPitch(channel.@player, this.adjusted(GDGlobals.pitch(channel)));
        } else if (this.type.startsWith('ModPlayingOffset')) {
            final double position = this.adjusted(channel.@player.getMediaTime() / 1000000.0d);
            channel.@player.setMediaTime(((long) (Math.max(0, position) * 1000000)));
        } else {
            final GDGlobals.Channel music = channel;
            final double volume = Math.max(0, Math.min(100, this.adjusted(music.@volume + music.@volumeFraction)));
            final int rounded = ((int) Math.round(volume));
            if (rounded != music.@volume) {
                music.setVolume(rounded);
            }
            music.@volume = rounded;
            music.@volumeFraction = volume - rounded;
        }
        return true;
    }

    // The value of an action that sets a boolean: True, False or Toggle.
    private boolean flag(final boolean current) throws Exception {
        return 'Toggle'.equals(this.p(1)) ? !current : Boolean.parseBoolean(this.p(1));
    }

    private void toggle(final Object owner, final String path) throws Exception {
        this.@variables.set(owner, path, !Boolean.TRUE.equals(this.@variables.get(owner, path)));
    }

    private boolean matches(final double left, final int op) throws Exception {
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1));
    }

    private void readStructure(final Object destination, final JSONObject source) throws Exception {
        for (final Object key : source.keysAsArray()) {
            final String child = key.toString();
            final Object value = source.get(child);
            if (value instanceof JSONObject && this.@variables.has(destination, child)) {
                final Object nested = this.@variables.get(destination, child);
                if (!(nested instanceof String) && !(nested instanceof Number) && !(nested instanceof Boolean)) {
                    this.readStructure(nested, ((JSONObject) value));
                    continue;
                }
            }
            this.@variables.set(destination, child, this.jsonValue(value));
        }
    }

    private Object jsonValue(final Object item) throws Exception {
        if (item === JSONObject.NULL) {
            return '';
        }
        if (item instanceof JSONObject) {
            final HashMap<String, Object> structure = new HashMap<>();
            this.readStructure(structure, ((JSONObject) item));
            return structure;
        }
        if (item instanceof JSONArray) {
            final JSONArray array = ((JSONArray) item);
            final Object[] values = new Object[array.length()];
            for (int i = 0; i < array.length(); i++) {
                values[i] = this.jsonValue(array.get(i));
            }
            return values;
        }
        return item;
    }

    private boolean followGroup() throws Exception {
        this.collect(this.p(1), this.@selection);
        if (this.@selection.isEmpty()) {
            return false;
        }
        final String layerName = this.@selection.get(0).@gdObject.gdLayerName;
        double left = Double.POSITIVE_INFINITY;
        double top = Double.POSITIVE_INFINITY;
        double right = Double.NEGATIVE_INFINITY;
        double bottom = Double.NEGATIVE_INFINITY;
        for (final GDGameLayer layer : this.@selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            final GDObject anyType = layer.@gdObject;
            left = Math.min(left, GDInstructionOperands.property(anyType, 'BoundingBoxLeft'));
            top = Math.min(top, GDInstructionOperands.property(anyType, 'BoundingBoxTop'));
            right = Math.max(right, GDInstructionOperands.property(anyType, 'BoundingBoxRight'));
            bottom = Math.max(bottom, GDInstructionOperands.property(anyType, 'BoundingBoxBottom'));
        }
        if (!Double.isFinite(left)) {
            return false;
        }
        final double width = right - left + 2 * this.n(2);
        final double height = bottom - top + 2 * this.n(3);
        final boolean wrapper = this.type.equals('FollowObjectsWithCamera::FollowObjectsWithCamera');
        final double maximum = this.n(wrapper ? 5 : 4);
        final double speed = this.n(wrapper ? 8 : 5);
        final double ratio = speed > 0 ? speed : 0.05d;
        final int screenWidth = this.@util.SceneWindowWidth();
        final int screenHeight = this.@util.SceneWindowHeight();
        final double targetZoom = Math.min(maximum == 0 ? 1 : maximum, Math.min(screenWidth / Math.max(1, width), screenHeight / Math.max(1, height)));
        this.@variables.set(this.@scene, '__FollowObjects.CameraWidth', width);
        this.@variables.set(this.@scene, '__FollowObjects.CameraHeight', height);
        this.@variables.set(this.@scene, '__FollowObjects.CameraZoom', targetZoom);
        this.@state.easeView(layerName, (left + right - screenWidth) / 2, (top + bottom - screenHeight) / 2, targetZoom, ratio);
        return true;
    }

    private boolean copyView() throws Exception {
        final String source = this.s(1);
        final String destination = this.s(3);
        final int left = this.copySetting(5) ? this.@state.cameraLeft(source) : this.@state.cameraLeft(destination);
        final int top = this.copySetting(6) ? this.@state.cameraTop(source) : this.@state.cameraTop(destination);
        this.@state.centerWorldView(destination, left, top);
        if (this.copySetting(7)) {
            this.@state.setCameraZoom(destination, this.@state.cameraZoom(source));
        }
        if (this.copySetting(8)) {
            this.@state.@cameraAngles.put(destination, this.@state.@cameraAngles.getOrDefault(source, 0.0d));
        }
        return true;
    }

    private boolean copySetting(final int index) {
        final String flag = this.p(index);
        return flag.isEmpty() || 'yes'.equalsIgnoreCase(flag) || 'true'.equalsIgnoreCase(flag) || 'oui'.equalsIgnoreCase(flag);
    }

    private boolean travel(final int index, final GDGameLayer[] picked) throws Exception {
        this.collect(this.p(1), this.@selection);
        if (this.@selection.isEmpty()) {
            return false;
        }
        for (this.@selected = 0; this.@selected < this.@selection.size(); this.@selected++) {
            final GDGameLayer actor = this.@selection.get(this.@selected);
            if (index >= 0 && index != this.@selected) {
                continue;
            }
            if (picked.length > 0 && actor !== this.sourceLayerForTravel(picked)) {
                continue;
            }
            if (this.@state.@paths.speed(actor) > 0 || this.@state.@paths.found(actor)) {
                continue;
            }
            final int minimum = ((int) Math.abs(this.n(3)));
            final int maximum = ((int) Math.abs(this.n(4)));
            final int distance = this.@util.RandomInRange(minimum == 0 ? 100 : minimum, maximum == 0 ? 200 : maximum);
            final int spread = ((int) (180 * (1 - this.n(6))));
            final double direction = Math.toRadians(this.n(5) + this.@util.RandomInRange(-spread, spread));
            this.@state.@paths.destination(actor, actor.getXP() + ((int) Math.round(distance * Math.cos(direction))), actor.getYP() + ((int) Math.round(distance * Math.sin(direction))));
        }
        return true;
    }

    private GDGameLayer sourceLayerForTravel(final GDGameLayer[] picked) {
        for (final GDGameLayer layer : picked) {
            if (layer != null && this.@selection.contains(layer)) {
                return layer;
            }
        }
        return this.@selection.get(this.@selected);
    }

    private int sceneConditionArguments = -1;

    public GDInstruction withSceneCondition(final GDNode node, final int count) {
        this.behaviorExpressions.put(this.type, node);
        this.@sceneConditionArguments = count;
        return this;
    }

    private boolean evaluateSceneCondition(final int index, final GDGameLayer[] picked) throws Exception {
        final GDNode node = this.behaviorExpressions.get(this.type);
        if (this.sceneConditionArguments == 0) {
            node.processExtensionParams(new Object[1], new int[1], new long[1], new float[1]);
            return this.inverted != Boolean.TRUE.equals(node.getReturnValue());
        }
        this.collect(this.p(1), this.@selection);
        for (int i = 0; i < this.@selection.size(); i++) {
            final GDGameLayer layer = this.@selection.get(i);
            if (index >= 0 && index != i) {
                continue;
            }
            if (picked.length > 0 && this.sourceLayer(this.@selection) !== layer) {
                continue;
            }
            node.processExtensionParams(new Object[] {'', layer}, new int[2], new long[2], new float[2]);
            if (Boolean.TRUE.equals(node.getReturnValue())) {
                return !this.inverted;
            }
        }
        return this.inverted;
    }

    public GDInstruction withSettingsClient(final AbeClientInformationInterface client) {
        this.@state.@dialogs.bind(client);
        return this;
    }

    private double noticeDistance;

    private double noticeSeconds;

    public GDInstruction withFloatingLabel(final double distance, final double seconds) {
        this.@noticeDistance = distance;
        this.@noticeSeconds = seconds;
        return this;
    }

    private String directoryResult = '';

    public GDInstruction afterDirectoryCreation(final String result) {
        this.@directoryResult = result;
        return this;
    }

    private boolean transition(final boolean start) throws Exception {
        this.collect(this.p(0), this.@selection);
        boolean matched = false;
        for (final GDGameLayer layer : this.@selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            if (!start) {
                matched |= layer.@transition.length != 0 && layer.@transition[0].ended();
            } else if (layer.@transition.length == 0 || layer.@transition[0].ended()) {
                final String color = this.s(2);
                layer.@transition = new GDFlashTransition[] {new GDFlashTransition(this.@state, color.isEmpty() ? 0 : GDRichText.rgb(color), this.n(3), this.s(4), this.s(5), this.p(6).isEmpty() ? 255 : ((int) this.n(6)))};
                matched = true;
            }
        }
        return this.inverted != matched;
    }

    private boolean dialogueBox() throws Exception {
        this.collect(this.p(0), this.@selection);
        final String operation = this.type.substring(this.type.lastIndexOf('::') + 2);
        final long frame = this.@state.frameIndex();
        boolean matches = false;
        for (final GDGameLayer layer : this.@selection) {
            final GDDialogueBox box = layer.@dialogueBox;
            if (box === GDDialogueBox.EMPTY) {
                continue;
            }
            box.input(this.@state, layer);
            switch (operation) {
                case 'IsOpen':
                    matches |= box.isOpen();
                    continue;
                case 'IsTyping':
                    matches |= box.typing();
                    continue;
                case 'IsWaitingForChoice':
                    matches |= box.waiting();
                    continue;
                case 'WasFinished':
                    matches |= box.finished(frame);
                    continue;
                case 'HasJustAdvanced':
                    matches |= box.advanced(frame);
                    continue;
                case 'WasTypedCharacter':
                    matches |= box.typed(frame);
                    continue;
                case 'WasChoicePicked':
                    matches |= box.chose(frame);
                    continue;
                case 'IsChoicePicked':
                    matches |= box.chose(frame) && box.picked(frame).equals(this.s(1));
                    continue;
                case 'Open':
                    box.open(this.@state);
                    break;
                case 'Close':
                    box.close(this.@state);
                    break;
                case 'Clear':
                    box.clear();
                    break;
                case 'SkipTyping':
                    box.skip();
                    break;
                case 'Advance':
                    box.advance(this.@state);
                    break;
                case 'AddLine':
                case 'ShowLine':
                    box.addLine(this.@state, this.s(1), this.s(2), this.s(3), operation.equals('ShowLine'));
                    break;
                case 'AddChoice':
                    box.addChoice(this.s(1), this.s(2));
                    break;
                case 'SetTypingSpeed':
                    box.setSpeed(this.n(1));
                    break;
                case 'SetShouldPauseGame':
                    box.setPause(this.@state, 'yes'.equalsIgnoreCase(this.p(1)) || Boolean.parseBoolean(this.p(1)));
                    break;
                case 'SetShouldShowPortrait':
                    box.setPortrait('yes'.equalsIgnoreCase(this.p(1)) || Boolean.parseBoolean(this.p(1)));
                    break;
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }

    private static final String[][] NO_TESTER_CONTROLS = new String[0][0];

    private String[][] testerControls = GDInstruction.NO_TESTER_CONTROLS;

    private int testerWidth;

    private int testerHeight;

    private int testerSceneWidth;

    private int testerSceneHeight;

    public GDInstruction withGamepadTester(final String[][] controls, final int width, final int height, final int sceneWidth, final int sceneHeight) {
        this.@testerControls = controls;
        this.@testerWidth = width;
        this.@testerHeight = height;
        this.@testerSceneWidth = sceneWidth;
        this.@testerSceneHeight = sceneHeight;
        return this;
    }

    private boolean weaponHud() throws Exception {
        this.collect(this.p(0), this.@selection);
        final String operation = this.type.substring(this.type.lastIndexOf('::') + 2);
        boolean matched = false;
        for (final GDGameLayer layer : this.@selection) {
            final GDWeaponHud hud = layer.@weaponHud;
            if (hud === GDWeaponHud.EMPTY) {
                continue;
            }
            switch (operation) {
                case 'WasWeaponChanged':
                    matched |= hud.changed(this.@state, layer);
                    continue;
                case 'SetSlot':
                    hud.setSlot(((int) this.n(1)), this.s(3), ((int) this.n(5)), ((int) this.n(6)), ((int) this.n(7)), 'yes'.equals(this.p(8)) || Boolean.parseBoolean(this.p(8)));
                    break;
                case 'SelectSlot':
                    hud.select(((int) this.n(1)), this.@state.frameIndex());
                    break;
                case 'SetAmmo':
                    hud.ammo(((int) this.n(1)), ((int) this.n(2)), ((int) this.n(3)));
                    break;
                case 'SetReloadTimeLeft':
                    hud.reload(this.n(1), this.n(2));
                    break;
                case 'TriggerFireFlash':
                case 'TriggerEmptyFlash':
                    hud.flash(System.currentTimeMillis(), operation.equals('TriggerEmptyFlash'));
                    break;
                default:
                    return false;
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    private boolean upgradePicker() throws Exception {
        this.collect(this.p(0), this.@selection);
        final String operation = this.type.substring(this.type.lastIndexOf('::') + 2);
        final long frame = this.@state.frameIndex();
        boolean matches = false;
        for (final GDGameLayer layer : this.@selection) {
            final GDUpgradePicker picker = layer.@upgradePicker;
            if (picker === GDUpgradePicker.EMPTY) {
                continue;
            }
            picker.input(this.@state, layer);
            switch (operation) {
                case 'IsOpen':
                    matches |= picker.isOpen();
                    continue;
                case 'WasCardPicked':
                    matches |= picker.wasPicked(frame);
                    continue;
                case 'IsCardPicked':
                    matches |= picker.picked(frame, this.s(1));
                    continue;
                case 'WasRerolled':
                    matches |= picker.rerolled(frame);
                    continue;
                case 'Clear':
                    picker.clear();
                    break;
                case 'AddCard':
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7));
                    break;
                case 'SetTitle':
                    picker.@title = this.s(1);
                    break;
                case 'SetSubtitle':
                    picker.@subtitle = this.s(1);
                    break;
                case 'SetRerollText':
                    picker.@rerollText = this.s(1);
                    break;
                case 'SetRerollCount':
                    picker.@rerolls = Math.max(0, ((int) this.n(1)));
                    break;
                case 'Open':
                    picker.open(this.@state);
                    break;
                case 'Close':
                    picker.close(this.@state);
                    break;
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }

    private boolean inventory() throws Exception {
        this.collect(this.p(0), this.@selection);
        final String op = this.type.substring(this.type.lastIndexOf('::') + 2);
        boolean matched = false;
        for (final GDGameLayer layer : this.@selection) {
            final GDShopDialog shop = layer.@shop;
            if (shop === GDShopDialog.EMPTY) {
                continue;
            }
            shop.input(this.@state, layer);
            switch (op) {
                case 'IsOpen':
                    matched |= layer.isVisible();
                    continue;
                case 'IsItemBought':
                    matched |= !shop.bought().isEmpty();
                    continue;
                case 'WasItemBought':
                    matched |= shop.bought().equals(this.s(1));
                    continue;
                case 'IsPurchaseFailed':
                    matched |= !shop.failure().isEmpty();
                    continue;
                case 'WasClosed':
                    matched |= shop.closed(this.@state.frameIndex());
                    continue;
                case 'IsItemLocked':
                    matched |= shop.known(this.s(1)) && shop.item(this.s(1)).@locked;
                    continue;
                case 'Open':
                    shop.open(layer, this.@state.frameIndex());
                    break;
                case 'Amount':
                    matched |= this.matches(shop.amount(), 1);
                    continue;
                case 'SetAmount':
                    shop.amount(((int) this.adjusted(shop.amount(), 1)));
                    break;
                case 'SetAmountInstantly':
                    shop.amount(((int) this.n(1)));
                    break;
                case 'SetMoney':
                    shop.money(this.s(1), ((int) this.n(2)));
                    break;
                case 'AddItem':
                    shop.add(this.s(1), this.s(2), this.s(3), ((int) this.n(4)), this.s(5), this.s(6));
                    break;
                case 'AddItemsFromVariable':
                    final String source = this.p(1);
                    final Object values = this.@variables.get(this.owner(source), source);
                    for (int i = 0; this.@variables.has(values, Integer.toString(i)); i++) {
                        final Object row = this.@variables.get(values, Integer.toString(i));
                        shop.add(this.@variables.get(row, 'Id').toString(), this.@variables.get(row, 'Title').toString(), this.@variables.get(row, 'Description').toString(), ((int) this.numericVariable(row, 'Price')), this.@variables.get(row, 'Icon').toString(), this.@variables.get(row, 'Category').toString());
                    }
                    break;
                case 'SaveToVariable':
                case 'LoadFromVariable':
                    final String path = this.p(1) + '.ShopInventory';
                    if ('SaveToVariable'.equals(op)) {
                        this.@variables.set(this.owner(path), path, shop.save());
                    } else if (this.@variables.has(this.owner(path), path)) {
                        shop.load(this.@variables.get(this.owner(path), path).toString());
                    }
                    break;
                default:
                    final String id = this.s(1);
                    if (!shop.known(id)) {
                        continue;
                    }
                    final GDShopDialog.Item item = shop.item(id);
                    switch (op) {
                        case 'SetItemMaxLevel':
                            item.@max = Math.max(0, ((int) this.n(2)));
                            break;
                        case 'SetItemLevel':
                            item.@level = Math.max(0, ((int) this.n(2)));
                            break;
                        case 'SetItemPriceMultiplier':
                            item.@multiplier = Math.max(0, this.n(2));
                            break;
                        case 'SetItemCurrency':
                            item.@currency = this.s(2);
                            break;
                        case 'SetItemCanBeEquipped':
                            item.@equip = 'yes'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2));
                            break;
                        case 'EquipItem':
                            shop.equip(item);
                            break;
                        case 'LockItem':
                            item.@locked = 'yes'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2));
                            item.@lockReason = this.s(3);
                            break;
                        default:
                            return false;
                    }
                    break;
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    private boolean dialog() throws Exception {
        if (this.type.equals('SettingsDialog::IsToggleOn')) {
            return this.inverted != (this.@state.@dialogs.number(this.s(1)) >= 0.5d);
        }
        if (this.type.equals('SettingsDialog::ChoiceValue')) {
            return this.inverted != GDInstructionOperands.compare(this.@state.@dialogs.label(this.s(3)).compareTo(this.s(2)), this.p(1), 0);
        }
        this.collect(this.p(0), this.@selection);
        final String operation = this.type.substring(this.type.lastIndexOf('::') + 2);
        boolean matched = false;
        for (final GDGameLayer layer : this.@selection) {
            final GDSettingsDialog dialog = layer.@dialog;
            if (dialog === GDSettingsDialog.EMPTY) {
                continue;
            }
            dialog.input(this.@state, layer);
            switch (operation) {
                case 'AddSlider':
                    dialog.slider(this.@state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8));
                    break;
                case 'AddChoice':
                    dialog.choice(this.@state, this.s(1), this.s(2), this.s(3), ((int) this.n(4)), this.s(5));
                    break;
                case 'AddToggle':
                    dialog.toggle(this.@state, this.s(1), this.s(2), 'yes'.equalsIgnoreCase(this.p(3)) || Boolean.parseBoolean(this.p(3)), this.s(4));
                    break;
                case 'SetDescription':
                    dialog.describe(this.s(1), this.s(2));
                    break;
                case 'Open':
                    dialog.open(this.@state, layer);
                    break;
                case 'IsOpen':
                    matched |= layer.isVisible();
                    continue;
                case 'WasClosed':
                    matched |= dialog.wasClosed(this.@state.frameIndex());
                    continue;
                case 'WasAnySettingChanged':
                    matched |= dialog.changed(this.@state.frameIndex());
                    continue;
                case 'IsSelectionMoved':
                    matched |= dialog.moved(this.@state.frameIndex());
                    continue;
                case 'IsButtonClicked':
                    matched |= dialog.clicked(this.s(1));
                    continue;
                default:
                    return false;
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    private int absorptionSource = -1;

    private int absorptionTarget = -1;

    public GDInstruction withAbsorptionSlots(final int source, final int target) {
        this.@absorptionSource = source;
        this.@absorptionTarget = target;
        return this;
    }

    private boolean execute(final int index, final GDGameLayer[] picked) throws Exception {
        this.@context = picked;
        this.@selection.clear();
        this.@selected = 0;
        if (!this.directoryResult.isEmpty() && !GDDirectories.OK.equals(this.@variables.get(this.@scene, this.directoryResult))) {
            return false;
        }
        if (this.type.equals('Absorbus::PlaceImage') || this.type.equals('Absorbus::RemoveWithImage') || this.type.equals('Absorbus::Absorb') || this.type.equals('Absorbus::AreGoingNearer')) {
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget);
        }
        if (this.type.startsWith('JointConnector::')) {
            return GDJointConnector.execute(this, this.type, picked, index);
        }
        if (this.type.equals('DungeonGenerator::GenerateDungeonRooms') || this.type.equals('DungeonGenerator::GenerateDungeonCave')) {
            return GDDungeonGenerator.generate(this, this.type.endsWith('Cave'), this.namedObjects, this.dungeonImages);
        }
        if (this.type.equals('DungeonGenerator::IsRoomEntrance')) {
            this.collect(this.p(1), this.@selection);
            return this.inverted != (!this.@selection.isEmpty() && this.numericVariable(this.sourceLayer(this.@selection).@gdObject, '__DungeonGenerator.IsRoomEntrance') != 0);
        }
        if (this.type.startsWith('DialogueTree::')) {
            return this.inverted != this.@state.@dialogue.execute(this, this.type.substring('DialogueTree::'.length()), this.@state.frameIndex());
        }
        if (this.type.startsWith('BoidsMovement::BoidsMovement::')) {
            final String operation = this.type.substring(this.type.lastIndexOf('::') + 2);
            if ('MoveToObject'.equals(operation)) {
                this.collect(this.p(2), this.@selection);
                if (this.@selection.isEmpty()) {
                    return false;
                }
                final GDGameLayer target = this.@selection.get(0);
                this.collect(this.p(0), this.@selection);
                final double weight = this.n(3);
                for (final GDGameLayer bird : this.@selection) {
                    this.@state.@flock.seek(bird, target, weight);
                }
            } else if ('MoveToPosition'.equals(operation)) {
                final double x = this.n(2);
                final double y = this.n(3);
                final double weight = this.n(4);
                this.collect(this.p(0), this.@selection);
                for (final GDGameLayer bird : this.@selection) {
                    this.@state.@flock.seek(bird, x, y, weight);
                }
            } else if ('AvoidObject'.equals(operation)) {
                final double radius = this.n(3);
                final double weight = this.n(4);
                final ArrayList<GDGameLayer> obstacles = new ArrayList<>();
                this.collect(this.p(2), obstacles);
                this.collect(this.p(0), this.@selection);
                for (final GDGameLayer bird : this.@selection) {
                    for (final GDGameLayer obstacle : obstacles) {
                        if (bird !== obstacle) {
                            this.@state.@flock.avoid(bird, obstacle.@gdObject.CenterX(), obstacle.@gdObject.CenterY(), radius, weight);
                        }
                    }
                }
            } else if (operation.startsWith('Set')) {
                this.collect(this.p(0), this.@selection);
                final String key = operation.substring(3);
                final double value = this.n(2);
                for (final GDGameLayer bird : this.@selection) {
                    this.@state.@flock.set(bird, key, value);
                }
            }
            return true;
        }
        if (this.type.equals('GameOverDialog::GameOverDialog::SetScore') || this.type.equals('GameOverDialog::GameOverDialog::IsRetryClicked')) {
            this.collect(this.p(0), this.@selection);
            boolean accepted = false;
            for (final GDGameLayer dialogLayer : this.@selection) {
                final GDGameOverDialog gameOver = dialogLayer.@gameOverDialog;
                if (gameOver === GDGameOverDialog.EMPTY) {
                    continue;
                }
                if (this.type.endsWith('::SetScore')) {
                    gameOver.setScore(((int) this.n(1)));
                    accepted = true;
                } else {
                    accepted |= gameOver.retryClicked(this.@state, dialogLayer);
                }
            }
            return this.inverted != accepted;
        }
        if (this.@state.@quests.@enabled && (this.type.startsWith('InventoryUI::') || this.type.startsWith('Objectives::') || this.type.startsWith('ObjectiveMarker::') || this.type.startsWith('PauseMenu::PauseDialog::') || this.type.equals('Inventories::SetItemCount') || this.type.equals('Inventories::SetIsItemEquipped') || this.type.equals('Inventories::RemoveItem'))) {
            return this.inverted != this.@state.@quests.process(this, this.type);
        }
        if (this.type.startsWith('CharacterSelector::CharacterSelector::')) {
            this.collect(this.p(0), this.@selection);
            final String operation = this.type.substring(this.type.lastIndexOf('::') + 2);
            boolean matched = false;
            for (final GDGameLayer layer : this.@selection) {
                if (layer.@characterSelector !== GDCharacterSelector.EMPTY) {
                    matched |= layer.@characterSelector.process(this, layer, operation);
                }
            }
            return this.inverted != matched;
        }
        if (this.type.startsWith('WeaponHUD::WeaponHUD::')) {
            return this.weaponHud();
        }
        if (this.type.startsWith('UpgradePicker::UpgradePicker::')) {
            return this.upgradePicker();
        }
        if (this.type.startsWith('DialogueBox::DialogueBox::')) {
            return this.dialogueBox();
        }
        if (this.type.equals('FlashTransitionPainter::FlashTransitionPainter::PaintEffect')) {
            return this.transition(true);
        }
        if (this.type.equals('FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd')) {
            return this.transition(false);
        }
        if (this.type.startsWith('Shop::ShopDialog::') || this.type.startsWith('Shop::CurrencyCounter::')) {
            return this.inventory();
        }
        if (this.type.equals('FloatingText::FloatingText::SetText')) {
            this.collect(this.p(0), this.@selection);
            if (this.@selection.isEmpty()) {
                return false;
            }
            final GDGameLayer label = this.@selection.get(this.@selection.size() - 1);
            label.@floatingLabel = this.s(2);
            this.@state.@tweens.start(label, 'Notice', false, label.getYP() - this.noticeDistance, 'easeOutQuad', this.@state.sceneTime(), ((long) (1000 * this.noticeSeconds)), true);
            return true;
        }
        if (this.type.startsWith('SettingsDialog::') || this.type.startsWith('PauseMenu::PauseDialog::')) {
            return this.dialog();
        }
        if (this.type.startsWith('TitleMenu::TitleMenu::')) {
            final String name = this.p(0);
            this.collect(name, this.@selection);
            final boolean check = this.type.endsWith('::WasAnyButtonClicked');
            boolean clicked = false;
            for (final GDGameLayer layer : this.@selection) {
                final GDTitleMenu menu = layer.@titleMenu;
                if (menu === GDTitleMenu.EMPTY) {
                    continue;
                }
                if (check && menu.input(this.@state, layer)) {
                    this.@state.@titleClicks.put(name, menu.clicked());
                    clicked = true;
                } else if (this.type.endsWith('::SetButtonEnabled')) {
                    menu.enable(this.s(1), 'yes'.equalsIgnoreCase(this.p(2)) || 'true'.equalsIgnoreCase(this.p(2)));
                } else if (this.type.endsWith('::ShowMenu') || this.type.endsWith('::HideMenu')) {
                    menu.show(layer, this.type.endsWith('::ShowMenu'));
                }
            }
            if (check && !clicked) {
                this.@state.@titleClicks.remove(name);
            }
            return !check || this.inverted != clicked;
        }
        if (this.choiceBounds.length > 0) {
            this.collect(this.choiceName, this.@selection);
            for (final GDGameLayer choice : this.@selection) {
                if (this.@state.choiceClicked(choice, this.choiceBounds)) {
                    return !this.inverted;
                }
            }
            return this.inverted;
        }
        if ('RTSUnitSelection::IsSelected'.equals(this.type) || 'RTSUnitSelection::IsPreSelected'.equals(this.type)) {
            this.collect(this.p(1), this.@selection);
            final boolean pending = this.type.endsWith('::IsPreSelected');
            for (final GDGameLayer unit : picked) {
                if (unit != null && this.@selection.contains(unit)) {
                    return this.inverted != this.@state.@unitSelection.contains(unit, pending);
                }
            }
            for (int i = 0; i < this.@selection.size(); i++) {
                final GDGameLayer candidate = this.@selection.get(i);
                if (index >= 0 && i != index) {
                    continue;
                }
                if (this.inverted != this.@state.@unitSelection.contains(candidate, pending)) {
                    return true;
                }
            }
            return false;
        }
        if (this.type.equals('TileMapTools::TileIdAtObject')) {
            return this.gridCell();
        }
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked);
        }
        final String name = this.p(0);
        switch (this.type) {
            case 'ObjectSlicer::SliceObjectIntoPieces':
                return this.sliceObjects(picked);
            case 'CreateByName':
                {
                    final String requested = this.s(2);
                    if (!this.namedObjects.containsKey(requested)) {
                        return false;
                    }
                    final GDGameLayer created = this.namedObjects.get(requested).create(this.@state, ((int) this.n(3)), ((int) this.n(4)), this.s(5));
                    this.pick(picked, created);
                    return true;
                }
            case 'TileMapTools::SnapOnTile':
            case 'TileMapTools::SetTileIdAtObject':
            case 'TileMapTools::RemoveTileAtObject':
                return this.gridCell();
            case 'RTSUnitSelection::RTSUnitSelection':
                {
                    if (this.selectionBoxes.length == 0) {
                        return false;
                    }
                    final GDExtensionObjectList boxes = this.selectionBoxes[0];
                    if (boxes.@instances.size() == 0) {
                        boxes.create(this.@state, 0, 0, this.s(3));
                    }
                    final GDGameLayer painter = ((GDGameLayer) boxes.@instances.get(0));
                    painter.@gdObject.@zOrder = ((int) this.n(4));
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.@gdObject.@zOrder);
                    this.@state.updateDepth(painter);
                    this.collect(this.p(1), this.@selection);
                    this.@state.@unitSelection.update(this.@state, this.@selection, painter, this.@util.MouseX(), this.@util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor);
                    return true;
                }
            case 'RoomBasedCameraMovement::ActiveRoomChanged':
                return this.inverted != this.@state.@roomCamera.@changed;
            case 'RoomBasedCameraMovement::IsCameraMoving':
                return this.inverted != this.@state.@roomCamera.@moving;
            case 'RoomBasedCameraMovement::IsCameraZooming':
                return this.inverted != this.@state.@roomCamera.@zooming;
            case 'RoomBasedCameraMovement::MoveCameraToActiveRoom':
                {
                    this.collect(this.p(1), this.@selection);
                    final ArrayList<GDGameLayer> triggers = new ArrayList<>();
                    this.collect(this.p(2), triggers);
                    if (triggers.isEmpty()) {
                        return false;
                    }
                    this.@state.@roomCamera.follow(this.@state, this.@selection, triggers.get(0).@gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.@util.SceneWindowWidth(), this.@util.SceneWindowHeight());
                    return true;
                }
            case 'Noise::Create':
                this.@state.@noiseFrequencies.putIfAbsent(this.s(1), 1.0d);
                return true;
            case 'Noise::SetSeed':
                this.@state.@noise.setSeed(((int) this.n(1)));
                return true;
            case 'Noise::SetFrequency':
                this.@state.@noiseFrequencies.put(this.s(2), this.n(1));
                return true;
            case 'Noise::SetOctaves':
                this.@state.@noiseOctaves.put(this.s(2), Math.max(1, ((int) this.n(1))));
                return true;
            case 'Noise::SetPersistence':
                this.@state.@noisePersistence.put(this.s(2), this.n(1));
                return true;
            case 'Noise::SetLacunarity':
                this.@state.@noiseLacunarity.put(this.s(2), this.n(1));
                return true;
            case 'Checkpoints::SaveCheckpoint':
            case 'Checkpoints::CheckpointExist':
            case 'Checkpoints::LoadCheckpoint':
                {
                    this.collect(this.p(1), this.@selection);
                    final boolean save = this.type.endsWith('::SaveCheckpoint');
                    final boolean exists = this.type.endsWith('::CheckpointExist');
                    if (this.@selection.isEmpty()) {
                        return exists && this.inverted;
                    }
                    final String key = this.s(save ? 4 : exists ? 2 : 3);
                    final String horizontal = '__Checkpoints.Position.X' + key;
                    final String vertical = '__Checkpoints.Position.Y' + key;
                    if (save) {
                        final double x = this.n(2);
                        final double y = this.n(3);
                        boolean selectedOwner = false;
                        for (final GDGameLayer candidate : this.@context) {
                            if (this.@selection.contains(candidate)) {
                                selectedOwner = true;
                                break;
                            }
                        }
                        for (final GDGameLayer owner : this.@selection) {
                            if (selectedOwner && owner !== this.sourceLayer(this.@selection)) {
                                continue;
                            }
                            this.@variables.set(owner.@gdObject, horizontal, x);
                            this.@variables.set(owner.@gdObject, vertical, y);
                        }
                        return true;
                    }
                    final GDObject owner = this.sourceLayer(this.@selection).@gdObject;
                    final boolean present = this.@variables.has(owner, horizontal) && this.@variables.has(owner, vertical);
                    if (exists) {
                        return this.inverted != present;
                    }
                    if (!present && ('yes'.equalsIgnoreCase(this.p(4)) || 'true'.equalsIgnoreCase(this.p(4)))) {
                        return true;
                    }
                    final int x = present ? ((int) this.numericVariable(owner, horizontal)) : 0;
                    final int y = present ? ((int) this.numericVariable(owner, vertical)) : 0;
                    final ArrayList<GDGameLayer> targets = new ArrayList<>();
                    this.collect(this.p(2), targets);
                    for (final GDGameLayer target : targets) {
                        target.setPosition(x, y, target.getZP());
                        target.updateGDObject(0);
                    }
                    return true;
                }
            case 'CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject':
                {
                    final GDExtensionObjectList copies = this.namedObjects.get(this.p(1));
                    if (copies == null) {
                        return false;
                    }
                    copies.createGrid(this.@state, ((int) this.n(2)), ((int) this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), ((int) this.n(10)));
                    return true;
                }
            case 'RectangularFloodFill::RectangularFloodFill':
                {
                    if (this.floodTiles.length == 0) {
                        return false;
                    }
                    this.collect(this.p(1), this.@selection);
                    for (final GDGameLayer rectangle : this.@selection) {
                        this.floodTiles[0].fill(this.@state, rectangle.@gdObject, this.n(3), this.n(4), this.s(5), ((int) this.n(6)));
                    }
                    return true;
                }
            case 'ChatBubble::ChatBubble::DrawChatBubble':
            case 'ChatBubble::ChatBubble::DrawChatBubbleWithNameTag':
                this.collect(name, this.@selection);
                if (this.@selection.isEmpty() || this.bubble === GDChatBubble.NONE) {
                    return false;
                }
                this.bubble.update(((int) this.n(2)), ((int) this.n(3)), this.bubbleString(0), this.bubbleString(1));
                return true;
            case 'SpriteMasking::Mask':
                final ArrayList<GDGameLayer> masks = new ArrayList<>();
                this.collect(this.p(2), masks);
                if (masks.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.@selection);
                for (final GDGameLayer masked : this.@selection) {
                    masked.clipToSprite(masks.get(0), this.maskAnchorX, this.maskAnchorY);
                }
                return !this.@selection.isEmpty();
            case 'SpriteMasking::MaskWithShapePainter':
                final ArrayList<GDGameLayer> painters = new ArrayList<>();
                this.collect(this.p(2), painters);
                if (painters.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.@selection);
                for (final GDGameLayer masked : this.@selection) {
                    masked.@fieldMask = painters.get(0).@field;
                }
                return !this.@selection.isEmpty();
            case 'CurvedMovement::CreatePathFromSvg':
                this.@state.@curves.create(this.s(1), this.s(2));
                return true;
            case 'CurvedMovement::ScalePath':
                this.@state.@curves.scale(this.s(1), this.n(2), this.n(3));
                return true;
            case 'SetSceneVariableAsBoolean':
                final Object beforeFlag = this.@variables.has(this.@scene, name) ? this.@variables.get(this.@scene, name) : null;
                final boolean sceneFlag = this.flag(beforeFlag instanceof Number ? (((Number) beforeFlag)).doubleValue() != 0 : Boolean.TRUE.equals(beforeFlag));
                if (beforeFlag instanceof Number) {
                    this.@variables.set(this.@scene, name, sceneFlag ? 1 : 0);
                } else {
                    this.@variables.set(this.@scene, name, sceneFlag);
                }
                return true;
            case 'SceneVariableAsBoolean':
                final Object flagValue = this.@variables.get(this.@scene, name);
                final boolean actualFlag = flagValue instanceof Number ? (((Number) flagValue)).doubleValue() != 0 : Boolean.TRUE.equals(flagValue);
                return this.inverted != (actualFlag == Boolean.parseBoolean(this.p(1)));
            case 'ToggleSceneVariableAsBoolean':
                this.toggle(this.@scene, name);
                return true;
            case 'ToggleGlobalVariableAsBoolean':
                this.toggle(this.@game, name);
                return true;
            case 'PushNumber':
            case 'SceneVariablePushNumber':
                this.@variables.resize(this.type.equals('PushNumber') ? this.owner(name) : this.@scene, name, 0, this.n(1), true);
                return true;
            case 'GlobalVariablePushString':
            case 'PushString':
                this.@variables.pushString(this.type.equals('GlobalVariablePushString') ? this.@game : this.owner(name), name, this.s(1));
                return true;
            case 'ArrayTools::AppendAll':
                this.@variables.appendAll(this.@scene, this.p(1), this.p(2));
                return true;
            case 'ArrayTools::ObjectShuffle':
                this.collect(this.p(1), this.@selection);
                for (final GDGameLayer targetLayer : this.@selection) {
                    this.@variables.reorder(targetLayer.@gdObject, this.p(2), true);
                }
                return true;
            case 'ArrayTools::Shuffle':
            case 'ArrayTools::Sort':
                this.@variables.reorder(this.@scene, this.p(1), this.type.equals('ArrayTools::Shuffle'));
                return true;
            case 'VariableClearChildren':
            case 'ClearVariableChildren':
                final Object owner = this.owner(name);
                final Object children = this.@variables.get(owner, name);
                if (children instanceof String[][]) {
                    this.@variables.set(owner, name, new String[0][0]);
                } else if (children != null && children.getClass().isArray()) {
                    this.@variables.set(owner, name, Array.newInstance(children.getClass().getComponentType(), 0));
                } else if (children instanceof HashMap) {
                    (((HashMap<?, ?>) children)).clear();
                }
                return true;
            case 'SceneVariableRemoveAt':
            case 'GlobalVariableRemoveAt':
                this.@variables.removeAt(this.type.equals('GlobalVariableRemoveAt') ? this.@game : this.@scene, name, ((int) this.n(1)));
                return true;
            case 'SceneVariableChildCount':
                return this.inverted != this.matches(this.@variables.count(this.@scene, name), 1);
            case 'RemoveVariableAt':
                this.@variables.resize(this.owner(name), name, ((int) this.n(1)), 0, false);
                return true;
            case 'VariableRemoveChild':
                this.@variables.removeChild(this.owner(name), name, this.s(1));
                return true;
            case 'VariableChildExists2':
                return this.inverted != this.@variables.has(this.owner(name), name + '.' + this.s(1));
            case 'VariableChildCount':
                return this.inverted != this.matches(this.@variables.count(this.owner(name), name), 1);
            case 'CompareArgumentAsNumber':
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1);
            case 'CopyVariableToArgument':
            case 'CopyVariableToArgument2':
                return this.copyToArgument(name, this.structurePath(this.p(1)));
            case 'CopyArgumentToVariable2':
                final String key = GDInstructionOperands.unquote(name);
                if (!this.@arguments.containsKey(key)) {
                    return false;
                }
                final String destination = this.structurePath(this.p(1));
                this.@variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.@arguments.get(key)));
                return true;
            case 'SendAsyncRequest':
                this.@state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), new GDNode[0]);
                return true;
            case 'UnloadFile':
                this.@state.unloadStorage(this.s(0));
                return true;
            case 'SpatialSound::SetSoundPosition':
                this.@game.positionSound(((int) this.n(1)), this.n(2), this.n(3), this.n(4));
                return true;
            case 'SpatialSound::SetListenerPosition':
                this.@game.moveListener(this.n(0), this.n(1), this.n(2));
                return true;
            case 'GlobalVariableAsBoolean':
                final Object globalFlag = this.@variables.get(this.@game, name);
                final boolean activeFlag = globalFlag instanceof Number ? (((Number) globalFlag)).doubleValue() != 0 : Boolean.TRUE.equals(globalFlag);
                return this.inverted != (activeFlag == Boolean.parseBoolean(this.p(1)));
            case 'SetGlobalVariableAsBoolean':
                this.@variables.set(this.@game, name, Boolean.parseBoolean(this.p(1)));
                return true;
            case 'GlobalVolume':
                return this.inverted != this.matches(this.@game.masterVolume(), 1);
            case 'Toolbar::SelectedTool':
                return this.inverted != GDInstructionOperands.compare(this.@state.@selectedTool.compareTo(this.s(2)), this.p(1), 0);
            case 'Toolbar::SetTool':
                this.@state.@selectedTool = this.s(2);
                this.collect(this.p(1), this.@selection);
                for (final GDGameLayer button : this.@selection) {
                    this.@state.setSwitch(button, this.@state.@selectedTool.equals(this.@variables.get(button.@gdObject, 'BuildingName')));
                }
                return true;
            case 'Toolbar::UpdateToolSelection':
                this.collect(this.p(1), this.@selection);
                for (final GDGameLayer button : this.@selection) {
                    if (this.@state.justSwitched(button, true)) {
                        for (final GDGameLayer otherButton : this.@selection) {
                            if (otherButton !== button) {
                                this.@state.setSwitch(otherButton, false);
                            }
                        }
                        break;
                    }
                }
                this.@state.@selectedTool = 'None';
                for (final GDGameLayer button : this.@selection) {
                    if (this.@state.checked(button)) {
                        this.@state.@selectedTool = String.valueOf(this.@variables.get(button.@gdObject, 'BuildingName'));
                        break;
                    }
                }
                return true;
            case 'SetGlobalVolume':
            case 'ModGlobalVolume':
                this.@game.setMasterVolume(this.adjusted(this.@game.masterVolume(), 1));
                return true;
            case 'SetSoundChannelPitch':
            case 'SetSoundChannelVolume':
            case 'SetMusicChannelVolume':
            case 'ModVolumeMusicCanal':
            case 'ModPitchMusicChannel':
            case 'ModPlayingOffsetMusicChannel':
            case 'ModPlayingOffsetSoundChannel':
                return this.adjustAudioChannel();
            case 'SoundChannelPlayingOffset':
            case 'MusicChannelPlayingOffset':
                final GDGlobals.Channel playback = ('SoundChannelPlayingOffset'.equals(this.type) ? this.@game.@soundChannels : this.@game.@musicChannels).get(((int) this.n(1)));
                return this.inverted != this.matches(playback == null ? 0 : playback.@player.getMediaTime() / 1000000.0d, 2);
            case 'SoundChannelPitch':
                return this.inverted != this.matches(GDGlobals.pitch(this.@game.@soundChannels.get(((int) this.n(1)))), 2);
            case 'StopSoundChannel':
                this.@game.stopSoundChannel(((int) this.n(1)));
                return true;
            case 'StopMusicChannel':
                this.@game.stopMusicChannel(((int) this.n(1)));
                return true;
            case 'UnloadAllAudio':
                this.@game.unloadAllAudio(this.channels);
                return true;
            case 'MusicPlaying':
                return this.inverted != this.@game.musicPlaying(((int) this.n(1)));
            case 'MusicPaused':
                return this.inverted != this.@game.musicPaused(((int) this.n(1)));
            case 'SoundChannelVolume':
                {
                    final GDGlobals.Channel channel = this.@game.@soundChannels.get(((int) this.n(1)));
                    return this.inverted != this.matches(channel == null ? 0 : channel.@volume + channel.@volumeFraction, 2);
                }
            case 'MusicChannelVolume':
            case 'MusicCanalVolume':
                final GDGlobals.Channel music = this.@game.@musicChannels.get(((int) this.n(1)));
                return this.inverted != this.matches(music == null ? 0 : music.@volume + music.@volumeFraction, 2);
            case 'FileSystem::MakeDirectory':
            case 'FileSystem.MakeDirectory':
                {
                    final boolean created = GDDirectories.getInstance().makeDirectory(this.s(0));
                    if (!this.p(1).isEmpty()) {
                        this.@variables.set(this.@scene, this.p(1), created ? GDDirectories.OK : GDDirectories.ERROR);
                    }
                    return created;
                }
            case 'Screenshot::TakeScreenshot':
                GDScreenshot.getInstance().save(this.s(1));
                return true;
            case 'ShowLayer':
            case 'HideLayer':
                this.@state.setLayerVisible(this.s(1), this.type.equals('ShowLayer'));
                return true;
            case 'LayerVisible':
                return this.inverted != this.@state.layerVisible(this.s(1));
            case 'SetWindowTitle':
                ABToGBUtil.getInstance().@abCanvas.setTitle(this.s(1));
                return true;
            case 'SetAdaptGameResolutionAtRuntime':
                this.@util.setAdaptResolution('yes'.equals(this.p(1)) || 'oui'.equals(this.p(1)) || Boolean.parseBoolean(this.p(1)), this.parameters.length >= 4 ? ((int) this.n(2)) : 0, this.parameters.length >= 4 ? ((int) this.n(3)) : 0);
                return true;
            case 'SetGameResolutionResizeMode':
                this.@util.setResizeMode(this.s(1));
                return true;
            case 'HideCursor':
            case 'CacheSouris':
                GDPointer.getInstance().setVisible(false);
                return true;
            case 'ShowCursor':
            case 'MontreSouris':
                GDPointer.getInstance().setVisible(true);
                return true;
            case 'IsMouseInsideCanvas':
                return this.inverted != this.@util.mouseInsideCanvas();
            case 'CameraBorderLeft':
                return this.inverted != this.matches(this.@state.cameraLeft(this.s(1)), 3);
            case 'CameraBorderTop':
                return this.inverted != this.matches(this.@state.cameraTop(this.s(1)), 3);
            case 'CameraBorderRight':
                return this.inverted != this.matches(this.@state.cameraLeft(this.s(1)) + this.@util.SceneWindowWidth(), 3);
            case 'CameraBorderBottom':
                return this.inverted != this.matches(this.@state.cameraTop(this.s(1)) + this.@util.SceneWindowHeight(), 3);
            case 'CameraAngle':
                return this.inverted != this.matches(this.@state.@cameraAngles.getOrDefault(this.s(3), 0.0d), 1);
            case 'SetCameraAngle':
            case 'RotateCamera':
                final String angleLayer = this.s(3);
                final double previousAngle = this.@state.@cameraAngles.getOrDefault(angleLayer, 0.0d);
                double angleValue = this.n(2);
                switch (this.p(1)) {
                    case '+':
                        angleValue = previousAngle + angleValue;
                        break;
                    case '-':
                        angleValue = previousAngle - angleValue;
                        break;
                    case '*':
                        angleValue = previousAngle * angleValue;
                        break;
                    case '/':
                        if (angleValue == 0) {
                            return false;
                        }
                        angleValue = previousAngle / angleValue;
                        break;
                    case '=':
                    case '':
                        break;
                    default:
                        throw new IllegalArgumentException('Camera rotation operator ' + this.p(1));
                }
                this.@state.@cameraAngles.put(angleLayer, angleValue);
                return true;
            case 'SetGameResolutionSize':
                this.@util.setResolution(((int) this.n(1)), ((int) this.n(2)));
                return true;
            case 'FollowObjectsWithCamera::FollowObjectsWithCamera':
            case 'FollowObjectsWithCamera::FollowMultipleObjectsWithCamera':
                return this.followGroup();
            case 'CopyCameraSettings::CopyCameraSettings':
                return this.copyView();
            case 'TravelToRandomPositions::TravelToRandomPositions':
                return this.travel(index, picked);
            case 'Tween::TweenSceneVariableNumber3':
                this.@state.@tweens.startSceneVariable(this.@scene, this.@variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.@state.sceneTime(), Math.round(1000 * this.n(5)));
                return true;
            case 'Tween::TweenCameraPosition':
                this.@state.@tweens.startCamera(this.@state, this.s(1), this.s(4), this.n(2) - this.@util.SceneWindowWidth() / 2.0d, this.n(3) - this.@util.SceneWindowHeight() / 2.0d, this.s(6), Math.round(this.n(5)));
                return true;
            case 'ZoomCamera':
                this.@state.setCameraZoom(this.s(2), this.n(1));
                return true;
            case 'SetCameraCenterX':
                return this.moveCamera(true);
            case 'SetCameraCenterY':
                return this.moveCamera(false);
            case 'ClampCamera':
                this.clampCamera();
                return true;
            case 'DragCameraWithPointer::DragCameraWithPointer':
                this.dragCamera();
                return true;
            case 'PauseMusicChannel':
            case 'ResumeMusicChannel':
            case 'RePlaySoundCanal':
            case 'PauseSoundCanal':
            case 'FadeMusicVolume':
            case 'FadeSoundVolume':
                final int channel = ((int) this.n(1));
                if (channel >= 0) {
                    this.@state.channel(this.@game, channel, this.type, ((int) this.n(2)), this.n(3));
                }
                return true;
            case 'MouseX':
            case 'CursorX':
                return this.inverted != this.matches(this.@util.MouseX() + this.@state.@cameraX.getOrDefault(this.s(3), 0), 1);
            case 'MouseY':
            case 'SourisY':
                return this.inverted != this.matches(this.@util.MouseY() + this.@state.@cameraY.getOrDefault(this.s(3), 0), 1);
            case 'SoundPaused':
                return this.inverted != this.@game.soundPaused(((int) this.n(1)));
            case 'SoundStopped':
                return this.inverted != this.@game.soundStopped(((int) this.n(1)));
            case 'SoundPlaying':
                final int soundIndex = ((int) this.n(1));
                return this.inverted != (!this.@game.soundPaused(soundIndex) && !this.@game.soundStopped(soundIndex));
            case 'VarScene':
                if (name.contains('[')) {
                    final String reference = this.structurePath(name);
                    final double left = this.@variables.has(this.@scene, reference) ? (((Number) this.@variables.get(this.@scene, reference))).doubleValue() : 0;
                    return this.inverted != this.matches(left, 1);
                }
            case 'NumberVariable':
                return this.inverted != this.matches(this.number(name), 1);
            case 'StringVariable':
                final String stringField = name.contains('].') ? this.structurePath(name) : name;
                final Object stringOwner = this.owner(stringField);
                final String currentText = this.@variables.has(stringOwner, stringField) ? this.@variables.get(stringOwner, stringField).toString() : '';
                return this.inverted != GDInstructionOperands.compare(currentText.compareTo(this.s(2)), this.p(1), 0);
            case 'SetStringVariable':
                this.@variables.set(this.owner(name), name.contains('].') ? this.structurePath(name) : name, this.s(2));
                return true;
            case 'JSONToVariableStructure2':
            case 'JSONToGlobalVariableStructure':
                final String serialized = this.s(0);
                if (serialized.isEmpty()) {
                    return false;
                }
                final JSONObject parsed = new JSONObject(serialized);
                final String destinationPath = this.p(1);
                final Object destinationOwner = this.type.equals('JSONToVariableStructure2') ? this.@scene : this.@game;
                if (this.@variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.@variables.get(destinationOwner, destinationPath), parsed);
                } else {
                    this.@variables.set(destinationOwner, destinationPath, this.jsonValue(parsed));
                }
                return true;
            case 'ModVarGlobalTxt':
                final String globalTextPath = this.structurePath(name);
                final int fieldDot = globalTextPath.indexOf(((int) ('.' as char)));
                // Dynamic variables in the scene resolver are lost on a scene change.
                final String rootField = fieldDot > 0 ? globalTextPath.substring(0, fieldDot) : globalTextPath;
                if (this.@game.@implicitStructureStrings.containsKey(globalTextPath) || !this.@variables.has(this.@game, rootField)) {
                    this.@game.@implicitStructureStrings.put(globalTextPath, this.s(2));
                    return true;
                }
                this.@variables.set(this.@game, globalTextPath, this.s(2));
                return true;
            case 'ModVarGlobal':
                this.@variables.set(this.@game, name, this.adjusted(this.numericVariable(this.@game, name), 1));
                return true;
            case 'ModVarSceneTxt':
                final String textPath = this.structurePath(name);
                final String textPrefix = '+'.equals(this.p(1)) && this.@variables.has(this.@scene, textPath) ? String.valueOf(this.@variables.get(this.@scene, textPath)) : '';
                this.@variables.set(this.@scene, textPath, textPrefix + this.s(2));
                return true;
            case 'ModVarScene':
                final String numericPath = this.structurePath(name);
                final double next = this.n(2);
                final boolean accumulate = this.p(2).contains('TimeDelta(') && ('+'.equals(this.p(1)) || '-'.equals(this.p(1)));
                final double stored = '='.equals(this.p(1)) || !this.@variables.has(this.@scene, numericPath) ? 0 : (((Number) this.@variables.get(this.@scene, numericPath))).doubleValue();
                final double prior = accumulate ? stored + this.@state.@sceneFractions.getOrDefault(numericPath, 0.0d) : stored;
                double result;
                switch (this.p(1)) {
                    case '+':
                        result = prior + next;
                        break;
                    case '-':
                        result = prior - next;
                        break;
                    case '*':
                        result = prior * next;
                        break;
                    case '/':
                        result = prior / next;
                        break;
                    default:
                        result = next;
                }
                this.@variables.set(this.@scene, numericPath, result);
                // initial scene value made the generated variable an integer.
                if (this.p(2).contains('.DraggableSliderControl::') || ('='.equals(this.p(1)) && (this.p(2).contains('/') || this.p(2).contains('ExtendedMath::')) && result != Math.rint(result))) {
                    this.@state.@sliderNumbers.put(numericPath, result);
                } else {
                    this.@state.@sliderNumbers.remove(numericPath);
                }
                if (accumulate) {
                    final double written = (((Number) this.@variables.get(this.@scene, numericPath))).doubleValue();
                    this.@state.@sceneFractions.put(numericPath, result - written);
                } else {
                    this.@state.@sceneFractions.remove(numericPath);
                }
                return true;
            case 'SetNumberVariable':
                if (name.contains('].') && name.indexOf(((int) ('[' as char))) > 0) {
                    final String field = this.structurePath(name);
                    final Object root = this.owner(field);
                    final double priorChildValue = '='.equals(this.p(1)) ? 0 : this.numericVariable(root, field);
                    this.@variables.set(root, field, this.adjusted(priorChildValue, 1));
                    return true;
                }
                if ((name.contains('.') && !name.startsWith('this.') && this.@variables.has(this.owner(name), name.substring(0, name.indexOf(((int) ('.' as char)))))) || (name.indexOf(((int) ('[' as char))) > 0 && name.endsWith(']') && this.@variables.has(this.owner(name), name.substring(0, name.indexOf(((int) ('[' as char))))))) {
                    final String path = this.structurePath(name);
                    final Object variableOwner = this.owner(path);
                    final double oldValue = '='.equals(this.p(1)) ? 0 : this.numericVariable(variableOwner, path);
                    this.@variables.set(variableOwner, path, this.adjusted(oldValue, 1));
                    return true;
                }
                if ('='.equals(this.p(1)) && this.@variables.has(this.owner(name), name)) {
                    this.@variables.set(this.owner(name), name, this.n(2));
                    return true;
                }
                final double previous = this.@state.@eventNumbers.getOrDefault(name, 0.0d);
                final double operand = this.n(2);
                switch (this.p(1)) {
                    case '+':
                        this.@state.@eventNumbers.put(name, previous + operand);
                        break;
                    case '-':
                        this.@state.@eventNumbers.put(name, previous - operand);
                        break;
                    case '*':
                        this.@state.@eventNumbers.put(name, previous * operand);
                        break;
                    case '/':
                        this.@state.@eventNumbers.put(name, previous / operand);
                        break;
                    default:
                        this.@state.@eventNumbers.put(name, operand);
                }
                return true;
            case 'PinchGesture::IsPinching':
                return this.inverted != this.@state.pinching();
            case 'TouchX':
            case 'TouchY':
                final boolean horizontal = this.type.equals('TouchX');
                return this.inverted != this.matches(this.@state.touchCoordinate(((int) this.n(1)), horizontal) + (horizontal ? this.@state.cameraLeft(this.s(4)) : this.@state.cameraTop(this.s(4))), 2);
            case 'HasTouchEnded':
                return this.inverted != this.@state.ended(((int) this.n(1)));
            case 'SystemInfo::HasTouchScreen':
                //A desktop build says that it can be touched, but only a real touch screen has a type
                final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || touchScreenFactory.getTouchScreenType() !== TouchScreenTypesFactory.getInstance().@NOTOUCH));
            case 'SystemInfo::IsPreview':
                return this.inverted;
            case 'AnyKeyReleased':
                return this.inverted != this.@state.anyKeyReleased();
            case 'VoiceRecognition::StartListening':
                this.@state.@voiceRecognition.listen(this.s(1));
                return true;
            case 'VoiceRecognition::OnSuccess':
                return this.inverted != this.@state.@voiceRecognition.success();
            case 'VoiceRecognition::OnError':
                return this.inverted != this.@state.@voiceRecognition.failed();
            case 'Gamepads::C_Any_Button_pressed':
                return this.inverted != this.@state.buttonHeld(((int) this.n(1)), '');
            case 'Gamepads::C_Button_released':
                return this.inverted != this.@state.buttonReleased(((int) this.n(1)), this.s(2));
            case 'SpriteMultitouchJoystick::StickForce':
            case 'SpriteMultitouchJoystick::StickAngle':
                return this.inverted != GDInstructionOperands.compare(this.@state.touchStick(((int) this.n(3)), this.s(4), this.type.endsWith('StickAngle')), this.p(1), this.n(2));
            case 'Gamepads::StickForce':
                return this.inverted != GDInstructionOperands.compare(this.@state.stick(((int) this.n(3)), this.s(4), false), this.p(1), this.n(2));
            case 'Gamepads::IsButtonJustPressed':
                return this.inverted != this.@state.gamepadJustPressed(((int) this.n(1)), this.s(2));
            case 'Gamepads::C_any_button_released':
                return this.inverted != this.@state.anyGamepadButtonReleased(((int) this.n(1)));
            case 'SpriteMultitouchJoystick::HasTouchStartedOnScreenSide':
                return this.inverted != this.@state.touchBeganOnSide('Left'.equalsIgnoreCase(this.s(2)), this.@util.SceneWindowWidth());
            case 'Player::IsSteppingOnFloor':
                {
                    final int end = this.parameters.length - 1;
                    final int animationIndex = Integer.parseInt(this.p(end));
                    this.collect(this.p(1), this.@selection);
                    for (final GDGameLayer player : this.@selection) {
                        if (!this.@state.@platforms.grounded(player) || !this.p(animationIndex).equals(player.@gdObject.getAnimationFromIndex(player.@gdObject.@animation))) {
                            continue;
                        }
                        final int frame = player.getIndexedAnimationInterface().getFrame();
                        for (int i = animationIndex + 1; i < end; i++) {
                            if (frame == Integer.parseInt(this.p(i))) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
            case 'MousePointerLock::RequestPointerLock':
                this.@state.@relativePointer.request(this.@util.MouseX(), this.@util.MouseY());
                return true;
            case 'MousePointerLock::ExitPointerLock':
                this.@state.@relativePointer.exit();
                return true;
            case 'MousePointerLock::isPointerActuallyLocked':
                return this.inverted;
            case 'MousePointerLock::isPointerLockUnavailable':
                return !this.inverted;
            case 'MousePointerLock::isPointerLocked':
            case 'MousePointerLock::isEmulatingPointerLock':
                return this.inverted != this.@state.@relativePointer.active();
            case 'MousePointerLock::IsMoving':
                this.@state.@relativePointer.hover(this.@util.MouseX(), this.@util.MouseY());
                return this.inverted != (this.@state.@relativePointer.@dx != 0 || this.@state.@relativePointer.@dy != 0);
            case 'MousePointerLock::MovementX':
            case 'MousePointerLock::MovementY':
                this.@state.@relativePointer.hover(this.@util.MouseX(), this.@util.MouseY());
                return this.inverted != this.matches(this.type.endsWith('MovementX') ? this.@state.@relativePointer.@dx : this.@state.@relativePointer.@dy, 1);
            case 'MousePointerLock::TouchSpeedFactor':
                return this.inverted != this.matches(this.@state.@relativePointer.@touchSpeed, 1);
            case 'MousePointerLock::SetMovementX':
                this.@state.@relativePointer.@dx = this.adjusted(this.@state.@relativePointer.@dx, 1);
                return true;
            case 'MousePointerLock::SetMovementY':
                this.@state.@relativePointer.@dy = this.adjusted(this.@state.@relativePointer.@dy, 1);
                return true;
            case 'MousePointerLock::SetTouchSpeedFactor':
                this.@state.@relativePointer.@touchSpeed = this.adjusted(this.@state.@relativePointer.@touchSpeed, 1);
                return true;
            case 'CursorMovement::CursorIsMoving':
                return this.inverted != this.@state.cursorMoving(this.@util.MouseX(), this.@util.MouseY());
            case 'CursorMovement::CursorStayStill':
                return this.inverted != this.@state.cursorStill(this.@util.MouseX(), this.@util.MouseY(), this.n(1));
            case 'Gamepads::C_Controller_X_is_connected':
                return this.inverted != !this.@state.gamepadType(((int) this.n(1))).isEmpty();
            case 'Gamepads::C_Controller_type':
                {
                    final double controllerPlayer = this.n(1);
                    final String controllerType = this.s(2);
                    // The extension accepts array indices 0 through 4. The state stores one-based player IDs.
                    if (controllerPlayer < 1 || controllerPlayer > 5 || controllerPlayer != ((int) controllerPlayer) || controllerType.isEmpty()) {
                        return this.inverted;
                    }
                    final String controllerName = this.@state.gamepadType(((int) controllerPlayer));
                    final int length = controllerType.length();
                    for (int offset = 0; offset <= controllerName.length() - length; offset++) {
                        if (controllerName.regionMatches(true, offset, controllerType, 0, length)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
            case 'Gamepads::C_Axis_pushed':
            case 'SpriteMultitouchJoystick::IsDirectionPushed4Way':
                return this.inverted != this.@state.held(this.s(3));
            case 'Gamepads::C_Button_pressed':
                if (this.@state.gamepadCount() > 0) {
                    return this.inverted != this.@state.buttonHeld(((int) this.n(1)), this.s(2));
                }
                return this.inverted != this.@state.held(this.s(2));
            case 'SpriteMultitouchJoystick::IsButtonPressed':
                return this.inverted != this.@state.held(this.s(2));
            case 'BackButton::onBackButtonPressed':
                return this.inverted != this.@state.justPressed('Escape');
            case 'KeyFromTextPressed':
            case 'KeyPressed':
                return this.inverted != this.@state.held(this.s(1));
            case 'DeviceVibration::StartVibration':
                this.@state.@vibration.start(((int) this.n(0)));
                return true;
            case 'DeviceVibration::StartVibrationPattern':
                this.@state.@vibration.startPattern(this.s(0));
                return true;
            case 'SaveState::SetVariableSaveConfiguration':
                this.@state.@saves.configure(this.p(1), 'yes'.equalsIgnoreCase(this.p(2)) || Boolean.parseBoolean(this.p(2)), this.s(3));
                return true;
            case 'SaveState::SaveJustSucceeded':
            case 'SaveState::SaveJustFailed':
            case 'SaveState::LoadJustSucceeded':
            case 'SaveState::LoadJustFailed':
                return this.inverted != this.@state.@saves.completed(this.type.startsWith('SaveState::Save'), this.type.endsWith('Succeeded'), this.@state.frameIndex());
            case 'SaveState::TimeSinceLastSave':
            case 'SaveState::TimeSinceLastLoad':
                return this.inverted != this.matches(this.@state.@saves.elapsed(this.type.endsWith('Save'), this.@state.sceneTime()), 1);
            case 'DeviceSensors::ActivateOrientationListener':
                this.@state.listenForOrientation(true);
                return true;
            case 'DeviceSensors::DeactivateOrientationListener':
                this.@state.listenForOrientation(false);
                return true;
            case 'DeviceSensors::OrientationSensorActive':
                return this.inverted != this.@state.orientationActive();
            case 'DeviceVibration::StopVibration':
                this.@state.@vibration.stop();
                return true;
            case 'ResetTimer':
                this.@state.resetTimer(this.s(1));
                return true;
            case 'NoCollisionPoint':
            case 'AnyCollisionPoint':
                {
                    // A negated subevent tests the selection as a whole and does not pick an object.
                    final boolean requireHit = this.type.equals('AnyCollisionPoint');
                    final double pointX = this.n(1);
                    final double pointY = this.n(2);
                    this.collect(name, this.@selection);
                    for (final GDGameLayer candidate : this.@selection) {
                        if (!candidate.isDestroyed() && this.@state.@platforms.contains(candidate, ((int) Math.round(pointX + this.originX * Math.abs(candidate.@gdObject.@scaleX))), ((int) Math.round(pointY + this.originY * Math.abs(candidate.@gdObject.@scaleY))))) {
                            return this.inverted != requireHit;
                        }
                    }
                    return this.inverted == requireHit;
                }
            case 'NoCursorOnVisibleObject':
            case 'NoCursorOnObject':
            case 'CursorOnAny':
                final boolean matchRequired = this.type.equals('CursorOnAny');
                final boolean visibleOnly = this.type.equals('NoCursorOnVisibleObject');
                this.collect(name, this.@selection);
                for (final GDGameLayer candidate : this.@selection) {
                    if (visibleOnly && !candidate.isVisible()) {
                        continue;
                    }
                    if (!candidate.isDestroyed() && this.@state.overPointer(candidate, this.@util.MouseX(), this.@util.MouseY())) {
                        return this.inverted != matchRequired;
                    }
                }
                return this.inverted == matchRequired;
            case 'NoJoystickPressed':
            case 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed':
                this.collect(name, this.@selection);
                boolean joystickPressed = false;
                for (final GDGameLayer joystick : this.@selection) {
                    if (this.@state.pressing(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                }
                return this.inverted != ('NoJoystickPressed'.equals(this.type) ? !joystickPressed : joystickPressed);
            case 'MouseButtonFromTextPressed':
            case 'SourisBouton':
            case 'MouseButtonPressed':
                return this.inverted != this.@state.pointerDown(this.s(1));
            case 'SwipeGesture::EnableSwipeDetection':
                this.@state.@swipe.@enabled = Boolean.parseBoolean(this.p(1));
                if (!this.@state.@swipe.@enabled) {
                    this.@state.@swipe.@active = false;
                }
                return true;
            case 'SwipeGesture::SetLayer':
                this.@state.@swipe.@layer = this.s(2);
                return true;
            case 'SwipeGesture::DrawSwipe':
                this.collect(this.p(1), this.@selection);
                if (this.@state.@swipe.@active) {
                    for (final GDGameLayer painter : this.@selection) {
                        if (painter.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                            final GDInstructionState.Swipe swipe = this.@state.@swipe;
                            (((GDPrimitiveDrawing) painter.@primitiveDrawing)).draw(false, swipe.@x - painter.getXP(), swipe.@y - painter.getYP(), swipe.@lastX - painter.getXP(), swipe.@lastY - painter.getYP(), ((int) this.n(2)));
                        }
                    }
                }
                return true;
            case 'SwipeGesture::IsSwipeInProgress':
                return this.inverted != this.@state.@swipe.@active;
            case 'SwipeGesture::HasSwipeJustEnded':
                return this.inverted != (this.@state.frameIndex() == this.@state.@swipe.@endFrame);
            case 'SwipeGesture::SwipeDirection_4way':
                return this.inverted != this.@state.@swipe.direction(this.s(1));
            case 'SwipeGesture::Distance':
            case 'SwipeGesture::Duration':
                return this.inverted != this.matches(this.@state.@swipe.value(this.type, this.@state.sceneTime()), 1);
            case 'AnyKeyPressed':
                return this.inverted != this.@state.anyKeyPressed();
            case 'NbObjet':
                return this.inverted != this.matches(this.countInstances(name, this.@instanceFilters.length > 0), 1);
            case 'KeyReleased':
                return this.inverted != this.@state.justReleased(this.s(1));
            case 'MouseButtonReleased':
                return this.inverted != this.@state.pointerReleased(this.s(1));
            case 'Physics2::GravityY':
                this.@state.physics().changeGravityY(this);
                return true;
            case 'Physics2::PrismaticJointLimitsEnabled':
            case 'Physics2::PrismaticJointMotorEnabled':
            case 'Physics2::RevoluteJointLimitsEnabled':
            case 'Physics2::RevoluteJointMotorEnabled':
            case 'Physics2::WheelJointMotorEnabled':
                return this.inverted != (this.@state.physics().jointValue(this.type.substring('Physics2::'.length()), ((int) this.n(2))) != 0);
            case 'Physics2::DistanceJointDampingRatio':
            case 'Physics2::DistanceJointFrequency':
            case 'Physics2::DistanceJointLength':
            case 'Physics2::EnablePrismaticJointLimits':
            case 'Physics2::EnablePrismaticJointMotor':
            case 'Physics2::EnableRevoluteJointMotor':
            case 'Physics2::EnableWheelJointMotor':
            case 'Physics2::FrictionJointMaxForce':
            case 'Physics2::FrictionJointMaxTorque':
            case 'Physics2::GearJointRatio':
            case 'Physics2::MotorJointAngularOffset':
            case 'Physics2::MotorJointCorrectionFactor':
            case 'Physics2::MotorJointMaxForce':
            case 'Physics2::MotorJointMaxTorque':
            case 'Physics2::MotorJointOffset':
            case 'Physics2::MouseJointDampingRatio':
            case 'Physics2::MouseJointFrequency':
            case 'Physics2::MouseJointMaxForce':
            case 'Physics2::PrismaticJointLimits':
            case 'Physics2::PrismaticJointMaxMotorForce':
            case 'Physics2::PrismaticJointMotorSpeed':
            case 'Physics2::RevoluteJointLimits':
            case 'Physics2::RevoluteJointMaxMotorTorque':
            case 'Physics2::RopeJointMaxLength':
            case 'Physics2::WeldJointDampingRatio':
            case 'Physics2::WeldJointFrequency':
            case 'Physics2::WheelJointDampingRatio':
            case 'Physics2::WheelJointFrequency':
            case 'Physics2::RevoluteJointMotorSpeed':
            case 'Physics2::EnableRevoluteJointLimits':
            case 'Physics2::WheelJointMaxMotorTorque':
            case 'Physics2::WheelJointMotorSpeed':
                this.@state.physics().adjustJoint(this.type, this);
                return true;
            case 'Physics2::Gravity':
                this.@state.physics().gravity(this.n(2), this.n(3));
                return true;
            case 'Physics2::TimeScale':
                this.@state.physics().timeScale(this.n(2));
                return true;
            case 'Physics2::JointReactionForce':
                return this.inverted != this.matches(this.@state.physics().reactionForce(((int) this.n(2))), 3);
            case 'Physics2::MouseJointTarget':
                this.@state.physics().target(((int) this.n(2)), this.n(3), this.n(4));
                return true;
            case 'Physics2::Remove joint':
                this.@state.physics().remove(((int) this.n(2)));
                return true;
            case 'HasAnyTouchOrMouseStarted':
            case 'HasAnyTouchStarted':
                return this.inverted != this.@state.@touchStarted;
            case 'KeyFromTextJustPressed':
                return this.inverted != this.@state.justPressed(this.s(1));
            case 'SetBooleanVariable':
                if (name.contains('.')) {
                    final Object booleanOwner = this.owner(name);
                    final boolean current = this.@variables.has(booleanOwner, name) && Boolean.TRUE.equals(this.@variables.get(booleanOwner, name));
                    this.@variables.set(booleanOwner, name, this.flag(current));
                    return true;
                }
                this.@state.@eventNumbers.put(name, this.flag(this.@state.@eventNumbers.getOrDefault(name, 0.0d) != 0) ? 1.0d : 0.0d);
                return true;
            case 'BooleanVariable':
                if (name.contains('.')) {
                    final Object booleanOwner = this.owner(name);
                    final boolean current = this.@variables.has(booleanOwner, name) && Boolean.TRUE.equals(this.@variables.get(booleanOwner, name));
                    return this.inverted != (current == Boolean.parseBoolean(this.p(1)));
                }
                return this.inverted != ((this.@state.@eventNumbers.getOrDefault(name, 0.0d) != 0) == Boolean.parseBoolean(this.p(1)));
            case 'VarGlobalTxt':
                {
                    final String variable = this.structurePath(name);
                    final String value = this.@variables.has(this.@game, variable) ? String.valueOf(this.@variables.get(this.@game, variable)) : this.@game.@implicitStructureStrings.getOrDefault(variable, '');
                    return this.inverted != GDInstructionOperands.compare(value.compareTo(this.s(2)), this.p(1), 0);
                }
            case 'BuiltinCommonInstructions::CompareStrings':
                if (name.endsWith('.ObjectName()') && this.@state.hasPointerInput()) {
                    this.collect(name.substring(0, name.length() - '.ObjectName()'.length()), this.@selection);
                    for (final GDGameLayer candidate : this.@selection) {
                        if ((this.@state.pressing(candidate) || this.@state.clicked(candidate)) && GDInstructionOperands.compare(candidate.@gdObject.@name.compareTo(this.s(2)), this.p(1), 0)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                return this.inverted != GDInstructionOperands.compare(this.s(0).compareTo(this.s(2)), this.p(1), 0);
            case 'TimerPaused':
                return this.inverted != this.@state.timerPaused(this.s(1));
            case 'PauseTimer':
                this.@state.pauseTimer(this.s(1), true);
                return true;
            case 'UnPauseTimer':
                this.@state.pauseTimer(this.s(1), false);
                return true;
            case 'RepeatEveryXSeconds::Repeat':
                return this.inverted != this.@state.repeatEvery(this.s(1), this.n(2));
            case 'Timer':
                return this.inverted != (this.@state.timerSeconds(this.s(2)) >= this.n(1));
            case 'KeyFromTextReleased':
                return this.inverted != this.@state.justReleased(this.s(1));
            case 'CompareTimer':
                return this.inverted != this.matches(this.@state.timerSeconds(this.s(1)), 2);
            case 'Inventories::HasItem':
                final String item = this.s(2);
                final String itemCount = 'Inventories.' + this.s(1) + '.' + item + '.Count';
                return this.inverted != (!item.isEmpty() && this.@variables.has(this.@scene, itemCount) && (((Number) this.@variables.get(this.@scene, itemCount))).doubleValue() > 0);
            case 'Inventories::AddItem':
            case 'Inventories::RemoveItem':
                return this.behaviorExpressions.get(this.type).processExtensionParams(new Object[] {'', this.s(1), this.s(2)}, new int[3], new long[3], new float[3]);
            case 'Sticker::IsStuck':
            case 'Sticker::Sticker::IsStuck':
                {
                    final int first = this.type.equals('Sticker::IsStuck') ? 1 : 0;
                    this.collect(this.p(first), this.@selection);
                    final ArrayList<GDGameLayer> parents = new ArrayList<>();
                    this.collect(this.p(first + 2), parents);
                    if (this.resultNode >= 0) {
                        final GDInstanceSelection matches = this.@state.picks(this.resultNode);
                        matches.reset();
                        boolean found = false;
                        for (final GDGameLayer child : this.@selection) {
                            matches.consider(child);
                            boolean attached = false;
                            for (final GDGameLayer parent : parents) {
                                if (this.@state.attached(child, parent)) {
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
                    for (final GDGameLayer child : this.@selection) {
                        for (final GDGameLayer parent : parents) {
                            if (this.@state.attached(child, parent)) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
            case 'Distance':
                if (this.distanceTargets) {
                    return this.selectDistanceTargets();
                }
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked);
                }
                this.collect(name, this.@selection);
                final ArrayList<GDGameLayer> destinationsForDistance = new ArrayList<>();
                this.collect(this.p(1), destinationsForDistance);
                final double distanceLimit = this.n(2);
                for (final GDGameLayer from : this.@selection) {
                    if (from.isDestroyed()) {
                        continue;
                    }
                    for (final GDGameLayer to : destinationsForDistance) {
                        if (from === to || to.isDestroyed()) {
                            continue;
                        }
                        final double dx = to.@gdObject.CenterX() - from.@gdObject.CenterX();
                        final double dy = to.@gdObject.CenterY() - from.@gdObject.CenterY();
                        if (this.inverted != (Math.sqrt(dx * dx + dy * dy) < distanceLimit)) {
                            this.pick(picked, from);
                            return true;
                        }
                    }
                }
                return false;
            case 'LinkTools::LinkPathFinding::MoveTo':
            case 'LinkTools::LinkPathFinding::ForgetPath':
            case 'LinkTools::LinkPathFinding::HasReachedNode':
            case 'LinkTools::LinkPathFinding::HasReachedDestination':
            case 'LinkTools::LinkPathFinding::IsMoving':
                return this.inverted != GDLinkedGrid.pathAction(this, this.type.substring(this.type.lastIndexOf('::') + 2));
            case 'LinkTools::CanReach':
                return this.canReach(picked);
            case 'LinkTools::CanReachWithMaxWeight':
            case 'LinkTools::CanReachWithMaxLength':
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, this.type.equals('LinkTools::CanReachWithMaxWeight'));
            case 'Isometry::SnapObjectToIsometricVirtualGrid':
                return GDLinkedGrid.snap(this);
            case 'LinkTools::LinkIsometricRectangularNeighbors':
                return GDLinkedGrid.linkIsometric(this);
            case 'MinesweeperFunctions::CalculateGridNeighbors':
                return this.calculateGridNeighbors();
            case 'LinkTools::LinkHexagonalNeighbors':
                return this.linkHexagonalNeighbors(picked);
            case 'LinkedObjects::PickObjectsLinkedTo':
                this.collect(this.p(1), this.@selection);
                final ArrayList<GDGameLayer> sources = new ArrayList<>();
                this.collect(this.p(2), sources);
                if (!sources.isEmpty() && picked.length > 0) {
                    final GDGameLayer source = this.sourceLayer(sources);
                    sources.clear();
                    sources.add(source);
                }
                final GDInstanceSelection linked = this.@state.picks(this.resultNode);
                linked.reset();
                boolean foundLink = false;
                for (final GDGameLayer candidate : this.@selection) {
                    linked.consider(candidate);
                    for (final GDGameLayer source : sources) {
                        if (candidate.@linkedGDGameLayerList.contains(source) || source.@linkedGDGameLayerList.contains(candidate)) {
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
            case 'LinkedObjects::RemoveLinkBetween':
                this.collect(this.p(1), this.@selection);
                final ArrayList<GDGameLayer> linkedPartners = new ArrayList<>();
                this.collect(this.p(2), linkedPartners);
                for (final GDGameLayer source : this.@selection) {
                    for (final GDGameLayer partner : linkedPartners) {
                        source.@linkedGDGameLayerList.remove(partner);
                        partner.@linkedGDGameLayerList.remove(source);
                    }
                }
                return true;
            case 'LinkedObjects::RemoveAllLinksOf':
                this.collect(this.p(1), this.@selection);
                for (final GDGameLayer selectedOwner : picked) {
                    if (selectedOwner != null && this.@selection.contains(selectedOwner)) {
                        this.@selection.clear();
                        this.@selection.add(selectedOwner);
                        break;
                    }
                }
                for (final GDGameLayer linkedOwner : this.@selection) {
                    GDInstruction.unlinkAll(linkedOwner);
                }
                return true;
            case 'RectangleMovement::MoveToNearestCorner':
            case 'RectangleMovement::MoveAlongBorderOfObject':
                return this.followRectangleBorder(picked);
            case 'LinkedObjects::LinkObjects':
                // At scene startup the two lists can contain preplaced global objects.
                this.collect(this.p(1), this.@selection);
                if (this.createdOrbitTarget && this.@selection.size() > 1) {
                    this.@selection.subList(0, this.@selection.size() - 1).clear();
                }
                final ArrayList<GDGameLayer> partners = new ArrayList<>();
                this.collect(this.p(2), partners);
                if (this.@instanceFilters.length > 0 && picked.length == 1) {
                    GDInstruction.restrictLinkSource(this.@selection, picked[0]);
                    GDInstruction.restrictLinkSource(partners, picked[0]);
                }
                if (this.@nearestNode >= 0 && this.@state.@nearestByNode.containsKey(this.@nearestNode)) {
                    final GDGameLayer nearest = this.@state.@nearestByNode.get(this.@nearestNode);
                    if (this.@selection.contains(nearest)) {
                        this.@selection.clear();
                        this.@selection.add(nearest);
                    }
                    if (partners.contains(nearest)) {
                        partners.clear();
                        partners.add(nearest);
                    }
                }
                for (final GDGameLayer first : this.@selection) {
                    for (final GDGameLayer second : partners) {
                        GDInstruction.link(first, second);
                    }
                }
                return true;
            case 'CharacterMovement::ChooseAnimationDirection':
                return this.objects(this.p(1), index, picked);
            case 'PickRandomInstance':
            case 'AjoutHasard':
                return this.objects(this.p(1).isEmpty() ? name : this.p(1), index, picked);
            case 'ObjectStack::Contains':
            case 'ObjectStack::ContainsAt':
            case 'ObjectStack::HasOnTop':
            case 'ObjectStack::ContainsBetween':
                return this.objects(this.p(3), index, picked);
            case 'SnapToGrid::SnapObjectToVirtualGrid':
                return this.objects(this.p(1), index, picked);
            case 'AjoutObjConcern':
            case 'PickAllInstances':
                // A full scene selection succeeds even if the object list is empty.
                this.collect(this.p(1).isEmpty() ? name : this.p(1), this.@selection);
                return !this.inverted;
            case 'Raycaster3D::RaycastFromCameraCenter':
                return this.inverted != this.castViewRay(picked);
            case 'SceneInstancesCount':
                return this.inverted != this.matches(this.countInstances(this.p(1), false), 2);
            case 'BuiltinCommonInstructions::CompareNumbers':
            case 'Egal':
                return this.inverted != this.matches(this.n(0), 1);
            case 'RenderToSprite::RenderObject':
                {
                    this.collect(this.p(1), this.@selection);
                    if (this.@selection.isEmpty()) {
                        return false;
                    }
                    final ArrayList<GDGameLayer> sprites = new ArrayList<>();
                    this.collect(this.p(2), sprites);
                    if (sprites.isEmpty()) {
                        return false;
                    }
                    final GDGameLayer target = this.createdOrbitTarget ? sprites.get(sprites.size() - 1) : this.sourceLayer(sprites);
                    return this.@state.renderStroke(this.sourceLayer(this.@selection), target);
                }
            case 'AllBinaryProject::Show':
                {
                    this.collect(this.p(1), this.@selection);
                    if (this.@selection.isEmpty()) {
                        return true;
                    }
                    final GDGameLayer canvas = this.pickedViewLayer();
                    if (canvas.@renderView === GDRenderView.EMPTY) {
                        canvas.@renderView = new GDRenderView();
                    }
                    canvas.@renderView.showProject(this.s(2), ((int) this.n(3)), ((int) this.n(4)));
                    return true;
                }
            case 'RenderToSprite::RenderScene':
                {
                    this.collect(this.p(1), this.@selection);
                    if (this.@selection.isEmpty()) {
                        return true;
                    }
                    final GDGameLayer target = this.pickedViewLayer();
                    if (target.@renderView === GDRenderView.EMPTY) {
                        target.@renderView = new GDRenderView();
                    }
                    target.@renderView.capture(this.@state.@layerManager, this.@state.cameraLeft(''), this.@state.cameraTop(''), this.@util.SceneWindowWidth(), this.@util.SceneWindowHeight(), this.p(2));
                    return true;
                }
            case 'FixCamera':
                {
                    this.collect(this.p(1), this.@selection);
                    if (this.@selection.isEmpty()) {
                        return true;
                    }
                    final GDObject focus = this.pickedViewLayer().@gdObject;
                    final String camera = this.s(6);
                    final int width = this.@util.SceneWindowWidth();
                    final int height = this.@util.SceneWindowHeight();
                    final int left = Math.max(((int) this.n(2)), Math.min(((int) this.n(4)) - width, focus.X() + Math.divideExact((focus.@width - width), 2)));
                    final int top = Math.max(((int) this.n(3)), Math.min(((int) this.n(5)) - height, focus.Y() + Math.divideExact((focus.@height - height), 2)));
                    this.@state.centerWorldView(camera, left, top);
                    return true;
                }
            case 'CentreCamera':
            case 'CenterCameraOnObject':
                this.collect(this.p(1), this.@selection);
                if (!this.@selection.isEmpty()) {
                    final GDObject focus = this.@selection.get(0).@gdObject;
                    final String camera = this.s(3);
                    final int left = focus.X() + Math.divideExact(focus.@width, 2) - Math.divideExact(this.@util.SceneWindowWidth(), 2);
                    final int top = focus.Y() + Math.divideExact(focus.@height, 2) - Math.divideExact(this.@util.SceneWindowHeight(), 2);
                    if (this.roomView) {
                        this.@state.centerWorldView(camera, left, top);
                        return true;
                    }
                    final boolean physicsTarget = this.@state.hasPhysics() && this.@state.physics().hasAnchor(this.@selection.get(0), 'Center');
                    if (physicsTarget && ('yes'.equalsIgnoreCase(this.p(2)) || 'true'.equalsIgnoreCase(this.p(2)))) {
                        this.@state.physics().followCamera(camera, this.@selection.get(0));
                    }
                    // Adding the previous view origin again would move the camera every frame.
                    if (this.@state.usesGroupCamera(camera) || this.@state.@platforms.hasBodies() || this.@state.@topDown.usesGrid(this.@selection.get(0)) || this.@state.hasPhysics()) {
                        this.@state.centerWorldView(camera, left, top);
                    } else {
                        this.setCameraOrigin(camera, this.@state.cameraLeft(camera) + left, this.@state.cameraTop(camera) + top);
                    }
                }
                return true;
            case 'SceneJustResumed':
                return this.inverted != this.@state.@resumed;
            case 'WithThreeJS::Rotate3DCameraLikeHead':
                final int sign = '-'.equals(this.p(1)) ? -1 : 1;
                if ('='.equals(this.p(1))) {
                    this.@state.@cameraPitch = 0;
                    this.@state.@cameraYaw = 0;
                }
                if (!this.p(2).isEmpty()) {
                    this.@state.@cameraPitch += sign * this.n(2);
                }
                if (!this.p(3).isEmpty()) {
                    this.@state.@cameraYaw += sign * this.n(3);
                }
                return true;
            case 'ChangeTimeScale':
                final double scale = this.n(1);
                if (scale >= 0 && Double.isFinite(scale)) {
                    this.@state.@timeScale = scale;
                }
                return true;
            case 'ChangeLayerTimeScale':
                final double layerScale = this.n(2);
                if (layerScale >= 0 && Double.isFinite(layerScale)) {
                    this.@state.@layerTimeScale.put(this.s(1), layerScale);
                }
                return true;
            case 'TimeScale':
                return this.inverted != this.matches(this.@state.@timeScale, 1);
            case 'CameraCenterX':
                return this.inverted != this.matches(this.@state.cameraLeft(this.s(3)) + this.@util.SceneWindowWidth() / 2.0d, 1);
            case 'CameraCenterY':
                return this.inverted != this.matches(this.@state.cameraTop(this.s(3)) + this.@util.SceneWindowHeight() / 2.0d, 1);
            case 'LayerTimeScale':
                return this.inverted != this.matches(this.@state.@layerTimeScale.getOrDefault(this.s(1), 1.0d), 2);
            default:
                return this.objects(name, index, picked);
        }
    }

    private final ArrayList<String[]> numberFilters = new ArrayList<>();

    public GDInstruction withNumberFilter(final String name, final String operator, final String value, final boolean inverted) {
        this.numberFilters.add(new String[] {name, operator, value, Boolean.toString(inverted)});
        return this;
    }

    private boolean matchesNumbers(final GDObject anyType) throws Exception {
        for (final String[] filter : this.numberFilters) {
            final double value = this.numericVariable(anyType, filter[0]);
            if (Boolean.parseBoolean(filter[3]) == GDInstructionOperands.compare(value, filter[1], this.number(filter[2]))) {
                return false;
            }
        }
        return true;
    }

    private final ArrayList<String[]> stringFilters = new ArrayList<>();

    public GDInstruction withStringFilter(final String name, final String operator, final String text, final boolean inverted) {
        this.stringFilters.add(new String[] {name, operator, text, Boolean.toString(inverted)});
        return this;
    }

    private final ArrayList<String[]> captionFilters = new ArrayList<>();

    public GDInstruction withCaptionFilter(final String operator, final String text, final boolean inverted) {
        this.captionFilters.add(new String[] {operator, text, Boolean.toString(inverted)});
        return this;
    }

    private boolean matchesCaptions(final GDGameLayer layer) throws Exception {
        for (final String[] filter : this.captionFilters) {
            final int comparison = layer.Text().compareTo(this.text(filter[1]));
            if (Boolean.parseBoolean(filter[2]) == GDInstructionOperands.compare(comparison, filter[0], 0)) {
                return false;
            }
        }
        return true;
    }

    private boolean matchesStrings(final GDObject anyType) throws Exception {
        for (final String[] filter : this.stringFilters) {
            final String stored = this.@variables.has(anyType, filter[0]) ? this.@variables.get(anyType, filter[0]).toString() : '';
            if (Boolean.parseBoolean(filter[3]) == GDInstructionOperands.compare(stored.compareTo(this.text(filter[2])), filter[1], 0)) {
                return false;
            }
        }
        return true;
    }

    private final HashMap<String, GDNode> behaviorExpressions = new HashMap<>();

    private boolean behaviorAction;

    private static final String[] NO_DEFAULTS = new String[0];

    private String[] behaviorDefaults = GDInstruction.NO_DEFAULTS;

    private boolean accumulatedForce;

    public GDInstruction withAccumulatedForce() {
        this.@accumulatedForce = true;
        return this;
    }

    public GDInstruction withBehaviorAction(final GDNode node, final String... defaults) {
        this.@behaviorAction = true;
        this.behaviorExpressions.put(this.type, node);
        this.@behaviorDefaults = defaults;
        return this;
    }

    private static final String[][] NO_HEALTH_DEFAULTS = new String[0][0];

    private String[][] healthDefaults = GDInstruction.NO_HEALTH_DEFAULTS;

    public GDInstruction withHealthDefaults(final String initial, final String maximum) {
        this.@healthDefaults = new String[][] {{'Health', 'Number', initial}, {'CurrentHealth', 'Number', initial}, {'MaxHealth', 'Number', maximum}};
        return this;
    }

    private double swipeSeconds;

    private double swipeDistance;

    public GDInstruction withSwipe(final double seconds, final double distance) {
        this.@swipeSeconds = seconds;
        this.@swipeDistance = distance;
        return this;
    }

    public GDInstruction withBehaviorExpression(final String function, final GDNode node) {
        this.behaviorExpressions.put(function, node);
        return this;
    }

    @Override
    @groovy.transform.PackageScope double behaviorValue(final GDGameLayer layer, final String function, final String argument) throws Exception {
        final String name = function.replace('::this.gdUtil.', '::');
        if (name.endsWith('::JoystickAngle')) {
            return this.@state.joystick(layer, true);
        }
        if (name.endsWith('::JoystickForce')) {
            return this.@state.joystick(layer, false);
        }
        if (name.endsWith('.ObjectStack::Height')) {
            return this.@state.stack(layer).size();
        }
        if (name.endsWith('.ObjectStack::HeightOf')) {
            final ArrayList<GDGameLayer> elements = new ArrayList<>();
            this.collect(argument.trim(), elements);
            if (elements.isEmpty()) {
                return -1;
            }
            final ArrayList<GDGameLayer> stack = this.@state.stack(layer);
            if (this.@selected < this.@selection.size() && elements.contains(this.@selection.get(this.@selected))) {
                return stack.indexOf(this.@selection.get(this.@selected));
            }
            return stack.indexOf(this.sourceLayer(elements));
        }
        if (name.endsWith('.ObjectSpawner::SpawnerCapacity')) {
            return this.@state.spawner(layer).@capacity;
        }
        if (name.endsWith('.ObjectSpawner::SpawnPeriod')) {
            return this.@state.spawner(layer).@period;
        }
        if (name.endsWith('::AimingAngle') || name.contains('.PlayingCard::')) {
            return super.behaviorValue(layer, function, argument);
        }
        final GDNode expression = this.behaviorExpressions.get(name);
        if (expression == null) {
            return super.behaviorValue(layer, function, argument);
        }
        final String behavior = name.substring(name.indexOf(((int) ('.' as char))) + 1, name.indexOf('::'));
        final Object[] arguments = argument.isEmpty() ? new Object[] {'', layer, behavior} : new Object[] {'', layer, behavior, this.number(argument)};
        expression.processExtensionParams(arguments, new int[arguments.length], new long[arguments.length], new float[arguments.length]);
        return (((Number) expression.getReturnValue())).doubleValue();
    }

    private boolean pointerFilter;

    private String buttonFilter = '';

    private boolean buttonInverted;

    public GDInstruction withButtonFilter(final String type, final boolean inverted) {
        this.@buttonFilter = type;
        this.@buttonInverted = inverted;
        return this;
    }

    private boolean buttonMatches(final GDGameLayer layer, final String type) throws Exception {
        if (!this.@state.layerVisible(layer.@gdObject.@gdLayerName)) {
            return false;
        }
        if (type.endsWith('::IsClicked')) {
            return this.@state.clicked(layer);
        }
        if (type.endsWith('::IsPressed')) {
            return this.@state.pressing(layer);
        }
        if (type.endsWith('::IsPressedOutside')) {
            return this.@state.pressedOutside(layer);
        }
        final boolean over = this.@state.hovered(layer, this.@util.MouseX(), this.@util.MouseY());
        if (type.endsWith('::IsHovered')) {
            return over && !this.@state.pressing(layer);
        }
        return !over && !this.@state.pressing(layer) && !this.@state.pressedOutside(layer);
    }

    public GDInstruction withPointerSelection(final String name) {
        this.@pointerSelection = name;
        return this;
    }

    private double originX;

    private double originY;

    public GDInstruction withCollisionOrigin(final double x, final double y) {
        this.@originX = x;
        this.@originY = y;
        return this;
    }

    public GDInstruction withPointerSource() {
        this.@pointerSource = true;
        return this;
    }

    public GDInstruction withPointerFilter() {
        this.@pointerFilter = true;
        return this;
    }

    private int objectSlot = -1;

    private boolean createdOrbitTarget;

    private int fieldCellWidth;

    private int fieldCellHeight;

    public GDInstruction withCreatedMarchingField(final int width, final int height) {
        this.@fieldCellWidth = width;
        this.@fieldCellHeight = height;
        return this.withNewestInstance();
    }

    private boolean newestStackMember;

    public GDInstruction withNewestStackMember() {
        this.@newestStackMember = true;
        return this;
    }

    public GDInstruction withCreatedOrbitTarget() {
        return this.withNewestInstance();
    }

    public GDInstruction withNewestInstance() {
        this.@createdOrbitTarget = true;
        return this;
    }

    private boolean platformCollisionSelection;

    public GDInstruction withPlatformCollisionSelection() {
        this.@platformCollisionSelection = true;
        return this;
    }

    private int collisionSlot = -1;

    private boolean iteratedCollisionTarget;

    public GDInstruction withIteratedCollisionTarget() {
        this.@iteratedCollisionTarget = true;
        return this;
    }

    public GDInstruction withCollisionSlot(final int slot) {
        this.@collisionSlot = slot;
        return this;
    }

    private static boolean tileOverlap(final GDGameLayer map, final double left, final double top, final double right, final double bottom) {
        final int[] surfaces = map.@tileSurfaces;
        for (int i = 0; i < surfaces.length; i += 4) {
            if (right > map.getXP() + surfaces[i] && bottom > map.getYP() + surfaces[i + 1] && left < map.getXP() + surfaces[i + 2] && top < map.getYP() + surfaces[i + 3]) {
                return true;
            }
        }
        return false;
    }

    private static boolean intersectsTiles(final GDGameLayer map, final GDGameLayer other) throws Exception {
        final int[] surfaces = other.@tileSurfaces;
        if (surfaces === GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.@gdObject, 'BoundingBoxLeft'), GDInstructionOperands.property(other.@gdObject, 'BoundingBoxTop'), GDInstructionOperands.property(other.@gdObject, 'BoundingBoxRight'), GDInstructionOperands.property(other.@gdObject, 'BoundingBoxBottom'));
        }
        for (int i = 0; i < surfaces.length; i += 4) {
            if (GDInstruction.tileOverlap(map, other.getXP() + surfaces[i], other.getYP() + surfaces[i + 1], other.getXP() + surfaces[i + 2], other.getYP() + surfaces[i + 3])) {
                return true;
            }
        }
        return false;
    }

    private static final double[] NO_CONTACT = new double[0];

    // Project both rectangles onto the world axes and the orbiting surface's local axes.
    private static boolean orbitContact(final GDObject surface, final GDObject moving, final double[] contact) {
        final double angle = Math.toRadians(surface.Angle());
        final double cos = Math.cos(angle);
        final double sin = Math.sin(angle);
        final double dx = moving.CenterX() - surface.CenterX();
        final double dy = moving.CenterY() - surface.CenterY();
        final double c = Math.abs(cos);
        final double s = Math.abs(sin);
        if (2 * Math.abs(dx) > moving.@width + c * surface.@width + s * surface.@height || 2 * Math.abs(dy) > moving.@height + s * surface.@width + c * surface.@height) {
            return false;
        }
        final double u = dx * cos + dy * sin;
        final double v = dy * cos - dx * sin;
        final double along = (surface.@width + c * moving.@width + s * moving.@height) * 0.5d - Math.abs(u);
        final double across = (surface.@height + s * moving.@width + c * moving.@height) * 0.5d - Math.abs(v);
        if (along < 0 || across < 0) {
            return false;
        }
        if (contact.length == 3) {
            final double sign = Math.copySign(1.0d, along < across ? u : v);
            contact[0] = sign * (along < across ? cos : -sin);
            contact[1] = sign * (along < across ? sin : cos);
            contact[2] = Math.min(along, across) + 1;
        }
        return true;
    }

    // A field drawer's editor rectangle covers the entire board. Collision is with its filled strips.
    private static boolean fieldContact(final GDMarchingField field, final GDGameLayer body, final double[] displacement) {
        final double left = GDInstructionOperands.edgeCoordinate(body, 'BoundingBoxLeft');
        final double right = GDInstructionOperands.edgeCoordinate(body, 'BoundingBoxRight');
        final double top = GDInstructionOperands.edgeCoordinate(body, 'BoundingBoxTop');
        final double bottom = GDInstructionOperands.edgeCoordinate(body, 'BoundingBoxBottom');
        double west = 0;
        double east = 0;
        double north = 0;
        double south = 0;
        final int[] bounds = field.hitboxes();
        for (int i = 0; i < bounds.length; i += 4) {
            final int x = bounds[i];
            final int y = bounds[i + 1];
            final int endX = x + bounds[i + 2];
            final int endY = y + bounds[i + 3];
            if (right <= x || left >= endX || top >= endY || bottom <= y) {
                continue;
            }
            if (displacement.length == 0) {
                return true;
            }
            west = Math.max(west, right - x);
            east = Math.max(east, endX - left);
            north = Math.max(north, bottom - y);
            south = Math.max(south, endY - top);
        }
        if (west == 0) {
            return false;
        }
        final double dx = west < east ? -Math.ceil(west) : Math.ceil(east);
        final double dy = north < south ? -Math.ceil(north) : Math.ceil(south);
        displacement[0] = Math.abs(dx) < Math.abs(dy) ? dx : 0;
        displacement[1] = Math.abs(dx) < Math.abs(dy) ? 0 : dy;
        return true;
    }

    public static boolean intersects(final GDGameLayer first, final GDGameLayer second) throws Exception {
        if (first === second || first.isDestroyed() || second.isDestroyed()) {
            return false;
        }
        if (first.@field !== GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(first.@field, second, GDInstruction.NO_CONTACT);
        }
        if (second.@field !== GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(second.@field, first, GDInstruction.NO_CONTACT);
        }
        if (first.hasPathBox() && second.hasPathBox()) {
            return first.pathContact(second);
        }
        final GDObject a = first.@gdObject;
        final GDObject b = second.@gdObject;
        if (b.@orbitSurface && a.Angle() == 0) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT);
        }
        if (a.@orbitSurface && b.Angle() == 0) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT);
        }
        if (a.Angle() == 0 && b.Angle() == 0 && a.@width > 0 && a.@height > 0 && b.@width > 0 && b.@height > 0) {
            if (a.collisionParts().length > 0 && b.collisionParts().length == 0) {
                return a.intersectsCenteredParts(b);
            }
            if (b.collisionParts().length > 0 && a.collisionParts().length == 0) {
                return b.intersectsCenteredParts(a);
            }
        }
        if (a.@width > 0 && b.@width > 0 && a.@height > 0 && b.@height > 0 && (GDInstructionOperands.property(a, 'BoundingBoxRight') < GDInstructionOperands.property(b, 'BoundingBoxLeft') || GDInstructionOperands.property(b, 'BoundingBoxRight') < GDInstructionOperands.property(a, 'BoundingBoxLeft') || GDInstructionOperands.property(a, 'BoundingBoxBottom') < GDInstructionOperands.property(b, 'BoundingBoxTop') || GDInstructionOperands.property(b, 'BoundingBoxBottom') < GDInstructionOperands.property(a, 'BoundingBoxTop'))) {
            return false;
        }
        if (first.@tileSurfaces !== GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(first, second);
        }
        if (second.@tileSurfaces !== GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(second, first);
        }
        // A point-sized particle emitter has no rectangle to test as the second operand.
        if (b.@width == 0 && b.@height == 0 && a.@width > 0 && a.@height > 0) {
            return second.getCollidableInferface().isCollision(second, first);
        }
        return first.getCollidableInferface().isCollision(first, second);
    }

    private boolean pairSelection;

    private boolean movingPair;

    private long pairFrame = -1;

    private int previousPairX;

    private int previousPairY;

    private static void restrictLinkSource(final ArrayList<GDGameLayer> layers, final GDGameLayer source) {
        if (layers.contains(source)) {
            layers.clear();
            layers.add(source);
        }
    }

    private boolean followRectangleBorder(final GDGameLayer[] picked) throws Exception {
        this.collect(this.p(1), this.@selection);
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.@selection, picked[0]);
        }
        final ArrayList<GDGameLayer> centers = new ArrayList<>();
        this.collect(this.p(3), centers);
        final boolean chooseCorner = this.type.equals('RectangleMovement::MoveToNearestCorner');
        for (final GDGameLayer moving : this.@selection) {
            if (moving.isDestroyed() || moving.@rectanglePath === GDRectanglePath.EMPTY) {
                continue;
            }
            int selectedCenter = -1;
            double distance = Double.POSITIVE_INFINITY;
            for (int i = 0; i < centers.size(); i++) {
                final GDGameLayer center = centers.get(i);
                if (moving === center || center.isDestroyed()) {
                    continue;
                }
                if (moving.@linkedGDGameLayerList.contains(center)) {
                    selectedCenter = i;
                    break;
                }
                final double nextDistance = GDInstructionOperands.distanceToClosestEdge(center, moving);
                if (nextDistance < distance) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            }
            if (selectedCenter < 0) {
                continue;
            }
            final GDGameLayer center = centers.get(selectedCenter);
            if (!moving.@linkedGDGameLayerList.contains(center)) {
                GDInstruction.link(moving, center);
                this.@variables.set(moving.@gdObject, '__RectangleMovement.Linked', true);
                this.@variables.set(moving.@gdObject, '__RectangleMovement.DistanceToClosestEdge', distance);
            }
            final GDRectanglePath path = moving.@rectanglePath;
            path.set('SetLeft', GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxLeft'));
            path.set('SetRight', GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxRight'));
            path.set('SetTop', GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxTop'));
            path.set('SetBottom', GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxBottom'));
            if (chooseCorner) {
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false));
            }
        }
        return true;
    }

    private boolean unlinkOnDelete;

    public GDInstruction withUnlinkOnDelete() {
        this.@unlinkOnDelete = true;
        return this;
    }

    private static void unlinkAll(final GDGameLayer owner) throws Exception {
        final BasicArrayList links = owner.@linkedGDGameLayerList;
        for (int n = links.size() - 1; n >= 0; n--) {
            final GDGameLayer partner = ((GDGameLayer) links.get(n));
            partner.@linkedGDGameLayerList.remove(owner);
        }
        links.clear();
    }

    @groovy.transform.PackageScope static void link(final GDGameLayer first, final GDGameLayer second) throws Exception {
        if (first === second || first.isDestroyed() || second.isDestroyed()) {
            return;
        }
        if (!first.@linkedGDGameLayerList.contains(second)) {
            first.@linkedGDGameLayerList.add(second);
        }
        if (!second.@linkedGDGameLayerList.contains(first)) {
            second.@linkedGDGameLayerList.add(first);
        }
    }

    // The PlayerBehavior extension places a bomb at the nearest 48-pixel grid point.
    private static final int BOMB_CELL = 48;

    private static final int BOMB_CLEARANCE = 59;

    private static final int BOMB_DEPTH = 10;

    private static int bombCoordinate(final int position) {
        return ((int) Math.round(position / ((double) GDInstruction.BOMB_CELL))) * GDInstruction.BOMB_CELL;
    }

    private boolean canPutBomb(final GDGameLayer player) throws Exception {
        final String settings = '__behavior.' + this.p(1) + '.';
        final int capacity = ((int) this.numericVariable(player.@gdObject, settings + 'BombCapacity'));
        final int id = ((int) this.numericVariable(player.@gdObject, settings + 'Id'));
        final int x = GDInstruction.bombCoordinate(player.@gdObject.X());
        final int y = GDInstruction.bombCoordinate(player.@gdObject.Y());
        this.collectScene(this.p(2), this.@state.@bombCandidates);
        int owned = 0;
        for (final GDGameLayer bomb : this.@state.@bombCandidates) {
            if (bomb.isDestroyed()) {
                continue;
            }
            if (bomb.@gdObject.X() == x && bomb.@gdObject.Y() == y) {
                return false;
            }
            if (this.numericVariable(bomb.@gdObject, '__behavior.' + this.p(3) + '.PlayerId') == id) {
                owned++;
            }
        }
        return owned < capacity;
    }

    private void putBomb(final GDGameLayer player) throws Exception {
        final GDExtensionObjectList factory = this.namedObjects.get(this.p(2));
        if (factory == null || !this.canPutBomb(player)) {
            return;
        }
        final String settings = '__behavior.' + this.p(1) + '.';
        final int id = ((int) this.numericVariable(player.@gdObject, settings + 'Id'));
        final int range = ((int) this.numericVariable(player.@gdObject, settings + 'BombRange'));
        final int x = GDInstruction.bombCoordinate(player.@gdObject.X());
        final int y = GDInstruction.bombCoordinate(player.@gdObject.Y());
        final GDGameLayer bomb = factory.create(this.@state, x, y, '');
        final String behavior = '__behavior.' + this.p(3) + '.';
        this.@variables.set(bomb.@gdObject, behavior + 'PlayerId', id);
        this.@variables.set(bomb.@gdObject, this.p(3) + '::PlayerId', id);
        this.@variables.set(bomb.@gdObject, behavior + 'ExplosionRange', range);
        this.@variables.set(bomb.@gdObject, 'IsOverlaping.' + id, true);
        this.@state.resetObjectTimer(bomb, 'Detonator');
        bomb.@gdObject.@zOrder = bomb.@gdObject.@placementDepthBase + y + GDInstruction.BOMB_DEPTH;
        bomb.moveDXYZ(0, 0, bomb.@gdObject.@zOrder - bomb.getZP());
        this.@state.updateDepth(bomb);
    }

    private void bombContact(final GDGameLayer player, final boolean allow) throws Exception {
        final String key = 'IsOverlaping.' + ((int) this.numericVariable(player.@gdObject, '__behavior.' + this.p(1) + '.Id'));
        this.collectScene(this.p(2), this.@state.@bombCandidates);
        for (final GDGameLayer bomb : this.@state.@bombCandidates) {
            if (bomb.isDestroyed()) {
                continue;
            }
            final boolean touching = GDInstruction.intersects(player, bomb);
            if (allow) {
                if (touching) {
                    this.@variables.set(bomb.@gdObject, key, true);
                }
                continue;
            }
            if (Boolean.TRUE.equals(this.@variables.get(bomb.@gdObject, key))) {
                final double distance = Math.hypot(player.@gdObject.CenterX() - bomb.@gdObject.CenterX(), player.@gdObject.CenterY() - bomb.@gdObject.CenterY());
                if (distance <= GDInstruction.BOMB_CLEARANCE) {
                    continue;
                }
                this.@variables.set(bomb.@gdObject, key, false);
            }
            if (touching) {
                this.@state.@topDown.separate(player, bomb);
            }
        }
    }

    private boolean calculateGridNeighbors() throws Exception {
        this.collect(this.p(1), this.@selection);
        final ArrayList<GDGameLayer> neighbors = new ArrayList<>();
        this.collect(this.p(2), neighbors);
        for (final GDGameLayer cell : this.@selection) {
            if (cell.isDestroyed()) {
                continue;
            }
            final GDObject tile = cell.@gdObject;
            final int centerX = tile.CenterX();
            final int centerY = tile.CenterY();
            int count = 0;
            // The source samples one tile width in either direction. A position counts at most once.
            for (int row = -1; row <= 1; row++) {
                for (int column = -1; column <= 1; column++) {
                    final int x = centerX + column * tile.@width;
                    final int y = centerY + row * tile.@width;
                    for (final GDGameLayer neighbor : neighbors) {
                        if (neighbor === cell || neighbor.isDestroyed()) {
                            continue;
                        }
                        if (this.linkPoint(neighbor, x + this.originX * Math.abs(neighbor.@gdObject.@scaleX), y + this.originY * Math.abs(neighbor.@gdObject.@scaleY))) {
                            count++;
                            break;
                        }
                    }
                }
            }
            this.@variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, count);
        }
        return true;
    }

    private boolean linkHexagonalNeighbors(final GDGameLayer[] picked) throws Exception {
        this.collect(this.p(1), this.@selection);
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.@selection, picked[0]);
        }
        final ArrayList<GDGameLayer> neighbors = new ArrayList<>();
        this.collect(this.p(2), neighbors);
        final double width = this.n(3);
        final double row = this.n(4) * 0.75d;
        for (final GDGameLayer source : this.@selection) {
            if (source.isDestroyed()) {
                continue;
            }
            for (final GDGameLayer neighbor : neighbors) {
                if (neighbor === source || neighbor.isDestroyed()) {
                    continue;
                }
                final double x = source.@gdObject.X() + this.originX * Math.abs(neighbor.@gdObject.@scaleX);
                final double y = source.@gdObject.Y() + this.originY * Math.abs(neighbor.@gdObject.@scaleY);
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2, y + row) || this.linkPoint(neighbor, x - width / 2, y + row) || this.linkPoint(neighbor, x + width / 2, y - row) || this.linkPoint(neighbor, x - width / 2, y - row)) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }

    private boolean linkPoint(final GDGameLayer neighbor, final double x, final double y) {
        return this.@state.@platforms.contains(neighbor, ((int) Math.round(x)), ((int) Math.round(y)));
    }

    // Its two object-list parameters have no depth limit (unlike CanReachWithMaxLength).
    private boolean canReach(final GDGameLayer[] picked) throws Exception {
        final GDInstanceSelection result = this.@state.picks(this.resultNode);
        result.reset();
        this.collectScene(this.p(1), this.@selection);
        for (final GDGameLayer candidate : this.@selection) {
            result.consider(candidate);
        }
        this.collect(this.p(1), this.@selection);
        final IdentityHashMap<GDGameLayer, Boolean> remaining = new IdentityHashMap<>();
        for (final GDGameLayer candidate : this.@selection) {
            if (!candidate.isDestroyed()) {
                remaining.put(candidate, Boolean.TRUE);
            }
        }
        final ArrayList<GDGameLayer> queue = new ArrayList<>();
        this.collect(this.p(2), queue);
        int head = 0;
        int distance = 0;
        boolean found = false;
        while (head < queue.size()) {
            final int end = queue.size();
            while (head < end) {
                final GDGameLayer source = queue.get(head++);
                if (source.isDestroyed()) {
                    continue;
                }
                if (distance == 0) {
                    this.@variables.set(source.@gdObject, '__linkTools.weightSum', 0);
                }
                final BasicArrayList links = source.@linkedGDGameLayerList;
                for (int i = 0; i < links.size(); i++) {
                    final GDGameLayer adjacent = ((GDGameLayer) links.get(i));
                    if (remaining.remove(adjacent) == null) {
                        continue;
                    }
                    result.include(adjacent);
                    this.@variables.set(adjacent.@gdObject, '__linkTools.weightSum', distance + 1);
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

    public GDInstruction withCollisionPair(final int output, final boolean moving) {
        this.@resultNode = output;
        this.@pairSelection = true;
        this.@movingPair = moving;
        return this;
    }

    private boolean selectPhysicsPairs() throws Exception {
        final GDInstanceSelection matches = this.@state.picks(this.resultNode);
        matches.reset();
        final ArrayList<GDGameLayer> targets = new ArrayList<>();
        this.collect(this.p(2), targets);
        final boolean started = this.type.equals('Physics2::CollisionStarted');
        for (final GDGameLayer layer : this.@selection) {
            matches.consider(layer);
        }
        if (!this.inverted) {
            for (final GDGameLayer target : targets) {
                matches.consider(target);
            }
        }
        boolean found = false;
        for (final GDGameLayer layer : this.@selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            boolean hit = false;
            for (final GDGameLayer target : targets) {
                if (layer !== target && !target.isDestroyed() && this.@state.physics().touching(layer, target, started)) {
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

    private boolean selectPair() throws Exception {
        final GDInstanceSelection matches = this.@state.picks(this.resultNode);
        matches.reset();
        final ArrayList<GDGameLayer> targets = new ArrayList<>();
        this.collect(this.p(1), targets);
        for (final GDGameLayer layer : this.@selection) {
            matches.consider(layer);
        }
        for (final GDGameLayer layer : targets) {
            matches.consider(layer);
        }
        boolean found = false;
        for (final GDGameLayer source : this.@selection) {
            if (source.isDestroyed()) {
                continue;
            }
            boolean blocked = false;
            for (final GDGameLayer target : targets) {
                if (source === target || target.isDestroyed()) {
                    continue;
                }
                final GDObject a = source.@gdObject;
                final GDObject b = target.@gdObject;
                final double x = a.X() - a.@boxOriginX * Math.abs(a.@scaleX);
                final double y = a.Y() - a.@boxOriginY * Math.abs(a.@scaleY);
                final double u = b.X() - b.@boxOriginX * Math.abs(b.@scaleX);
                final double v = b.Y() - b.@boxOriginY * Math.abs(b.@scaleY);
                if (x + a.@width <= u || x >= u + b.@width || y + a.@height <= v || y >= v + b.@height) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if (this.pairFrame == this.@state.frameIndex() && this.previousPairX == a.X() && this.previousPairY == a.Y()) {
                        throw new IllegalStateException('Collision loop did not move ' + a.@name);
                    }
                    this.@pairFrame = this.@state.frameIndex();
                    this.@previousPairX = a.X();
                    this.@previousPairY = a.Y();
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

    private void saveActionPair(final GDGameLayer source, final GDGameLayer target) {
        this.collisionContext[0] = source;
        this.collisionContext[1] = target;
        this.pick(this.collisionContext, source);
        final int targetIndex = this.collisionActionOffset + this.collisionSlot;
        if (this.collisionSlot >= 0 && targetIndex < this.collisionContext.length) {
            this.collisionContext[targetIndex] = target;
        }
    }

    private boolean filteredContact(final GDGameLayer source, final GDGameLayer target) throws Exception {
        final GDObject a = source.@gdObject;
        final GDObject b = target.@gdObject;
        if (this.parameters.length > 4 && a.Angle() == 0 && b.Angle() == 0) {
            final int tolerance = 'yes'.equals(this.p(4)) ? 1 : 0;
            return a.X() + a.@width >= b.X() + tolerance && b.X() + b.@width >= a.X() + tolerance && a.Y() + a.@height >= b.Y() + tolerance && b.Y() + b.@height >= a.Y() + tolerance;
        }
        return GDInstruction.intersects(source, target);
    }

    private boolean collisionSelection(final GDGameLayer[] picked) throws Exception {
        final ArrayList<GDGameLayer> targets = new ArrayList<>();
        this.collect(this.p(1), targets);
        final boolean filter = this.type.equals('CollisionNP');
        final GDInstanceSelection selection = this.@state.picks(this.resultNode);
        if (filter) {
            selection.reset();
        }
        boolean matched = false;
        for (final GDGameLayer source : this.@selection) {
            if (source.isDestroyed()) {
                continue;
            }
            boolean overlap = false;
            for (final GDGameLayer target : targets) {
                if (source === target || target.isDestroyed()) {
                    continue;
                }
                overlap = filter ? this.filteredContact(source, target) : GDInstruction.intersects(source, target);
                if (overlap) {
                    // Legacy sibling actions consume the first matching pair through the shared object slots.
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
            } else if (overlap != this.type.equals('AllCollide')) {
                return this.inverted;
            }
        }
        return filter ? matched : !this.inverted;
    }

    private boolean colliding(final GDGameLayer[] picked) throws Exception {
        final ArrayList<GDGameLayer> candidates = new ArrayList<>();
        this.collect(this.p(1), candidates);
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < picked.length) {
            final GDGameLayer iteration = picked[this.collisionSlot];
            if (!candidates.contains(iteration)) {
                return this.inverted;
            }
            candidates.clear();
            candidates.add(iteration);
        }
        if (this.targetCollision >= 0) {
            final GDInstanceSelection hits = this.@state.picks(this.targetCollision);
            hits.reset();
            boolean found = false;
            for (final GDGameLayer second : candidates) {
                hits.consider(second);
                if (second.isDestroyed()) {
                    continue;
                }
                boolean contact = false;
                for (final GDGameLayer first : this.@selection) {
                    if (first !== second && !first.isDestroyed() && this.filteredContact(first, second)) {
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
        for (final GDGameLayer first : this.@selection) {
            if (first.isDestroyed()) {
                continue;
            }
            for (final GDGameLayer second : candidates) {
                if (first === second || second.isDestroyed()) {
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

    private int cameraPointer = -1;

    private int previousPointerX;

    private int previousPointerY;

    private void dragCamera() throws Exception {
        if (this.@state.startedTouches() > 0 && !this.@state.hasPointer(this.cameraPointer)) {
            this.@cameraPointer = this.@state.startedId(0);
            this.@previousPointerX = this.@state.touchCoordinate(this.cameraPointer, true);
            this.@previousPointerY = this.@state.touchCoordinate(this.cameraPointer, false);
        }
        if (!this.@state.hasPointer(this.cameraPointer)) {
            this.@cameraPointer = -1;
            return;
        }
        final String name = this.s(2);
        final String direction = this.s(3);
        final int x = this.@state.touchCoordinate(this.cameraPointer, true);
        final int y = this.@state.touchCoordinate(this.cameraPointer, false);
        final int dx = direction.equals('vertical') ? 0 : this.previousPointerX - x;
        final int dy = direction.equals('horizontal') ? 0 : this.previousPointerY - y;
        this.@previousPointerX = x;
        this.@previousPointerY = y;
        if (this.roomView) {
            final double zoom = this.@state.cameraZoom(name);
            this.@state.centerWorldView(name, this.@state.cameraLeft(name) + ((int) Math.round(dx / zoom)), this.@state.cameraTop(name) + ((int) Math.round(dy / zoom)));
            return;
        }
        this.setCameraOrigin(name, this.@state.cameraLeft(name) + dx, this.@state.cameraTop(name) + dy);
    }

    private boolean distanceTargets;

    public GDInstruction withDistanceTargets(final int output) {
        this.@distanceTargets = true;
        this.@resultNode = output;
        return this;
    }

    private boolean selectDistanceTargets() throws Exception {
        final GDInstanceSelection result = this.@state.picks(this.resultNode);
        result.reset();
        this.collect(this.p(1), this.@selection);
        final GDGameLayer nearest = this.@state.@nearestByNode.get(this.@nearestNode);
        boolean matched = false;
        for (this.@selected = 0; this.@selected < this.@selection.size(); this.@selected++) {
            final GDGameLayer target = this.@selection.get(this.@selected);
            result.consider(target);
            if (nearest == null || nearest === target || nearest.isDestroyed() || target.isDestroyed()) {
                continue;
            }
            final double dx = target.@gdObject.CenterX() - nearest.@gdObject.CenterX();
            final double dy = target.@gdObject.CenterY() - nearest.@gdObject.CenterY();
            if (this.inverted != (Math.hypot(dx, dy) < this.n(2))) {
                result.include(target);
                matched = true;
            }
        }
        return matched;
    }

    public GDInstruction withNearestNode(final int node) {
        this.@nearestNode = node;
        return this;
    }

    public GDInstruction withObjectSlot(final int slot) {
        this.@objectSlot = slot;
        return this;
    }

    private void pick(final GDGameLayer[] picked, final GDGameLayer layer) {
        if (this.objectSlot >= 0 && this.objectSlot < picked.length) {
            picked[this.objectSlot] = layer;
        }
    }

    private boolean objects(final String name, final int index, final GDGameLayer[] picked) throws Exception {
        final boolean sceneIndex = index >= 0 && name.equals(this.@pointerSelection) && !name.isEmpty();
        if (this.@arguments.get(name) instanceof GDGameLayer) {
            this.@selection.add(((GDGameLayer) this.@arguments.get(name)));
        } else if (sceneIndex) {
            // The caller passes the original layer index. Filtering first renumbers the clicked layer.
            this.collectScene(name, this.@selection);
        } else {
            this.collect(name, this.@selection);
        }
        // the instruction's own slot when the generator has identified it.
        if ((this.type.equals('VarObjet') && this.p(3).contains('.Variable(') && !this.p(3).startsWith(name + '.')) || this.platformCollisionSelection || this.type.equals('Raycast') || this.type.equals('RaycastToPosition') || this.type.equals('CollisionPoint') || this.type.equals('PickRandomInstance') || this.type.equals('AjoutHasard') || this.type.startsWith('ObjectStack::Contains') || this.type.equals('ObjectStack::HasOnTop')) {
        } else if (this.objectSlot >= 0 && this.objectSlot < picked.length) {
            final GDGameLayer layer = picked[this.objectSlot];
            if (layer != null && this.@instanceFilters.length > 0 && name.equals(layer.@gdObject.@name) && !this.@selection.contains(layer)) {
                return false;
            }
            if (layer != null && (name.equals(layer.@gdObject.@name) || this.@selection.contains(layer))) {
                this.@selection.clear();
                this.@selection.add(layer);
            }
        } else {
            for (final GDGameLayer layer : picked) {
                if (layer != null && this.@instanceFilters.length > 0 && name.equals(layer.@gdObject.@name) && !this.@selection.contains(layer)) {
                    return false;
                }
                if (layer != null && (name.equals(layer.@gdObject.@name) || this.@selection.contains(layer))) {
                    this.@selection.clear();
                    this.@selection.add(layer);
                    break;
                }
            }
        }
        if (this.createdOrbitTarget && index < 0 && this.@selection.size() > 1) {
            // A direct Create appends its instance. Retain a single explicit selection if supplied.
            this.@selection.subList(0, this.@selection.size() - 1).clear();
        }
        if (index >= 0) {
            if (index >= this.@selection.size()) {
                this.@selection.clear();
            } else {
                final GDGameLayer layer = this.@selection.get(index);
                this.@selection.clear();
                if (!sceneIndex || this.@state.overPointer(layer, this.@util.MouseX(), this.@util.MouseY())) {
                    this.@selection.add(layer);
                    if (sceneIndex) {
                        for (final int node : this.@instanceFilters) {
                            this.@state.picks(node).restrict(this.@selection);
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            final GDExtensionExpression action = ((GDExtensionExpression) this.behaviorExpressions.get(this.type));
            for (int i = 0; i < this.@selection.size(); i++) {
                this.@selected = i;
                action.applyTo(this, this.@selection.get(i), this.healthDefaults);
            }
            return true;
        }
        if (this.pairSelection) {
            return this.selectPair();
        }
        if (this.resultNode >= 0 && (this.type.equals('Physics2::Collision') || this.type.equals('Physics2::CollisionStarted'))) {
            return this.selectPhysicsPairs();
        }
        if (this.type.equals('NoneCollide') || this.type.equals('AllCollide') || (this.type.equals('CollisionNP') && this.resultNode >= 0)) {
            return this.collisionSelection(picked);
        }
        if (this.type.equals('CollisionNP')) {
            return this.colliding(picked);
        }
        if (this.type.equals('RaycastToPosition') || this.type.equals('Raycast')) {
            if (this.resultNode >= 0) {
                this.@state.picks(this.resultNode).reset();
            }
            return this.raycast(picked);
        }
        if (this.resultNode >= 0 || this.type.equals('PickRandomInstance') || this.type.equals('AjoutHasard') || this.type.equals('EstTourne')) {
            final GDInstanceSelection matches = this.@state.picks(this.resultNode);
            matches.reset();
            if (this.type.equals('PickRandomInstance') || this.type.equals('AjoutHasard')) {
                final boolean chosen = matches.choose(this.@selection, this.@state.@instanceRandom);
                if (chosen && !this.inverted) {
                    matches.restrict(this.@selection);
                    this.pick(picked, this.@selection.get(0));
                }
                return this.inverted != chosen;
            }
            if (this.type.equals('EstTourne')) {
                final ArrayList<GDGameLayer> targets = new ArrayList<>();
                this.collect(this.p(1), targets);
                return matches.facing(this.@selection, targets, this.n(2), this.inverted);
            }
            boolean found = false;
            for (this.@selected = 0; this.@selected < this.@selection.size(); this.@selected++) {
                final GDGameLayer layer = this.@selection.get(this.@selected);
                matches.consider(layer);
                if (!layer.isDestroyed() && this.inverted != this.test(layer)) {
                    matches.include(layer);
                    if (!found) {
                        if ('CollisionPoint'.equals(this.type)) {
                            this.pick(picked, layer);
                        }
                        this.pick(this.createSource, layer);
                    }
                    found = true;
                }
            }
            return found;
        }
        if (this.type.equals('PickNearest')) {
            this.@state.@nearestByNode.remove(this.@nearestNode);
            if (this.@selection.isEmpty()) {
                return false;
            }
            final double x = this.n(1);
            final double y = this.n(2);
            GDGameLayer nearest = this.@selection.get(0);
            double best = Math.hypot(nearest.@gdObject.CenterX() - x, nearest.@gdObject.CenterY() - y);
            for (final GDGameLayer candidate : this.@selection) {
                final double distance = Math.hypot(candidate.@gdObject.CenterX() - x, candidate.@gdObject.CenterY() - y);
                if (this.inverted ? distance > best : distance < best) {
                    nearest = candidate;
                    best = distance;
                }
            }
            this.pick(picked, nearest);
            if (this.@nearestNode >= 0) {
                this.@state.@nearestByNode.put(this.@nearestNode, nearest);
            }
            return true;
        }
        if (this.@nearestNode >= 0 && this.@selection.contains(this.@state.@nearestByNode.get(this.@nearestNode))) {
            this.@selection.clear();
            this.@selection.add(this.@state.@nearestByNode.get(this.@nearestNode));
        }
        if (this.type.equals('PickedInstancesCount')) {
            return this.inverted != this.matches(this.pickedCount(name, this.@selection), 1);
        }
        final boolean action = (this.type.startsWith('LevelSelector::LevelSelector::') && !this.type.endsWith('::IsAnyLevelChosen')) || this.orbitDefaults !== GDInstruction.NO_ORBIT || this.type.equals('ObjectStack::ObjectStack::AddOnTop') || this.type.equals('ObjectStack::ObjectStack::Remove') || this.type.equals('ObjectStack::ObjectStack::Clear') || this.type.startsWith('Recolorizer::') || this.type.equals('PlayingCard::PlayingCard::SetCardId') || this.type.equals('GamepadTester::GamepadTester::SetPlayerId') || this.type.equals('CancellableDraggable::CancellableDraggable::CancelLastDragging') || this.type.equals('CancellableDraggable::CancellableDraggable::CancelLastDraggingS') || this.type.equals('Sticker::Sticker::Unstick') || this.type.equals('ObjectStack::ObjectStack::MoveInto') || this.type.equals('ObjectStack::ObjectStack::Shuffle') || this.type.equals('ThreeDFlip::ThreeDFlip::Flip') || this.type.equals('Territory::Territory::Initialize') || this.type.equals('PathPainter::PathPainter::Abort') || this.type.equals('PathPainter::PathPainter::Reset') || this.type.equals('PathPainter::PathPainter::DrawPathOnField') || this.type.equals('SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked') || (this.type.startsWith('Turret::Turret::') && !this.type.equals('Turret::Turret::IsMoving')) || this.type.equals('ThreeDFlip::ThreeDFlip::FlipToSecond') || (this.type.startsWith('Flash::Flash') && !this.type.endsWith('::IsFlashing')) || this.type.equals('ObjectSpawner::ObjectSpawner::SetSpawnerCapacity') || this.type.startsWith('VideoAction::') || this.type.equals('ObjectSpawner::ObjectSpawner::SetSpawnPeriod') || this.type.equals('ObjectSpawner::ObjectSpawner::SpawnObject') || (this.type.startsWith('MarchingSquares::MarchingSquaresBehavior::') && !this.type.endsWith('::ContainsPoint') && !this.type.endsWith('::CheckFieldValue') && !this.type.endsWith('::CheckFillOutside')) || this.type.startsWith('PrimitiveDrawing::') || (this.type.startsWith('Physics2::Add') && this.type.contains('Joint')) || this.type.equals('Physics2::SetFixedRotation') || this.type.equals('Physics2::SetDynamic') || this.type.equals('Physics2::ApplyImpulse') || this.type.equals('Physics2::ApplyForceTowardPosition') || this.type.equals('Physics2::SetStatic') || this.type.equals('Physics2::LinearVelocityX') || this.type.equals('Physics2::LinearVelocityY') || this.type.equals('Physics2::LinearVelocityAngle') || this.type.equals('Physics2::LinearDamping') || this.type.equals('Physics2::ApplyForce') || this.type.equals('Physics2::ApplyImpulseTowardPosition') || this.type.equals('Physics2::ApplyPolarImpulse') || this.type.equals('Physics2::ApplyPolarForce') || this.type.equals('Physics2::ApplyTorque') || this.type.equals('ModVarObjet') || this.type.equals('OpacityCapability::OpacityBehavior::SetValue') || this.type.equals('Player::PlayerBehavior::PutBomb') || this.type.equals('Player::PlayerBehavior::AllowToWalkOnBomb') || this.type.equals('Player::PlayerBehavior::SeparateFromBomb') || this.type.equals('PauseObjectTimer') || this.type.equals('UnPauseObjectTimer') || this.type.equals('RemoveObjectTimer') || this.type.equals('Delete') || this.type.equals('ResetObjectTimer') || this.type.equals('SetNumberObjectVariable') || this.type.equals('Tween::TweenBehavior::AddObjectPositionTween2') || this.type.equals('Tween::TweenBehavior::AddObjectOpacityTween2') || this.type.equals('Tween::AddObjectOpacityTween') || this.type.equals('Tween::AddObjectScaleTween') || this.type.equals('Tween::AddObjectAngleTween') || this.type.equals('Tween::AddObjectPositionTween') || this.type.equals('Tween::AddObjectPositionXTween') || this.type.equals('Tween::AddObjectPositionYTween') || this.type.equals('Tween::TweenBehavior::AddObjectPositionXTween2') || this.type.equals('Tween::TweenBehavior::AddObjectPositionYTween2') || this.type.equals('Tween::TweenBehavior::AddObjectScaleTween2') || this.type.equals('SetCenter') || this.type.equals('SetCenterX') || this.type.equals('SetCenterY') || this.type.equals('FlippableCapability::FlippableBehavior::FlipY') || this.type.equals('FlippableCapability::FlippableBehavior::FlipX') || this.type.equals('SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress') || this.type.equals('SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl') || this.type.equals('ActivateBehavior') || this.type.startsWith('TopDownMovementBehavior::Simulate') || this.type.equals('AdvancedJump::HorizontalDash::SimulateDashKey') || this.type.equals('AdvancedJump::DiveDash::SimulateDiveKey') || this.type.startsWith('HedgehogPlatformer::HedgehogCharacter::Simulate') || this.type.equals('HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey') || this.type.equals('PlatformBehavior::SimulateLeftKey') || this.type.equals('PlatformBehavior::SimulateRightKey') || this.type.equals('PlatformBehavior::SimulateJumpKey') || this.type.equals('PlatformBehavior::SimulateUpKey') || this.type.equals('PlatformBehavior::SimulateDownKey') || this.type.equals('PlatformBehavior::SimulateLadderKey') || this.type.equals('TextContainerCapability::TextContainerBehavior::SetValue') || this.type.equals('TextInput::TextInputObject::SetText') || this.type.equals('TextInput::TextInputObject::Focus') || this.type.equals('TextObject::String') || this.type.equals('EnableEffect') || this.type.equals('SetEffectStringParameter') || this.type.equals('SetEffectDoubleParameter') || this.type.equals('SnapToGrid::SnapObjectToVirtualGrid') || this.type.equals('SetStringObjectVariable') || this.type.equals('SetBooleanObjectVariable') || this.type.equals('SetObjectVariableAsBoolean') || this.type.equals('Sticker::Sticker::Stick') || this.type.equals('ToggleObjectVariableAsBoolean') || this.type.equals('PushStringToObjectVariable') || this.type.equals('PushNumberToObjectVariable') || this.type.equals('ObjectVariableRemoveAt') || this.type.equals('PlatformBehavior::SetCanJump') || this.type.equals('PlatformBehavior::JumpSpeed') || this.type.equals('PlatformBehavior::SimulateControl') || this.type.equals('PlatformBehavior::JumpSustainTime') || this.type.equals('PlatformBehavior::Gravity') || this.type.equals('PlatformBehavior::MaxFallingSpeed') || this.type.equals('PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight') || this.type.equals('PlatformerTrajectory::PlatformerEvaluator::DrawJump') || this.type.equals('SetX') || this.type.equals('SetY') || this.type.equals('Show') || this.type.equals('Hide') || this.type.equals('BehaviorRemapper::RemapForPlatformer::SetCustom') || this.type.equals('PauseAnimation') || this.type.equals('PlayAnimation') || this.type.equals('AnimatableCapability::AnimatableBehavior::PauseAnimation') || this.type.equals('AnimatableCapability::AnimatableBehavior::PlayAnimation') || this.type.equals('BBText::SetWrappingWidth') || this.type.equals('BBText::SetColor') || this.type.equals('TextObject::Text::SetFontSize') || this.type.equals('TextObject::Scale') || this.type.equals('TextObject::WrappingWidth') || this.type.equals('ResourceBar::ResourceBar::SetValue') || this.type.equals('PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue') || this.type.equals('PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue') || this.type.equals('Tween::StopTween') || this.type.equals('Tween::TweenBehavior::AddObjectVariableTween3') || this.type.equals('Tween::TweenBehavior::AddObjectOpacityTween3') || (this.type.startsWith('AbilityBar::AbilityBar::') && !this.type.endsWith('::WasTriggered')) || this.type.equals('ScoreCounter::ScoreCounter::SetScore') || this.type.equals('PanelSpriteButton::PanelSpriteButton::SetLabelText') || this.type.equals('PanelSpriteButton::PanelSpriteButton::SetOpacity') || this.type.equals('PanelSpriteButton::PanelSpriteButton::Activate') || this.type.equals('TopDownMovementBehavior::MaxSpeed') || this.type.equals('TopDownMovementBehavior::Deceleration') || this.type.startsWith('TileMap::Set') || this.type.equals('TopDownMovementBehavior::IgnoreDefaultControls') || this.type.equals('ChangeLayer') || this.type.equals('ChangeScaleWidth') || this.type.equals('ChangeScaleHeight') || this.type.equals('SetXY') || this.type.equals('MettreXY') || this.type.equals('MettreX') || this.type.equals('MettreY') || this.type.equals('Health::Health::Hit') || this.type.equals('Health::Health::SetHealth') || this.type.equals('MagneticEffect::MagneticEffect::Attraction') || this.type.equals('MagneticEffect::MagneticEffect::StopAttraction') || (this.type.startsWith('RectangleMovement::RectangleMovement::') && !this.type.contains('::Is')) || this.type.equals('CurvedMovement::SpeedPathMovement::SetPath') || this.type.equals('CurvedMovement::SpeedPathMovement::SetPositionOnPath') || this.type.equals('CurvedMovement::SpeedPathMovement::AccelarateAt') || this.type.equals('AddForceVers') || this.type.equals('AddForceTowardObject') || this.type.equals('PutAroundPosition') || this.type.equals('PutAroundObject') || this.type.equals('AddForceAL') || this.type.equals('AddForceXY') || this.type.equals('ChangeScale') || this.type.equals('ChangePlan') || this.type.equals('SetZOrder') || this.type.equals('AnimatableCapability::AnimatableBehavior::SetSpeedScale') || this.type.equals('SpineObject::SpineObject::SetAnimation') || this.type.equals('ChangeAnimationSpeedScale') || this.type.equals('PlatformBehavior::MaxSpeed') || this.type.equals('FlipX') || this.type.equals('AnimatableCapability::AnimatableBehavior::SetName') || this.type.startsWith('Bounce::Bounce::BounceOff') || this.type.equals('SpriteToggleSwitch::SpriteToggleSwitch::SetChecked') || this.type.equals('DraggablePhysics::DraggablePhysics::SetMaxForce') || this.type.equals('DraggablePhysics::DraggablePhysics::SetMouseButton') || this.type.equals('DraggablePhysics::DraggablePhysics::SetFrequency') || this.type.equals('DraggablePhysics::DraggablePhysics::SetDamping') || this.type.equals('DraggablePhysics::DraggablePhysics::ReleaseDrag') || this.type.equals('PanelSpriteSlider::PanelSpriteSlider::SetValue') || this.type.equals('PanelSpriteSlider::PanelSpriteSlider::Activate') || this.type.equals('ScalableCapability::ScalableBehavior::SetX') || this.type.equals('ScalableCapability::ScalableBehavior::SetY') || this.type.equals('ResizableCapability::ResizableBehavior::SetWidth') || this.type.equals('ResizableCapability::ResizableBehavior::SetHeight') || this.type.equals('FaceForward::FaceForward::SetRotationSpeed') || this.type.equals('Checkbox::Checkbox::SetChecked') || this.type.equals('DraggableSliderControl::DraggableSliderControl::SetValue') || this.type.equals('DraggableSliderControl::DraggableSliderControl::SetValueMax') || this.type.equals('BitmapText::SetTint') || this.type.equals('BitmapText::BitmapTextObject::SetText') || this.type.equals('BitmapText::BitmapTextObject::SetOpacity') || this.type.equals('ScalableCapability::ScalableBehavior::SetValue') || this.type.equals('ChangeColor') || this.type.equals('Opacity') || this.type.equals('Rotate') || this.type.equals('RotateTowardPosition') || this.type.equals('TourneVersPos') || this.type.equals('TourneVers') || this.type.equals('MultitouchJoystick::MultitouchJoystick::ActivateJoystick') || this.type.equals('RotateTowardAngle') || this.type.equals('TiledUnitsBar::TiledUnitsBar::SetValue') || this.type.equals('TiledSpriteObject::Width') || this.type.equals('TiledSpriteObject::SetOpacity') || this.type.equals('TiledSpriteObject::XOffset') || this.type.equals('TiledSpriteObject::YOffset') || this.type.equals('SeparateFromObjects') || this.type.equals('AddForceTowardPosition') || this.type.equals('PathfindingBehavior::MaxSpeed') || this.type.equals('PathfindingBehavior::SetDestination') || this.type.equals('NavMeshPathfinding::MoveTo') || this.type.equals('CharacterMovement::ChooseAnimationDirection') || this.type.equals('DrawPathfinding::DrawPathfinding::DrawPathfinding') || this.type.equals('SetAngle') || this.type.equals('ChangeDirection') || this.type.equals('Arreter') || this.type.equals('ClearForces') || this.type.equals('ChangeSprite') || this.type.equals('ChangeAnimation') || this.type.equals('SetAnimationName') || this.type.equals('AnimatableCapability::AnimatableBehavior::SetIndex');
        final int end = this.@selection.size();
        for (this.@selected = 0; this.@selected < end; this.@selected++) {
            final GDGameLayer layer = this.@selection.get(this.@selected);
            if (action) {
                if (!this.buttonFilter.isEmpty() && this.buttonInverted == this.buttonMatches(layer, this.buttonFilter)) {
                    continue;
                }
                if (this.matchesNumbers(layer.@gdObject) && this.matchesStrings(layer.@gdObject) && this.matchesCaptions(layer)) {
                    this.change(layer);
                }
            } else if (this.pointerFilter && !this.@state.overPointer(layer, this.@util.MouseX(), this.@util.MouseY())) {
                continue;
            } else if (this.inverted != this.test(layer)) {
                this.pick(picked, layer);
                return true;
            }
        }
        return action;
    }

    private boolean test(final GDGameLayer layer) throws Exception {
        if ('GamepadTester::GamepadTester::PlayerId'.equals(this.type)) {
            return layer.@gamepadTester.length > 0 && this.matches(layer.@gamepadTester[0].@player, 1);
        }
        if ('ResizableCapability::ResizableBehavior::Width'.equals(this.type)) {
            return this.matches(layer.@strokeSurface === GDStrokeSurface.EMPTY ? layer.@gdObject.@width : layer.@strokeSurface.width(), 2);
        }
        if ('ResizableCapability::ResizableBehavior::Height'.equals(this.type)) {
            return this.matches(layer.@strokeSurface === GDStrokeSurface.EMPTY ? layer.@gdObject.@height : layer.@strokeSurface.height(), 2);
        }
        if (this.type.startsWith('PathPainter::PathPainter::')) {
            if (!this.@state.@fieldPaths.containsKey(layer)) {
                return false;
            }
            final GDFieldPath path = this.@state.@fieldPaths.get(layer);
            final double x = this.number('CursorX()');
            final double y = this.number('CursorY()');
            if (path.step(this.@state.frameIndex(), this.@state.pointerDown('Left'), x, y)) {
                path.display(layer, x, y);
            }
            if (this.type.endsWith('::HasIntersectionWithBall')) {
                final ArrayList<GDGameLayer> fields = new ArrayList<>();
                this.collect(this.p(2), fields);
                for (final GDGameLayer field : fields) {
                    if (!field.isDestroyed() && path.intersects(field.@field, x, y)) {
                        return true;
                    }
                }
                return false;
            }
            return path.condition(this.type);
        }
        final GDObject anyType = layer.@gdObject;
        if (this.type.startsWith('PlayingCard::PlayingCard::Check')) {
            return this.checkCard(layer, this.type, this.p(1), this.p(2));
        }
        if ('ObjectStack::ObjectStack::CheckHeight'.equals(this.type)) {
            return this.@state.stack(layer).size() == this.n(2);
        }
        if ('MarchingSquares::MarchingSquaresBehavior::ContainsPoint'.equals(this.type)) {
            return layer.@field.contains(this.n(2), this.n(3));
        }
        if ('MarchingSquares::MarchingSquaresBehavior::CheckFieldValue'.equals(this.type)) {
            return layer.@field.valueAt(this.n(2), this.n(3)) > this.n(4);
        }
        if ('MarchingSquares::MarchingSquaresBehavior::CheckFillOutside'.equals(this.type)) {
            return layer.@field.fillOutside() == this.copySetting(2);
        }
        if ('ToggleSwitch::ToggleSwitch::IsChecked'.equals(this.type)) {
            return layer.control().checked();
        }
        if ('SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled'.equals(this.type)) {
            return this.@state.justSwitched(layer, this.@state.checked(layer));
        }
        if ('PanelSpriteButton::PanelSpriteButton::IsActivated'.equals(this.type)) {
            return this.@state.enabled(layer, 'ButtonFSM');
        }
        if ((this.type.startsWith('ButtonStates::ButtonFSM::') || this.type.startsWith('PanelSpriteButton::PanelSpriteButton::')) && (this.type.endsWith('::IsIdle') || this.type.endsWith('::IsClicked') || this.type.endsWith('::IsPressed') || this.type.endsWith('::IsPressedOutside') || this.type.endsWith('::IsHovered'))) {
            final String buttonBehavior = this.type.startsWith('PanelSpriteButton::') ? 'ButtonFSM' : this.p(1);
            return this.@state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type);
        }
        if (this.type.equals('ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned')) {
            return this.@state.spawner(layer).@spawned;
        }
        if ('SpriteToggleSwitch::SpriteToggleSwitch::IsChecked'.equals(this.type)) {
            return this.@state.checked(layer);
        }
        if ('SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked'.equals(this.type)) {
            return this.@state.justSwitched(layer, true);
        }
        if ('SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked'.equals(this.type)) {
            return this.@state.justSwitched(layer, false);
        }
        if ('SpriteToggleSwitch::SpriteToggleSwitch::IsHovered'.equals(this.type)) {
            return layer.isVisible() && this.@state.hovered(layer, this.@util.MouseX(), this.@util.MouseY());
        }
        if ('DraggablePhysics::DraggablePhysics::IsBeingDragged'.equals(this.type)) {
            return this.@state.physics().dragging(layer);
        }
        if ('MultitouchJoystick::MultitouchJoystick::IsPressed'.equals(this.type) || 'MultitouchJoystick::MultitouchButton::IsPressed'.equals(this.type)) {
            return this.@state.pressing(layer);
        }
        if ('MultitouchJoystick::MultitouchButton::IsReleased'.equals(this.type)) {
            return this.@state.clicked(layer);
        }
        if ('ObjectStack::ObjectStack::Height'.equals(this.type)) {
            return this.matches(this.@state.stack(layer).size(), 2);
        }
        if ('ObjectStack::ObjectStack::IsEmpty'.equals(this.type)) {
            return this.@state.stack(layer).isEmpty();
        }
        if ('ObjectStack::Contains'.equals(this.type) || 'ObjectStack::ContainsAt'.equals(this.type) || 'ObjectStack::HasOnTop'.equals(this.type) || 'ObjectStack::ContainsBetween'.equals(this.type)) {
            final ArrayList<GDGameLayer> owners = new ArrayList<>();
            this.collect(this.p(1), owners);
            // An outer ForEach can select one member of a group of stacks.
            for (final GDGameLayer candidate : this.@context) {
                if (candidate != null && owners.contains(candidate)) {
                    owners.clear();
                    owners.add(candidate);
                    break;
                }
            }
            final boolean interval = this.type.equals('ObjectStack::ContainsBetween');
            final boolean at = this.type.equals('ObjectStack::ContainsAt');
            final int low = interval || at ? ((int) this.n(4)) : 0;
            final int high = interval ? ((int) this.n(5)) : at ? low : Integer.MAX_VALUE;
            for (final GDGameLayer owner : owners) {
                final ArrayList<GDGameLayer> stack = this.@state.stack(owner);
                final int position = stack.indexOf(layer);
                if (position < 0) {
                    continue;
                }
                if (this.type.equals('ObjectStack::HasOnTop')) {
                    if (position == stack.size() - 1) {
                        return true;
                    }
                } else if (position >= low && position <= high) {
                    return true;
                }
            }
            return false;
        }
        if ('ThreeDFlip::ThreeDFlip::IsFlipped'.equals(this.type)) {
            return this.@state.flipped(layer);
        }
        if ('AdvancedJump::AdvancedJump::CanCoyoteJump'.equals(this.type)) {
            return this.@state.@platforms.canCoyoteJump(layer);
        }
        if ('AbilityBar::AbilityBar::WasTriggered'.equals(this.type)) {
            return layer.@abilities.triggered(this.s(1));
        }
        if ('ScoreCounter::ScoreCounter::Score'.equals(this.type)) {
            return this.matches(layer.score(), 1);
        }
        if (this.type.equals('Swipe::Swipe::IsDone')) {
            final GDInstructionState.Swipe gesture = this.@state.@objectSwipe;
            gesture.@enabled = true;
            return gesture.@endFrame == this.@state.frameIndex() && gesture.@end - gesture.@start <= this.swipeSeconds * 1000 && gesture.measure('Length') >= this.swipeDistance;
        }
        if ('DraggableSliderControl::DraggableSliderControl::IsBeingDragged'.equals(this.type) && this.@state.hasViewControl(layer)) {
            return this.@state.draggingControl(layer);
        }
        if (this.type.startsWith('RectangleMovement::RectangleMovement::Is')) {
            return layer.@rectanglePath.matches(this.type.substring(this.type.lastIndexOf(((int) (':' as char))) + 1));
        }
        if (this.type.startsWith('Flash::Flash') && this.type.endsWith('::IsFlashing')) {
            final String kind = this.type.substring(7, this.type.lastIndexOf('::'));
            return this.@state.flash(layer, this.p(1), kind, 0.1d).running();
        }
        if (this.type.equals('CurvedMovement::SpeedPathMovement::Speed')) {
            return this.matches(this.@state.@curves.speed(layer), 2);
        }
        if (this.type.equals('Player::PlayerBehavior::CanPutBomb')) {
            return this.canPutBomb(layer);
        }
        if (this.behaviorExpressions.containsKey(this.type)) {
            final GDNode node = this.behaviorExpressions.get(this.type);
            final Object[] args = new Object[this.parameters.length + 1];
            args[1] = layer;
            args[2] = this.p(1);
            final ArrayList<GDGameLayer> others = new ArrayList<>();
            for (int p = 2; p < this.parameters.length; p++) {
                this.collect(this.p(p), others);
                args[p + 1] = others.isEmpty() ? this.s(p) : others.get(0);
            }
            node.processExtensionParams(args, new int[args.length], new long[args.length], new float[args.length]);
            final Object result = node.getReturnValue();
            if (result instanceof String && this.parameters.length >= 4) {
                return GDInstructionOperands.compare((((String) result)).compareTo(this.s(3)), this.p(2), 0);
            }
            if (result instanceof Number && this.parameters.length >= 4 && ('='.equals(this.p(2)) || '!='.equals(this.p(2)) || this.p(2).startsWith('<') || this.p(2).startsWith('>'))) {
                return this.matches((((Number) result)).doubleValue(), 2);
            }
            return Boolean.TRUE.equals(result);
        }
        switch (this.type) {
            case 'Tween::Exists':
            case 'Tween::HasFinished':
                return this.@state.@tweens.finished(layer, this.s(2));
            case 'Tween::IsPlaying':
                return this.@state.@tweens.playing(layer, this.s(2));
            case 'CompareObjectTimer':
                return this.matches(this.@state.objectSeconds(layer, this.s(1)), 2);
            case 'AnimatableCapability::AnimatableBehavior::Index':
                return this.matches(anyType.@animation, 2);
            case 'OpacityCapability::OpacityBehavior::Value':
                return this.matches(anyType.@opacity, 2);
            case 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way':
            case 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way':
                if (!(anyType instanceof SoftJoystickInterface) || !this.@state.pointerDown()) {
                    return false;
                }
                final SoftJoystickInterface stick = ((SoftJoystickInterface) anyType);
                if (!this.@state.hasPointer(stick.getId())) {
                    return false;
                }
                final double stickX = stick.StickForceX();
                final double stickY = stick.StickForceY();
                if (Math.max(Math.abs(stickX), Math.abs(stickY)) < 0.1d) {
                    return false;
                }
                if (this.type.endsWith('8Way')) {
                    //Each direction is 45 degrees wide: tan(22.5) is 0.4142
                    final String vertical = Math.abs(stickY) > 0.4142d * Math.abs(stickX) ? (stickY < 0 ? 'Down' : 'Up') : '';
                    final String horizontal = Math.abs(stickX) > 0.4142d * Math.abs(stickY) ? (stickX < 0 ? 'Left' : 'Right') : '';
                    return (vertical + horizontal).equalsIgnoreCase(this.s(1));
                }
                final String pushed = Math.abs(stickX) > Math.abs(stickY) ? (stickX < 0 ? 'Left' : 'Right') : (stickY < 0 ? 'Down' : 'Up');
                return pushed.equalsIgnoreCase(this.s(1));
            case 'TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround':
                return this.@state.@topDown.movingAround(layer, this.n(2), this.n(3));
            case 'TopDownMovementBehavior::IsMoving':
                return this.@state.@topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0;
            case 'Distance':
                final ArrayList<GDGameLayer> distanceTargets = new ArrayList<>();
                this.collect(this.p(1), distanceTargets);
                final double limit = this.n(2);
                for (final GDGameLayer otherLayer : distanceTargets) {
                    if (layer !== otherLayer && !otherLayer.isDestroyed() && Math.hypot(otherLayer.@gdObject.CenterX() - anyType.CenterX(), otherLayer.@gdObject.CenterY() - anyType.CenterY()) < limit) {
                        return true;
                    }
                }
                return false;
            case 'ZOrder':
            case 'Plan':
                return this.matches(anyType.@zOrder - anyType.@placementDepthBase, 1);
            case 'TileMap::TilemapJsonFile':
                return layer.@tiledScene.@file.equals(this.p(1));
            case 'TileMap::DisplayMode':
                return layer.@tiledScene.@mode.equals(this.s(1));
            case 'TileMap::LayerIndex':
                return this.matches(layer.@tiledScene.@index, 1);
            case 'Sprite':
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1);
            case 'PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround':
                return this.@state.@paths.movingAround(layer, this.n(2), this.n(3));
            case 'PathfindingBehavior::Speed':
                return this.matches(this.@state.@paths.speed(layer), 2);
            case 'BehaviorActivated':
                return this.@state.enabled(layer, this.p(1));
            case 'CharacterMovement::IsMoving':
                return this.@state.@topDown.moving(layer) || this.@state.enabled(layer, this.p(2)) && this.@state.@navigation.distanceSquared(layer) > 9;
            case 'NavMeshPathfinding::DestinationReached':
                return this.@state.@navigation.reached(layer);
            case 'NavMeshPathfinding::PathFound':
                return this.@state.@navigation.found(layer);
            case 'Physics2::IsSleeping':
                return this.@state.physics().sleeping(layer);
            case 'Physics2::JointFirstObject':
                return this.@state.physics().firstJointBody(layer, ((int) this.n(2)));
            case 'PathfindingBehavior::PathFound':
                return this.@state.@paths.found(layer);
            case 'ScalableCapability::ScalableBehavior::X':
                return this.matches(anyType.@scaleX, 2);
            case 'ScalableCapability::ScalableBehavior::Y':
                return this.matches(anyType.@scaleY, 2);
            case 'ResizableCapability::ResizableBehavior::Width':
                return this.matches(anyType.@width, 2);
            case 'ResizableCapability::ResizableBehavior::Height':
                return this.matches(anyType.@height, 2);
            case 'ScaleWidth':
                return this.matches(anyType.@scaleX, 1);
            case 'BBText::IsWrappingWidth':
                return this.matches(layer.textStyle().@wrap, 1);
            case 'Video::ToggleRequested':
                {
                    if (!this.@state.overPointer(layer, this.@util.MouseX(), this.@util.MouseY())) {
                        return anyType.@video.toggleRequested(false);
                    }
                    if (this.@state.held('Space')) {
                        return anyType.@video.toggleRequested(true);
                    }
                    if (!this.@state.pointerReleased('Left')) {
                        return anyType.@video.toggleRequested(false);
                    }
                    final ArrayList<GDGameLayer> videoControls = new ArrayList<>();
                    this.collect(this.p(1), videoControls);
                    for (final GDGameLayer button : videoControls) {
                        if (this.@state.clicked(button)) {
                            return anyType.@video.toggleRequested(true);
                        }
                    }
                    this.collect(this.p(2), videoControls);
                    for (final GDGameLayer control : videoControls) {
                        if (this.@state.clicked(control)) {
                            return anyType.@video.toggleRequested(false);
                        }
                    }
                    return anyType.@video.toggleRequested(this.@state.clicked(layer));
                }
            case 'Video::WasPlaying':
                return anyType.@video.wasPlaying();
            case 'Video::WasPaused':
                return !anyType.@video.wasPlaying();
            case 'Video::Play':
                return anyType.@video.playing();
            case 'Video::Pause':
                return !anyType.@video.playing();
            case 'Video::Mute':
                return anyType.@video.muted();
            case 'Video::Loop':
                return anyType.@video.looping();
            case 'Video::Volume':
                return this.matches(anyType.@video.volume(), 1);
            case 'Video::CurrentTime':
                return this.matches(anyType.@video.time(), 1);
            case 'Opacity':
            case 'CompareOpacity':
            case 'TextObject::Opacity':
                return this.matches(anyType.@opacity, 1);
            case 'PosX':
                return this.matches(anyType.X(), 1);
            case 'PosY':
                return this.matches(anyType.Y(), 1);
            case 'ObjectVariableChildCount':
                return this.matches(this.@variables.count(anyType, this.structurePath(this.p(1))), 2);
            case 'BooleanObjectVariable':
                final String booleanPath = this.p(1).contains('[') ? this.structurePath(this.p(1)) : this.p(1);
                return (this.@variables.has(anyType, booleanPath) && Boolean.TRUE.equals(this.@variables.get(anyType, booleanPath))) == Boolean.parseBoolean(this.p(2));
            case 'ObjectVariableAsBoolean':
                return Boolean.TRUE.equals(this.@variables.get(anyType, this.p(1))) == Boolean.parseBoolean(this.p(2));
            case 'TextInput::TextInputObject::IsInputSubmitted':
                return this.isSubmitted(layer);
            case 'TextInput::TextInputObject::Focused':
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus();
            case 'CompareObjectText':
            case 'TextInput::TextInputObject::Text':
                return GDInstructionOperands.compare(layer.Text().compareTo(this.s(2)), this.p(1), 0);
            case 'TextContainerCapability::TextContainerBehavior::Value':
                return GDInstructionOperands.compare(layer.Text().compareTo(this.s(3)), this.p(2), 0);
            case 'VarObjet':
                if (this.p(3).contains('.Variable(') || this.@variables.get(anyType, this.p(1)) instanceof String) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                }
            // Other numeric object comparisons use the native numeric field.
            case 'NumberObjectVariable':
                final Object objectNumber = this.@variables.get(anyType, this.p(1));
                return this.matches(objectNumber instanceof Number ? (((Number) objectNumber)).doubleValue() : 0, 2);
            case 'StringObjectVariable':
                final String value = this.@variables.has(anyType, this.p(1)) ? this.@variables.get(anyType, this.p(1)).toString() : '';
                return GDInstructionOperands.compare(value.compareTo(this.s(3)), this.p(2), 0);
            case 'IsEffectEnabled':
                final String effect = this.s(1);
                return anyType.hasEffect(effect) && !'false'.equals(this.@state.effects(layer).get(effect));
            case 'Checkbox::Checkbox::IsChecked':
                return layer.control().checked();
            case 'PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged':
                return this.@state.enabled(layer, 'PanelSpriteSlider') && this.@state.pressing(layer);
            case 'LevelSelector::LevelSelector::IsAnyLevelChosen':
                return layer.@selector.@chosen > 0;
            case 'TopDownMovementBehavior::XVelocity':
                return this.matches(this.@state.@topDown.velocity(layer, true), 2);
            case 'TopDownMovementBehavior::YVelocity':
                return this.matches(this.@state.@topDown.velocity(layer, false), 2);
            case 'Visible':
                return layer.isVisible();
            case 'Invisible':
                return !layer.isVisible();
            case 'Arret':
                return layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0;
            case 'Animation':
                return this.matches(anyType.@animation, 1);
            case 'PlatformBehavior::CanJump':
                return this.@state.@platforms.canJump(layer);
            case 'PlatformBehavior::IsJumping':
                return this.@state.@platforms.jumping(layer);
            case 'Turret::Turret::IsMoving':
                return layer.@gdObject.turret(this.p(1)).moving();
            case 'PlatformBehavior::IsMoving':
                return this.@state.@platforms.moving(layer);
            case 'PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle':
                return this.@state.@platforms.movingEvenALittle(layer);
            case 'PlatformBehavior::IsFalling':
                return this.@state.@platforms.falling(layer);
            case 'PlatformBehavior::IsOnLadder':
                return this.@state.@platforms.onLadder(layer);
            case 'PlatformBehavior::IsOnFloor':
                return this.@state.@platforms.grounded(layer);
            case 'PanelSpriteButton::PanelSpriteButton::IsClicked':
            case 'ButtonStates::ButtonFSM::IsClicked':
                return this.@state.clicked(layer);
            case 'ObjectTimerPaused':
                return this.@state.objectTimerPaused(layer, this.s(1));
            case 'ObjectTimer':
                return this.@state.objectTimerReached(layer, this.s(1), this.n(2));
            case 'ButtonStates::ButtonFSM::IsHovered':
                return this.@state.hovered(layer, this.@util.MouseX(), this.@util.MouseY());
            case 'PanelSpriteButton::PanelSpriteButton::IsPressed':
            case 'ButtonStates::ButtonFSM::IsPressed':
                return this.@state.pressing(layer);
            case 'FlippableCapability::FlippableBehavior::FlippedX':
                return anyType.@scaleX < 0;
            case 'FlippableCapability::FlippableBehavior::FlippedY':
                return anyType.@scaleY < 0;
            case 'HasNoForces':
                return this.@state.@eventForces.speed(layer) == 0 && layer.isMovingX() == 0 && layer.isMovingY() == 0;
            case 'DraggableBehavior::Dragged':
                return this.@state.dragging(layer, this.p(1));
            case 'CancellableDraggable::CancellableDraggable::DraggingIsCancelled':
                return this.@state.dragCancelled(layer);
            case 'DraggableBehavior::Dropped':
                return this.@state.dropped(layer);
            case 'Physics2::IsStatic':
                return this.@state.physics().stationary(layer);
            case 'Physics2::LinearVelocityLength':
                return this.matches(Math.hypot(this.@state.physics().velocity(layer, true), this.@state.physics().velocity(layer, false)), 2);
            case 'Physics2::CollisionStarted':
            case 'Physics2::Collision':
                final ArrayList<GDGameLayer> colliders = new ArrayList<>();
                this.collect(this.p(2), colliders);
                return this.@state.physics().touching(layer, colliders, 'Physics2::CollisionStarted'.equals(this.type));
            case 'CollisionPoint':
                return this.@state.@platforms.contains(layer, ((int) Math.round(this.n(1) + this.originX * Math.abs(anyType.@scaleX))), ((int) Math.round(this.n(2) + this.originY * Math.abs(anyType.@scaleY))));
            case 'SpineObject::SpineObject::Animation':
                return GDInstructionOperands.compare(anyType.@animationMixingDuration, this.p(1), ((float) this.n(2)));
            case 'AnimatableCapability::AnimatableBehavior::Name':
                return GDInstructionOperands.compare(anyType.getAnimationFromIndex(anyType.@animation).compareTo(this.s(3)), this.p(2), 0);
            case 'AnimationName':
                return this.s(1).equals(anyType.getAnimationFromIndex(anyType.@animation));
            case 'SourisSurObjet':
            case 'IsCursorOnObject':
                return this.@state.hovered(layer, this.@util.MouseX(), this.@util.MouseY());
            case 'AnimatableCapability::AnimatableBehavior::HasAnimationEnded':
                return layer.singleFrameEnded() || layer.hasAnimationEnded();
            case 'AnimationEnded':
            case 'AnimationEnded2':
                return layer.hasAnimationEnded();
            case 'AngleOfDisplacement':
            case 'IsTotalForceAngleAround':
                final double vx = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                final double vy = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                final double angle = this.@state.@eventForces.speed(layer) > 0 ? this.@state.@eventForces.angle(layer) : Math.toDegrees(Math.atan2(vy, vx));
                if ('AngleOfDisplacement'.equals(this.type)) {
                    // The legacy condition measures a full cone, with no wrap at zero.
                    return Math.abs(this.n(1) - (angle < 0 ? angle + 360 : angle)) < this.n(2) / 2;
                }
                return GDInstruction.around(angle, this.n(1), this.n(2));
            default:
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1);
        }
    }

    @groovy.transform.PackageScope static boolean around(final double angle, final double target, final double tolerance) {
        return Math.abs(Math.IEEEremainder(angle - target, 360)) <= tolerance;
    }

    private int centerPosition(final int position, final int size, final int op) throws Exception {
        final double center = position + size * 0.5d;
        final double value = this.n(op + 1);
        switch (this.p(op)) {
            case '+':
                return position + ((int) value);
            case '-':
                return position - ((int) value);
            case '*':
                return ((int) (center * value - size * 0.5d));
            case '/':
                return value == 0 ? position : ((int) (center / value - size * 0.5d));
            default:
                return ((int) (value - size * 0.5d));
        }
    }

    public boolean reflect(final GDExtensionObjectList factory) throws Exception {
        this.collect(this.p(5), this.@selection);
        if (this.@selection.isEmpty()) {
            return false;
        }
        final int surface = this.@selection.get(0).getYP();
        this.collect(this.p(2), this.@selection);
        for (this.@selected = 0; this.@selected < this.@selection.size(); this.@selected++) {
            final GDGameLayer source = this.@selection.get(this.@selected);
            if (source.isDestroyed()) {
                continue;
            }
            if (!this.@state.@reflections.containsKey(source)) {
                this.@state.@reflections.put(source, new HashMap<>());
            }
            final HashMap<String, GDGameLayer> copies = this.@state.@reflections.get(source);
            final String target = this.p(1);
            final int x = source.getXP();
            final int y = 2 * surface - source.getYP() - source.@gdObject.@height + ((int) this.n(3));
            if (!copies.containsKey(target) || copies.get(target).isDestroyed()) {
                copies.put(target, factory.create(this.@state, x, y, this.s(7)));
            }
            final GDGameLayer mirror = copies.get(target);
            if ('yes'.equals(this.p(8)) || 'true'.equals(this.p(8))) {
                mirror.setDestroyed(true);
                copies.remove(target);
                continue;
            }
            mirror.setVisible(source.isVisible() && y >= source.getYP() + this.n(9));
            mirror.reflect(source, x, y, ((int) this.n(4)));
        }
        return true;
    }

    private void bounce(final GDGameLayer layer) throws Exception {
        final ArrayList<GDGameLayer> obstacles = new ArrayList<>();
        this.collect(this.p(2), obstacles);
        for (final GDGameLayer obstacle : obstacles) {
            if (obstacle === layer || obstacle.isDestroyed()) {
                continue;
            }
            if (obstacle.@field !== GDMarchingField.EMPTY) {
                final double[] shift = new double[2];
                if (!GDInstruction.fieldContact(obstacle.@field, layer, shift)) {
                    continue;
                }
                final boolean horizontal = shift[0] != 0;
                final int sign = (horizontal ? shift[0] : shift[1]) < 0 ? -1 : 1;
                if (horizontal) {
                    final long value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * ((int) Math.abs(value)));
                } else {
                    final long value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * ((int) Math.abs(value)));
                }
                this.@state.@eventForces.reflect(layer, horizontal, sign);
                layer.setPosition(layer.getXP() + ((int) shift[0]), layer.getYP() + ((int) shift[1]), layer.getZP());
                layer.@gdObject.@forceAngle = layer.linearVelocityAngle();
                layer.updateGDObject(0);
                break;
            }
            if (obstacle.@gdObject.@orbitSurface && layer.@gdObject.Angle() == 0 && this.@state.@eventForces.speed(layer) > 0 && this.type.equals('Bounce::Bounce::BounceOff')) {
                final double[] contact = new double[3];
                if (!GDInstruction.orbitContact(obstacle.@gdObject, layer.@gdObject, contact)) {
                    continue;
                }
                this.@state.@eventForces.reflectNormal(layer, contact[0], contact[1]);
                layer.setPosition(layer.getXP() + ((int) Math.round(contact[0] * contact[2])), layer.getYP() + ((int) Math.round(contact[1] * contact[2])), layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            final int dx = Math.min(layer.getX2(), obstacle.getX2()) - Math.max(layer.getXP(), obstacle.getXP());
            final int dy = Math.min(layer.getY2(), obstacle.getY2()) - Math.max(layer.getYP(), obstacle.getYP());
            if (dx < 0 || dy < 0) {
                continue;
            }
            final boolean horizontal = this.type.endsWith('Horizontally') || (!this.type.endsWith('Vertically') && dx < dy);
            final int x = layer.getXP();
            final int y = layer.getYP();
            if (horizontal) {
                final int sign = x + layer.getX2() < obstacle.getXP() + obstacle.getX2() ? -1 : 1;
                final long value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * ((int) Math.abs(value)));
                this.@state.@eventForces.reflect(layer, true, sign);
                layer.setPosition(x + sign * (dx + 1), y, layer.getZP());
            } else {
                final int sign = y + layer.getY2() < obstacle.getYP() + obstacle.getY2() ? -1 : 1;
                final long value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * ((int) Math.abs(value)));
                this.@state.@eventForces.reflect(layer, false, sign);
                layer.setPosition(x, y + sign * (dy + 1), layer.getZP());
            }
            layer.@gdObject.@forceAngle = layer.linearVelocityAngle();
            layer.updateGDObject(0);
            break;
        }
    }

    @groovy.transform.PackageScope double speedValue(final double current, final int operator) throws Exception {
        final double operand = this.n(operator + 1);
        switch (this.p(operator)) {
            case '+':
                return current + operand;
            case '-':
                return current - operand;
            case '*':
                return current * operand;
            case '/':
                return operand == 0 ? current : current / operand;
            default:
                return operand;
        }
    }

    private final GDExtensionObjectList[] spawnTarget = new GDExtensionObjectList[1];

    public boolean spawn(final int index, final GDGameLayer[] picked, final GDExtensionObjectList target) throws Exception {
        this.spawnTarget[0] = target;
        return this.execute(index, picked);
    }

    @groovy.transform.PackageScope static void moveStackRange(final ArrayList<GDGameLayer> destination, final int height, final ArrayList<GDGameLayer> source, final int lower, final int upper) {
        final int first = Math.max(0, lower);
        final int last = Math.min(upper, source.size() - 1);
        if (first > last) {
            return;
        }
        final int position = height < 0 ? Math.max(0, destination.size() + height) : Math.min(height, destination.size());
        final ArrayList<GDGameLayer> moved = new ArrayList<>(source.subList(first, last + 1));
        source.subList(first, last + 1).clear();
        destination.addAll(Math.min(position, destination.size()), moved);
    }

    private void change(final GDGameLayer layer) throws Exception {
        if (layer.@strokeSurface !== GDStrokeSurface.EMPTY && this.type.startsWith('PrimitiveDrawing::')) {
            final GDStrokeSurface surface = layer.@strokeSurface;
            switch (this.type) {
                case 'PrimitiveDrawing::Drawer::ClearShapes':
                    surface.clear();
                    return;
                case 'PrimitiveDrawing::OutlineColor':
                case 'PrimitiveDrawing::FillColor':
                    surface.setColor(GDRichText.rgb(this.s(1)));
                    return;
                case 'PrimitiveDrawing::LineV2':
                    {
                        final double x = this.n(3);
                        final double y = this.n(4);
                        // A clear between strokes leaves the previous gesture's coordinates in scene variables.
                        final boolean start = surface.width() == 0 && this.@state.pressNumber() > 0;
                        final double priorX = start ? x : this.n(1);
                        final double priorY = start ? y : this.n(2);
                        surface.stroke(priorX - layer.getXP(), priorY - layer.getYP(), x - layer.getXP(), y - layer.getYP(), this.n(5));
                        return;
                    }
                case 'PrimitiveDrawing::Circle':
                    final double centerX = this.n(1) - layer.getXP();
                    final double centerY = this.n(2) - layer.getYP();
                    surface.stroke(centerX, centerY, centerX, centerY, 2 * this.n(3));
                    return;
                default:
                    break;
            }
        }
        if (this.fieldCellWidth > 0 && layer.@field === GDMarchingField.EMPTY) {
            layer.initField(this.@util.SceneWindowWidth(), this.@util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight);
            layer.@field.setInterpolated(true);
            layer.@field.setFill(255, 255, 255, 255);
        }
        if (this.type.startsWith('Flash::Flash')) {
            final String kind = this.type.substring(7, this.type.lastIndexOf('::'));
            final GDFlash flash = this.@state.flash(layer, this.p(1), kind, 0.1d);
            if (this.type.endsWith('::Stop')) {
                flash.stop(layer, this.@state);
            } else if (this.type.endsWith('::SetHalfPeriodTime')) {
                flash.period(this.adjusted(flash.period(), 2));
            } else if (this.type.endsWith('::Flash')) {
                final boolean opacity = kind.equals('FlashOpacity');
                flash.start(layer, this.@state, this.n(opacity ? 3 : 2), kind.equals('FlashColor') ? this.@util.createTint(GDInstruction.tintColor(this.s(3))) : layer.@gdObject.@basicColor, opacity ? this.n(4) : 0, kind.equals('FlashEffect') ? this.s(3) : '');
            }
            return;
        }
        switch (this.type) {
            case 'PlayingCard::PlayingCard::SetCardId':
                this.setCardId(layer, this.p(1), this.n(2));
                break;
            case 'GamepadTester::GamepadTester::SetPlayerId':
                final int priorId = layer.@gamepadTester.length == 0 ? 1 : layer.@gamepadTester[0].@player;
                final int playerId = ((int) this.adjusted(priorId, 1));
                layer.@gamepadTester = new GDGamepadTester[] {new GDGamepadTester(this.@state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)};
                layer.setTextGeometry(this.testerWidth, this.testerHeight);
                break;
            case 'Player::PlayerBehavior::PutBomb':
                this.putBomb(layer);
                break;
            case 'Player::PlayerBehavior::AllowToWalkOnBomb':
                this.bombContact(layer, true);
                break;
            case 'Player::PlayerBehavior::SeparateFromBomb':
                this.bombContact(layer, false);
                break;
            case 'ObjectStack::ObjectStack::MoveInto':
                {
                    final ArrayList<GDGameLayer> sources = new ArrayList<>();
                    this.collect(this.p(3), sources);
                    final int height = ((int) this.n(2));
                    final int lower = ((int) this.n(5));
                    final int upper = ((int) this.n(6));
                    for (final GDGameLayer source : sources) {
                        GDInstruction.moveStackRange(this.@state.stack(layer), height, this.@state.stack(source), lower, upper);
                    }
                    break;
                }
            case 'ObjectStack::ObjectStack::AddOnTop':
                final ArrayList<GDGameLayer> additions = new ArrayList<>();
                this.collect(this.p(2), additions);
                if (this.newestStackMember && additions.size() > 1) {
                    additions.subList(0, additions.size() - 1).clear();
                }
                final ArrayList<GDGameLayer> stack = this.@state.stack(layer);
                for (final GDGameLayer addition : additions) {
                    if (!stack.contains(addition)) {
                        stack.add(addition);
                    }
                }
                break;
            case 'ObjectStack::ObjectStack::Remove':
                final ArrayList<GDGameLayer> removals = new ArrayList<>();
                this.collect(this.p(2), removals);
                this.@state.stack(layer).removeAll(removals);
                break;
            case 'ObjectStack::ObjectStack::Clear':
                this.@state.stack(layer).clear();
                break;
            case 'ObjectStack::ObjectStack::Shuffle':
                {
                    final ArrayList<GDGameLayer> cards = this.@state.stack(layer);
                    for (int i = cards.size() - 1; i > 0; i--) {
                        final int otherIndex = ((int) (Math.random() * (i + 1)));
                        final GDGameLayer card = cards.get(i);
                        cards.set(i, cards.get(otherIndex));
                        cards.set(otherIndex, card);
                    }
                    break;
                }
            case 'ThreeDFlip::ThreeDFlip::Flip':
                layer.@gdObject.@scaleX = -layer.@gdObject.@scaleX;
                break;
            case 'ThreeDFlip::ThreeDFlip::FlipToSecond':
                this.@state.flip(layer, 'yes'.equals(this.p(2)) || 'true'.equals(this.p(2)));
                break;
            case 'ObjectSpawner::ObjectSpawner::SetSpawnerCapacity':
                final GDObjectSpawner owner = this.@state.spawner(layer);
                owner.@capacity = ((int) this.adjusted(owner.@capacity, 2));
                break;
            case 'ObjectSpawner::ObjectSpawner::SetSpawnPeriod':
                this.@state.spawner(layer).@period = Math.max(0, this.n(2));
                break;
            case 'ObjectSpawner::ObjectSpawner::SpawnObject':
                this.@state.spawner(layer).spawn(this.@state, layer, this.spawnTarget[0]);
                break;
            case 'FlipX':
                final boolean legacyFlip = 'yes'.equals(this.p(1)) || 'oui'.equals(this.p(1)) || Boolean.parseBoolean(this.p(1));
                layer.@gdObject.@scaleX = ((float) (Math.abs(layer.@gdObject.@scaleX) * (legacyFlip ? -1 : 1)));
                break;
            case 'FlippableCapability::FlippableBehavior::FlipX':
            case 'FlippableCapability::FlippableBehavior::FlipY':
                final boolean flip = 'yes'.equals(this.p(2)) || 'oui'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2));
                if (this.type.endsWith('FlipY')) {
                    layer.@gdObject.@scaleY = ((float) (Math.abs(layer.@gdObject.@scaleY) * (flip ? -1 : 1)));
                } else {
                    layer.@gdObject.@scaleX = ((float) (Math.abs(layer.@gdObject.@scaleX) * (flip ? -1 : 1)));
                }
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::ClearField':
                layer.@field.clear();
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::SetCellWidth':
                layer.@field.setCellSize(this.n(2), layer.@field.cellHeight());
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::SetCellHeight':
                layer.@field.setCellSize(layer.@field.cellWidth(), this.n(2));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::SetFillOutside':
                layer.@field.setFillOutside(this.copySetting(2));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::SetThreshold':
                layer.@field.setThreshold(this.n(2));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::MergeField':
                {
                    final ArrayList<GDGameLayer> fields = new ArrayList<>();
                    this.collect(this.p(2), fields);
                    final String operation = this.s(4);
                    for (final GDGameLayer field : fields) {
                        if (!field.isDestroyed()) {
                            layer.@field.merge(field.@field, operation);
                        }
                    }
                    break;
                }
            case 'MarchingSquares::MarchingSquaresBehavior::TransformField':
                layer.@field.transform(this.n(2), this.n(3));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::FloodFrom':
            case 'MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom':
                layer.@field.flood(this.n(2), this.n(3), this.n(4), this.n(5), this.p(6).isEmpty() ? 0 : this.n(6), this.type.endsWith('::UpsidedownFloodFrom'));
                break;
            case 'Territory::Territory::Initialize':
                layer.@field.initializeTerritory(19);
                break;
            case 'PathPainter::PathPainter::DrawPathOnField':
                {
                    if (!this.@state.@fieldPaths.containsKey(layer)) {
                        break;
                    }
                    final ArrayList<GDGameLayer> fields = new ArrayList<>();
                    this.collect(this.p(2), fields);
                    for (final GDGameLayer field : fields) {
                        if (!field.isDestroyed()) {
                            this.@state.@fieldPaths.get(layer).deposit(field.@field);
                        }
                    }
                    break;
                }
            case 'PathPainter::PathPainter::Abort':
            case 'PathPainter::PathPainter::Reset':
                {
                    if (!this.@state.@fieldPaths.containsKey(layer)) {
                        break;
                    }
                    final GDFieldPath path = this.@state.@fieldPaths.get(layer);
                    final double cursorX = this.number('CursorX()');
                    final double cursorY = this.number('CursorY()');
                    path.reset(this.type.endsWith('::Reset') && this.@state.pointerDown('Left'), cursorX, cursorY);
                    path.display(layer, cursorX, cursorY);
                    break;
                }
            case 'SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked':
                this.@state.setSwitch(layer, !this.@state.checked(layer));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::ClampField':
                layer.@field.clamp(this.n(2), this.n(3));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::SetGridValue':
                layer.@field.setGridValue(((int) this.n(2)), ((int) this.n(3)), this.n(4));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::AddHill':
                layer.@field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::AddLine':
                layer.@field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false);
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::AddDisk':
            case 'MarchingSquares::MarchingSquaresBehavior::MaskDisk':
                final double diskX = this.n(2);
                final double diskY = this.n(3);
                layer.@field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), this.type.endsWith('MaskDisk'), this.type.endsWith('AddDisk') && 'Addition'.equals(this.s(6)));
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::DrawField':
                layer.@field.draw();
                break;
            case 'MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes':
                layer.@field.updateHitboxes();
                break;
            case 'SnapToGrid::SnapObjectToVirtualGrid':
                {
                    final double cellWidth = this.n(2);
                    final double cellHeight = this.n(3);
                    if (cellWidth <= 0 || cellHeight <= 0) {
                        break;
                    }
                    final double offsetX = this.n(4);
                    final double offsetY = this.n(5);
                    final int x = ((int) Math.round(cellWidth * Math.floor((layer.@gdObject.X() - offsetX) / cellWidth + 0.5d) + offsetX));
                    final int y = ((int) Math.round(cellHeight * Math.floor((layer.@gdObject.Y() - offsetY) / cellHeight + 0.5d) + offsetY));
                    layer.setPosition(x, y, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case 'PrimitiveDrawing::OutlineOpacity':
                if (layer.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                    final GDPrimitiveDrawing outline = ((GDPrimitiveDrawing) layer.@primitiveDrawing);
                    outline.@outlineOpacity = Math.max(0, Math.min(255, ((int) this.adjusted(outline.@outlineOpacity, 1))));
                }
                break;
            case 'PrimitiveDrawing::OutlineSize':
                if (this.drawingStyle && layer.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                    final GDPrimitiveDrawing outlines = ((GDPrimitiveDrawing) layer.@primitiveDrawing);
                    outlines.@outlineSize = Math.max(0, ((int) this.adjusted(outlines.@outlineSize, 1)));
                    break;
                }
                layer.control().@thickness = Math.max(0, ((int) Math.round(this.adjusted(layer.control().@thickness, 1))));
                break;
            case 'PrimitiveDrawing::Rectangle':
                if (this.drawingStyle && layer.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                    final GDPrimitiveDrawing rectangles = ((GDPrimitiveDrawing) layer.@primitiveDrawing);
                    final int ox = rectangles.@absolute ? layer.getXP() : 0;
                    final int oy = rectangles.@absolute ? layer.getYP() : 0;
                    rectangles.rectangle(((int) this.n(1)) - ox, ((int) this.n(2)) - oy, ((int) this.n(3)) - ox, ((int) this.n(4)) - oy);
                    break;
                }
                this.@state.addViewControl(layer);
                final boolean absolute = layer.@primitiveDrawing instanceof GDPrimitiveDrawing && (((GDPrimitiveDrawing) layer.@primitiveDrawing)).@absolute;
                final int shiftX = absolute ? layer.getXP() : 0;
                final int shiftY = absolute ? layer.getYP() : 0;
                layer.control().rectangle(((int) this.n(1)) - shiftX, ((int) this.n(2)) - shiftY, ((int) this.n(3)) - shiftX, ((int) this.n(4)) - shiftY, layer.control().@outline);
                break;
            case 'PrimitiveDrawing::FillOpacity':
                if (layer.@field !== GDMarchingField.EMPTY) {
                    layer.@field.setFillOpacity(((int) this.adjusted(layer.@field.fillOpacity(), 1)));
                }
                if (layer.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                    final GDPrimitiveDrawing painter = ((GDPrimitiveDrawing) layer.@primitiveDrawing);
                    painter.@fillOpacity = Math.max(0, Math.min(255, ((int) this.adjusted(painter.@fillOpacity, 1))));
                }
                break;
            case 'PrimitiveDrawing::OutlineColor':
            case 'PrimitiveDrawing::FillColor':
            case 'PrimitiveDrawing::LineV2':
            case 'PrimitiveDrawing::Line':
            case 'PrimitiveDrawing::Circle':
                if (layer.@field !== GDMarchingField.EMPTY && this.type.equals('PrimitiveDrawing::FillColor')) {
                    layer.@field.setFillColor(GDRichText.rgb(this.s(1)));
                    break;
                }
                if (layer.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                    final GDPrimitiveDrawing drawing = ((GDPrimitiveDrawing) layer.@primitiveDrawing);
                    if (this.type.endsWith('Color')) {
                        final String rgb = this.s(1);
                        drawing.color(this.type.endsWith('FillColor'), ';;'.equals(rgb) ? 0 : GDRichText.rgb(rgb));
                    } else {
                        final int originX = drawing.@absolute ? layer.getXP() : 0;
                        final int originY = drawing.@absolute ? layer.getYP() : 0;
                        final boolean circle = this.type.endsWith('Circle');
                        drawing.draw(circle, ((int) Math.round(this.n(1))) - originX, ((int) Math.round(this.n(2))) - originY, circle ? 0 : ((int) Math.round(this.n(3))) - originX, circle ? 0 : ((int) Math.round(this.n(4))) - originY, ((int) Math.round(this.n(circle ? 3 : 5))));
                    }
                }
                break;
            case 'Physics2::AddDistanceJoint':
            case 'Physics2::AddRevoluteJointBetweenTwoBodies':
            case 'Physics2::AddPrismaticJoint':
            case 'Physics2::AddPulleyJoint':
            case 'Physics2::AddGearJoint':
            case 'Physics2::AddWheelJoint':
            case 'Physics2::AddWeldJoint':
            case 'Physics2::AddRopeJoint':
            case 'Physics2::AddFrictionJoint':
            case 'Physics2::AddMotorJoint':
                final int jointId;
                if ('Physics2::AddGearJoint'.equals(this.type)) {
                    jointId = this.@state.physics().gear(this);
                } else {
                    final ArrayList<GDGameLayer> partners = new ArrayList<>();
                    this.collect(this.p('Physics2::AddMotorJoint'.equals(this.type) ? 2 : 4), partners);
                    if (partners.isEmpty()) {
                        break;
                    }
                    jointId = this.@state.physics().connect(this.type, layer, this.sourceLayer(partners), this);
                }
                final String output = this.p(this.parameters.length - 1);
                if (jointId > 0 && !output.isEmpty()) {
                    this.@variables.set(this.@scene, output, jointId);
                }
                break;
            case 'Physics2::AddMouseJoint':
                final int handle = this.@state.physics().mouse(layer, this.n(2), this.n(3), this.p(4).isEmpty() ? 500 : this.n(4), this.p(5).isEmpty() ? 10 : this.n(5), this.p(6).isEmpty() ? 1 : this.n(6));
                if (!this.p(7).isEmpty()) {
                    this.@variables.set(this.@scene, this.p(7), handle);
                }
                break;
            case 'Physics2::AddRevoluteJoint':
                if (!this.@state.physics().ready()) {
                    this.@state.afterSeconds(0, new Runnable() {
                    @Override
                    public void run() {
                        try {
                            GDInstruction.this.execute();
                        } catch (final Exception error) {
                            throw new IllegalStateException(error);
                        }
                    }

                });
                    break;
                }
                final int joint = this.@state.physics().pivot(layer, this.n(2), this.n(3), 'yes'.equals(this.p(4)), this.n(5), this.n(6), this.n(7), 'yes'.equals(this.p(8)), this.n(9), this.n(10));
                if (!this.p(11).isEmpty()) {
                    this.@variables.set(this.@scene, this.p(11), joint);
                }
                break;
            case 'Physics2::SetFixedRotation':
                this.@state.physics().fixedRotation(layer, 'yes'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
            case 'Physics2::SetDynamic':
                this.@state.physics().dynamic(layer);
                break;
            case 'Physics2::SetStatic':
                this.@state.physics().stationaryMode(layer);
                break;
            case 'Physics2::LinearVelocityX':
            case 'Physics2::LinearVelocityY':
                final GDPhysicsWorld physics = this.@state.physics();
                final boolean velocityX = this.type.endsWith('X');
                final double v = this.speedValue(physics.velocity(layer, velocityX), 2);
                physics.velocity(layer, velocityX ? v : physics.velocity(layer, true), velocityX ? physics.velocity(layer, false) : v);
                break;
            case 'Physics2::LinearVelocityAngle':
                final double radians = Math.toRadians(this.n(2));
                final double velocity = this.n(3);
                this.@state.physics().velocity(layer, velocity * Math.cos(radians), velocity * Math.sin(radians));
                break;
            case 'Physics2::LinearDamping':
                this.@state.physics().damping(layer, this.speedValue(this.@state.physics().damping(layer), 2));
                break;
            case 'Physics2::ApplyForce':
                this.@state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
            case 'Physics2::ApplyPolarImpulse':
            case 'Physics2::ApplyPolarForce':
                final double forceAngleRadians = Math.toRadians(this.n(2));
                final double magnitude = this.n(3);
                if (this.type.equals('Physics2::ApplyPolarImpulse')) {
                    this.@state.physics().impulseAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                } else {
                    this.@state.physics().forceAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                }
                break;
            case 'Physics2::ApplyTorque':
                this.@state.physics().torque(layer, this.n(2));
                break;
            case 'Physics2::ApplyImpulse':
                this.@state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
            case 'Physics2::ApplyImpulseTowardPosition':
                this.@state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
            case 'Physics2::ApplyForceTowardPosition':
                this.@state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
            case 'ActivateBehavior':
                final boolean enabled = 'yes'.equals(this.p(2)) || 'oui'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2));
                if ('PlatformerObject'.equals(this.p(1))) {
                    this.@state.@platforms.active(layer, enabled);
                } else {
                    this.@state.enableBehavior(layer, this.p(1), enabled);
                }
                break;
            case 'PanelSpriteButton::PanelSpriteButton::Activate':
                this.@state.enableBehavior(layer, 'ButtonFSM', 'yes'.equals(this.p(1)) || 'oui'.equals(this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
            case 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl':
                this.@state.enableBehavior(layer, 'Joystick', 'yes'.equals(this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
            case 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress':
                if (layer.@gdObject instanceof SoftJoystickInterface && this.@state.startedTouches() > 0) {
                    final int id = this.@state.startedId(0);
                    (((SoftJoystickInterface) layer.@gdObject)).setId(id);
                    layer.setPosition(this.@state.touchCoordinate(id, true) - Math.divideExact(layer.@gdObject.@width, 2), this.@state.touchCoordinate(id, false) - Math.divideExact(layer.@gdObject.@height, 2), layer.getZP());
                    layer.updateGDObject(0);
                    this.@state.enableBehavior(layer, 'Joystick', true);
                }
                break;
            case 'TileMap::SetAnimationSpeedScale':
                layer.@tiledScene.@speed = this.adjusted(layer.@tiledScene.@speed, 1);
                break;
            case 'TileMap::SetDisplayMode':
                layer.@tiledScene.@mode = this.s(1);
                break;
            case 'TileMap::SetLayerIndex':
                layer.@tiledScene.@index = ((int) this.adjusted(layer.@tiledScene.@index, 1));
                break;
            case 'TileMap::SetTilemapJsonFile':
                layer.@tiledScene.@file = this.p(1);
                break;
            case 'TopDownMovementBehavior::IgnoreDefaultControls':
                this.@state.@topDown.ignoreDefaultControls(layer, 'yes'.equals(this.p(2)) || 'true'.equalsIgnoreCase(this.p(2)));
                break;
            case 'TopDownMovementBehavior::MaxSpeed':
            case 'TopDownMovementBehavior::Deceleration':
                final boolean speedSetting = this.type.endsWith('::MaxSpeed');
                final double motionSetting = this.@state.@topDown.setting(layer, speedSetting, this.initialMotionSetting);
                this.@state.@topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2));
                break;
            case 'TopDownMovementBehavior::SimulateLeftKey':
                this.@state.@topDown.control(layer, 'Left');
                break;
            case 'TopDownMovementBehavior::SimulateRightKey':
                this.@state.@topDown.control(layer, 'Right');
                break;
            case 'TopDownMovementBehavior::SimulateUpKey':
                this.@state.@topDown.control(layer, 'Up');
                break;
            case 'TopDownMovementBehavior::SimulateDownKey':
                this.@state.@topDown.control(layer, 'Down');
                break;
            case 'TopDownMovementBehavior::SimulateControl':
                this.@state.@topDown.control(layer, this.s(2));
                break;
            case 'AdvancedJump::HorizontalDash::SimulateDashKey':
                if (this.@state.enabled(layer, this.p(1))) {
                    this.@state.@platforms.dash(layer);
                }
                break;
            case 'AdvancedJump::DiveDash::SimulateDiveKey':
                if (this.@state.enabled(layer, this.p(1))) {
                    this.@state.@platforms.dive(layer);
                }
                break;
            case 'HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey':
                this.@state.@hedgehog.control(layer, 'Left');
                break;
            case 'HedgehogPlatformer::HedgehogCharacter::SimulateRightKey':
                this.@state.@hedgehog.control(layer, 'Right');
                break;
            case 'HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey':
            case 'HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey':
                this.@state.@hedgehog.control(layer, 'Jump');
                break;
            case 'PlatformBehavior::SimulateLeftKey':
                this.@state.@platforms.control(layer, 'Left');
                break;
            case 'PlatformBehavior::SimulateRightKey':
                this.@state.@platforms.control(layer, 'Right');
                break;
            case 'PlatformBehavior::SimulateUpKey':
                this.@state.@platforms.control(layer, 'Up');
                break;
            case 'PlatformBehavior::SimulateDownKey':
                this.@state.@platforms.control(layer, 'Down');
                break;
            case 'PlatformBehavior::SimulateLadderKey':
                this.@state.@platforms.control(layer, 'Ladder');
                break;
            case 'PlatformBehavior::SimulateJumpKey':
                this.@state.@platforms.control(layer, 'Jump');
                break;
            case 'Tween::StopTween':
                this.@state.@tweens.stop(layer, this.s(2), 'yes'.equals(this.p(3)) || Boolean.parseBoolean(this.p(3)));
                break;
            case 'Tween::TweenBehavior::AddObjectVariableTween3':
                this.@state.@tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.@variables, this.n(4), this.s(5), this.@state.sceneTime(), ((long) (1000 * this.n(6))), 'yes'.equals(this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
            case 'Tween::TweenBehavior::AddObjectOpacityTween3':
                this.@state.@tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.@state.sceneTime(), ((long) (1000 * this.n(6))), 'yes'.equals(this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
            case 'Tween::TweenBehavior::AddObjectOpacityTween2':
            case 'Tween::AddObjectOpacityTween':
                this.@state.@tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.@state.sceneTime(), ((long) (this.n(5) * (this.type.endsWith('Tween2') ? 1000 : 1))), 'yes'.equals(this.p(6)) || 'oui'.equals(this.p(6)) || Boolean.parseBoolean(this.p(6)));
                break;
            case 'Tween::TweenBehavior::AddObjectScaleTween2':
            case 'Tween::AddObjectScaleTween':
                this.@state.@tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.@state.sceneTime(), Math.round(this.n(6) * (this.type.endsWith('Tween2') ? 1000 : 1)), 'yes'.equals(this.p(7)) || 'oui'.equals(this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
            case 'Tween::AddObjectAngleTween':
                this.@state.@tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.@state.sceneTime(), ((long) this.n(5)), 'yes'.equals(this.p(6)) || 'oui'.equals(this.p(6)));
                break;
            case 'Tween::TweenBehavior::AddObjectPositionTween2':
            case 'Tween::AddObjectPositionTween':
                this.@state.@tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.@state.sceneTime(), ((long) (this.n(6) * (this.type.endsWith('Tween2') ? 1000 : 1))), 'yes'.equals(this.p(7)) || 'oui'.equals(this.p(7)));
                break;
            case 'Tween::TweenBehavior::AddObjectPositionXTween2':
            case 'Tween::TweenBehavior::AddObjectPositionYTween2':
                this.@state.@tweens.start(layer, this.s(2), this.type.endsWith('XTween2'), this.n(3), this.s(4), this.@state.sceneTime(), ((long) (this.n(5) * 1000)), 'yes'.equals(this.p(6)) || 'oui'.equals(this.p(6)) || Boolean.parseBoolean(this.p(6)));
                break;
            case 'Tween::AddObjectPositionXTween':
            case 'Tween::AddObjectPositionYTween':
                this.@state.@tweens.start(layer, this.s(2), this.type.endsWith('XTween'), this.n(3), this.s(4), this.@state.sceneTime(), ((long) this.n(5)), 'yes'.equals(this.p(6)) || 'oui'.equals(this.p(6)));
                break;
            case 'SetCenter':
            case 'SetCenterX':
            case 'SetCenterY':
                final int x = this.type.equals('SetCenterY') ? layer.getXP() : this.centerPosition(layer.getXP(), layer.@gdObject.@width, 1);
                final int y = this.type.equals('SetCenterX') ? layer.getYP() : this.centerPosition(layer.getYP(), layer.@gdObject.@height, this.type.equals('SetCenter') ? 3 : 1);
                layer.setPosition(x, y, layer.getZP());
                layer.updateGDObject(0);
                break;
            case 'PlatformBehavior::MaxSpeed':
                this.@state.@platforms.setMaximumSpeed(layer, this.speedValue(this.@state.@platforms.maximumSpeed(layer), 2));
                break;
            case 'SpineObject::SpineObject::SetAnimation':
                // GDevelop's numeric Spine Animation action sets the transition length in seconds.
                final float duration = ((float) this.adjusted(layer.@gdObject.@animationMixingDuration, 1));
                if (Float.isFinite(duration)) {
                    layer.@gdObject.@animationMixingDuration = Math.max(0f, duration);
                }
                break;
            case 'ChangeAnimationSpeedScale':
            case 'AnimatableCapability::AnimatableBehavior::SetSpeedScale':
                layer.@gdObject.@timeScale = ((float) this.speedValue(layer.@gdObject.@timeScale, 'ChangeAnimationSpeedScale'.equals(this.type) ? 1 : 2));
                break;
            case 'Show':
            case 'Hide':
                layer.setVisible(this.type.equals('Show'));
                break;
            case 'PauseAnimation':
            case 'AnimatableCapability::AnimatableBehavior::PauseAnimation':
                layer.pauseAnimation();
                break;
            case 'PlayAnimation':
            case 'AnimatableCapability::AnimatableBehavior::PlayAnimation':
                layer.@animationPaused = false;
                break;
            case 'ChangeSprite':
                layer.changeFrame(((int) this.n(2)));
                break;
            case 'ChangeAnimation':
            case 'AnimatableCapability::AnimatableBehavior::SetIndex':
                final int animationOperand = 'ChangeAnimation'.equals(this.type) ? 2 : 3;
                if ('='.equals(this.p(animationOperand - 1)) && this.p(animationOperand).startsWith('\"')) {
                    if (layer.@gdObject.setAnimation(layer.@gdObject.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation();
                    }
                    break;
                }
                final int oldAnimation = layer.@gdObject.@animation;
                final int change = ((int) this.n(animationOperand));
                int nextAnimation;
                switch (this.p(animationOperand - 1)) {
                    case '+':
                        nextAnimation = oldAnimation + change;
                        break;
                    case '-':
                        nextAnimation = oldAnimation - change;
                        break;
                    case '*':
                        nextAnimation = oldAnimation * change;
                        break;
                    case '/':
                        if (change == 0) {
                            return;
                        }
                        nextAnimation = Math.divideExact(oldAnimation, change);
                        break;
                    default:
                        nextAnimation = change;
                }
                if (layer.@gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation();
                }
                break;
            case 'AnimatableCapability::AnimatableBehavior::SetName':
            case 'SetAnimationName':
                final int nameIndex = this.type.equals('SetAnimationName') ? 1 : 3;
                if (layer.@gdObject.setAnimation(layer.@gdObject.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation();
                }
                break;
            case 'TextContainerCapability::TextContainerBehavior::SetValue':
                layer.setText(this.s(3));
                break;
            case 'TextInput::TextInputObject::Focus':
                GDTextInputFocus.getInstance().focus(layer);
                break;
            case 'TextInput::TextInputObject::SetText':
            case 'TextObject::String':
                layer.setText('+'.equals(this.p(1)) ? layer.Text() + this.s(2) : this.s(2));
                break;
            case 'PlatformBehavior::JumpSpeed':
                this.@state.@platforms.jumpSpeed(layer, this.adjusted(this.@state.@platforms.jumpSpeed(layer), 2));
                break;
            case 'PlatformBehavior::Gravity':
                this.@state.@platforms.gravity(layer, this.adjusted(this.@state.@platforms.gravity(layer), 2));
                break;
            case 'PlatformBehavior::MaxFallingSpeed':
                this.@state.@platforms.maxFall(layer, this.adjusted(this.@state.@platforms.maxFall(layer), 2));
                break;
            case 'PlatformBehavior::JumpSustainTime':
                this.@state.@platforms.sustain(layer, this.adjusted(this.@state.@platforms.sustain(layer), 2));
                break;
            case 'PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight':
                this.@state.@platforms.jumpHeight(layer, this.n(2));
                break;
            case 'PlatformerTrajectory::PlatformerEvaluator::DrawJump':
                {
                    final ArrayList<GDGameLayer> jumpPainters = new ArrayList<>();
                    this.collect(this.p(2), jumpPainters);
                    for (final GDGameLayer jumpPainter : jumpPainters) {
                        if (jumpPainter.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                            this.@state.@platforms.drawJump(layer, ((GDPrimitiveDrawing) jumpPainter.@primitiveDrawing));
                        }
                    }
                    break;
                }
            case 'PrimitiveDrawing::Drawer::ClearShapes':
                if (layer.@primitiveDrawing instanceof GDPrimitiveDrawing) {
                    (((GDPrimitiveDrawing) layer.@primitiveDrawing)).clearShapes();
                }
                break;
            case 'PlatformBehavior::SetCanJump':
                this.@state.@platforms.allowJump(layer);
                break;
            case 'PlatformBehavior::SimulateControl':
                this.@state.@platforms.control(layer, this.s(2));
                break;
            case 'ChangeLayer':
                {
                    final String destination = this.s(1);
                    final GDObject anyType = layer.@gdObject;
                    if (destination.equals(anyType.@gdLayerName)) {
                        break;
                    }
                    final int offset = this.@state.layerDepthOffset(destination);
                    anyType.@gdLayerName = destination;
                    // Keep the event-visible Z when crossing an upper layer boundary.
                    if (offset > 200 || anyType.@placementDepthBase > 200) {
                        final int logical = anyType.@zOrder - anyType.@placementDepthBase;
                        anyType.@placementDepthBase = offset;
                        anyType.@zOrder = logical + offset;
                        if (layer.getZP() != anyType.@zOrder) {
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.@zOrder);
                            this.@state.updateDepth(layer);
                        }
                    }
                    break;
                }
            case 'SetXY':
            case 'MettreXY':
                if ('+'.equals(this.p(1)) && '+'.equals(this.p(3))) {
                    this.@state.@eventForces.moveBy(layer, this.n(2), this.n(4), this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                    break;
                }
                final int nextX = ((int) (this.n(2) * ('*'.equals(this.p(1)) ? layer.@gdObject.X() : 1)));
                final int nextY = ((int) (this.n(4) * ('*'.equals(this.p(3)) ? layer.@gdObject.Y() : 1)));
                layer.@gdObject.setX(nextX);
                layer.@gdObject.setY(nextY);
                layer.updatePosition();
                break;
            case 'SetX':
            case 'SetY':
            case 'MettreX':
            case 'MettreY':
                final boolean horizontal = this.type.equals('MettreX') || this.type.equals('SetX');
                final int current = horizontal ? layer.@gdObject.X() : layer.@gdObject.Y();
                final double operand = this.n(2);
                int result;
                switch (this.p(1)) {
                    case '=':
                    case '':
                        result = ((int) operand);
                        break;
                    case '+':
                        result = ((int) (current + operand));
                        break;
                    case '-':
                        result = ((int) (current - operand));
                        break;
                    case '*':
                        result = ((int) (current * operand));
                        break;
                    case '/':
                        if (operand == 0) {
                            return;
                        }
                        result = ((int) (current / operand));
                        break;
                    default:
                        throw new IllegalArgumentException(this.p(1));
                }
                if (horizontal) {
                    layer.@gdObject.setX(result);
                } else {
                    layer.@gdObject.setY(result);
                }
                layer.updatePosition();
                break;
            case 'VideoAction::Play':
                layer.@gdObject.@video.play();
                break;
            case 'VideoAction::Pause':
                layer.@gdObject.@video.pause();
                break;
            case 'VideoAction::Mute':
                layer.@gdObject.@video.mute('yes'.equalsIgnoreCase(this.p(1)) || 'true'.equalsIgnoreCase(this.p(1)));
                break;
            case 'VideoAction::Loop':
                layer.@gdObject.@video.loop('yes'.equalsIgnoreCase(this.p(1)) || 'true'.equalsIgnoreCase(this.p(1)));
                break;
            case 'VideoAction::SetVolume':
                layer.@gdObject.@video.volume(this.adjusted(layer.@gdObject.@video.volume(), 1));
                break;
            case 'VideoAction::SetTime':
                layer.@gdObject.@video.seek(this.adjusted(layer.@gdObject.@video.time(), 1));
                break;
            case 'ModVarObjet':
            case 'SetNumberObjectVariable':
                final String field = this.p(1).contains('[') ? this.structurePath(this.p(1)) : this.p(1);
                final double number = this.n(3);
                final double priorNumber = '='.equals(this.p(2)) || !this.@variables.has(layer.@gdObject, field) ? 0 : (((Number) this.@variables.get(layer.@gdObject, field))).doubleValue();
                double updated;
                switch (this.p(2)) {
                    case '+':
                        updated = priorNumber + number;
                        break;
                    case '-':
                        updated = priorNumber - number;
                        break;
                    case '*':
                        updated = priorNumber * number;
                        break;
                    case '/':
                        if (number == 0) {
                            return;
                        }
                        updated = priorNumber / number;
                        break;
                    default:
                        updated = number;
                }
                this.@variables.set(layer.@gdObject, field, updated);
                break;
            case 'Bounce::Bounce::BounceOff':
            case 'Bounce::Bounce::BounceOffHorizontally':
            case 'Bounce::Bounce::BounceOffVertically':
                this.bounce(layer);
                break;
            case 'PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue':
                layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1));
                break;
            case 'PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue':
                if (layer.@viewControl.isMeter()) {
                    layer.control().setValue(this.adjusted(layer.control().value(), 1));
                    break;
                }
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
            case 'ResourceBar::ResourceBar::SetValue':
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
            case 'AbilityBar::AbilityBar::AddAbility':
                layer.@abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), ((int) this.n(6)));
                break;
            case 'AbilityBar::AbilityBar::SetLocked':
                layer.@abilities.lock(this.s(1), 'yes'.equals(this.p(2)) || 'oui'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
            case 'AbilityBar::AbilityBar::SetHighlighted':
                layer.@abilities.highlight(this.s(1), 'yes'.equals(this.p(2)) || 'oui'.equals(this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
            case 'AbilityBar::AbilityBar::ResetAllCooldowns':
                layer.@abilities.reset();
                break;
            case 'ScoreCounter::ScoreCounter::SetScore':
                layer.setScore(this.adjusted(layer.score(), 1));
                break;
            case 'PanelSpriteButton::PanelSpriteButton::SetLabelText':
                if (layer.@gdObject.setAnimation(layer.@gdObject.getAnimation(this.s(1)))) {
                    layer.resetAnimation();
                }
                break;
            case 'TextObject::Text::SetFontSize':
                layer.textStyle().@fontPixels = this.adjusted(layer.textStyle().@fontPixels, 1);
                layer.textStyle().refreshDimensions();
                break;
            case 'TextObject::Scale':
                layer.textStyle().@fontScale = Math.abs(this.adjusted(layer.textStyle().@fontScale, 1));
                layer.textStyle().refreshDimensions();
                break;
            case 'TextObject::WrappingWidth':
                layer.textStyle().@naturalWrap = this.adjusted(layer.textStyle().@naturalWrap, 1);
                layer.textStyle().refreshDimensions();
                break;
            case 'BBText::SetWrappingWidth':
                layer.textStyle().@wrap = Math.max(0, ((int) this.adjusted(layer.textStyle().@wrap, 1)));
                break;
            case 'BBText::SetColor':
                layer.textStyle().@color = GDRichText.rgb(this.s(1));
                break;
            case 'OrbitingObjects::OrbitingObjectEmitter::SetRadiusX':
            case 'OrbitingObjects::OrbitingObjectEmitter::SetRadiusY':
            case 'OrbitingObjects::OrbitingObjectEmitter::SetQuantity':
            case 'OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed':
            case 'OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed':
            case 'OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects':
                this.orbit(layer);
                break;
            case 'ScalableCapability::ScalableBehavior::SetY':
            case 'ChangeScaleHeight':
                layer.@gdObject.@scaleY = ((float) Math.max(0, this.adjusted(layer.@gdObject.@scaleY, this.type.equals('ChangeScaleHeight') ? 1 : 2)));
                layer.setScalable();
                layer.updateGDObject(0);
                layer.updateSize();
                break;
            case 'ScalableCapability::ScalableBehavior::SetX':
            case 'ChangeScaleWidth':
                layer.setScaleWidth(((float) Math.max(0, this.adjusted(layer.@gdObject.@scaleX, this.type.equals('ChangeScaleWidth') ? 1 : 2))));
                break;
            case 'ChangeScale':
                final float scaleValue = ((float) this.n(2));
                layer.@gdObject.@scaleX = scaleValue;
                layer.@gdObject.@scaleY = scaleValue;
                layer.updateSize();
                break;
            case 'LevelSelector::LevelSelector::SetUnlockedLevelCount':
                layer.@selector.@unlocked = ((int) this.adjusted(layer.@selector.@unlocked, 1));
                break;
            case 'LevelSelector::LevelSelector::SetStarsFromArray':
                final String starPath = this.structurePath(this.p(1));
                final Object stars = this.@variables.get(this.owner(starPath), starPath);
                if (stars instanceof Object[]) {
                    layer.@selector.setStars(((Object[]) stars));
                }
                break;
            case 'LevelSelector::LevelSelector::GoToPageOfLevel':
                layer.@selector.goToLevel(((int) this.n(1)));
                break;
            case 'SetZOrder':
            case 'ChangePlan':
                final double operandZ = this.n(2);
                layer.@gdObject.@zOrder = ((int) ('+'.equals(this.p(1)) ? layer.@gdObject.@zOrder + operandZ : '-'.equals(this.p(1)) ? layer.@gdObject.@zOrder - operandZ : operandZ));
                if ('='.equals(this.p(1))) {
                    layer.@gdObject.@zOrder += layer.@gdObject.@placementDepthBase;
                }
                if (layer.getZP() != layer.@gdObject.@zOrder) {
                    layer.moveDXYZ(0, 0, layer.@gdObject.@zOrder - layer.getZP());
                    this.@state.updateDepth(layer);
                }
                break;
            case 'Health::Health::Hit':
                final Object[] hitArgs = new Object[] {this.healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4)};
                this.behaviorExpressions.get(this.type).processExtensionParams(hitArgs, new int[6], new long[6], new float[6]);
                break;
            case 'Health::Health::SetHealth':
                final Object[] healthArgs = new Object[] {'', layer, this.p(1), this.n(2)};
                this.behaviorExpressions.get(this.type).processExtensionParams(healthArgs, new int[4], new long[4], new float[4]);
                break;
            case 'Turret::Turret::MoveClockwise':
                layer.@gdObject.turret(this.p(1)).moveClockwise();
                break;
            case 'Turret::Turret::MoveCounterClockwise':
                layer.@gdObject.turret(this.p(1)).moveCounterClockwise();
                break;
            case 'Turret::Turret::MoveToward':
                layer.@gdObject.turret(this.p(1)).moveToward(layer.@gdObject, this.n(2), this.n(3), this.n(4));
                break;
            case 'Turret::Turret::SetAimingAngleToward':
                layer.@gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3));
                break;
            case 'Turret::Turret::SetAimingAngle':
                layer.@gdObject.turret(this.p(1)).aim(layer, this.n(2));
                break;
            case 'PutAroundObject':
                {
                    final ArrayList<GDGameLayer> centers = new ArrayList<>();
                    this.collect(this.p(1), centers);
                    if (centers.isEmpty()) {
                        break;
                    }
                    final GDObject pivot = this.sourceLayer(centers).@gdObject;
                    final double radius = this.n(2);
                    final double bearing = Math.toRadians(this.n(3));
                    layer.setPosition(((int) Math.round(pivot.CenterX() + radius * Math.cos(bearing))) - Math.divideExact(layer.@gdObject.@width, 2), ((int) Math.round(pivot.CenterY() + radius * Math.sin(bearing))) - Math.divideExact(layer.@gdObject.@height, 2), layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case 'PutAroundPosition':
                {
                    final double radius = this.n(3);
                    final double bearing = Math.toRadians(this.n(4));
                    layer.setPosition(((int) Math.round(this.n(1) + radius * Math.cos(bearing))) - Math.divideExact(layer.@gdObject.@width, 2), ((int) Math.round(this.n(2) + radius * Math.sin(bearing))) - Math.divideExact(layer.@gdObject.@height, 2), layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case 'MagneticEffect::MagneticEffect::StopAttraction':
                this.@state.@attracted.remove(layer);
                break;
            case 'MagneticEffect::MagneticEffect::Attraction':
                final ArrayList<GDGameLayer> magnets = new ArrayList<>();
                this.collect(this.p(2), magnets);
                if (magnets.isEmpty()) {
                    break;
                }
                final GDGameLayer magnet = this.sourceLayer(magnets);
                final double magneticX = magnet.@gdObject.CenterX() - layer.@gdObject.CenterX();
                final double magneticY = magnet.@gdObject.CenterY() - layer.@gdObject.CenterY();
                final double separation = Math.hypot(magneticX, magneticY);
                if (separation < this.n(3)) {
                    this.@state.@attracted.put(layer, Boolean.TRUE);
                }
                if (this.@state.@attracted.containsKey(layer)) {
                    if (separation == 0 || GDInstruction.intersects(layer, magnet)) {
                        this.@state.@eventForces.stop(layer);
                    } else {
                        final double speed = this.n(4);
                        if (Double.isFinite(speed)) {
                            this.@state.@eventForces.impulse(layer, Math.toDegrees(Math.atan2(magneticY, magneticX)), speed, this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                        }
                    }
                    if (!'yes'.equals(this.p(5)) && !Boolean.parseBoolean(this.p(5)) && separation >= this.n(3)) {
                        this.@state.@attracted.remove(layer);
                    }
                }
                break;
            case 'RectangleMovement::RectangleMovement::ToogleClockwise':
                layer.@rectanglePath.toggle();
                break;
            case 'RectangleMovement::RectangleMovement::TeleportToCorner':
                layer.@rectanglePath.corner(this.s(2));
                break;
            case 'RectangleMovement::RectangleMovement::SetLeft':
            case 'RectangleMovement::RectangleMovement::SetRight':
            case 'RectangleMovement::RectangleMovement::SetTop':
            case 'RectangleMovement::RectangleMovement::SetBottom':
            case 'RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration':
            case 'RectangleMovement::RectangleMovement::SetVerticalEdgeDuration':
                layer.@rectanglePath.set(this.type.substring(this.type.lastIndexOf(((int) (':' as char))) + 1), this.n(2));
                break;
            case 'CurvedMovement::SpeedPathMovement::SetPath':
                this.@state.@curves.assign(layer, this.s(2), 'yes'.equals(this.p(4)) || 'true'.equals(this.p(4)));
                break;
            case 'CurvedMovement::SpeedPathMovement::SetPositionOnPath':
                this.@state.@curves.position(layer, this.n(3));
                break;
            case 'CurvedMovement::SpeedPathMovement::AccelarateAt':
                this.@state.@curves.accelerate(layer, this.n(2), this.n(3));
                break;
            case 'TourneVers':
            case 'AddForceTowardObject':
            case 'AddForceVers':
                final ArrayList<GDGameLayer> destinations = new ArrayList<>();
                this.collect(this.p(1), destinations);
                if (destinations.isEmpty()) {
                    break;
                }
                final GDObject target = destinations.get(0).@gdObject;
                final double heading = Math.toDegrees(Math.atan2(target.CenterY() - layer.@gdObject.CenterY(), target.CenterX() - layer.@gdObject.CenterX()));
                if ('TourneVers'.equals(this.type)) {
                    if (target.CenterX() != layer.@gdObject.CenterX() || target.CenterY() != layer.@gdObject.CenterY()) {
                        layer.@gdObject.setAngle(((short) Math.round(heading)), layer);
                    }
                    break;
                }
                if (this.n(3) == 0) {
                    this.@state.@eventForces.impulse(layer, heading, this.n(2), this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                } else if (this.type.equals('AddForceTowardObject') && '1'.equals(this.p(3))) {
                    this.@state.@eventForces.add(layer, heading, this.n(2));
                } else {
                    layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3));
                }
                break;
            case 'AddForceAL':
                if ((this.accumulatedForce || this.createdOrbitTarget || this.p(2).contains('.Value(')) && this.n(3) != 0) {
                    this.@state.@eventForces.add(layer, this.n(1), this.n(2));
                } else if (this.n(3) == 0 && !this.p(1).contains('LinearVelocityAngle(')) {
                    this.@state.@eventForces.impulse(layer, this.n(1), this.n(2), this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                } else {
                    layer.AddForceUsingPolarCoordinates(this.p(1).contains('LinearVelocityAngle(') ? layer.linearVelocityAngle() : this.n(1), this.n(2), this.n(3));
                }
                break;
            case 'AddForceXY':
                final double forceX = this.n(1);
                final double forceY = this.n(2);
                if ('1'.equals(this.p(3))) {
                    this.@state.@eventForces.setVelocity(layer, forceX, forceY);
                } else {
                    this.@state.@eventForces.impulseXY(layer, forceX, forceY, this.@util.@globalsGameTickTimeDelayHelper.@timeDelta, this.@state.frameIndex());
                }
                break;
            case 'Delete':
                if (this.unlinkOnDelete) {
                    GDInstruction.unlinkAll(layer);
                }
                this.@state.forgetStroke(layer);
                this.@state.@flock.remove(layer);
                layer.setDestroyed(true);
                break;
            case 'PauseObjectTimer':
            case 'UnPauseObjectTimer':
                this.@state.pauseObjectTimer(layer, this.s(1), 'PauseObjectTimer'.equals(this.type));
                break;
            case 'RemoveObjectTimer':
                this.@state.removeObjectTimer(layer, this.s(1));
                break;
            case 'ResetObjectTimer':
                this.@state.resetObjectTimer(layer, this.s(1));
                break;
            case 'DrawPathfinding::DrawPathfinding::DrawPathfinding':
                layer.@pathOverlay = this.@state.@paths;
                break;
            case 'PathfindingBehavior::MaxSpeed':
                this.@state.@paths.setSpeedLimit(layer, this.adjusted(this.@state.@paths.limit(layer), 2));
                break;
            case 'CharacterMovement::ChooseAnimationDirection':
                final boolean walking = this.@state.@topDown.moving(layer);
                final boolean navigating = this.@state.enabled(layer, this.p(2)) && this.@state.@navigation.distanceSquared(layer) > 9;
                this.@state.enableBehavior(layer, this.p(4), walking);
                this.@state.enableBehavior(layer, this.p(5), navigating);
                if (!walking && !navigating && layer.@gdObject.setAnimation(layer.@gdObject.getAnimation('Idle'))) {
                    layer.resetAnimation();
                }
                break;
            case 'NavMeshPathfinding::MoveTo':
                if (this.@state.enabled(layer, this.p(1))) {
                    this.@state.@navigation.destination(layer, ((int) Math.round(this.n(2))), ((int) Math.round(this.n(3))));
                }
                break;
            case 'PathfindingBehavior::SetDestination':
                this.@state.@paths.destination(layer, ((int) this.n(3)), ((int) this.n(4)));
                break;
            case 'MultitouchJoystick::MultitouchJoystick::ActivateJoystick':
                if (!this.creationBindings.isEmpty()) {
                    this.@state.activateJoystick(layer, this.creationBindings.get(0));
                }
                break;
            case 'RotateTowardAngle':
                final double fromAngle = layer.@gdObject.Angle();
                final double angleDistance = Math.IEEEremainder(this.n(1) - fromAngle, 360);
                final double turnLimit = this.n(2) == 0 ? 180 : Math.abs(this.n(2)) * this.@util.TimeDelta();
                layer.@gdObject.setAngle(((short) Math.round(fromAngle + Math.max(-turnLimit, Math.min(turnLimit, angleDistance)))), layer);
                break;
            case 'TiledUnitsBar::TiledUnitsBar::SetValue':
                layer.setUnits(this.n(2));
                break;
            case 'TiledSpriteObject::XOffset':
                layer.@textureOffsetX = this.adjusted(layer.@textureOffsetX, 1);
                break;
            case 'TiledSpriteObject::YOffset':
                layer.@textureOffsetY = this.adjusted(layer.@textureOffsetY, 1);
                break;
            case 'SeparateFromObjects':
                final ArrayList<GDGameLayer> barriers = new ArrayList<>();
                this.collect(this.p(1), barriers);
                for (final GDGameLayer barrier : barriers) {
                    if (barrier !== layer && !barrier.isDestroyed()) {
                        if (this.@state.@navigation.containsObstacle(barrier)) {
                            this.@state.@topDown.useNavigationCollision(layer);
                        } else {
                            this.@state.@topDown.separate(layer, barrier);
                        }
                    }
                }
                break;
            case 'AddForceTowardPosition':
                final double aimX = this.n(1) - layer.@gdObject.CenterX();
                final double aimY = this.n(2) - layer.@gdObject.CenterY();
                if (aimX != 0 || aimY != 0) {
                    final double targetHeading = Math.toDegrees(Math.atan2(aimY, aimX));
                    if ('1'.equals(this.p(4))) {
                        this.@state.@eventForces.add(layer, targetHeading, this.n(3));
                    } else {
                        this.@state.@eventForces.impulse(layer, targetHeading, this.n(3), this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                    }
                }
                break;
            case 'TourneVersPos':
            case 'RotateTowardPosition':
                final double dx = this.n(1) - layer.@gdObject.X() - layer.@gdObject.@width * 0.5d;
                final double dy = this.n(2) - layer.@gdObject.Y() - layer.@gdObject.@height * 0.5d;
                if (dx != 0 || dy != 0) {
                    final double destination = Math.toDegrees(Math.atan2(dy, dx));
                    final double speed = Math.abs(this.n(3));
                    final double limit = speed == 0 ? 180 : speed * this.@util.TimeDelta();
                    final double rotation = Math.IEEEremainder(destination - layer.@gdObject.Angle(), 360);
                    final double angle = layer.@gdObject.Angle() + Math.max(-limit, Math.min(limit, rotation));
                    layer.@gdObject.setAngle(((short) Math.round(angle)), layer);
                }
                break;
            case 'SpriteToggleSwitch::SpriteToggleSwitch::SetChecked':
                final String setting = this.parameters.length > 2 && !this.p(2).isEmpty() ? this.p(2) : this.p(1);
                this.@state.setSwitch(layer, 'yes'.equalsIgnoreCase(setting) || Boolean.parseBoolean(setting));
                break;
            case 'DraggablePhysics::DraggablePhysics::SetMouseButton':
                this.@state.physics().dragButton(layer, this.s(3));
                break;
            case 'DraggablePhysics::DraggablePhysics::ReleaseDrag':
                this.@state.physics().release(layer);
                break;
            case 'DraggablePhysics::DraggablePhysics::SetMaxForce':
            case 'DraggablePhysics::DraggablePhysics::SetFrequency':
            case 'DraggablePhysics::DraggablePhysics::SetDamping':
                this.@state.physics().dragSetting(layer, this.type.substring(this.type.lastIndexOf('::') + 2), this.n(3));
                break;
            case 'FaceForward::FaceForward::SetRotationSpeed':
                this.@variables.set(layer.@gdObject, '__behavior.' + this.p(1) + '.RotationSpeed', this.n(2));
                break;
            case 'PanelSpriteSlider::PanelSpriteSlider::SetValue':
                this.@state.@panelControls.set(layer, this.n(2));
                break;
            case 'PanelSpriteSlider::PanelSpriteSlider::Activate':
                this.@state.enableBehavior(layer, 'PanelSpriteSlider', 'yes'.equals(this.p(1)) || 'oui'.equals(this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
            case 'Checkbox::Checkbox::SetChecked':
                layer.control().setChecked(this.copySetting(2));
                break;
            case 'DraggableSliderControl::DraggableSliderControl::SetValue':
                final double inputValue = Math.min(this.n(2), this.@state.@sliderMaximum.getOrDefault(layer, Double.MAX_VALUE));
                this.@state.@sliderValues.put(layer, inputValue);
                if (this.@state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue);
                }
                break;
            case 'DraggableSliderControl::DraggableSliderControl::SetValueMax':
                {
                    final double maximum = this.n(2);
                    this.@state.@sliderMaximum.put(layer, maximum);
                    this.@state.@sliderValues.put(layer, Math.min(maximum, this.@state.@sliderValues.getOrDefault(layer, 0.0d)));
                    if (this.@state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum);
                    }
                    break;
                }
            case 'BitmapText::SetTint':
                layer.@bitmapText.setTint(GDInstruction.tintColor(this.s(1)));
                break;
            case 'BitmapText::BitmapTextObject::SetText':
                layer.@bitmapText.setText(('+'.equals(this.p(1)) ? layer.@bitmapText.text() : '') + this.s(2));
                break;
            case 'BehaviorRemapper::RemapForPlatformer::SetCustom':
                this.@state.@platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6));
                break;
            case 'Recolorizer::SpriteRecolorizer::Recolorize':
            case 'Recolorizer::PanelSpriteRecolorizer::Recolorize':
            case 'Recolorizer::TiledSpriteRecolorizer::Recolorize':
                this.recolor(layer);
                break;
            case 'Recolorizer::SpriteRecolorizer::ResetColor':
            case 'Recolorizer::PanelSpriteRecolorizer::ResetColor':
            case 'Recolorizer::TiledSpriteRecolorizer::ResetColor':
                layer.@recolorizer = GDRecolorizer.EMPTY;
                break;
            case 'ChangeColor':
                final int tint = this.p(1).contains('RandomColor::') ? (((int) 0xff000000L) | this.@util.Random(0xffffff)) : GDInstruction.tintColor(this.s(1));
                layer.@gdObject.@basicColor = this.@util.createTint(tint);
                layer.setBasicColor(layer.@gdObject.@basicColor);
                break;
            case 'ResizableCapability::ResizableBehavior::SetWidth':
            case 'ResizableCapability::ResizableBehavior::SetHeight':
                final boolean changeWidth = this.type.endsWith('::SetWidth');
                final int dimension = Math.max(0, ((int) Math.round(this.adjusted(changeWidth ? layer.@gdObject.@width : layer.@gdObject.@height, 2))));
                layer.@gdObject.updateSize(changeWidth ? dimension : layer.@gdObject.@width, changeWidth ? layer.@gdObject.@height : dimension);
                layer.updateSize();
                break;
            case 'TiledSpriteObject::Width':
                layer.@gdObject.updateSize(Math.max(0, ((int) Math.round(this.adjusted(layer.@gdObject.@width, 1)))), layer.@gdObject.@height);
                layer.updateSize();
                break;
            case 'OpacityCapability::OpacityBehavior::SetValue':
            case 'TiledSpriteObject::SetOpacity':
            case 'PanelSpriteButton::PanelSpriteButton::SetOpacity':
            case 'BitmapText::BitmapTextObject::SetOpacity':
            case 'Opacity':
                final int operatorIndex = this.type.equals('OpacityCapability::OpacityBehavior::SetValue') ? 2 : 1;
                final double value = this.n(operatorIndex + 1);
                double opacity;
                switch (this.p(operatorIndex)) {
                    case '+':
                        opacity = layer.@gdObject.@opacity + value;
                        break;
                    case '-':
                        opacity = layer.@gdObject.@opacity - value;
                        break;
                    case '*':
                        opacity = layer.@gdObject.@opacity * value;
                        break;
                    case '/':
                        opacity = value == 0 ? layer.@gdObject.@opacity : layer.@gdObject.@opacity / value;
                        break;
                    default:
                        opacity = value;
                }
                layer.@gdObject.@opacity = ((float) Math.max(0, Math.min(255, opacity)));
                layer.updateGDObject(this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                break;
            case 'ScalableCapability::ScalableBehavior::SetValue':
                final float scale = ((float) this.adjusted(layer.@gdObject.@scaleX, 2));
                layer.@gdObject.@scaleX = scale;
                layer.@gdObject.@scaleY = scale;
                layer.setScalable();
                layer.updateGDObject(this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                break;
            case 'Rotate':
                this.@state.@eventForces.rotate(layer, this.n(1) * this.@util.TimeDelta());
                break;
            case 'ChangeDirection':
            case 'SetAngle':
                final double delta = this.n(2);
                final short previous = layer.@gdObject.Angle();
                layer.@gdObject.setAngle(((short) ('+'.equals(this.p(1)) ? previous + delta : '-'.equals(this.p(1)) ? previous - delta : delta)), layer);
                break;
            case 'Arreter':
            case 'ClearForces':
                this.@state.@eventForces.stop(layer);
                break;
            case 'SetStringObjectVariable':
                final String prefix = '+'.equals(this.p(2)) && this.@variables.has(layer.@gdObject, this.p(1)) ? this.@variables.get(layer.@gdObject, this.p(1)).toString() : '';
                this.@variables.set(layer.@gdObject, this.p(1), prefix + this.s(3));
                break;
            case 'CancellableDraggable::CancellableDraggable::CancelLastDragging':
            case 'CancellableDraggable::CancellableDraggable::CancelLastDraggingS':
                if (this.@selection.size() == 1 || this.@state.dropped(layer)) {
                    final double milliseconds = this.n(2) * (this.type.endsWith('DraggingS') ? 1000 : 1);
                    this.@state.cancelDrag(layer, Math.round(milliseconds), this.s(3));
                }
                break;
            case 'Sticker::Sticker::Unstick':
                this.@state.unstick(layer);
                break;
            case 'Sticker::Sticker::Stick':
                final ArrayList<GDGameLayer> bases = new ArrayList<>();
                this.collect(this.p(2), bases);
                if (!bases.isEmpty()) {
                    GDGameLayer base = this.sourceLayer(bases);
                    if (this.@instanceFilters.length > 0 && bases.size() > 1) {
                        for (final GDGameLayer candidate : bases) {
                            if (GDInstruction.intersects(layer, candidate)) {
                                base = candidate;
                                break;
                            }
                        }
                    }
                    this.@state.stick(layer, base);
                }
                break;
            case 'SetObjectVariableAsBoolean':
            case 'SetBooleanObjectVariable':
                if ('Toggle'.equalsIgnoreCase(this.p(2))) {
                    this.toggle(layer.@gdObject, this.p(1));
                } else {
                    this.@variables.set(layer.@gdObject, this.p(1), Boolean.parseBoolean(this.p(2)) || 'yes'.equals(this.p(2)));
                }
                break;
            case 'ToggleObjectVariableAsBoolean':
                this.toggle(layer.@gdObject, this.p(1));
                break;
            case 'PushStringToObjectVariable':
                this.@variables.pushString(layer.@gdObject, this.p(1), this.s(2));
                break;
            case 'ObjectVariableRemoveAt':
                this.@variables.resize(layer.@gdObject, this.p(1), ((int) this.n(2)), 0, false);
                break;
            case 'PushNumberToObjectVariable':
                this.@variables.resize(layer.@gdObject, this.p(1), 0, this.n(2), true);
                break;
            default:
                final String effect = this.s(1);
                if (!layer.@gdObject.hasEffect(effect)) {
                    return;
                }
                final HashMap<String, String> effects = this.@state.effects(layer);
                if (this.type.equals('EnableEffect')) {
                    effects.put(effect, Boolean.toString('yes'.equals(this.p(2)) || 'oui'.equals(this.p(2))));
                } else {
                    effects.put(effect + '/' + this.s(2), this.type.equals('SetEffectDoubleParameter') ? Double.toString(this.n(3)) : this.s(3));
                }
                this.applyEffectColor(layer, effect, effects);
        }
    }

    // associated with the named effect for renderers that consume them.
    @groovy.transform.PackageScope static int tintColor(final String color) {
        if (color.length() == 7 && color.startsWith('#')) {
            return ((int) 0xff000000L) | Integer.parseInt(color.substring(1), 16);
        }
        final int first = color.indexOf(((int) (';' as char)));
        final int last = color.lastIndexOf(((int) (';' as char)));
        if (first < 1 || last <= first) {
            throw new NumberFormatException(color);
        }
        return BasicColorUtil.getInstance().getARGB(255, Integer.parseInt(color.substring(0, first).trim()), Integer.parseInt(color.substring(first + 1, last).trim()), Integer.parseInt(color.substring(last + 1).trim()));
    }

    private void applyEffectColor(final GDGameLayer layer, final String effect, final HashMap<String, String> effects) {
        final String color = effects.getOrDefault(effect + '/color', '');
        if ('false'.equals(effects.get(effect))) {
            if (effect.equals(effects.get('/activeColor')) && this.@state.@originalColors.containsKey(layer)) {
                layer.@gdObject.@basicColor = this.@state.@originalColors.remove(layer);
                layer.setBasicColor(layer.@gdObject.@basicColor);
                effects.remove('/activeColor');
            }
            return;
        }
        if (color.isEmpty()) {
            return;
        }
        final int argb;
        try {
            argb = GDInstruction.tintColor(color);
        } catch (final NumberFormatException invalidColor) {
            return;
        }
        if (!this.@state.@originalColors.containsKey(layer)) {
            this.@state.@originalColors.put(layer, layer.@gdObject.@basicColor);
        }
        effects.put('/activeColor', effect);
        layer.@gdObject.@basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb);
        layer.setBasicColor(layer.@gdObject.@basicColor);
    }

    @groovy.transform.PackageScope static int clamp(final int offset, final int min, final int max, final int size) {
        if (max - min < size) {
            return min + Math.divideExact((max - min - size), 2);
        }
        return Math.max(min, Math.min(offset, max - size));
    }

    @Override
    @groovy.transform.PackageScope double expressionProperty(final GDObject anyType, final String name) {
        // Legacy camera movement translates layers. A projected layer already stores world coordinates.
        if ('ClampCamera'.equals(this.type) || 'SetCameraCenterX'.equals(this.type) || 'SetCameraCenterY'.equals(this.type)) {
            if ('X'.equals(name)) {
                return anyType.X() + this.@state.cameraLeft(anyType.@gdLayerName) - this.@state.projectedOrigin(anyType.@gdLayerName, true);
            }
            if ('Y'.equals(name)) {
                return anyType.Y() + this.@state.cameraTop(anyType.@gdLayerName) - this.@state.projectedOrigin(anyType.@gdLayerName, false);
            }
        }
        return super.expressionProperty(anyType, name);
    }

    private GDGameLayer pickedViewLayer() {
        for (final GDGameLayer layer : this.@context) {
            if (layer != null && this.@selection.contains(layer)) {
                return layer;
            }
        }
        return this.@selection.get(0);
    }

    private void clampCamera() throws Exception {
        final String name = this.s(5);
        final int width = this.@util.SceneWindowWidth();
        final int height = this.@util.SceneWindowHeight();
        final double zoom = this.@state.cameraZoom(name);
        final int visibleWidth = Math.max(1, ((int) Math.round(width / zoom)));
        final int visibleHeight = Math.max(1, ((int) Math.round(height / zoom)));
        // Zoom is centered on the viewport. Store limits in unzoomed origin coordinates.
        final int dx = Math.divideExact((width - visibleWidth), 2);
        final int dy = Math.divideExact((height - visibleHeight), 2);
        final int left = ((int) this.n(1)) - dx;
        final int top = ((int) this.n(2)) - dy;
        final int right = ((int) this.n(3)) - dx;
        final int bottom = ((int) this.n(4)) - dy;
        this.@state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight);
        this.setCameraOrigin(name, GDInstruction.clamp(this.@state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.@state.cameraTop(name), top, bottom, visibleHeight));
    }

    // CameraX/Y modify the center. ClampCamera and cursor coordinates use the top-left corner.
    public boolean moveCamera(final boolean horizontal) throws Exception {
        final String name = this.s(3);
        final int left = this.@state.cameraLeft(name);
        final int top = this.@state.cameraTop(name);
        final int halfSize = Math.divideExact((horizontal ? this.@util.SceneWindowWidth() : this.@util.SceneWindowHeight()), 2);
        final int center = (horizontal ? left : top) + halfSize;
        final double operand = this.n(2);
        int next;
        switch (this.p(1)) {
            case '+':
                next = ((int) (center + operand));
                break;
            case '-':
                next = ((int) (center - operand));
                break;
            case '*':
                next = ((int) (center * operand));
                break;
            case '/':
                if (operand == 0) {
                    return false;
                }
                next = ((int) (center / operand));
                break;
            case '=':
            case '':
                next = ((int) operand);
                break;
            default:
                throw new IllegalArgumentException('Camera operator ' + this.p(1));
        }
        if (this.roomView) {
            this.@state.centerWorldView(name, horizontal ? next - halfSize : left, horizontal ? top : next - halfSize);
        } else {
            this.setCameraOrigin(name, horizontal ? next - halfSize : left, horizontal ? top : next - halfSize);
        }
        return true;
    }

    private void setCameraOrigin(final String name, final int nextX, final int nextY) throws Exception {
        if (this.@state.hasPhysics() || this.@state.@platforms.hasBodies()) {
            // Keep platform and physics objects in world coordinates as the camera moves.
            this.@state.centerWorldView(name, nextX, nextY);
            return;
        }
        final int deltaX = this.@state.cameraLeft(name) - nextX;
        final int deltaY = this.@state.cameraTop(name) - nextY;
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        final AllBinaryGameLayerManager manager = this.@state.@layerManager;
        if (manager != null) {
            for (int i = 0; i < manager.getSize(); i++) {
                if (manager.getLayerAt(i) instanceof GDGameLayer) {
                    final GDGameLayer layer = ((GDGameLayer) manager.getLayerAt(i));
                    if (name.equals(layer.@gdObject.@gdLayerName)) {
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP());
                        layer.updateGDObject(this.@util.@globalsGameTickTimeDelayHelper.@timeDelta);
                    }
                }
            }
        }
        this.@state.@cameraX.put(name, nextX);
        this.@state.@cameraY.put(name, nextY);
    }

    // Clip a segment to an axis-aligned sprite rectangle. The result is the fraction along the ray.
    @groovy.transform.PackageScope static double hit(final double x, final double y, final double dx, final double dy, final double left, final double top, final double right, final double bottom, final boolean far) {
        double enter = 0;
        double exit = 1;
        if (dx == 0) {
            if (x < left || x > right) {
                return Double.NaN;
            }
        } else {
            enter = Math.max(enter, ((dx > 0 ? left : right) - x) / dx);
            exit = Math.min(exit, ((dx > 0 ? right : left) - x) / dx);
        }
        if (dy == 0) {
            if (y < top || y > bottom) {
                return Double.NaN;
            }
        } else {
            enter = Math.max(enter, ((dy > 0 ? top : bottom) - y) / dy);
            exit = Math.min(exit, ((dy > 0 ? bottom : top) - y) / dy);
        }
        return enter > exit ? Double.NaN : far ? exit : enter;
    }

    @groovy.transform.PackageScope static double boxHit(final GDInstructionState state, final double distance, final double left, final double top, final double right, final double bottom, final double z, final double depth) {
        final double dx = state.@rayDX * distance;
        final double dy = state.@rayDY * distance;
        double entry = GDInstruction.hit(state.@rayX, state.@rayY, dx, dy, left, top, right, bottom, false);
        double exit = GDInstruction.hit(state.@rayX, state.@rayY, dx, dy, left, top, right, bottom, true);
        final double dz = state.@rayDZ * distance;
        if (dz == 0) {
            if (state.@rayZ < z || state.@rayZ > z + depth) {
                return Double.NaN;
            }
        } else {
            entry = Math.max(entry, ((dz > 0 ? z : z + depth) - state.@rayZ) / dz);
            exit = Math.min(exit, ((dz > 0 ? z + depth : z) - state.@rayZ) / dz);
        }
        return entry <= exit ? entry * distance : Double.NaN;
    }

    private boolean castViewRay(final GDGameLayer[] picked) throws Exception {
        if (!this.@state.@hasViewRay) {
            throw new IllegalStateException('Camera view ray unavailable');
        }
        final double range = this.n(2);
        if (!(range > 0)) {
            return false;
        }
        this.collect(this.p(1), this.@selection);
        int best = -1;
        double nearest = Double.POSITIVE_INFINITY;
        for (int index = 0; index < this.@selection.size(); index++) {
            final GDGameLayer layer = this.@selection.get(index);
            if (layer.isDestroyed()) {
                continue;
            }
            final GDObject anyType = layer.@gdObject;
            if (!this.@variables.has(anyType, 'ProjectionDepth')) {
                continue;
            }
            final double z = (((Number) this.@variables.get(anyType, 'ProjectionZ'))).doubleValue();
            final double depth = (((Number) this.@variables.get(anyType, 'ProjectionDepth'))).doubleValue();
            final double hit = GDInstruction.boxHit(this.@state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth);
            if (hit < nearest) {
                nearest = hit;
                best = index;
            }
        }
        if (best < 0) {
            return false;
        }
        this.@state.@intersectionX = this.@state.@rayX + nearest * this.@state.@rayDX;
        this.@state.@intersectionY = this.@state.@rayY + nearest * this.@state.@rayDY;
        this.pick(picked, this.@selection.get(best));
        return true;
    }

    private static final class RayMask {
        @groovy.transform.PackageScope final String name;

        @groovy.transform.PackageScope final int animation;

        @groovy.transform.PackageScope final double[][] polygons;

        RayMask(final String name, final int animation, final double[][] polygons) {
            this.@name = name;
            this.@animation = animation;
            this.@polygons = polygons;
        }

    }

    private static final RayMask[] NO_MASKS = new RayMask[0];

    private RayMask[] rayMasks = GDInstruction.NO_MASKS;

    public GDInstruction withRayMask(final String name, final int animation, final double[][] polygons) {
        final RayMask[] masks = new RayMask[this.rayMasks.length + 1];
        System.arraycopy(this.rayMasks, 0, masks, 0, this.rayMasks.length);
        masks[this.rayMasks.length] = new RayMask(name, animation, polygons);
        this.@rayMasks = masks;
        return this;
    }

    // Intersect a finite ray with each edge in the sprite's unrotated local space.
    @groovy.transform.PackageScope static double hitPolygon(final double[] points, final double x, final double y, final double dx, final double dy, final boolean far) {
        double best = Double.NaN;
        for (int i = 0; i < points.length; i += 2) {
            final int next = (i + 2) % points.length;
            final double edgeX = points[next] - points[i];
            final double edgeY = points[next + 1] - points[i + 1];
            final double cross = dx * edgeY - dy * edgeX;
            if (Math.abs(cross) < 1e-10d) {
                continue;
            }
            final double px = points[i] - x;
            final double py = points[i + 1] - y;
            final double t = (px * edgeY - py * edgeX) / cross;
            final double u = (px * dy - py * dx) / cross;
            if (u < 0 || u > 1 || t < 0 || t > 1) {
                continue;
            }
            if (Double.isNaN(best) || (far ? t > best : t < best)) {
                best = t;
            }
        }
        return best;
    }

    private double spriteHit(final GDObject anyType, final double x, final double y, final double dx, final double dy, final boolean far) {
        for (final RayMask mask : this.rayMasks) {
            if (!mask.@name.equals(anyType.@name) || mask.@animation != anyType.@animation) {
                continue;
            }
            if (anyType.@scaleX == 0 || anyType.@scaleY == 0) {
                return Double.NaN;
            }
            final double originX = anyType.@scaleX < 0 ? anyType.X2() : anyType.X();
            final double originY = anyType.@scaleY < 0 ? anyType.Y2() : anyType.Y();
            double best = Double.NaN;
            for (final double[] polygon : mask.@polygons) {
                final double t = GDInstruction.hitPolygon(polygon, (x - originX) / anyType.@scaleX, (y - originY) / anyType.@scaleY, dx / anyType.@scaleX, dy / anyType.@scaleY, far);
                if (Double.isNaN(best) || (far ? t > best : t < best)) {
                    best = t;
                }
            }
            return best;
        }
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far);
    }

    private boolean raycast(final GDGameLayer[] picked) throws Exception {
        final double x = this.n(1);
        final double y = this.n(2);
        final boolean polar = this.type.equals('Raycast');
        final double first = this.n(3);
        final double second = this.n(4);
        final double dx = polar ? Math.cos(Math.toRadians(first)) * second : first - x;
        final double dy = polar ? Math.sin(Math.toRadians(first)) * second : second - y;
        // Inverting a raycast selects the farthest hit.
        final boolean far = this.inverted;
        double best = far ? -1 : 2;
        int found = -1;
        for (int i = 0; i < this.@selection.size(); i++) {
            final GDObject anyType = this.@selection.get(i).@gdObject;
            // Work in the target's local coordinates, preserving the ray fraction.
            final double radians = Math.toRadians(polar ? anyType.Angle() : 0);
            final double cos = Math.cos(radians);
            final double sin = Math.sin(radians);
            final double ox = x + this.originX * Math.abs(anyType.@scaleX) - anyType.CenterX();
            final double oy = y + this.originY * Math.abs(anyType.@scaleY) - anyType.CenterY();
            final double fraction = this.spriteHit(anyType, anyType.CenterX() + ox * cos + oy * sin, anyType.CenterY() + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far);
            if (far ? fraction >= best : fraction <= best) {
                best = fraction;
                found = i;
            }
        }
        if (found < 0) {
            return false;
        }
        this.@variables.set(this.@scene, this.p(5), x + best * dx);
        this.@variables.set(this.@scene, this.p(6), y + best * dy);
        if (this.resultNode >= 0) {
            final GDInstanceSelection hits = this.@state.picks(this.resultNode);
            for (final GDGameLayer target : this.@selection) {
                hits.consider(target);
            }
            hits.include(this.@selection.get(found));
        }
        this.pick(picked, this.@selection.get(found));
        return true;
    }

}



// Generated Code Do Not Modify

using System;
using System.Linq;
//using Array = java.lang.reflect.Array;
//using Field = java.lang.reflect.Field;
using Modifier = java.lang.reflect.Modifier;
using GDStructure = org.allbinary.game.configuration.persistance.GDStructure;
using java.util;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDMarchingField = org.allbinary.game.layer.GDMarchingField;
using GDRectanglePath = org.allbinary.game.layer.GDRectanglePath;
using GDStrokeSurface = org.allbinary.game.layer.GDStrokeSurface;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;
using Image = javax.microedition.lcdui.Image;
using GDRenderView = org.allbinary.game.layer.GDRenderView;
using GDChatBubble = org.allbinary.game.layer.GDChatBubble;
using GDRichText = org.allbinary.game.layer.GDRichText;
using GDPrimitiveDrawing = org.allbinary.game.layer.GDPrimitiveDrawing;
using SoftJoystickInterface = org.allbinary.game.layer.SoftJoystickInterface;
using GDNode = org.allbinary.game.layout.GDNode;
using GDScreenshot = org.allbinary.game.layout.GDScreenshot;
using GDPointer = org.allbinary.game.layout.GDPointer;
using GDConfig = org.allbinary.game.layout.GDConfig;
using GDObject = org.allbinary.game.layout.GDObject;
using TouchScreenFactory = org.allbinary.input.motion.button.TouchScreenFactory;
using TouchScreenTypesFactory = org.allbinary.input.motion.button.TouchScreenTypesFactory;
using BasicColorUtil = org.allbinary.graphics.color.BasicColorUtil;
using SmallBasicColorCacheFactory = org.allbinary.graphics.color.SmallBasicColorCacheFactory;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using JSONArray = org.json.me.JSONArray;
using JSONObject = org.json.me.JSONObject;

namespace org.allbinary.game.canvas;

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
public class GDInstruction : GDInstructionOperands
{
    private readonly string type;
    private readonly string[] parameters;
    private readonly bool inverted;
    private readonly BasicArrayList[] channels;
    private static readonly GDGameLayer[] NO_PICK = new GDGameLayer[0];
    public GDInstruction(GDSceneGlobals scene, GDGlobals game, BasicArrayList[] channels, string type, bool inverted, string[] parameters) : base(scene, game)
    {
        // Constructor invocation emitted in the initializer.
        this.type = type;
        if ("DialogueTree::KeyPressed".Equals(type) || "DialogueTree::KeyReleased".Equals(type) || "KeyFromTextPressed".Equals(type) || "KeyFromTextReleased".Equals(type) || "AnyKeyPressed".Equals(type) || "AnyKeyReleased".Equals(type)) {
            GDGameInputProcessor.registerLetterInput(scene);
        }
        this.inverted = inverted;
        this.channels = channels;
        this.parameters = parameters;
    }

    private int seenSubmissions = 0;
    private bool isSubmitted(GDGameLayer layer)
    {
        int submissions = GDTextInputFocus.getInstance().submissions(layer);
        bool submitted = submissions > this.seenSubmissions;
        this.seenSubmissions = submissions;
        return submitted;
    }

    private readonly ArrayList<GDExtensionObjectList> creationBindings = new ArrayList<GDExtensionObjectList>();
    private static readonly GDInstructionState.Orbit NO_ORBIT = new GDInstructionState.Orbit();
    private GDInstructionState.Orbit orbitDefaults = GDInstruction.NO_ORBIT;
    private readonly HashMap<string, GDExtensionObjectList> namedObjects = new HashMap<string, GDExtensionObjectList>();
    private readonly HashMap<string, string> dungeonImages = new HashMap<string, string>();
    public virtual GDInstruction withDungeonObject(string name, string image, GDExtensionObjectList binding)
    {
        this.dungeonImages.put(name, image);
        return this.withNamedObject(name, binding);
    }

    private readonly HashMap<string, string> sliceImages = new HashMap<string, string>();
    private static readonly GDWorldImage[][] NO_RECOLOR_IMAGES = JavaOps.array2<GDWorldImage>(0, 0);
    private static readonly string[][] NO_RECOLOR_NAMES = JavaOps.array2<string>(0, 0);
    private GDWorldImage[][] recolorImages = GDInstruction.NO_RECOLOR_IMAGES;
    private string[][] recolorNames = GDInstruction.NO_RECOLOR_NAMES;
    public virtual GDInstruction withRecolorFrames(string[][] names)
    {
        this.recolorNames = names;
        return this;
    }

    // throws Exception
    private void recolor(GDGameLayer layer)
    {
        if (this.recolorImages.Length == 0) {
            if (this.recolorNames.Length == 0) {
                throw new InvalidOperationException("Missing Recolorizer frames " + JavaText.of(layer.gdObject.name));
            }
            GDWorldImage[][] images = new GDWorldImage[this.recolorNames.Length][];
            for (int i = 0; i < this.recolorNames.Length; i++) {
                string[] names = this.recolorNames[i];
                if (names.Length == 0) {
                    throw new InvalidOperationException("Empty Recolorizer animation " + i);
                }
                images[i] = new GDWorldImage[names.Length];
                for (int j = 0; j < names.Length; j++) {
                    images[i][j] = this.state.worldImage(names[j])[0];
                }
            }
            this.recolorImages = images;
        }
        int from = GDInstruction.tintColor(this.s(2));
        int to = (this.p(3).Contains("RandomColor::") ? this.util.Random(0xffffff) : GDInstruction.tintColor(this.s(3)));
        layer.recolorizer = new GDRecolorizer(layer.recolorizer, this.recolorImages, new GDRecolorizer.Rule(from, to, this.n(4), this.n(5), this.n(6)));
    }

    public virtual GDInstruction withSliceSource(string name, string resource)
    {
        this.sliceImages.put(name, resource);
        return this;
    }

    // throws Exception
    private bool sliceObjects(GDGameLayer[] picked)
    {
        GDExtensionObjectList factory = this.namedObjects.get(this.p(2));
        if (factory == null) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        GDGameLayer source = this.sourceLayer(this.selection);
        if (source == null || !source.isVisible()) {
            return false;
        }
        string path = this.sliceImages.get(source.gdObject.name);
        if (path == null || (path.Length == 0)) {
            return false;
        }
        Image image = GDWorldImage.load(path);
        int width = source.gdObject.width;
        int height = source.gdObject.height;
        int columns = Math.Max(1, ((int) this.n(3)));
        int rows = Math.Max(1, ((int) this.n(((this.p(6).Length == 0) ? 4 : 6))));
        int dx = Math.Max(1, global::java.lang.JavaMath.round(((float) width) / ((float) columns)));
        int dy = Math.Max(1, global::java.lang.JavaMath.round(((float) height) / ((float) rows)));
        int[] pixels = new int[image.getWidth() * image.getHeight()];
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        GDWorldImage[] surface = new GDWorldImage[] { new GDWorldImage(Image.createRGBImage(new int[] { unchecked((int) 0xffffffff) }, 1, 1, true)) };
        bool created = false;
        for (int y = 0; y < height; y += dy) {
            int h = Math.Min(height - y, dy);
            int scan = JavaOps.div((y + h / 2) * image.getHeight(), height) * image.getWidth();
            for (int x = 0; x < width; x += dx) {
                int w = Math.Min(width - x, dx);
                int pixel = pixels[scan + JavaOps.div((x + w / 2) * image.getWidth(), width)];
                if ((pixel >>> 24) == 0) {
                    continue;
                }
                GDGameLayer part = factory.create(this.state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName);
                part.gdObject.updateSize(w, h);
                part.updateSize();
                part.worldImage = surface;
                part.gdObject.basicColor = this.util.createTint(pixel);
                part.setBasicColor(part.gdObject.basicColor);
                part.linkedGDGameLayerList.add(source);
                source.linkedGDGameLayerList.add(part);
                this.pick(picked, part);
                created = true;
            }
        }
        return created;
    }

    public virtual GDInstruction withNamedObject(string name, GDExtensionObjectList binding)
    {
        this.namedObjects.put(name, binding);
        return this;
    }

    private int targetCollision = -1;
    private double maskAnchorX = 0.0;
    private double maskAnchorY = 0.0;
    public virtual GDInstruction withMaskAnchor(double x, double y)
    {
        this.maskAnchorX = x;
        this.maskAnchorY = y;
        return this;
    }

    private GDGameLayer[] collisionContext = GDInstruction.NO_PICK;
    private GDGameLayer[] createSource = GDInstruction.NO_PICK;
    private int collisionActionOffset = -1;
    public virtual GDInstruction withCreateSource(GDGameLayer[] context)
    {
        this.createSource = context;
        return this;
    }

    public virtual GDInstruction withCollisionActionContext(GDGameLayer[] context, int secondOffset)
    {
        this.collisionContext = context;
        this.collisionActionOffset = secondOffset;
        return this;
    }

    public virtual GDInstruction withCollisionTargets(int node, GDGameLayer[] context)
    {
        this.targetCollision = node;
        this.collisionContext = context;
        return this;
    }

    private int[] choiceBounds = new int[0];
    private string choiceName = "";
    public virtual GDInstruction withChoices(string name, int[] bounds)
    {
        this.choiceName = name;
        this.choiceBounds = bounds;
        return this;
    }

    private GDExtensionObjectList[] selectionBoxes = new GDExtensionObjectList[0];
    private int boxColor = 0;
    private bool drawingStyle = false;
    public virtual GDInstruction withDrawingStyle()
    {
        this.drawingStyle = true;
        return this;
    }

    public virtual GDInstruction withSelectionBox(GDExtensionObjectList binding, int color)
    {
        this.selectionBoxes = new GDExtensionObjectList[] { binding };
        this.boxColor = color;
        return this;
    }

    // throws Exception
    private bool gridCell()
    {
        bool snap = this.type.Equals("TileMapTools::SnapOnTile");
        bool remove = this.type.Equals("TileMapTools::RemoveTileAtObject");
        int cursorIndex = (snap || remove ? 1 : 3);
        this.collect(this.p(cursorIndex), this.selection);
        ArrayList<GDGameLayer> maps = new ArrayList<GDGameLayer>();
        this.collect(this.p(cursorIndex + 1), maps);
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false;
        }
        GDGameLayer map = maps.get(0);
        GDGameLayer cursor = this.sourceLayer(this.selection);
        int cell = map.grid.at(map, cursor);
        if (snap) {
            map.grid.snap(map, cursor, cell);
        } else if (remove) {
            map.grid.set(map, cell, -1);
        } else if (this.type.Equals("TileMapTools::TileIdAtObject")) {
            return this.inverted != (cell >= 0 && this.matches(map.grid.id(cell), 1));
        } else {
            map.grid.set(map, cell, ((int) this.adjusted(map.grid.id(cell), 1)));
        }
        return true;
    }

    private bool roomView = false;
    private double initialMotionSetting = 0.0;
    public virtual GDInstruction withMotionSetting(double initial)
    {
        this.initialMotionSetting = initial;
        return this;
    }

    private GDExtensionObjectList[] floodTiles = new GDExtensionObjectList[0];
    public virtual GDInstruction withRoomView()
    {
        this.roomView = true;
        return this;
    }

    public virtual GDInstruction withFloodTiles(GDExtensionObjectList tiles)
    {
        this.floodTiles = new GDExtensionObjectList[] { tiles };
        return this;
    }

    private GDChatBubble bubble = GDChatBubble.NONE;
    private GDExtensionObjectList[] bubbleText = new GDExtensionObjectList[0];
    private string[] bubbleInitial = new string[0];
    public virtual GDInstruction withBubbleText(GDExtensionObjectList binding, string initial)
    {
        int count = this.bubbleText.Length;
        GDExtensionObjectList[] labels = new GDExtensionObjectList[count + 1];
        string[] initialValues = new string[count + 1];
        Array.Copy((Array) this.bubbleText, 0, (Array) labels, 0, count);
        Array.Copy((Array) this.bubbleInitial, 0, (Array) initialValues, 0, count);
        labels[count] = binding;
        initialValues[count] = initial;
        this.bubbleText = labels;
        this.bubbleInitial = initialValues;
        return this;
    }

    public virtual GDInstruction withBubbleColor(string background, string tag)
    {
        this.bubble = new GDChatBubble(background, tag);
        return this;
    }

    // throws Exception
    private string bubbleString(int index)
    {
        if (index >= this.bubbleText.Length) {
            return "";
        }
        GDExtensionObjectList label = this.bubbleText[index];
        if (label.instances.size() == 0) {
            GDGameLayer layer_swtLocal0 = label.create(this.state, 0, 0, this.s(5));
            layer_swtLocal0.setText(this.bubbleInitial[index]);
        }
        GDGameLayer layer_swtLocal1 = ((GDGameLayer) label.instances.get(0));
        if (index == 0) {
            layer_swtLocal1.chatBubble = this.bubble;
        } else {
            this.bubble.nameLayer(layer_swtLocal1);
            layer_swtLocal1.gdObject.setX(-layer_swtLocal1.gdObject.width - 32);
            layer_swtLocal1.updatePosition();
        }
        return layer_swtLocal1.Text();
    }

    public virtual GDInstruction withSatellite(GDExtensionObjectList binding)
    {
        this.creationBindings.add(binding);
        return this;
    }

    public virtual GDInstruction withOrbit(double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap)
    {
        GDInstructionState.Orbit defaults = new GDInstructionState.Orbit();
        defaults.quantity = quantity;
        defaults.speed = speed;
        defaults.radiusX = radiusX;
        defaults.radiusY = radiusY;
        defaults.spin = spin;
        defaults.angle = offset;
        defaults.depth = ((int) depth);
        defaults.fillGap = fillGap;
        this.orbitDefaults = defaults;
        return this;
    }

    // throws Exception
    private void orbit(GDGameLayer layer)
    {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, new HashMap<string, GDInstructionState.Orbit>());
        }
        HashMap<string, GDInstructionState.Orbit> behaviors = this.state.orbits.get(layer);
        string name = this.p(1);
        if (!behaviors.containsKey(name)) {
            GDInstructionState.Orbit defaults = this.orbitDefaults;
            GDInstructionState.Orbit initial = new GDInstructionState.Orbit();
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
        GDInstructionState.Orbit orbit = behaviors.get(name);
        switch (this.type.Substring(this.type.lastIndexOf("::") + 2)) {
            case "SetRadiusX":
                orbit.radiusX = this.adjusted(orbit.radiusX, 2);
                break;
            case "SetRadiusY":
                orbit.radiusY = this.adjusted(orbit.radiusY, 2);
                break;
            case "SetQuantity":
                orbit.quantity = this.adjusted(orbit.quantity, 2);
                break;
            case "SetOrbitAngularSpeed":
                orbit.speed = this.adjusted(orbit.speed, 2);
                break;
            case "SetSpiningSpeed":
                orbit.spin = this.adjusted(orbit.spin, 2);
                break;
            case "AnimateOrbitingObjects":
                if (!this.creationBindings.isEmpty()) {
                    orbit.animate(this.state, layer, this.creationBindings.get(0), this.util.TimeDelta());
                }
                break;
            default:
                throw new ArgumentException(this.type);
        }
    }

    public virtual GDInstruction withJoystick(GDExtensionObjectList binding)
    {
        this.creationBindings.add(binding);
        return this;
    }

    public virtual GDInstruction withPoint(int x, int y)
    {
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }

    private int resultNode = -1;
    public virtual GDInstruction withInstanceFilters(int outputNode, int[] inputs)
    {
        if (outputNode >= 0) {
            this.resultNode = outputNode;
        }
        if (this.instanceFilters.Length == 0) {
            this.instanceFilters = inputs;
        } else if (inputs.Length > 0) {
            int[] combined = new int[this.instanceFilters.Length + inputs.Length];
            Array.Copy((Array) this.instanceFilters, 0, (Array) combined, 0, this.instanceFilters.Length);
            Array.Copy((Array) inputs, 0, (Array) combined, this.instanceFilters.Length, inputs.Length);
            this.instanceFilters = combined;
        }
        return this;
    }

    public virtual GDInstruction withPositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
    {
        this.addPositionFilter(target, horizontal, op, threshold, inverted);
        return this;
    }

    public virtual int parameterCount()
    {
        return this.parameters.Length;
    }

    public virtual string p(int index)
    {
        string value = (index < this.parameters.Length ? this.parameters[index] : "");
        if ((value.Length == 0) && index < this.behaviorDefaults.Length) {
            return this.behaviorDefaults[index];
        }
        return value;
    }

    // throws Exception
    public virtual double n(int index)
    {
        return this.number(this.p(index));
    }

    // throws Exception
    private string s(int index)
    {
        string expression = this.p(index);
        if ((expression.startsWith("ObjectVarToJSON(") || expression.startsWith("this.gdUtil.ObjectVarToJSON(")) && expression.endsWith(")")) {
            int comma = expression.indexOf(',');
            if (comma > 0) {
                string source = this.structurePath(expression.substring(expression.indexOf('(') + 1, comma));
                string path_swtLocal2 = this.structurePath(expression.Substring(comma + 1, (expression.Length - 1) - (comma + 1)));
                ArrayList<GDGameLayer> layers = new ArrayList<GDGameLayer>();
                this.collect(source, layers);
                if (layers.isEmpty()) {
                    return "";
                }
                GDObject anyType = this.sourceLayer(layers).gdObject;
                if (!this.variables.has(anyType, path_swtLocal2)) {
                    return "";
                }
                JSONArray wrapper = new JSONArray();
                wrapper.put(this.storageJson(this.variables.get(anyType, path_swtLocal2)));
                string encoded = wrapper.ToString();
                return encoded.Substring(1, (encoded.Length - 1) - (1));
            }
        }
        if ((expression.startsWith("GlobalVarToJSON(") || expression.startsWith("this.gdUtil.GlobalVarToJSON(")) && expression.endsWith(")")) {
            string path_swtLocal3 = this.structurePath(expression.substring(expression.indexOf('(') + 1, expression.Length - 1));
            return (this.variables.has(this.game, path_swtLocal3) ? GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path_swtLocal3))) : "");
        }
        return this.text(expression);
    }

    // throws Exception
    public virtual bool executeAwaited(GDNode[] continuation)
    {
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation);
        return true;
    }

    // throws Exception
    public virtual bool execute()
    {
        return this.execute(-1, GDInstruction.NO_PICK);
    }

    // throws Exception
    public virtual bool executeIndex(int index)
    {
        return this.execute(index, GDInstruction.NO_PICK);
    }

    // throws Exception
    public virtual bool executePicked(GDGameLayer[] picked)
    {
        return this.execute(-1, picked);
    }

    // throws Exception
    public virtual bool executeLinkSource(GDGameLayer[] picked, int slot)
    {
        if (slot < 0 || slot >= picked.Length || picked[slot] == null || picked[slot].isDestroyed()) {
            return false;
        }
        return this.execute(-1, new GDGameLayer[] { picked[slot] });
    }

    // throws Exception
    public virtual bool linkCreated(GDGameLayer created, GDGameLayer source)
    {
        if (created == null || source == null || created.isDestroyed() || source.isDestroyed()) {
            return false;
        }
        GDInstruction.link(created, source);
        return true;
    }

    // throws Exception
    public virtual bool scaleCreatedText(GDGameLayer[] created)
    {
        this.context = GDInstruction.NO_PICK;
        this.selection.clear();
        foreach (GDGameLayer layer in created) {
            if (layer != null && !layer.isDestroyed()) {
                this.selection.add(layer);
            }
        }
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            this.change(this.selection.get(this.selected));
        }
        return !this.selection.isEmpty();
    }

    // throws Exception
    public virtual bool executeExtension(string[] names, object[] objects, int[] ints, long[] longs, float[] floats)
    {
        this.arguments.clear();
        int first = (names.Length > 0 && names[0].isEmpty() ? 1 : 0);
        if (this.type.Equals("BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (first == 1 && objects != null && objects.Length > 0 && objects[0] is global::java.lang.Runnable) {
                (((global::java.lang.Runnable) objects[0])).run();
            }
            return true;
        }
        for (int i = first; i < names.Length; i++) {
            if (objects != null && i < objects.Length && objects[i] != null) {
                object argument = objects[i];
                if (this.type.Equals("CopyArgumentToVariable2") && argument.GetType().isArray()) {
                    int length = global::java.lang.reflect.JavaArray.getLength(argument);
                    object copy = global::java.lang.reflect.JavaArray.newInstance(argument.GetType().getComponentType(), length);
                    Array.Copy((Array) argument, 0, (Array) copy, 0, length);
                    this.arguments.put(names[i], copy);
                } else {
                    this.arguments.put(names[i], argument);
                }
            } else if (ints != null && i < ints.Length) {
                this.arguments.put(names[i], ints[i]);
            } else if (floats != null && i < floats.Length) {
                this.arguments.put(names[i], floats[i]);
            } else if (longs != null && i < longs.Length) {
                this.arguments.put(names[i], longs[i]);
            }
        }
        return this.execute();
    }

    // throws Exception
    public virtual bool storagePicked(object client, GDGameLayer[] layers)
    {
        this.context = layers;
        try {
            return this.storage(((AbeClientInformationInterface) client));
        } finally {
            this.context = GDInstruction.NO_PICK;
        }
    }

    // throws Exception
    public virtual bool storageExists(object client)
    {
        return this.storagePicked(client, GDInstruction.NO_PICK);
    }

    private static readonly GDSceneSave.Definition NO_SAVE_BINDINGS = new GDSceneSave.Definition();
    private GDSceneSave.Definition saveBindings = GDInstruction.NO_SAVE_BINDINGS;
    public virtual GDInstruction withSavedVariable(string name, bool global)
    {
        if (this.saveBindings == GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = new GDSceneSave.Definition();
        }
        this.saveBindings.variable(name, global);
        return this;
    }

    public virtual GDInstruction withSavedSprite(string name, GDExtensionObjectList factory, bool standard, string profiles)
    {
        if (this.saveBindings == GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = new GDSceneSave.Definition();
        }
        this.saveBindings.anyType(name, factory, standard, profiles);
        return this;
    }

    // throws Exception
    public virtual bool storage(AbeClientInformationInterface client)
    {
        if ("SaveState::CreateGameSaveStateInStorage".Equals(this.type) || "SaveState::RestoreGameSaveStateFromStorage".Equals(this.type)) {
            this.state.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), "SaveState::CreateGameSaveStateInStorage".Equals(this.type), client);
            return true;
        }
        if ("DeleteFichier".Equals(this.type)) {
            this.state.deleteStorage(this.s(0), client);
            return true;
        }
        bool cache = this.type.Equals("LoadFile");
        JSONObject record = this.state.load(this.s(0), client, cache);
        if ("GroupExists".Equals(this.type)) {
            JSONObject current = record;
            string key = this.s(1);
            while (!current.has(key)) {
                int split = key.indexOf('/');
                if (split < 0) {
                    return false;
                }
                string group = key.Substring(0, (split) - (0));
                if (!current.has(group) || !(current.get(group) is JSONObject)) {
                    return false;
                }
                current = current.getJSONObject(group);
                key = key.Substring(split + 1);
            }
            return true;
        }
        if ("EcrireFichierExp".Equals(this.type)) {
            this.state.storeValue(this.s(0), record, this.s(1), this.n(2), client);
            return true;
        }
        if ("EcrireFichierTxt".Equals(this.type)) {
            string text = this.p(2);
            string serialized = null;
            if ((text.startsWith("ToJSON(") || text.startsWith("this.gdUtil.ToJSON(")) && text.endsWith(")")) {
                string path = this.structurePath(text.substring(text.indexOf('(') + 1, text.Length - 1));
                serialized = JavaText.toString(this.storageJson(this.variables.get(this.owner(path), path)));
            } else {
                serialized = this.s(2);
            }
            this.state.storeValue(this.s(0), record, this.s(1), serialized, client);
            return true;
        }
        return cache || this.readNumber(record, this.s(1));
    }

    // throws Exception
    private object storageJson(object value)
    {
        if (value == null) {
            return 0;
        }
        if (value is Map<object, object>) {
            JSONObject fields_swtLocal4 = new JSONObject();
            foreach (Map.Entry<object, object> entry in (((Map<object, object>) value)).entrySet()) {
                fields_swtLocal4.put(JavaText.toString(entry.getKey()), this.storageJson(entry.getValue()));
            }
            return fields_swtLocal4;
        }
        if (value.GetType().isArray()) {
            JSONArray items = new JSONArray();
            for (int index = 0; index < global::java.lang.reflect.JavaArray.getLength(value); index++) {
                items.put(this.storageJson(global::java.lang.reflect.JavaArray.get(value, index)));
            }
            return items;
        }
        if (value is GDStructure) {
            JSONObject fields_swtLocal5 = new JSONObject();
            foreach (global::System.Reflection.FieldInfo field in value.GetType().getDeclaredFields()) {
                string key = field.getName();
                if (!Modifier.isPublic(field.getModifiers()) || Modifier.isStatic(field.getModifiers()) || field.isSynthetic() || (key.endsWith("Index") && this.variables.has(value, key.Substring(0, (key.Length - 5) - (0))))) {
                    continue;
                }
                if (!key.endsWith("JSONObject") && !key.endsWith("JSONArray")) {
                    fields_swtLocal5.put(key, this.storageJson(field.get(value)));
                }
            }
            foreach (string member in this.variables.structureKeys(value, new string[0])) {
                if (!fields_swtLocal5.has(member)) {
                    fields_swtLocal5.put(member, this.storageJson(this.variables.get(value, member)));
                }
            }
            return fields_swtLocal5;
        }
        return value;
    }

    // throws Exception
    public virtual bool readNumber(JSONObject record, string path)
    {
        JSONObject current = record;
        string key = path;
        while (!current.has(key)) {
            int slash = key.indexOf('/');
            if (slash < 0) {
                return false;
            }
            string segment = key.Substring(0, (slash) - (0));
            if (!current.has(segment) || !(current.get(segment) is JSONObject)) {
                return false;
            }
            current = current.getJSONObject(segment);
            key = key.Substring(slash + 1);
        }
        if (current.get(key) is JSONObject) {
            current = current.getJSONObject(key);
            key = "value";
            if (!current.has(key)) {
                return false;
            }
        }
        object value = current.get(key);
        if ("ReadStringFromStorage".Equals(this.type) || "LireFichierTxt".Equals(this.type)) {
            this.variables.set(this.owner(this.p(3)), this.p(3), JavaText.toString(value));
            return true;
        }
        if (!(value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) && !(value is string)) {
            return false;
        }
        double number = 0.0;
        try {
            number = JavaOps.parseDouble(JavaText.toString(value));
        } catch (FormatException invalid) {
            return false;
        }
        if (double.IsNaN(number) || double.IsInfinity(number)) {
            return false;
        }
        this.variables.set(this.scene, this.p(3), number);
        return true;
    }

    private static object copyValue(object source)
    {
        if (source is Map<object, object>) {
            HashMap<string, object> result = new HashMap<string, object>();
            Map<object, object> values = ((Map<object, object>) source);
            foreach (object key in values.keySet()) {
                result.put(JavaText.toString(key), GDInstruction.copyValue(values.get(key)));
            }
            return result;
        }
        if (source is ArrayList<object>) {
            ArrayList<object> copy_swtLocal6 = new ArrayList<object>();
            foreach (object child_swtLocal8 in ((ArrayList<object>) source)) {
                copy_swtLocal6.add(GDInstruction.copyValue(child_swtLocal8));
            }
            return copy_swtLocal6;
        }
        if (source.GetType().isArray()) {
            int length = global::java.lang.reflect.JavaArray.getLength(source);
            Type component = source.GetType().getComponentType();
            object copy_swtLocal7 = global::java.lang.reflect.JavaArray.newInstance(component, length);
            if (component.isPrimitive()) {
                Array.Copy((Array) source, 0, (Array) copy_swtLocal7, 0, length);
            } else {
                for (int i = 0; i < length; i++) {
                    object child_swtLocal9 = global::java.lang.reflect.JavaArray.get(source, i);
                    if (child_swtLocal9 != null) {
                        global::java.lang.reflect.JavaArray.set(copy_swtLocal7, i, GDInstruction.copyValue(child_swtLocal9));
                    }
                }
            }
            return copy_swtLocal7;
        }
        return source;
    }

    // throws Exception
    private bool copyToArgument(string argument, string source)
    {
        object target = this.arguments.get(GDInstructionOperands.unquote(argument));
        if (target == null) {
            return false;
        }
        object owner = (this.type.Equals("CopyVariableToArgument") ? this.scene : this.owner(source));
        if (!this.variables.has(owner, source)) {
            return false;
        }
        object copy = GDInstruction.copyValue(this.variables.get(owner, source));
        if (target is string) {
            string path = ((string) target);
            this.variables.set(this.owner(path), path, copy);
            return true;
        }
        if (target is Map<object, object> && copy is Map<object, object>) {
            Map<object, object> destination_swtLocal10 = ((Map<object, object>) target);
            destination_swtLocal10.clear();
            destination_swtLocal10.putAll(((Map<object, object>) copy));
            return true;
        }
        if (target is ArrayList<object> && copy is ArrayList<object>) {
            ArrayList<object> destination_swtLocal11 = ((ArrayList<object>) target);
            destination_swtLocal11.clear();
            destination_swtLocal11.addAll(((ArrayList<object>) copy));
            return true;
        }
        if (target.GetType() == copy.GetType() && target.GetType().isArray() && global::java.lang.reflect.JavaArray.getLength(target) == global::java.lang.reflect.JavaArray.getLength(copy)) {
            Array.Copy((Array) copy, 0, (Array) target, 0, global::java.lang.reflect.JavaArray.getLength(copy));
            return true;
        }
        return false;
    }

    // throws Exception
    private double adjusted(double original)
    {
        return this.adjusted(original, 2);
    }

    // throws Exception
    private double adjusted(double original, int @operator)
    {
        double delta = this.n(@operator + 1);
        switch (this.p(@operator)) {
            case "+":
                return original + delta;
            case "-":
                return original - delta;
            case "*":
                return original * delta;
            case "/":
                return (delta == 0.0 ? original : original / delta);
            case "=":
                return delta;
            default:
                throw new ArgumentException("Audio operator " + this.p(@operator));
        }
    }

    // throws Exception
    private bool adjustAudioChannel()
    {
        int index = ((int) this.n(1));
        GDGlobals.Channel channel = (("ModPlayingOffsetSoundChannel".Equals(this.type) || "SetSoundChannelPitch".Equals(this.type) || "SetSoundChannelVolume".Equals(this.type) ? this.game.soundChannels : this.game.musicChannels)).get(index);
        if (channel == null) {
            return false;
        }
        if ("ModPitchMusicChannel".Equals(this.type) || "SetSoundChannelPitch".Equals(this.type)) {
            GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)));
        } else if (this.type.startsWith("ModPlayingOffset")) {
            double position = this.adjusted(channel.player.getMediaTime() / 1000000.0);
            channel.player.setMediaTime(((long) (Math.Max(0, position) * 1000000)));
        } else {
            GDGlobals.Channel music = channel;
            double volume = Math.Max(0, Math.Min(100, this.adjusted(JavaOps.plus(music.volume, music.volumeFraction))));
            int rounded = ((int) global::java.lang.JavaMath.round(volume));
            if (rounded != music.volume) {
                music.setVolume(rounded);
            }
            music.volume = rounded;
            music.volumeFraction = volume - ((double) rounded);
        }
        return true;
    }

    // throws Exception
    private bool flag(bool current)
    {
        return ("Toggle".Equals(this.p(1)) ? !current : JavaOps.parseBoolean(this.p(1)));
    }

    // throws Exception
    private void toggle(object owner, string path)
    {
        this.variables.set(owner, path, !true.Equals(this.variables.get(owner, path)));
    }

    // throws Exception
    private bool matches(double left, int op)
    {
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1));
    }

    // throws Exception
    private void readStructure(object destination, JSONObject source)
    {
        foreach (object key in source.keysAsArray()) {
            string child = JavaText.toString(key);
            object value = source.get(child);
            if (value is JSONObject && this.variables.has(destination, child)) {
                object nested = this.variables.get(destination, child);
                if (!(nested is string) && !(nested is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) && !(nested is bool)) {
                    this.readStructure(nested, ((JSONObject) value));
                    continue;
                }
            }
            this.variables.set(destination, child, this.jsonValue(value));
        }
    }

    // throws Exception
    private object jsonValue(object item)
    {
        if (item == JSONObject.NULL) {
            return "";
        }
        if (item is JSONObject) {
            HashMap<string, object> structure = new HashMap<string, object>();
            this.readStructure(structure, ((JSONObject) item));
            return structure;
        }
        if (item is JSONArray) {
            JSONArray array = ((JSONArray) item);
            object[] values = new object[array.length()];
            for (int i = 0; i < array.length(); i++) {
                values[i] = this.jsonValue(array.get(i));
            }
            return values;
        }
        return item;
    }

    // throws Exception
    private bool followGroup()
    {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        string layerName = this.selection.get(0).gdObject.gdLayerName;
        double left = double.PositiveInfinity;
        double top = double.PositiveInfinity;
        double right = double.NegativeInfinity;
        double bottom = double.NegativeInfinity;
        foreach (GDGameLayer layer in this.selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            left = Math.Min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"));
            top = Math.Min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"));
            right = Math.Max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"));
            bottom = Math.Max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"));
        }
        if (!double.IsFinite(left)) {
            return false;
        }
        double width = right - left + 2.0 * this.n(2);
        double height = bottom - top + 2.0 * this.n(3);
        bool wrapper = this.type.Equals("FollowObjectsWithCamera::FollowObjectsWithCamera");
        double maximum = this.n((wrapper ? 5 : 4));
        double speed = this.n((wrapper ? 8 : 5));
        double ratio = (speed > 0.0 ? speed : 0.05);
        int screenWidth = this.util.SceneWindowWidth();
        int screenHeight = this.util.SceneWindowHeight();
        double targetZoom = Math.Min((maximum == 0.0 ? 1 : maximum), Math.Min(JavaOps.div(screenWidth, Math.Max(1, width)), JavaOps.div(screenHeight, Math.Max(1, height))));
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", width);
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", height);
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", targetZoom);
        this.state.easeView(layerName, (left + right - ((double) screenWidth)) / 2.0, (top + bottom - ((double) screenHeight)) / 2.0, targetZoom, ratio);
        return true;
    }

    // throws Exception
    private bool copyView()
    {
        string source = this.s(1);
        string destination = this.s(3);
        int left = (this.copySetting(5) ? this.state.cameraLeft(source) : this.state.cameraLeft(destination));
        int top = (this.copySetting(6) ? this.state.cameraTop(source) : this.state.cameraTop(destination));
        this.state.centerWorldView(destination, left, top);
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source));
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(destination, this.state.cameraAngles.getOrDefault(source, 0.0));
        }
        return true;
    }

    private bool copySetting(int index)
    {
        string flag = this.p(index);
        return (flag.Length == 0) || string.Equals("yes", flag, StringComparison.OrdinalIgnoreCase) || string.Equals("true", flag, StringComparison.OrdinalIgnoreCase) || string.Equals("oui", flag, StringComparison.OrdinalIgnoreCase);
    }

    // throws Exception
    private bool travel(int index, GDGameLayer[] picked)
    {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            GDGameLayer actor = this.selection.get(this.selected);
            if (index >= 0 && index != this.selected) {
                continue;
            }
            if (picked.Length > 0 && actor != this.sourceLayerForTravel(picked)) {
                continue;
            }
            if (this.state.paths.speed(actor) > 0 || this.state.paths.found(actor)) {
                continue;
            }
            int minimum = ((int) JavaOps.abs(this.n(3)));
            int maximum = ((int) JavaOps.abs(this.n(4)));
            int distance = this.util.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum));
            int spread = ((int) (180.0 * (1.0 - this.n(6))));
            double direction = ((this.n(5) + this.util.RandomInRange(-spread, spread)) * 0.017453292519943295);
            this.state.paths.destination(actor, actor.getXP() + ((int) global::java.lang.JavaMath.round(distance * Math.Cos(direction))), actor.getYP() + ((int) global::java.lang.JavaMath.round(distance * Math.Sin(direction))));
        }
        return true;
    }

    private GDGameLayer sourceLayerForTravel(GDGameLayer[] picked)
    {
        foreach (GDGameLayer layer in picked) {
            if (layer != null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return this.selection.get(this.selected);
    }

    private int sceneConditionArguments = -1;
    public virtual GDInstruction withSceneCondition(GDNode node, int count)
    {
        this.behaviorExpressions.put(this.type, node);
        this.sceneConditionArguments = count;
        return this;
    }

    // throws Exception
    private bool evaluateSceneCondition(int index, GDGameLayer[] picked)
    {
        GDNode node = this.behaviorExpressions.get(this.type);
        if (this.sceneConditionArguments == 0) {
            node.processExtensionParams(new object[1], new int[1], new long[1], new float[1]);
            return this.inverted != true.Equals(node.getReturnValue());
        }
        this.collect(this.p(1), this.selection);
        for (int i = 0; i < this.selection.size(); i++) {
            GDGameLayer layer = this.selection.get(i);
            if (index >= 0 && index != i) {
                continue;
            }
            if (picked.Length > 0 && this.sourceLayer(this.selection) != layer) {
                continue;
            }
            node.processExtensionParams(new object[] { "", layer }, new int[2], new long[2], new float[2]);
            if (true.Equals(node.getReturnValue())) {
                return !this.inverted;
            }
        }
        return this.inverted;
    }

    public virtual GDInstruction withSettingsClient(AbeClientInformationInterface client)
    {
        this.state.dialogs.bind(client);
        return this;
    }

    private double noticeDistance = 0.0;
    private double noticeSeconds = 0.0;
    public virtual GDInstruction withFloatingLabel(double distance, double seconds)
    {
        this.noticeDistance = distance;
        this.noticeSeconds = seconds;
        return this;
    }

    private string directoryResult = "";
    public virtual GDInstruction afterDirectoryCreation(string result)
    {
        this.directoryResult = result;
        return this;
    }

    // throws Exception
    private bool transition(bool start)
    {
        this.collect(this.p(0), this.selection);
        bool matched = false;
        foreach (GDGameLayer layer in this.selection) {
            if (layer.isDestroyed()) {
                continue;
            }
            if (!start) {
                matched |= layer.transition.Length != 0 && layer.transition[0].ended();
            } else if (layer.transition.Length == 0 || layer.transition[0].ended()) {
                string color = this.s(2);
                layer.transition = new GDFlashTransition[] { new GDFlashTransition(this.state, ((color.Length == 0) ? 0 : GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), ((this.p(6).Length == 0) ? 255 : ((int) this.n(6)))) };
                matched = true;
            }
        }
        return this.inverted != matched;
    }

    // throws Exception
    private bool dialogueBox()
    {
        this.collect(this.p(0), this.selection);
        string operation = this.type.Substring(this.type.lastIndexOf("::") + 2);
        long frame = this.state.frameIndex();
        bool matches = false;
        foreach (GDGameLayer layer in this.selection) {
            GDDialogueBox box = layer.dialogueBox;
            if (box == GDDialogueBox.EMPTY) {
                continue;
            }
            box.input(this.state, layer);
            switch (operation) {
                case "IsOpen":
                    matches |= box.isOpen();
                    continue;
                case "IsTyping":
                    matches |= box.typing();
                    continue;
                case "IsWaitingForChoice":
                    matches |= box.waiting();
                    continue;
                case "WasFinished":
                    matches |= box.finished(frame);
                    continue;
                case "HasJustAdvanced":
                    matches |= box.advanced(frame);
                    continue;
                case "WasTypedCharacter":
                    matches |= box.typed(frame);
                    continue;
                case "WasChoicePicked":
                    matches |= box.chose(frame);
                    continue;
                case "IsChoicePicked":
                    matches |= box.chose(frame) && box.picked(frame).Equals(this.s(1));
                    continue;
                case "Open":
                    box.open(this.state);
                    break;
                case "Close":
                    box.close(this.state);
                    break;
                case "Clear":
                    box.clear();
                    break;
                case "SkipTyping":
                    box.skip();
                    break;
                case "Advance":
                    box.advance(this.state);
                    break;
                case "AddLine":
                case "ShowLine":
                    box.addLine(this.state, this.s(1), this.s(2), this.s(3), operation.Equals("ShowLine"));
                    break;
                case "AddChoice":
                    box.addChoice(this.s(1), this.s(2));
                    break;
                case "SetTypingSpeed":
                    box.setSpeed(this.n(1));
                    break;
                case "SetShouldPauseGame":
                    box.setPause(this.state, string.Equals("yes", this.p(1), StringComparison.OrdinalIgnoreCase) || JavaOps.parseBoolean(this.p(1)));
                    break;
                case "SetShouldShowPortrait":
                    box.setPortrait(string.Equals("yes", this.p(1), StringComparison.OrdinalIgnoreCase) || JavaOps.parseBoolean(this.p(1)));
                    break;
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }

    private static readonly string[][] NO_TESTER_CONTROLS = JavaOps.array2<string>(0, 0);
    private string[][] testerControls = GDInstruction.NO_TESTER_CONTROLS;
    private int testerWidth = 0;
    private int testerHeight = 0;
    private int testerSceneWidth = 0;
    private int testerSceneHeight = 0;
    public virtual GDInstruction withGamepadTester(string[][] controls, int width, int height, int sceneWidth, int sceneHeight)
    {
        this.testerControls = controls;
        this.testerWidth = width;
        this.testerHeight = height;
        this.testerSceneWidth = sceneWidth;
        this.testerSceneHeight = sceneHeight;
        return this;
    }

    // throws Exception
    private bool weaponHud()
    {
        this.collect(this.p(0), this.selection);
        string operation = this.type.Substring(this.type.lastIndexOf("::") + 2);
        bool matched = false;
        foreach (GDGameLayer layer in this.selection) {
            GDWeaponHud hud = layer.weaponHud;
            if (hud == GDWeaponHud.EMPTY) {
                continue;
            }
            switch (operation) {
                case "WasWeaponChanged":
                    matched |= hud.changed(this.state, layer);
                    continue;
                case "SetSlot":
                    hud.setSlot(((int) this.n(1)), this.s(3), ((int) this.n(5)), ((int) this.n(6)), ((int) this.n(7)), "yes".Equals(this.p(8)) || JavaOps.parseBoolean(this.p(8)));
                    break;
                case "SelectSlot":
                    hud.select(((int) this.n(1)), this.state.frameIndex());
                    break;
                case "SetAmmo":
                    hud.ammo(((int) this.n(1)), ((int) this.n(2)), ((int) this.n(3)));
                    break;
                case "SetReloadTimeLeft":
                    hud.reload(this.n(1), this.n(2));
                    break;
                case "TriggerFireFlash":
                case "TriggerEmptyFlash":
                    hud.flash(DateTimeOffset.Now.ToUnixTimeMilliseconds(), operation.Equals("TriggerEmptyFlash"));
                    break;
                default:
                    return false;
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    // throws Exception
    private bool upgradePicker()
    {
        this.collect(this.p(0), this.selection);
        string operation = this.type.Substring(this.type.lastIndexOf("::") + 2);
        long frame = this.state.frameIndex();
        bool matches = false;
        foreach (GDGameLayer layer in this.selection) {
            GDUpgradePicker picker = layer.upgradePicker;
            if (picker == GDUpgradePicker.EMPTY) {
                continue;
            }
            picker.input(this.state, layer);
            switch (operation) {
                case "IsOpen":
                    matches |= picker.isOpen();
                    continue;
                case "WasCardPicked":
                    matches |= picker.wasPicked(frame);
                    continue;
                case "IsCardPicked":
                    matches |= picker.picked(frame, this.s(1));
                    continue;
                case "WasRerolled":
                    matches |= picker.rerolled(frame);
                    continue;
                case "Clear":
                    picker.clear();
                    break;
                case "AddCard":
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7));
                    break;
                case "SetTitle":
                    picker.title = this.s(1);
                    break;
                case "SetSubtitle":
                    picker.subtitle = this.s(1);
                    break;
                case "SetRerollText":
                    picker.rerollText = this.s(1);
                    break;
                case "SetRerollCount":
                    picker.rerolls = Math.Max(0, ((int) this.n(1)));
                    break;
                case "Open":
                    picker.open(this.state);
                    break;
                case "Close":
                    picker.close(this.state);
                    break;
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }

    // throws Exception
    private bool inventory()
    {
        this.collect(this.p(0), this.selection);
        string op = this.type.Substring(this.type.lastIndexOf("::") + 2);
        bool matched = false;
        foreach (GDGameLayer layer in this.selection) {
            GDShopDialog shop = layer.shop;
            if (shop == GDShopDialog.EMPTY) {
                continue;
            }
            shop.input(this.state, layer);
            switch (op) {
                case "IsOpen":
                    matched |= layer.isVisible();
                    continue;
                case "IsItemBought":
                    matched |= !shop.bought().isEmpty();
                    continue;
                case "WasItemBought":
                    matched |= shop.bought().Equals(this.s(1));
                    continue;
                case "IsPurchaseFailed":
                    matched |= !shop.failure().isEmpty();
                    continue;
                case "WasClosed":
                    matched |= shop.closed(this.state.frameIndex());
                    continue;
                case "IsItemLocked":
                    matched |= shop.known(this.s(1)) && shop.item(this.s(1)).locked;
                    continue;
                case "Open":
                    shop.open(layer, this.state.frameIndex());
                    break;
                case "Amount":
                    matched |= this.matches(shop.amount(), 1);
                    continue;
                case "SetAmount":
                    shop.amount(((int) this.adjusted(shop.amount(), 1)));
                    break;
                case "SetAmountInstantly":
                    shop.amount(((int) this.n(1)));
                    break;
                case "SetMoney":
                    shop.money(this.s(1), ((int) this.n(2)));
                    break;
                case "AddItem":
                    shop.add(this.s(1), this.s(2), this.s(3), ((int) this.n(4)), this.s(5), this.s(6));
                    break;
                case "AddItemsFromVariable": {
                    string source = this.p(1);
                    object values = this.variables.get(this.owner(source), source);
                    for (int i = 0; this.variables.has(values, (i).ToString()); i++) {
                        object row = this.variables.get(values, (i).ToString());
                        shop.add(JavaText.toString(this.variables.get(row, "Id")), JavaText.toString(this.variables.get(row, "Title")), JavaText.toString(this.variables.get(row, "Description")), ((int) this.numericVariable(row, "Price")), JavaText.toString(this.variables.get(row, "Icon")), JavaText.toString(this.variables.get(row, "Category")));
                    }
                    break;
                }
                case "SaveToVariable":
                case "LoadFromVariable": {
                    string path = this.p(1) + ".ShopInventory";
                    if ("SaveToVariable".Equals(op)) {
                        this.variables.set(this.owner(path), path, shop.save());
                    } else if (this.variables.has(this.owner(path), path)) {
                        shop.load(JavaText.toString(this.variables.get(this.owner(path), path)));
                    }
                    break;
                }
                default: {
                    string id = this.s(1);
                    if (!shop.known(id)) {
                        continue;
                    }
                    GDShopDialog.Item item = shop.item(id);
                    switch (op) {
                        case "SetItemMaxLevel":
                            item.max = Math.Max(0, ((int) this.n(2)));
                            break;
                        case "SetItemLevel":
                            item.level = Math.Max(0, ((int) this.n(2)));
                            break;
                        case "SetItemPriceMultiplier":
                            item.multiplier = Math.Max(0, this.n(2));
                            break;
                        case "SetItemCurrency":
                            item.currency = this.s(2);
                            break;
                        case "SetItemCanBeEquipped":
                            item.equip = "yes".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2));
                            break;
                        case "EquipItem":
                            shop.equip(item);
                            break;
                        case "LockItem":
                            item.locked = "yes".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2));
                            item.lockReason = this.s(3);
                            break;
                        default:
                            return false;
                    }
                    break;
                }
            }
            matched = true;
        }
        return this.inverted != matched;
    }

    // throws Exception
    private bool dialog()
    {
        if (this.type.Equals("SettingsDialog::IsToggleOn")) {
            return this.inverted != (this.state.dialogs.number(this.s(1)) >= 0.5);
        }
        if (this.type.Equals("SettingsDialog::ChoiceValue")) {
            return this.inverted != GDInstructionOperands.compare(this.state.dialogs.label(this.s(3)).compareTo(this.s(2)), this.p(1), 0);
        }
        this.collect(this.p(0), this.selection);
        string operation = this.type.Substring(this.type.lastIndexOf("::") + 2);
        bool matched = false;
        foreach (GDGameLayer layer in this.selection) {
            GDSettingsDialog dialog = layer.dialog;
            if (dialog == GDSettingsDialog.EMPTY) {
                continue;
            }
            dialog.input(this.state, layer);
            switch (operation) {
                case "AddSlider":
                    dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8));
                    break;
                case "AddChoice":
                    dialog.choice(this.state, this.s(1), this.s(2), this.s(3), ((int) this.n(4)), this.s(5));
                    break;
                case "AddToggle":
                    dialog.toggle(this.state, this.s(1), this.s(2), string.Equals("yes", this.p(3), StringComparison.OrdinalIgnoreCase) || JavaOps.parseBoolean(this.p(3)), this.s(4));
                    break;
                case "SetDescription":
                    dialog.describe(this.s(1), this.s(2));
                    break;
                case "Open":
                    dialog.open(this.state, layer);
                    break;
                case "IsOpen":
                    matched |= layer.isVisible();
                    continue;
                case "WasClosed":
                    matched |= dialog.wasClosed(this.state.frameIndex());
                    continue;
                case "WasAnySettingChanged":
                    matched |= dialog.changed(this.state.frameIndex());
                    continue;
                case "IsSelectionMoved":
                    matched |= dialog.moved(this.state.frameIndex());
                    continue;
                case "IsButtonClicked":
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
    public virtual GDInstruction withAbsorptionSlots(int source, int target)
    {
        this.absorptionSource = source;
        this.absorptionTarget = target;
        return this;
    }

    // throws Exception
    private bool execute(int index, GDGameLayer[] picked)
    {
        this.context = picked;
        this.selection.clear();
        this.selected = 0;
        if (!(this.directoryResult.Length == 0) && !GDDirectories.OK.Equals(this.variables.get(this.scene, this.directoryResult))) {
            return false;
        }
        if (this.type.Equals("Absorbus::PlaceImage") || this.type.Equals("Absorbus::RemoveWithImage") || this.type.Equals("Absorbus::Absorb") || this.type.Equals("Absorbus::AreGoingNearer")) {
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget);
        }
        if (this.type.startsWith("JointConnector::")) {
            return GDJointConnector.execute(this, this.type, picked, index);
        }
        if (this.type.Equals("DungeonGenerator::GenerateDungeonRooms") || this.type.Equals("DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator.generate(this, this.type.endsWith("Cave"), this.namedObjects, this.dungeonImages);
        }
        if (this.type.Equals("DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection);
            return this.inverted != (!this.selection.isEmpty() && this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0);
        }
        if (this.type.startsWith("DialogueTree::")) {
            return this.inverted != this.state.dialogue.execute(this, this.type.Substring("DialogueTree::".Length), this.state.frameIndex());
        }
        if (this.type.startsWith("BoidsMovement::BoidsMovement::")) {
            string operation_swtLocal12 = this.type.Substring(this.type.lastIndexOf("::") + 2);
            if ("MoveToObject".Equals(operation_swtLocal12)) {
                this.collect(this.p(2), this.selection);
                if (this.selection.isEmpty()) {
                    return false;
                }
                GDGameLayer target_swtLocal32 = this.selection.get(0);
                this.collect(this.p(0), this.selection);
                double weight_swtLocal25 = this.n(3);
                foreach (GDGameLayer bird_swtLocal22 in this.selection) {
                    this.state.flock.seek(bird_swtLocal22, target_swtLocal32, weight_swtLocal25);
                }
            } else if ("MoveToPosition".Equals(operation_swtLocal12)) {
                double x_swtLocal26 = this.n(2);
                double y_swtLocal29 = this.n(3);
                double weight_swtLocal24 = this.n(4);
                this.collect(this.p(0), this.selection);
                foreach (GDGameLayer bird_swtLocal21 in this.selection) {
                    this.state.flock.seek(bird_swtLocal21, x_swtLocal26, y_swtLocal29, weight_swtLocal24);
                }
            } else if ("AvoidObject".Equals(operation_swtLocal12)) {
                double radius = this.n(3);
                double weight_swtLocal23 = this.n(4);
                ArrayList<GDGameLayer> obstacles = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), obstacles);
                this.collect(this.p(0), this.selection);
                foreach (GDGameLayer bird_swtLocal20 in this.selection) {
                    foreach (GDGameLayer obstacle in obstacles) {
                        if (bird_swtLocal20 != obstacle) {
                            this.state.flock.avoid(bird_swtLocal20, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight_swtLocal23);
                        }
                    }
                }
            } else if (operation_swtLocal12.startsWith("Set")) {
                this.collect(this.p(0), this.selection);
                string key_swtLocal14 = operation_swtLocal12.Substring(3);
                double value_swtLocal17 = this.n(2);
                foreach (GDGameLayer bird_swtLocal19 in this.selection) {
                    this.state.flock.set(bird_swtLocal19, key_swtLocal14, value_swtLocal17);
                }
            }
            return true;
        }
        if (this.type.Equals("GameOverDialog::GameOverDialog::SetScore") || this.type.Equals("GameOverDialog::GameOverDialog::IsRetryClicked")) {
            this.collect(this.p(0), this.selection);
            bool accepted = false;
            foreach (GDGameLayer dialogLayer in this.selection) {
                GDGameOverDialog gameOver = dialogLayer.gameOverDialog;
                if (gameOver == GDGameOverDialog.EMPTY) {
                    continue;
                }
                if (this.type.endsWith("::SetScore")) {
                    gameOver.setScore(((int) this.n(1)));
                    accepted = true;
                } else {
                    accepted |= gameOver.retryClicked(this.state, dialogLayer);
                }
            }
            return this.inverted != accepted;
        }
        if (this.state.quests.enabled && (this.type.startsWith("InventoryUI::") || this.type.startsWith("Objectives::") || this.type.startsWith("ObjectiveMarker::") || this.type.startsWith("PauseMenu::PauseDialog::") || this.type.Equals("Inventories::SetItemCount") || this.type.Equals("Inventories::SetIsItemEquipped") || this.type.Equals("Inventories::RemoveItem"))) {
            return this.inverted != this.state.quests.process(this, this.type);
        }
        if (this.type.startsWith("CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection);
            string operation_swtLocal13 = this.type.Substring(this.type.lastIndexOf("::") + 2);
            bool matched = false;
            foreach (GDGameLayer layer_swtLocal36 in this.selection) {
                if (layer_swtLocal36.characterSelector != GDCharacterSelector.EMPTY) {
                    matched |= layer_swtLocal36.characterSelector.process(this, layer_swtLocal36, operation_swtLocal13);
                }
            }
            return this.inverted != matched;
        }
        if (this.type.startsWith("WeaponHUD::WeaponHUD::")) {
            return this.weaponHud();
        }
        if (this.type.startsWith("UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker();
        }
        if (this.type.startsWith("DialogueBox::DialogueBox::")) {
            return this.dialogueBox();
        }
        if (this.type.Equals("FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true);
        }
        if (this.type.Equals("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false);
        }
        if (this.type.startsWith("Shop::ShopDialog::") || this.type.startsWith("Shop::CurrencyCounter::")) {
            return this.inventory();
        }
        if (this.type.Equals("FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection);
            if (this.selection.isEmpty()) {
                return false;
            }
            GDGameLayer label = this.selection.get(this.selection.size() - 1);
            label.floatingLabel = this.s(2);
            this.state.tweens.start(label, "Notice", false, label.getYP() - this.noticeDistance, "easeOutQuad", this.state.sceneTime(), ((long) (1000.0 * this.noticeSeconds)), true);
            return true;
        }
        if (this.type.startsWith("SettingsDialog::") || this.type.startsWith("PauseMenu::PauseDialog::")) {
            return this.dialog();
        }
        if (this.type.startsWith("TitleMenu::TitleMenu::")) {
            string name_swtLocal38 = this.p(0);
            this.collect(name_swtLocal38, this.selection);
            bool check = this.type.endsWith("::WasAnyButtonClicked");
            bool clicked = false;
            foreach (GDGameLayer layer_swtLocal37 in this.selection) {
                GDTitleMenu menu = layer_swtLocal37.titleMenu;
                if (menu == GDTitleMenu.EMPTY) {
                    continue;
                }
                if (check && menu.input(this.state, layer_swtLocal37)) {
                    this.state.titleClicks.put(name_swtLocal38, menu.clicked());
                    clicked = true;
                } else if (this.type.endsWith("::SetButtonEnabled")) {
                    menu.enable(this.s(1), string.Equals("yes", this.p(2), StringComparison.OrdinalIgnoreCase) || string.Equals("true", this.p(2), StringComparison.OrdinalIgnoreCase));
                } else if (this.type.endsWith("::ShowMenu") || this.type.endsWith("::HideMenu")) {
                    menu.show(layer_swtLocal37, this.type.endsWith("::ShowMenu"));
                }
            }
            if (check && !clicked) {
                this.state.titleClicks.remove(name_swtLocal38);
            }
            return !check || this.inverted != clicked;
        }
        if (this.choiceBounds.Length > 0) {
            this.collect(this.choiceName, this.selection);
            foreach (GDGameLayer choice in this.selection) {
                if (this.state.choiceClicked(choice, this.choiceBounds)) {
                    return !this.inverted;
                }
            }
            return this.inverted;
        }
        if ("RTSUnitSelection::IsSelected".Equals(this.type) || "RTSUnitSelection::IsPreSelected".Equals(this.type)) {
            this.collect(this.p(1), this.selection);
            bool pending = this.type.endsWith("::IsPreSelected");
            foreach (GDGameLayer unit in picked) {
                if (unit != null && this.selection.contains(unit)) {
                    return this.inverted != this.state.unitSelection.contains(unit, pending);
                }
            }
            for (int i_swtLocal40 = 0; i_swtLocal40 < this.selection.size(); i_swtLocal40++) {
                GDGameLayer candidate_swtLocal42 = this.selection.get(i_swtLocal40);
                if (index >= 0 && i_swtLocal40 != index) {
                    continue;
                }
                if (this.inverted != this.state.unitSelection.contains(candidate_swtLocal42, pending)) {
                    return true;
                }
            }
            return false;
        }
        if (this.type.Equals("TileMapTools::TileIdAtObject")) {
            return this.gridCell();
        }
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked);
        }
        string name_swtLocal39 = this.p(0);
        switch (this.type) {
            case "ObjectSlicer::SliceObjectIntoPieces":
                return this.sliceObjects(picked);
            case "CreateByName":
                {
                    string requested = this.s(2);
                    if (!this.namedObjects.containsKey(requested)) {
                        return false;
                    }
                    GDGameLayer created_swtLocal48 = this.namedObjects.get(requested).create(this.state, ((int) this.n(3)), ((int) this.n(4)), this.s(5));
                    this.pick(picked, created_swtLocal48);
                    return true;
                }
            case "TileMapTools::SnapOnTile":
            case "TileMapTools::SetTileIdAtObject":
            case "TileMapTools::RemoveTileAtObject":
                return this.gridCell();
            case "RTSUnitSelection::RTSUnitSelection":
                {
                    if (this.selectionBoxes.Length == 0) {
                        return false;
                    }
                    GDExtensionObjectList boxes = this.selectionBoxes[0];
                    if (boxes.instances.size() == 0) {
                        boxes.create(this.state, 0, 0, this.s(3));
                    }
                    GDGameLayer painter_swtLocal50 = ((GDGameLayer) boxes.instances.get(0));
                    painter_swtLocal50.gdObject.zOrder = ((int) this.n(4));
                    painter_swtLocal50.setPosition(painter_swtLocal50.getXP(), painter_swtLocal50.getYP(), painter_swtLocal50.gdObject.zOrder);
                    this.state.updateDepth(painter_swtLocal50);
                    this.collect(this.p(1), this.selection);
                    this.state.unitSelection.update(this.state, this.selection, painter_swtLocal50, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor);
                    return true;
                }
            case "RoomBasedCameraMovement::ActiveRoomChanged":
                return this.inverted != this.state.roomCamera.changed;
            case "RoomBasedCameraMovement::IsCameraMoving":
                return this.inverted != this.state.roomCamera.moving;
            case "RoomBasedCameraMovement::IsCameraZooming":
                return this.inverted != this.state.roomCamera.zooming;
            case "RoomBasedCameraMovement::MoveCameraToActiveRoom":
                {
                    this.collect(this.p(1), this.selection);
                    ArrayList<GDGameLayer> triggers = new ArrayList<GDGameLayer>();
                    this.collect(this.p(2), triggers);
                    if (triggers.isEmpty()) {
                        return false;
                    }
                    this.state.roomCamera.follow(this.state, this.selection, triggers.get(0).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util.SceneWindowWidth(), this.util.SceneWindowHeight());
                    return true;
                }
            case "Noise::Create":
                this.state.noiseFrequencies.putIfAbsent(this.s(1), 1.0);
                return true;
            case "Noise::SetSeed":
                this.state.noise.setSeed(((int) this.n(1)));
                return true;
            case "Noise::SetFrequency":
                this.state.noiseFrequencies.put(this.s(2), this.n(1));
                return true;
            case "Noise::SetOctaves":
                this.state.noiseOctaves.put(this.s(2), Math.Max(1, ((int) this.n(1))));
                return true;
            case "Noise::SetPersistence":
                this.state.noisePersistence.put(this.s(2), this.n(1));
                return true;
            case "Noise::SetLacunarity":
                this.state.noiseLacunarity.put(this.s(2), this.n(1));
                return true;
            case "Checkpoints::SaveCheckpoint":
            case "Checkpoints::CheckpointExist":
            case "Checkpoints::LoadCheckpoint":
                {
                    this.collect(this.p(1), this.selection);
                    bool save = this.type.endsWith("::SaveCheckpoint");
                    bool exists = this.type.endsWith("::CheckpointExist");
                    if (this.selection.isEmpty()) {
                        return exists && this.inverted;
                    }
                    string key_swtLocal15 = this.s((save ? 4 : (exists ? 2 : 3)));
                    string horizontal_swtLocal52 = "__Checkpoints.Position.X" + JavaText.of(key_swtLocal15);
                    string vertical = "__Checkpoints.Position.Y" + JavaText.of(key_swtLocal15);
                    if (save) {
                        double x_swtLocal27 = this.n(2);
                        double y_swtLocal30 = this.n(3);
                        bool selectedOwner_swtLocal54 = false;
                        foreach (GDGameLayer candidate_swtLocal43 in this.context) {
                            if (this.selection.contains(candidate_swtLocal43)) {
                                selectedOwner_swtLocal54 = true;
                                break;
                            }
                        }
                        foreach (GDGameLayer owner_swtLocal56 in this.selection) {
                            if (selectedOwner_swtLocal54 && owner_swtLocal56 != this.sourceLayer(this.selection)) {
                                continue;
                            }
                            this.variables.set(owner_swtLocal56.gdObject, horizontal_swtLocal52, x_swtLocal27);
                            this.variables.set(owner_swtLocal56.gdObject, vertical, y_swtLocal30);
                        }
                        return true;
                    }
                    GDObject owner_swtLocal57 = this.sourceLayer(this.selection).gdObject;
                    bool present = this.variables.has(owner_swtLocal57, horizontal_swtLocal52) && this.variables.has(owner_swtLocal57, vertical);
                    if (exists) {
                        return this.inverted != present;
                    }
                    if (!present && (string.Equals("yes", this.p(4), StringComparison.OrdinalIgnoreCase) || string.Equals("true", this.p(4), StringComparison.OrdinalIgnoreCase))) {
                        return true;
                    }
                    int x_swtLocal28 = (present ? ((int) this.numericVariable(owner_swtLocal57, horizontal_swtLocal52)) : 0);
                    int y_swtLocal31 = (present ? ((int) this.numericVariable(owner_swtLocal57, vertical)) : 0);
                    ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
                    this.collect(this.p(2), targets);
                    foreach (GDGameLayer target_swtLocal33 in targets) {
                        target_swtLocal33.setPosition(x_swtLocal28, y_swtLocal31, target_swtLocal33.getZP());
                        target_swtLocal33.updateGDObject(0);
                    }
                    return true;
                }
            case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject":
                {
                    GDExtensionObjectList copies = this.namedObjects.get(this.p(1));
                    if (copies == null) {
                        return false;
                    }
                    copies.createGrid(this.state, ((int) this.n(2)), ((int) this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), ((int) this.n(10)));
                    return true;
                }
            case "RectangularFloodFill::RectangularFloodFill":
                {
                    if (this.floodTiles.Length == 0) {
                        return false;
                    }
                    this.collect(this.p(1), this.selection);
                    foreach (GDGameLayer rectangle in this.selection) {
                        this.floodTiles[0].fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), ((int) this.n(6)));
                    }
                    return true;
                }
            case "ChatBubble::ChatBubble::DrawChatBubble":
            case "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag":
                this.collect(name_swtLocal39, this.selection);
                if (this.selection.isEmpty() || this.bubble == GDChatBubble.NONE) {
                    return false;
                }
                this.bubble.update(((int) this.n(2)), ((int) this.n(3)), this.bubbleString(0), this.bubbleString(1));
                return true;
            case "SpriteMasking::Mask": {
                ArrayList<GDGameLayer> masks = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), masks);
                if (masks.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer masked_swtLocal59 in this.selection) {
                    masked_swtLocal59.clipToSprite(masks.get(0), this.maskAnchorX, this.maskAnchorY);
                }
                return !this.selection.isEmpty();
            }
            case "SpriteMasking::MaskWithShapePainter": {
                ArrayList<GDGameLayer> painters = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), painters);
                if (painters.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer masked_swtLocal60 in this.selection) {
                    masked_swtLocal60.fieldMask = painters.get(0).field;
                }
                return !this.selection.isEmpty();
            }
            case "CurvedMovement::CreatePathFromSvg":
                this.state.curves.create(this.s(1), this.s(2));
                return true;
            case "CurvedMovement::ScalePath":
                this.state.curves.scale(this.s(1), this.n(2), this.n(3));
                return true;
            case "SetSceneVariableAsBoolean": {
                object beforeFlag = (this.variables.has(this.scene, name_swtLocal39) ? this.variables.get(this.scene, name_swtLocal39) : null);
                bool sceneFlag = this.flag((beforeFlag is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) beforeFlag))) != 0 : true.Equals(beforeFlag)));
                if (beforeFlag is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
                    this.variables.set(this.scene, name_swtLocal39, (sceneFlag ? 1 : 0));
                } else {
                    this.variables.set(this.scene, name_swtLocal39, sceneFlag);
                }
                return true;
            }
            case "SceneVariableAsBoolean": {
                object flagValue = this.variables.get(this.scene, name_swtLocal39);
                bool actualFlag = (flagValue is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) flagValue))) != 0 : true.Equals(flagValue));
                return this.inverted != (actualFlag == JavaOps.parseBoolean(this.p(1)));
            }
            case "ToggleSceneVariableAsBoolean":
                this.toggle(this.scene, name_swtLocal39);
                return true;
            case "ToggleGlobalVariableAsBoolean":
                this.toggle(this.game, name_swtLocal39);
                return true;
            case "PushNumber":
            case "SceneVariablePushNumber":
                this.variables.resize((this.type.Equals("PushNumber") ? this.owner(name_swtLocal39) : this.scene), name_swtLocal39, 0, this.n(1), true);
                return true;
            case "GlobalVariablePushString":
            case "PushString":
                this.variables.pushString((this.type.Equals("GlobalVariablePushString") ? this.game : this.owner(name_swtLocal39)), name_swtLocal39, this.s(1));
                return true;
            case "ArrayTools::AppendAll":
                this.variables.appendAll(this.scene, this.p(1), this.p(2));
                return true;
            case "ArrayTools::ObjectShuffle":
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer targetLayer in this.selection) {
                    this.variables.reorder(targetLayer.gdObject, this.p(2), true);
                }
                return true;
            case "ArrayTools::Shuffle":
            case "ArrayTools::Sort":
                this.variables.reorder(this.scene, this.p(1), this.type.Equals("ArrayTools::Shuffle"));
                return true;
            case "VariableClearChildren":
            case "ClearVariableChildren": {
                object owner_swtLocal58 = this.owner(name_swtLocal39);
                object children = this.variables.get(owner_swtLocal58, name_swtLocal39);
                if (children is string[][]) {
                    this.variables.set(owner_swtLocal58, name_swtLocal39, JavaOps.array2<string>(0, 0));
                } else if (children != null && children.GetType().isArray()) {
                    this.variables.set(owner_swtLocal58, name_swtLocal39, global::java.lang.reflect.JavaArray.newInstance(children.GetType().getComponentType(), 0));
                } else if (children is HashMap<object, object>) {
                    (((HashMap<object, object>) children)).clear();
                }
                return true;
            }
            case "SceneVariableRemoveAt":
            case "GlobalVariableRemoveAt":
                this.variables.removeAt((this.type.Equals("GlobalVariableRemoveAt") ? this.game : this.scene), name_swtLocal39, ((int) this.n(1)));
                return true;
            case "SceneVariableChildCount":
                return this.inverted != this.matches(this.variables.count(this.scene, name_swtLocal39), 1);
            case "RemoveVariableAt":
                this.variables.resize(this.owner(name_swtLocal39), name_swtLocal39, ((int) this.n(1)), 0, false);
                return true;
            case "VariableRemoveChild":
                this.variables.removeChild(this.owner(name_swtLocal39), name_swtLocal39, this.s(1));
                return true;
            case "VariableChildExists2":
                return this.inverted != this.variables.has(this.owner(name_swtLocal39), JavaText.of(name_swtLocal39) + "." + this.s(1));
            case "VariableChildCount":
                return this.inverted != this.matches(this.variables.count(this.owner(name_swtLocal39), name_swtLocal39), 1);
            case "CompareArgumentAsNumber":
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name_swtLocal39)), 1);
            case "CopyVariableToArgument":
            case "CopyVariableToArgument2":
                return this.copyToArgument(name_swtLocal39, this.structurePath(this.p(1)));
            case "CopyArgumentToVariable2": {
                string key_swtLocal16 = GDInstructionOperands.unquote(name_swtLocal39);
                if (!this.arguments.containsKey(key_swtLocal16)) {
                    return false;
                }
                string destination = this.structurePath(this.p(1));
                this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key_swtLocal16)));
                return true;
            }
            case "SendAsyncRequest":
                this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), new GDNode[0]);
                return true;
            case "UnloadFile":
                this.state.unloadStorage(this.s(0));
                return true;
            case "SpatialSound::SetSoundPosition":
                this.game.positionSound(((int) this.n(1)), this.n(2), this.n(3), this.n(4));
                return true;
            case "SpatialSound::SetListenerPosition":
                this.game.moveListener(this.n(0), this.n(1), this.n(2));
                return true;
            case "GlobalVariableAsBoolean": {
                object globalFlag = this.variables.get(this.game, name_swtLocal39);
                bool activeFlag = (globalFlag is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) globalFlag))) != 0 : true.Equals(globalFlag));
                return this.inverted != (activeFlag == JavaOps.parseBoolean(this.p(1)));
            }
            case "SetGlobalVariableAsBoolean":
                this.variables.set(this.game, name_swtLocal39, JavaOps.parseBoolean(this.p(1)));
                return true;
            case "GlobalVolume":
                return this.inverted != this.matches(this.game.masterVolume(), 1);
            case "Toolbar::SelectedTool":
                return this.inverted != GDInstructionOperands.compare(this.state.selectedTool.compareTo(this.s(2)), this.p(1), 0);
            case "Toolbar::SetTool":
                this.state.selectedTool = this.s(2);
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer button_swtLocal61 in this.selection) {
                    this.state.setSwitch(button_swtLocal61, this.state.selectedTool.Equals(this.variables.get(button_swtLocal61.gdObject, "BuildingName")));
                }
                return true;
            case "Toolbar::UpdateToolSelection":
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer button_swtLocal62 in this.selection) {
                    if (this.state.justSwitched(button_swtLocal62, true)) {
                        foreach (GDGameLayer otherButton in this.selection) {
                            if (otherButton != button_swtLocal62) {
                                this.state.setSwitch(otherButton, false);
                            }
                        }
                        break;
                    }
                }
                this.state.selectedTool = "None";
                foreach (GDGameLayer button_swtLocal63 in this.selection) {
                    if (this.state.@checked(button_swtLocal63)) {
                        this.state.selectedTool = JavaText.valueOf(this.variables.get(button_swtLocal63.gdObject, "BuildingName"));
                        break;
                    }
                }
                return true;
            case "SetGlobalVolume":
            case "ModGlobalVolume":
                this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1));
                return true;
            case "SetSoundChannelPitch":
            case "SetSoundChannelVolume":
            case "SetMusicChannelVolume":
            case "ModVolumeMusicCanal":
            case "ModPitchMusicChannel":
            case "ModPlayingOffsetMusicChannel":
            case "ModPlayingOffsetSoundChannel":
                return this.adjustAudioChannel();
            case "SoundChannelPlayingOffset":
            case "MusicChannelPlayingOffset": {
                GDGlobals.Channel playback = (("SoundChannelPlayingOffset".Equals(this.type) ? this.game.soundChannels : this.game.musicChannels)).get(((int) this.n(1)));
                return this.inverted != this.matches((playback == null ? 0 : playback.player.getMediaTime() / 1000000.0), 2);
            }
            case "SoundChannelPitch":
                return this.inverted != this.matches(GDGlobals.pitch(this.game.soundChannels.get(((int) this.n(1)))), 2);
            case "StopSoundChannel":
                this.game.stopSoundChannel(((int) this.n(1)));
                return true;
            case "StopMusicChannel":
                this.game.stopMusicChannel(((int) this.n(1)));
                return true;
            case "UnloadAllAudio":
                this.game.unloadAllAudio(this.channels);
                return true;
            case "MusicPlaying":
                return this.inverted != this.game.musicPlaying(((int) this.n(1)));
            case "MusicPaused":
                return this.inverted != this.game.musicPaused(((int) this.n(1)));
            case "SoundChannelVolume":
                {
                    GDGlobals.Channel channel_swtLocal64 = this.game.soundChannels.get(((int) this.n(1)));
                    return this.inverted != this.matches((channel_swtLocal64 == null ? 0 : JavaOps.plus(channel_swtLocal64.volume, channel_swtLocal64.volumeFraction)), 2);
                }
            case "MusicChannelVolume":
            case "MusicCanalVolume": {
                GDGlobals.Channel music = this.game.musicChannels.get(((int) this.n(1)));
                return this.inverted != this.matches((music == null ? 0 : JavaOps.plus(music.volume, music.volumeFraction)), 2);
            }
            case "FileSystem::MakeDirectory":
            case "FileSystem.MakeDirectory":
                {
                    bool created_swtLocal49 = GDDirectories.getInstance().makeDirectory(this.s(0));
                    if (!(this.p(1).Length == 0)) {
                        this.variables.set(this.scene, this.p(1), (created_swtLocal49 ? GDDirectories.OK : GDDirectories.ERROR));
                    }
                    return created_swtLocal49;
                }
            case "Screenshot::TakeScreenshot":
                GDScreenshot.getInstance().save(this.s(1));
                return true;
            case "ShowLayer":
            case "HideLayer":
                this.state.setLayerVisible(this.s(1), this.type.Equals("ShowLayer"));
                return true;
            case "LayerVisible":
                return this.inverted != this.state.layerVisible(this.s(1));
            case "SetWindowTitle":
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1));
                return true;
            case "SetAdaptGameResolutionAtRuntime":
                this.util.setAdaptResolution("yes".Equals(this.p(1)) || "oui".Equals(this.p(1)) || JavaOps.parseBoolean(this.p(1)), (this.parameters.Length >= 4 ? ((int) this.n(2)) : 0), (this.parameters.Length >= 4 ? ((int) this.n(3)) : 0));
                return true;
            case "SetGameResolutionResizeMode":
                this.util.setResizeMode(this.s(1));
                return true;
            case "HideCursor":
            case "CacheSouris":
                GDPointer.getInstance().setVisible(false);
                return true;
            case "ShowCursor":
            case "MontreSouris":
                GDPointer.getInstance().setVisible(true);
                return true;
            case "IsMouseInsideCanvas":
                return this.inverted != this.util.mouseInsideCanvas();
            case "CameraBorderLeft":
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)), 3);
            case "CameraBorderTop":
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)), 3);
            case "CameraBorderRight":
                return this.inverted != this.matches(JavaOps.plus(this.state.cameraLeft(this.s(1)), this.util.SceneWindowWidth()), 3);
            case "CameraBorderBottom":
                return this.inverted != this.matches(JavaOps.plus(this.state.cameraTop(this.s(1)), this.util.SceneWindowHeight()), 3);
            case "CameraAngle":
                return this.inverted != this.matches(((double) this.state.cameraAngles.getOrDefault(this.s(3), 0.0)), 1);
            case "SetCameraAngle":
            case "RotateCamera": {
                string angleLayer = this.s(3);
                double previousAngle = ((double) this.state.cameraAngles.getOrDefault(angleLayer, 0.0));
                double angleValue = this.n(2);
                switch (this.p(1)) {
                    case "+":
                        angleValue = previousAngle + angleValue;
                        break;
                    case "-":
                        angleValue = previousAngle - angleValue;
                        break;
                    case "*":
                        angleValue = previousAngle * angleValue;
                        break;
                    case "/":
                        if (angleValue == 0.0) {
                            return false;
                        }
                        angleValue = previousAngle / angleValue;
                        break;
                    case "=":
                    case "":
                        break;
                    default:
                        throw new ArgumentException("Camera rotation operator " + this.p(1));
                }
                this.state.cameraAngles.put(angleLayer, angleValue);
                return true;
            }
            case "SetGameResolutionSize":
                this.util.setResolution(((int) this.n(1)), ((int) this.n(2)));
                return true;
            case "FollowObjectsWithCamera::FollowObjectsWithCamera":
            case "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
                return this.followGroup();
            case "CopyCameraSettings::CopyCameraSettings":
                return this.copyView();
            case "TravelToRandomPositions::TravelToRandomPositions":
                return this.travel(index, picked);
            case "Tween::TweenSceneVariableNumber3":
                this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), global::java.lang.JavaMath.round(1000.0 * this.n(5)));
                return true;
            case "Tween::TweenCameraPosition":
                this.state.tweens.startCamera(this.state, this.s(1), this.s(4), this.n(2) - this.util.SceneWindowWidth() / 2.0, this.n(3) - this.util.SceneWindowHeight() / 2.0, this.s(6), global::java.lang.JavaMath.round(this.n(5)));
                return true;
            case "ZoomCamera":
                this.state.setCameraZoom(this.s(2), this.n(1));
                return true;
            case "SetCameraCenterX":
                return this.moveCamera(true);
            case "SetCameraCenterY":
                return this.moveCamera(false);
            case "ClampCamera":
                this.clampCamera();
                return true;
            case "DragCameraWithPointer::DragCameraWithPointer":
                this.dragCamera();
                return true;
            case "PauseMusicChannel":
            case "ResumeMusicChannel":
            case "RePlaySoundCanal":
            case "PauseSoundCanal":
            case "FadeMusicVolume":
            case "FadeSoundVolume": {
                int channel_swtLocal65 = ((int) this.n(1));
                if (channel_swtLocal65 >= 0) {
                    this.state.channel(this.game, channel_swtLocal65, this.type, ((int) this.n(2)), this.n(3));
                }
                return true;
            }
            case "MouseX":
            case "CursorX":
                return this.inverted != this.matches(JavaOps.plus(this.util.MouseX(), ((int) this.state.cameraX.getOrDefault(this.s(3), 0))), 1);
            case "MouseY":
            case "SourisY":
                return this.inverted != this.matches(JavaOps.plus(this.util.MouseY(), ((int) this.state.cameraY.getOrDefault(this.s(3), 0))), 1);
            case "SoundPaused":
                return this.inverted != this.game.soundPaused(((int) this.n(1)));
            case "SoundStopped":
                return this.inverted != this.game.soundStopped(((int) this.n(1)));
            case "SoundPlaying": {
                int soundIndex = ((int) this.n(1));
                return this.inverted != (!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex));
            }
            case "VarScene":
                if (name_swtLocal39.Contains("[")) {
                    string reference = this.structurePath(name_swtLocal39);
                    double left_swtLocal66 = (this.variables.has(this.scene, reference) ? global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(this.scene, reference)))) : 0);
                    return this.inverted != this.matches(left_swtLocal66, 1);
                }
                goto case "NumberVariable";
            case "NumberVariable":
                return this.inverted != this.matches(this.number(name_swtLocal39), 1);
            case "StringVariable": {
                string stringField = (name_swtLocal39.Contains("].") ? this.structurePath(name_swtLocal39) : name_swtLocal39);
                object stringOwner = this.owner(stringField);
                string currentText = (this.variables.has(stringOwner, stringField) ? JavaText.toString(this.variables.get(stringOwner, stringField)) : "");
                return this.inverted != GDInstructionOperands.compare(currentText.compareTo(this.s(2)), this.p(1), 0);
            }
            case "SetStringVariable":
                this.variables.set(this.owner(name_swtLocal39), (name_swtLocal39.Contains("].") ? this.structurePath(name_swtLocal39) : name_swtLocal39), this.s(2));
                return true;
            case "JSONToVariableStructure2":
            case "JSONToGlobalVariableStructure": {
                string serialized = this.s(0);
                if ((serialized.Length == 0)) {
                    return false;
                }
                JSONObject parsed = new JSONObject(serialized);
                string destinationPath = this.p(1);
                object destinationOwner = (this.type.Equals("JSONToVariableStructure2") ? this.scene : this.game);
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed);
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed));
                }
                return true;
            }
            case "ModVarGlobalTxt": {
                string globalTextPath = this.structurePath(name_swtLocal39);
                int fieldDot = globalTextPath.indexOf('.');
                string rootField = (fieldDot > 0 ? globalTextPath.Substring(0, (fieldDot) - (0)) : globalTextPath);
                if (this.game.implicitStructureStrings.containsKey(globalTextPath) || !this.variables.has(this.game, rootField)) {
                    this.game.implicitStructureStrings.put(globalTextPath, this.s(2));
                    return true;
                }
                this.variables.set(this.game, globalTextPath, this.s(2));
                return true;
            }
            case "ModVarGlobal":
                this.variables.set(this.game, name_swtLocal39, this.adjusted(this.numericVariable(this.game, name_swtLocal39), 1));
                return true;
            case "ModVarSceneTxt": {
                string textPath = this.structurePath(name_swtLocal39);
                string textPrefix = ("+".Equals(this.p(1)) && this.variables.has(this.scene, textPath) ? JavaText.valueOf(this.variables.get(this.scene, textPath)) : "");
                this.variables.set(this.scene, textPath, JavaText.of(textPrefix) + this.s(2));
                return true;
            }
            case "ModVarScene": {
                string numericPath = this.structurePath(name_swtLocal39);
                double next = this.n(2);
                bool accumulate = this.p(2).Contains("TimeDelta(") && ("+".Equals(this.p(1)) || "-".Equals(this.p(1)));
                double stored = ("=".Equals(this.p(1)) || !this.variables.has(this.scene, numericPath) ? 0 : global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(this.scene, numericPath)))));
                double prior = (accumulate ? stored + ((double) this.state.sceneFractions.getOrDefault(numericPath, 0.0)) : stored);
                double result = 0.0;
                switch (this.p(1)) {
                    case "+":
                        result = prior + next;
                        break;
                    case "-":
                        result = prior - next;
                        break;
                    case "*":
                        result = prior * next;
                        break;
                    case "/":
                        result = prior / next;
                        break;
                    default:
                        result = next;
                        break;
                }
                this.variables.set(this.scene, numericPath, result);
                if (this.p(2).Contains(".DraggableSliderControl::") || ("=".Equals(this.p(1)) && (this.p(2).Contains("/") || this.p(2).Contains("ExtendedMath::")) && result != global::java.lang.JavaMath.rint(result))) {
                    this.state.sliderNumbers.put(numericPath, result);
                } else {
                    this.state.sliderNumbers.remove(numericPath);
                }
                if (accumulate) {
                    double written = global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(this.scene, numericPath))));
                    this.state.sceneFractions.put(numericPath, result - written);
                } else {
                    this.state.sceneFractions.remove(numericPath);
                }
                return true;
            }
            case "SetNumberVariable": {
                if (name_swtLocal39.Contains("].") && name_swtLocal39.indexOf('[') > 0) {
                    string field = this.structurePath(name_swtLocal39);
                    object root = this.owner(field);
                    double priorChildValue = ("=".Equals(this.p(1)) ? 0 : this.numericVariable(root, field));
                    this.variables.set(root, field, this.adjusted(priorChildValue, 1));
                    return true;
                }
                if ((name_swtLocal39.Contains(".") && !name_swtLocal39.startsWith("this.") && this.variables.has(this.owner(name_swtLocal39), name_swtLocal39.Substring(0, (name_swtLocal39.indexOf('.')) - (0)))) || (name_swtLocal39.indexOf('[') > 0 && name_swtLocal39.endsWith("]") && this.variables.has(this.owner(name_swtLocal39), name_swtLocal39.Substring(0, (name_swtLocal39.indexOf('[')) - (0))))) {
                    string path = this.structurePath(name_swtLocal39);
                    object variableOwner = this.owner(path);
                    double oldValue = ("=".Equals(this.p(1)) ? 0 : this.numericVariable(variableOwner, path));
                    this.variables.set(variableOwner, path, this.adjusted(oldValue, 1));
                    return true;
                }
                if ("=".Equals(this.p(1)) && this.variables.has(this.owner(name_swtLocal39), name_swtLocal39)) {
                    this.variables.set(this.owner(name_swtLocal39), name_swtLocal39, this.n(2));
                    return true;
                }
                double previous = ((double) this.state.eventNumbers.getOrDefault(name_swtLocal39, 0.0));
                double operand = this.n(2);
                switch (this.p(1)) {
                    case "+":
                        this.state.eventNumbers.put(name_swtLocal39, previous + operand);
                        break;
                    case "-":
                        this.state.eventNumbers.put(name_swtLocal39, previous - operand);
                        break;
                    case "*":
                        this.state.eventNumbers.put(name_swtLocal39, previous * operand);
                        break;
                    case "/":
                        this.state.eventNumbers.put(name_swtLocal39, previous / operand);
                        break;
                    default:
                        this.state.eventNumbers.put(name_swtLocal39, operand);
                        break;
                }
                return true;
            }
            case "PinchGesture::IsPinching":
                return this.inverted != this.state.pinching();
            case "TouchX":
            case "TouchY": {
                bool horizontal_swtLocal53 = this.type.Equals("TouchX");
                return this.inverted != this.matches(JavaOps.plus(this.state.touchCoordinate(((int) this.n(1)), horizontal_swtLocal53), ((horizontal_swtLocal53 ? this.state.cameraLeft(this.s(4)) : this.state.cameraTop(this.s(4))))), 2);
            }
            case "HasTouchEnded":
                return this.inverted != this.state.ended(((int) this.n(1)));
            case "SystemInfo::HasTouchScreen": {
                TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || touchScreenFactory.getTouchScreenType() != TouchScreenTypesFactory.getInstance().NOTOUCH));
            }
            case "SystemInfo::IsPreview":
                return this.inverted;
            case "AnyKeyReleased":
                return this.inverted != this.state.anyKeyReleased();
            case "VoiceRecognition::StartListening":
                this.state.voiceRecognition.listen(this.s(1));
                return true;
            case "VoiceRecognition::OnSuccess":
                return this.inverted != this.state.voiceRecognition.success();
            case "VoiceRecognition::OnError":
                return this.inverted != this.state.voiceRecognition.failed();
            case "Gamepads::C_Any_Button_pressed":
                return this.inverted != this.state.buttonHeld(((int) this.n(1)), "");
            case "Gamepads::C_Button_released":
                return this.inverted != this.state.buttonReleased(((int) this.n(1)), this.s(2));
            case "SpriteMultitouchJoystick::StickForce":
            case "SpriteMultitouchJoystick::StickAngle":
                return this.inverted != GDInstructionOperands.compare(this.state.touchStick(((int) this.n(3)), this.s(4), this.type.endsWith("StickAngle")), this.p(1), this.n(2));
            case "Gamepads::StickForce":
                return this.inverted != GDInstructionOperands.compare(this.state.stick(((int) this.n(3)), this.s(4), false), this.p(1), this.n(2));
            case "Gamepads::IsButtonJustPressed":
                return this.inverted != this.state.gamepadJustPressed(((int) this.n(1)), this.s(2));
            case "Gamepads::C_any_button_released":
                return this.inverted != this.state.anyGamepadButtonReleased(((int) this.n(1)));
            case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
                return this.inverted != this.state.touchBeganOnSide(string.Equals("Left", this.s(2), StringComparison.OrdinalIgnoreCase), this.util.SceneWindowWidth());
            case "Player::IsSteppingOnFloor":
                {
                    int end = this.parameters.Length - 1;
                    int animationIndex = JavaOps.parseInt(this.p(end));
                    this.collect(this.p(1), this.selection);
                    foreach (GDGameLayer player in this.selection) {
                        if (!this.state.platforms.grounded(player) || !this.p(animationIndex).Equals(player.gdObject.getAnimationFromIndex(player.gdObject.animation))) {
                            continue;
                        }
                        int frame = player.getIndexedAnimationInterface().getFrame();
                        for (int i_swtLocal41 = animationIndex + 1; i_swtLocal41 < end; i_swtLocal41++) {
                            if (frame == JavaOps.parseInt(this.p(i_swtLocal41))) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
            case "MousePointerLock::RequestPointerLock":
                this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY());
                return true;
            case "MousePointerLock::ExitPointerLock":
                this.state.relativePointer.exit();
                return true;
            case "MousePointerLock::isPointerActuallyLocked":
                return this.inverted;
            case "MousePointerLock::isPointerLockUnavailable":
                return !this.inverted;
            case "MousePointerLock::isPointerLocked":
            case "MousePointerLock::isEmulatingPointerLock":
                return this.inverted != this.state.relativePointer.active();
            case "MousePointerLock::IsMoving":
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                return this.inverted != (this.state.relativePointer.dx != 0 || this.state.relativePointer.dy != 0);
            case "MousePointerLock::MovementX":
            case "MousePointerLock::MovementY":
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                return this.inverted != this.matches((this.type.endsWith("MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), 1);
            case "MousePointerLock::TouchSpeedFactor":
                return this.inverted != this.matches(this.state.relativePointer.touchSpeed, 1);
            case "MousePointerLock::SetMovementX":
                this.state.relativePointer.dx = this.adjusted(this.state.relativePointer.dx, 1);
                return true;
            case "MousePointerLock::SetMovementY":
                this.state.relativePointer.dy = this.adjusted(this.state.relativePointer.dy, 1);
                return true;
            case "MousePointerLock::SetTouchSpeedFactor":
                this.state.relativePointer.touchSpeed = this.adjusted(this.state.relativePointer.touchSpeed, 1);
                return true;
            case "CursorMovement::CursorIsMoving":
                return this.inverted != this.state.cursorMoving(this.util.MouseX(), this.util.MouseY());
            case "CursorMovement::CursorStayStill":
                return this.inverted != this.state.cursorStill(this.util.MouseX(), this.util.MouseY(), this.n(1));
            case "Gamepads::C_Controller_X_is_connected":
                return this.inverted != !this.state.gamepadType(((int) this.n(1))).isEmpty();
            case "Gamepads::C_Controller_type":
                {
                    double controllerPlayer = this.n(1);
                    string controllerType = this.s(2);
                    if (controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != ((double) (((int) controllerPlayer))) || (controllerType.Length == 0)) {
                        return this.inverted;
                    }
                    string controllerName = this.state.gamepadType(((int) controllerPlayer));
                    int length = controllerType.Length;
                    for (int offset = 0; offset <= controllerName.Length - length; offset++) {
                        if (controllerName.regionMatches(true, offset, controllerType, 0, length)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
            case "Gamepads::C_Axis_pushed":
            case "SpriteMultitouchJoystick::IsDirectionPushed4Way":
                return this.inverted != this.state.held(this.s(3));
            case "Gamepads::C_Button_pressed":
                if (this.state.gamepadCount() > 0) {
                    return this.inverted != this.state.buttonHeld(((int) this.n(1)), this.s(2));
                }
                return this.inverted != this.state.held(this.s(2));
            case "SpriteMultitouchJoystick::IsButtonPressed":
                return this.inverted != this.state.held(this.s(2));
            case "BackButton::onBackButtonPressed":
                return this.inverted != this.state.justPressed("Escape");
            case "KeyFromTextPressed":
            case "KeyPressed":
                return this.inverted != this.state.held(this.s(1));
            case "DeviceVibration::StartVibration":
                this.state.vibration.start(((int) this.n(0)));
                return true;
            case "DeviceVibration::StartVibrationPattern":
                this.state.vibration.startPattern(this.s(0));
                return true;
            case "SaveState::SetVariableSaveConfiguration":
                this.state.saves.configure(this.p(1), string.Equals("yes", this.p(2), StringComparison.OrdinalIgnoreCase) || JavaOps.parseBoolean(this.p(2)), this.s(3));
                return true;
            case "SaveState::SaveJustSucceeded":
            case "SaveState::SaveJustFailed":
            case "SaveState::LoadJustSucceeded":
            case "SaveState::LoadJustFailed":
                return this.inverted != this.state.saves.completed(this.type.startsWith("SaveState::Save"), this.type.endsWith("Succeeded"), this.state.frameIndex());
            case "SaveState::TimeSinceLastSave":
            case "SaveState::TimeSinceLastLoad":
                return this.inverted != this.matches(this.state.saves.elapsed(this.type.endsWith("Save"), this.state.sceneTime()), 1);
            case "DeviceSensors::ActivateOrientationListener":
                this.state.listenForOrientation(true);
                return true;
            case "DeviceSensors::DeactivateOrientationListener":
                this.state.listenForOrientation(false);
                return true;
            case "DeviceSensors::OrientationSensorActive":
                return this.inverted != this.state.orientationActive();
            case "DeviceVibration::StopVibration":
                this.state.vibration.stop();
                return true;
            case "ResetTimer":
                this.state.resetTimer(this.s(1));
                return true;
            case "NoCollisionPoint":
            case "AnyCollisionPoint":
                {
                    bool requireHit = this.type.Equals("AnyCollisionPoint");
                    double pointX = this.n(1);
                    double pointY = this.n(2);
                    this.collect(name_swtLocal39, this.selection);
                    foreach (GDGameLayer candidate_swtLocal44 in this.selection) {
                        if (!candidate_swtLocal44.isDestroyed() && this.state.platforms.contains(candidate_swtLocal44, ((int) global::java.lang.JavaMath.round(pointX + this.originX * JavaOps.abs(candidate_swtLocal44.gdObject.scaleX))), ((int) global::java.lang.JavaMath.round(pointY + this.originY * JavaOps.abs(candidate_swtLocal44.gdObject.scaleY))))) {
                            return this.inverted != requireHit;
                        }
                    }
                    return this.inverted == requireHit;
                }
            case "NoCursorOnVisibleObject":
            case "NoCursorOnObject":
            case "CursorOnAny": {
                bool matchRequired = this.type.Equals("CursorOnAny");
                bool visibleOnly = this.type.Equals("NoCursorOnVisibleObject");
                this.collect(name_swtLocal39, this.selection);
                foreach (GDGameLayer candidate_swtLocal45 in this.selection) {
                    if (visibleOnly && !candidate_swtLocal45.isVisible()) {
                        continue;
                    }
                    if (!candidate_swtLocal45.isDestroyed() && this.state.overPointer(candidate_swtLocal45, this.util.MouseX(), this.util.MouseY())) {
                        return this.inverted != matchRequired;
                    }
                }
                return this.inverted == matchRequired;
            }
            case "NoJoystickPressed":
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed": {
                this.collect(name_swtLocal39, this.selection);
                bool joystickPressed = false;
                foreach (GDGameLayer joystick in this.selection) {
                    if (this.state.pressing(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                }
                return this.inverted != (("NoJoystickPressed".Equals(this.type) ? !joystickPressed : joystickPressed));
            }
            case "MouseButtonFromTextPressed":
            case "SourisBouton":
            case "MouseButtonPressed":
                return this.inverted != this.state.pointerDown(this.s(1));
            case "SwipeGesture::EnableSwipeDetection":
                this.state.swipe.enabled = JavaOps.parseBoolean(this.p(1));
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active = false;
                }
                return true;
            case "SwipeGesture::SetLayer":
                this.state.swipe.layer = this.s(2);
                return true;
            case "SwipeGesture::DrawSwipe":
                this.collect(this.p(1), this.selection);
                if (this.state.swipe.active) {
                    foreach (GDGameLayer painter_swtLocal51 in this.selection) {
                        if (painter_swtLocal51.primitiveDrawing is GDPrimitiveDrawing) {
                            GDInstructionState.Swipe swipe = this.state.swipe;
                            (((GDPrimitiveDrawing) painter_swtLocal51.primitiveDrawing)).draw(false, swipe.x - painter_swtLocal51.getXP(), swipe.y - painter_swtLocal51.getYP(), swipe.lastX - painter_swtLocal51.getXP(), swipe.lastY - painter_swtLocal51.getYP(), ((int) this.n(2)));
                        }
                    }
                }
                return true;
            case "SwipeGesture::IsSwipeInProgress":
                return this.inverted != this.state.swipe.active;
            case "SwipeGesture::HasSwipeJustEnded":
                return this.inverted != (this.state.frameIndex() == this.state.swipe.endFrame);
            case "SwipeGesture::SwipeDirection_4way":
                return this.inverted != this.state.swipe.direction(this.s(1));
            case "SwipeGesture::Distance":
            case "SwipeGesture::Duration":
                return this.inverted != this.matches(this.state.swipe.value(this.type, this.state.sceneTime()), 1);
            case "AnyKeyPressed":
                return this.inverted != this.state.anyKeyPressed();
            case "NbObjet":
                return this.inverted != this.matches(this.countInstances(name_swtLocal39, this.instanceFilters.Length > 0), 1);
            case "KeyReleased":
                return this.inverted != this.state.justReleased(this.s(1));
            case "MouseButtonReleased":
                return this.inverted != this.state.pointerReleased(this.s(1));
            case "Physics2::GravityY":
                this.state.physics().changeGravityY(this);
                return true;
            case "Physics2::PrismaticJointLimitsEnabled":
            case "Physics2::PrismaticJointMotorEnabled":
            case "Physics2::RevoluteJointLimitsEnabled":
            case "Physics2::RevoluteJointMotorEnabled":
            case "Physics2::WheelJointMotorEnabled":
                return this.inverted != (this.state.physics().jointValue(this.type.Substring("Physics2::".Length), ((int) this.n(2))) != 0);
            case "Physics2::DistanceJointDampingRatio":
            case "Physics2::DistanceJointFrequency":
            case "Physics2::DistanceJointLength":
            case "Physics2::EnablePrismaticJointLimits":
            case "Physics2::EnablePrismaticJointMotor":
            case "Physics2::EnableRevoluteJointMotor":
            case "Physics2::EnableWheelJointMotor":
            case "Physics2::FrictionJointMaxForce":
            case "Physics2::FrictionJointMaxTorque":
            case "Physics2::GearJointRatio":
            case "Physics2::MotorJointAngularOffset":
            case "Physics2::MotorJointCorrectionFactor":
            case "Physics2::MotorJointMaxForce":
            case "Physics2::MotorJointMaxTorque":
            case "Physics2::MotorJointOffset":
            case "Physics2::MouseJointDampingRatio":
            case "Physics2::MouseJointFrequency":
            case "Physics2::MouseJointMaxForce":
            case "Physics2::PrismaticJointLimits":
            case "Physics2::PrismaticJointMaxMotorForce":
            case "Physics2::PrismaticJointMotorSpeed":
            case "Physics2::RevoluteJointLimits":
            case "Physics2::RevoluteJointMaxMotorTorque":
            case "Physics2::RopeJointMaxLength":
            case "Physics2::WeldJointDampingRatio":
            case "Physics2::WeldJointFrequency":
            case "Physics2::WheelJointDampingRatio":
            case "Physics2::WheelJointFrequency":
            case "Physics2::RevoluteJointMotorSpeed":
            case "Physics2::EnableRevoluteJointLimits":
            case "Physics2::WheelJointMaxMotorTorque":
            case "Physics2::WheelJointMotorSpeed":
                this.state.physics().adjustJoint(this.type, this);
                return true;
            case "Physics2::Gravity":
                this.state.physics().gravity(this.n(2), this.n(3));
                return true;
            case "Physics2::TimeScale":
                this.state.physics().timeScale(this.n(2));
                return true;
            case "Physics2::JointReactionForce":
                return this.inverted != this.matches(this.state.physics().reactionForce(((int) this.n(2))), 3);
            case "Physics2::MouseJointTarget":
                this.state.physics().target(((int) this.n(2)), this.n(3), this.n(4));
                return true;
            case "Physics2::Remove joint":
                this.state.physics().remove(((int) this.n(2)));
                return true;
            case "HasAnyTouchOrMouseStarted":
            case "HasAnyTouchStarted":
                return this.inverted != this.state.touchStarted;
            case "KeyFromTextJustPressed":
                return this.inverted != this.state.justPressed(this.s(1));
            case "SetBooleanVariable":
                if (name_swtLocal39.Contains(".")) {
                    object booleanOwner_swtLocal69 = this.owner(name_swtLocal39);
                    bool current_swtLocal71 = this.variables.has(booleanOwner_swtLocal69, name_swtLocal39) && true.Equals(this.variables.get(booleanOwner_swtLocal69, name_swtLocal39));
                    this.variables.set(booleanOwner_swtLocal69, name_swtLocal39, this.flag(current_swtLocal71));
                    return true;
                }
                this.state.eventNumbers.put(name_swtLocal39, (this.flag(this.state.eventNumbers.getOrDefault(name_swtLocal39, 0.0) != 0) ? 1.0 : 0.0));
                return true;
            case "BooleanVariable":
                if (name_swtLocal39.Contains(".")) {
                    object booleanOwner_swtLocal70 = this.owner(name_swtLocal39);
                    bool current_swtLocal72 = this.variables.has(booleanOwner_swtLocal70, name_swtLocal39) && true.Equals(this.variables.get(booleanOwner_swtLocal70, name_swtLocal39));
                    return this.inverted != (current_swtLocal72 == JavaOps.parseBoolean(this.p(1)));
                }
                return this.inverted != ((this.state.eventNumbers.getOrDefault(name_swtLocal39, 0.0) != 0) == JavaOps.parseBoolean(this.p(1)));
            case "VarGlobalTxt":
                {
                    string variable = this.structurePath(name_swtLocal39);
                    string value_swtLocal18 = (this.variables.has(this.game, variable) ? JavaText.valueOf(this.variables.get(this.game, variable)) : this.game.implicitStructureStrings.getOrDefault(variable, ""));
                    return this.inverted != GDInstructionOperands.compare(value_swtLocal18.compareTo(this.s(2)), this.p(1), 0);
                }
            case "BuiltinCommonInstructions::CompareStrings":
                if (name_swtLocal39.endsWith(".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(name_swtLocal39.Substring(0, (name_swtLocal39.Length - ".ObjectName()".Length) - (0)), this.selection);
                    foreach (GDGameLayer candidate_swtLocal46 in this.selection) {
                        if ((this.state.pressing(candidate_swtLocal46) || this.state.clicked(candidate_swtLocal46)) && GDInstructionOperands.compare(candidate_swtLocal46.gdObject.name.compareTo(this.s(2)), this.p(1), 0)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                return this.inverted != GDInstructionOperands.compare(this.s(0).compareTo(this.s(2)), this.p(1), 0);
            case "TimerPaused":
                return this.inverted != this.state.timerPaused(this.s(1));
            case "PauseTimer":
                this.state.pauseTimer(this.s(1), true);
                return true;
            case "UnPauseTimer":
                this.state.pauseTimer(this.s(1), false);
                return true;
            case "RepeatEveryXSeconds::Repeat":
                return this.inverted != this.state.repeatEvery(this.s(1), this.n(2));
            case "Timer":
                return this.inverted != (this.state.timerSeconds(this.s(2)) >= this.n(1));
            case "KeyFromTextReleased":
                return this.inverted != this.state.justReleased(this.s(1));
            case "CompareTimer":
                return this.inverted != this.matches(this.state.timerSeconds(this.s(1)), 2);
            case "Inventories::HasItem": {
                string item = this.s(2);
                string itemCount = "Inventories." + this.s(1) + "." + JavaText.of(item) + ".Count";
                return this.inverted != (!(item.Length == 0) && this.variables.has(this.scene, itemCount) && global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(this.scene, itemCount)))) > 0);
            }
            case "Inventories::AddItem":
            case "Inventories::RemoveItem":
                return this.behaviorExpressions.get(this.type).processExtensionParams(new object[] { "", this.s(1), this.s(2) }, new int[3], new long[3], new float[3]);
            case "Sticker::IsStuck":
            case "Sticker::Sticker::IsStuck":
                {
                    int first_swtLocal73 = (this.type.Equals("Sticker::IsStuck") ? 1 : 0);
                    this.collect(this.p(first_swtLocal73), this.selection);
                    ArrayList<GDGameLayer> parents = new ArrayList<GDGameLayer>();
                    this.collect(this.p(first_swtLocal73 + 2), parents);
                    if (this.resultNode >= 0) {
                        GDInstanceSelection matches = this.state.picks(this.resultNode);
                        matches.reset();
                        bool found = false;
                        foreach (GDGameLayer child_swtLocal75 in this.selection) {
                            matches.consider(child_swtLocal75);
                            bool attached = false;
                            foreach (GDGameLayer parent_swtLocal77 in parents) {
                                if (this.state.attached(child_swtLocal75, parent_swtLocal77)) {
                                    attached = true;
                                    break;
                                }
                            }
                            if (attached != this.inverted) {
                                matches.include(child_swtLocal75);
                                found = true;
                            }
                        }
                        return found;
                    }
                    foreach (GDGameLayer child_swtLocal76 in this.selection) {
                        foreach (GDGameLayer parent_swtLocal78 in parents) {
                            if (this.state.attached(child_swtLocal76, parent_swtLocal78)) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
            case "Distance": {
                if (this.distanceTargets) {
                    return this.selectDistanceTargets();
                }
                if (this.resultNode >= 0) {
                    return this.objects(name_swtLocal39, index, picked);
                }
                this.collect(name_swtLocal39, this.selection);
                ArrayList<GDGameLayer> destinationsForDistance = new ArrayList<GDGameLayer>();
                this.collect(this.p(1), destinationsForDistance);
                double distanceLimit = this.n(2);
                foreach (GDGameLayer from in this.selection) {
                    if (from.isDestroyed()) {
                        continue;
                    }
                    foreach (GDGameLayer to in destinationsForDistance) {
                        if (from == to || to.isDestroyed()) {
                            continue;
                        }
                        double dx = to.gdObject.CenterX() - from.gdObject.CenterX();
                        double dy = to.gdObject.CenterY() - from.gdObject.CenterY();
                        if (this.inverted != (Math.Sqrt(dx * dx + dy * dy) < distanceLimit)) {
                            this.pick(picked, from);
                            return true;
                        }
                    }
                }
                return false;
            }
            case "LinkTools::LinkPathFinding::MoveTo":
            case "LinkTools::LinkPathFinding::ForgetPath":
            case "LinkTools::LinkPathFinding::HasReachedNode":
            case "LinkTools::LinkPathFinding::HasReachedDestination":
            case "LinkTools::LinkPathFinding::IsMoving":
                return this.inverted != GDLinkedGrid.pathAction(this, this.type.Substring(this.type.lastIndexOf("::") + 2));
            case "LinkTools::CanReach":
                return this.canReach(picked);
            case "LinkTools::CanReachWithMaxWeight":
            case "LinkTools::CanReachWithMaxLength":
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, this.type.Equals("LinkTools::CanReachWithMaxWeight"));
            case "Isometry::SnapObjectToIsometricVirtualGrid":
                return GDLinkedGrid.snap(this);
            case "LinkTools::LinkIsometricRectangularNeighbors":
                return GDLinkedGrid.linkIsometric(this);
            case "MinesweeperFunctions::CalculateGridNeighbors":
                return this.calculateGridNeighbors();
            case "LinkTools::LinkHexagonalNeighbors":
                return this.linkHexagonalNeighbors(picked);
            case "LinkedObjects::PickObjectsLinkedTo": {
                this.collect(this.p(1), this.selection);
                ArrayList<GDGameLayer> sources = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), sources);
                if (!sources.isEmpty() && picked.Length > 0) {
                    GDGameLayer source_swtLocal79 = this.sourceLayer(sources);
                    sources.clear();
                    sources.add(source_swtLocal79);
                }
                GDInstanceSelection linked = this.state.picks(this.resultNode);
                linked.reset();
                bool foundLink = false;
                foreach (GDGameLayer candidate_swtLocal47 in this.selection) {
                    linked.consider(candidate_swtLocal47);
                    foreach (GDGameLayer source_swtLocal80 in sources) {
                        if (candidate_swtLocal47.linkedGDGameLayerList.contains(source_swtLocal80) || source_swtLocal80.linkedGDGameLayerList.contains(candidate_swtLocal47)) {
                            linked.include(candidate_swtLocal47);
                            if (!foundLink) {
                                this.pick(picked, candidate_swtLocal47);
                            }
                            foundLink = true;
                            break;
                        }
                    }
                }
                return this.inverted != foundLink;
            }
            case "LinkedObjects::RemoveLinkBetween": {
                this.collect(this.p(1), this.selection);
                ArrayList<GDGameLayer> linkedPartners = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), linkedPartners);
                foreach (GDGameLayer source_swtLocal81 in this.selection) {
                    foreach (GDGameLayer partner in linkedPartners) {
                        source_swtLocal81.linkedGDGameLayerList.remove(partner);
                        partner.linkedGDGameLayerList.remove(source_swtLocal81);
                    }
                }
                return true;
            }
            case "LinkedObjects::RemoveAllLinksOf":
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer selectedOwner_swtLocal55 in picked) {
                    if (selectedOwner_swtLocal55 != null && this.selection.contains(selectedOwner_swtLocal55)) {
                        this.selection.clear();
                        this.selection.add(selectedOwner_swtLocal55);
                        break;
                    }
                }
                foreach (GDGameLayer linkedOwner in this.selection) {
                    GDInstruction.unlinkAll(linkedOwner);
                }
                return true;
            case "RectangleMovement::MoveToNearestCorner":
            case "RectangleMovement::MoveAlongBorderOfObject":
                return this.followRectangleBorder(picked);
            case "LinkedObjects::LinkObjects": {
                this.collect(this.p(1), this.selection);
                if (this.createdOrbitTarget && this.selection.size() > 1) {
                    this.selection.subList(0, this.selection.size() - 1).clear();
                }
                ArrayList<GDGameLayer> partners = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), partners);
                if (this.instanceFilters.Length > 0 && picked.Length == 1) {
                    GDInstruction.restrictLinkSource(this.selection, picked[0]);
                    GDInstruction.restrictLinkSource(partners, picked[0]);
                }
                if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(this.nearestNode)) {
                    GDGameLayer nearest = this.state.nearestByNode.get(this.nearestNode);
                    if (this.selection.contains(nearest)) {
                        this.selection.clear();
                        this.selection.add(nearest);
                    }
                    if (partners.contains(nearest)) {
                        partners.clear();
                        partners.add(nearest);
                    }
                }
                foreach (GDGameLayer first_swtLocal74 in this.selection) {
                    foreach (GDGameLayer second in partners) {
                        GDInstruction.link(first_swtLocal74, second);
                    }
                }
                return true;
            }
            case "CharacterMovement::ChooseAnimationDirection":
                return this.objects(this.p(1), index, picked);
            case "PickRandomInstance":
            case "AjoutHasard":
                return this.objects(((this.p(1).Length == 0) ? name_swtLocal39 : this.p(1)), index, picked);
            case "ObjectStack::Contains":
            case "ObjectStack::ContainsAt":
            case "ObjectStack::HasOnTop":
            case "ObjectStack::ContainsBetween":
                return this.objects(this.p(3), index, picked);
            case "SnapToGrid::SnapObjectToVirtualGrid":
                return this.objects(this.p(1), index, picked);
            case "AjoutObjConcern":
            case "PickAllInstances":
                this.collect(((this.p(1).Length == 0) ? name_swtLocal39 : this.p(1)), this.selection);
                return !this.inverted;
            case "Raycaster3D::RaycastFromCameraCenter":
                return this.inverted != this.castViewRay(picked);
            case "SceneInstancesCount":
                return this.inverted != this.matches(this.countInstances(this.p(1), false), 2);
            case "BuiltinCommonInstructions::CompareNumbers":
            case "Egal":
                return this.inverted != this.matches(this.n(0), 1);
            case "RenderToSprite::RenderObject":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return false;
                    }
                    ArrayList<GDGameLayer> sprites = new ArrayList<GDGameLayer>();
                    this.collect(this.p(2), sprites);
                    if (sprites.isEmpty()) {
                        return false;
                    }
                    GDGameLayer target_swtLocal34 = (this.createdOrbitTarget ? sprites.get(sprites.size() - 1) : this.sourceLayer(sprites));
                    return this.state.renderStroke(this.sourceLayer(this.selection), target_swtLocal34);
                }
            case "AllBinaryProject::Show":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDGameLayer canvas = this.pickedViewLayer();
                    if (canvas.renderView == GDRenderView.EMPTY) {
                        canvas.renderView = new GDRenderView();
                    }
                    canvas.renderView.showProject(this.s(2), ((int) this.n(3)), ((int) this.n(4)));
                    return true;
                }
            case "RenderToSprite::RenderScene":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDGameLayer target_swtLocal35 = this.pickedViewLayer();
                    if (target_swtLocal35.renderView == GDRenderView.EMPTY) {
                        target_swtLocal35.renderView = new GDRenderView();
                    }
                    target_swtLocal35.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2));
                    return true;
                }
            case "FixCamera":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDObject focus_swtLocal82 = this.pickedViewLayer().gdObject;
                    string camera_swtLocal84 = this.s(6);
                    int width = this.util.SceneWindowWidth();
                    int height = this.util.SceneWindowHeight();
                    int left_swtLocal67 = Math.Max(((int) this.n(2)), Math.Min(((int) this.n(4)) - width, JavaOps.plus(focus_swtLocal82.X(), (focus_swtLocal82.width - width) / 2)));
                    int top_swtLocal86 = Math.Max(((int) this.n(3)), Math.Min(((int) this.n(5)) - height, JavaOps.plus(focus_swtLocal82.Y(), (focus_swtLocal82.height - height) / 2)));
                    this.state.centerWorldView(camera_swtLocal84, left_swtLocal67, top_swtLocal86);
                    return true;
                }
            case "CentreCamera":
            case "CenterCameraOnObject":
                this.collect(this.p(1), this.selection);
                if (!this.selection.isEmpty()) {
                    GDObject focus_swtLocal83 = this.selection.get(0).gdObject;
                    string camera_swtLocal85 = this.s(3);
                    int left_swtLocal68 = focus_swtLocal83.X() + focus_swtLocal83.width / 2 - this.util.SceneWindowWidth() / 2;
                    int top_swtLocal87 = focus_swtLocal83.Y() + focus_swtLocal83.height / 2 - this.util.SceneWindowHeight() / 2;
                    if (this.roomView) {
                        this.state.centerWorldView(camera_swtLocal85, left_swtLocal68, top_swtLocal87);
                        return true;
                    }
                    bool physicsTarget = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center");
                    if (physicsTarget && (string.Equals("yes", this.p(2), StringComparison.OrdinalIgnoreCase) || string.Equals("true", this.p(2), StringComparison.OrdinalIgnoreCase))) {
                        this.state.physics().followCamera(camera_swtLocal85, this.selection.get(0));
                    }
                    if (this.state.usesGroupCamera(camera_swtLocal85) || this.state.platforms.hasBodies() || this.state.topDown.usesGrid(this.selection.get(0)) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera_swtLocal85, left_swtLocal68, top_swtLocal87);
                    } else {
                        this.setCameraOrigin(camera_swtLocal85, this.state.cameraLeft(camera_swtLocal85) + left_swtLocal68, this.state.cameraTop(camera_swtLocal85) + top_swtLocal87);
                    }
                }
                return true;
            case "SceneJustResumed":
                return this.inverted != this.state.resumed;
            case "WithThreeJS::Rotate3DCameraLikeHead": {
                int sign = ("-".Equals(this.p(1)) ? -1 : 1);
                if ("=".Equals(this.p(1))) {
                    this.state.cameraPitch = 0;
                    this.state.cameraYaw = 0;
                }
                if (!(this.p(2).Length == 0)) {
                    JavaOps.addSet(ref this.state.cameraPitch, ((double) sign) * this.n(2));
                }
                if (!(this.p(3).Length == 0)) {
                    JavaOps.addSet(ref this.state.cameraYaw, ((double) sign) * this.n(3));
                }
                return true;
            }
            case "ChangeTimeScale": {
                double scale = this.n(1);
                if (scale >= 0.0 && double.IsFinite(scale)) {
                    this.state.timeScale = scale;
                }
                return true;
            }
            case "ChangeLayerTimeScale": {
                double layerScale = this.n(2);
                if (layerScale >= 0.0 && double.IsFinite(layerScale)) {
                    this.state.layerTimeScale.put(this.s(1), layerScale);
                }
                return true;
            }
            case "TimeScale":
                return this.inverted != this.matches(this.state.timeScale, 1);
            case "CameraCenterX":
                return this.inverted != this.matches(JavaOps.plus(this.state.cameraLeft(this.s(3)), this.util.SceneWindowWidth() / 2.0), 1);
            case "CameraCenterY":
                return this.inverted != this.matches(JavaOps.plus(this.state.cameraTop(this.s(3)), this.util.SceneWindowHeight() / 2.0), 1);
            case "LayerTimeScale":
                return this.inverted != this.matches(((double) this.state.layerTimeScale.getOrDefault(this.s(1), 1.0)), 2);
            default:
                return this.objects(name_swtLocal39, index, picked);
        }
    }

    private readonly ArrayList<string[]> numberFilters = new ArrayList<string[]>();
    public virtual GDInstruction withNumberFilter(string name, string @operator, string value, bool inverted)
    {
        this.numberFilters.add(new string[] { name, @operator, value, JavaText.valueOf(inverted) });
        return this;
    }

    // throws Exception
    private bool matchesNumbers(GDObject anyType)
    {
        foreach (string[] filter in this.numberFilters) {
            double value = this.numericVariable(anyType, filter[0]);
            if (JavaOps.parseBoolean(filter[3]) == GDInstructionOperands.compare(value, filter[1], this.number(filter[2]))) {
                return false;
            }
        }
        return true;
    }

    private readonly ArrayList<string[]> stringFilters = new ArrayList<string[]>();
    public virtual GDInstruction withStringFilter(string name, string @operator, string text, bool inverted)
    {
        this.stringFilters.add(new string[] { name, @operator, text, JavaText.valueOf(inverted) });
        return this;
    }

    private readonly ArrayList<string[]> captionFilters = new ArrayList<string[]>();
    public virtual GDInstruction withCaptionFilter(string @operator, string text, bool inverted)
    {
        this.captionFilters.add(new string[] { @operator, text, JavaText.valueOf(inverted) });
        return this;
    }

    // throws Exception
    private bool matchesCaptions(GDGameLayer layer)
    {
        foreach (string[] filter in this.captionFilters) {
            int comparison = layer.Text().compareTo(this.text(filter[1]));
            if (JavaOps.parseBoolean(filter[2]) == GDInstructionOperands.compare(comparison, filter[0], 0)) {
                return false;
            }
        }
        return true;
    }

    // throws Exception
    private bool matchesStrings(GDObject anyType)
    {
        foreach (string[] filter in this.stringFilters) {
            string stored = (this.variables.has(anyType, filter[0]) ? JavaText.toString(this.variables.get(anyType, filter[0])) : "");
            if (JavaOps.parseBoolean(filter[3]) == GDInstructionOperands.compare(stored.compareTo(this.text(filter[2])), filter[1], 0)) {
                return false;
            }
        }
        return true;
    }

    private readonly HashMap<string, GDNode> behaviorExpressions = new HashMap<string, GDNode>();
    private bool behaviorAction = false;
    private static readonly string[] NO_DEFAULTS = new string[0];
    private string[] behaviorDefaults = GDInstruction.NO_DEFAULTS;
    private bool accumulatedForce = false;
    public virtual GDInstruction withAccumulatedForce()
    {
        this.accumulatedForce = true;
        return this;
    }

    public virtual GDInstruction withBehaviorAction(GDNode node, params string[] defaults)
    {
        this.behaviorAction = true;
        this.behaviorExpressions.put(this.type, node);
        this.behaviorDefaults = defaults;
        return this;
    }

    private static readonly string[][] NO_HEALTH_DEFAULTS = JavaOps.array2<string>(0, 0);
    private string[][] healthDefaults = GDInstruction.NO_HEALTH_DEFAULTS;
    public virtual GDInstruction withHealthDefaults(string initial, string maximum)
    {
        this.healthDefaults = new string[][] { new string[] { "Health", "Number", initial }, new string[] { "CurrentHealth", "Number", initial }, new string[] { "MaxHealth", "Number", maximum } };
        return this;
    }

    private double swipeSeconds = 0.0;
    private double swipeDistance = 0.0;
    public virtual GDInstruction withSwipe(double seconds, double distance)
    {
        this.swipeSeconds = seconds;
        this.swipeDistance = distance;
        return this;
    }

    public virtual GDInstruction withBehaviorExpression(string function, GDNode node)
    {
        this.behaviorExpressions.put(function, node);
        return this;
    }

    // throws Exception
    public override double behaviorValue(GDGameLayer layer, string function, string argument)
    {
        string name = function.Replace("::this.gdUtil.", "::");
        if (name.endsWith("::JoystickAngle")) {
            return this.state.joystick(layer, true);
        }
        if (name.endsWith("::JoystickForce")) {
            return this.state.joystick(layer, false);
        }
        if (name.endsWith(".ObjectStack::Height")) {
            return ((double) this.state.stack(layer).size());
        }
        if (name.endsWith(".ObjectStack::HeightOf")) {
            ArrayList<GDGameLayer> elements = new ArrayList<GDGameLayer>();
            this.collect(argument.trim(), elements);
            if (elements.isEmpty()) {
                return ((double) (-1));
            }
            ArrayList<GDGameLayer> stack = this.state.stack(layer);
            if (this.selected < this.selection.size() && elements.contains(this.selection.get(this.selected))) {
                return stack.indexOf(this.selection.get(this.selected));
            }
            return stack.indexOf(this.sourceLayer(elements));
        }
        if (name.endsWith(".ObjectSpawner::SpawnerCapacity")) {
            return this.state.spawner(layer).capacityField;
        }
        if (name.endsWith(".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner(layer).periodField;
        }
        if (name.endsWith("::AimingAngle") || name.Contains(".PlayingCard::")) {
            return base.behaviorValue(layer, function, argument);
        }
        GDNode expression = this.behaviorExpressions.get(name);
        if (expression == null) {
            return base.behaviorValue(layer, function, argument);
        }
        string behavior = name.substring(name.indexOf('.') + 1, name.indexOf("::"));
        object[] arguments = ((argument.Length == 0) ? new object[] { "", layer, behavior } : new object[] { "", layer, behavior, this.number(argument) });
        expression.processExtensionParams(arguments, new int[arguments.Length], new long[arguments.Length], new float[arguments.Length]);
        return global::java.lang.JavaNumber.doubleValue((((object) expression.getReturnValue())));
    }

    private bool pointerFilter = false;
    private string buttonFilter = "";
    private bool buttonInverted = false;
    public virtual GDInstruction withButtonFilter(string type, bool inverted)
    {
        this.buttonFilter = type;
        this.buttonInverted = inverted;
        return this;
    }

    // throws Exception
    private bool buttonMatches(GDGameLayer layer, string type)
    {
        if (!this.state.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (type.endsWith("::IsClicked")) {
            return this.state.clicked(layer);
        }
        if (type.endsWith("::IsPressed")) {
            return this.state.pressing(layer);
        }
        if (type.endsWith("::IsPressedOutside")) {
            return this.state.pressedOutside(layer);
        }
        bool over = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        if (type.endsWith("::IsHovered")) {
            return over && !this.state.pressing(layer);
        }
        return !over && !this.state.pressing(layer) && !this.state.pressedOutside(layer);
    }

    public virtual GDInstruction withPointerSelection(string name)
    {
        this.pointerSelection = name;
        return this;
    }

    private double originX = 0.0;
    private double originY = 0.0;
    public virtual GDInstruction withCollisionOrigin(double x, double y)
    {
        this.originX = x;
        this.originY = y;
        return this;
    }

    public virtual GDInstruction withPointerSource()
    {
        this.pointerSource = true;
        return this;
    }

    public virtual GDInstruction withPointerFilter()
    {
        this.pointerFilter = true;
        return this;
    }

    private int objectSlot = -1;
    private bool createdOrbitTarget = false;
    private int fieldCellWidth = 0;
    private int fieldCellHeight = 0;
    public virtual GDInstruction withCreatedMarchingField(int width, int height)
    {
        this.fieldCellWidth = width;
        this.fieldCellHeight = height;
        return this.withNewestInstance();
    }

    private bool newestStackMember = false;
    public virtual GDInstruction withNewestStackMember()
    {
        this.newestStackMember = true;
        return this;
    }

    public virtual GDInstruction withCreatedOrbitTarget()
    {
        return this.withNewestInstance();
    }

    public virtual GDInstruction withNewestInstance()
    {
        this.createdOrbitTarget = true;
        return this;
    }

    private bool platformCollisionSelection = false;
    public virtual GDInstruction withPlatformCollisionSelection()
    {
        this.platformCollisionSelection = true;
        return this;
    }

    private int collisionSlot = -1;
    private bool iteratedCollisionTarget = false;
    public virtual GDInstruction withIteratedCollisionTarget()
    {
        this.iteratedCollisionTarget = true;
        return this;
    }

    public virtual GDInstruction withCollisionSlot(int slot)
    {
        this.collisionSlot = slot;
        return this;
    }

    private static bool tileOverlap(GDGameLayer map, double left, double top, double right, double bottom)
    {
        int[] surfaces = map.tileSurfaces;
        for (int i = 0; i < surfaces.Length; i += 4) {
            if (right > map.getXP() + surfaces[i] && bottom > map.getYP() + surfaces[i + 1] && left < map.getXP() + surfaces[i + 2] && top < map.getYP() + surfaces[i + 3]) {
                return true;
            }
        }
        return false;
    }

    // throws Exception
    private static bool intersectsTiles(GDGameLayer map, GDGameLayer other)
    {
        int[] surfaces = other.tileSurfaces;
        if (surfaces == GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"));
        }
        for (int i = 0; i < surfaces.Length; i += 4) {
            if (GDInstruction.tileOverlap(map, other.getXP() + surfaces[i], other.getYP() + surfaces[i + 1], other.getXP() + surfaces[i + 2], other.getYP() + surfaces[i + 3])) {
                return true;
            }
        }
        return false;
    }

    private static readonly double[] NO_CONTACT = new double[0];
    private static bool orbitContact(GDObject surface, GDObject moving, double[] contact)
    {
        double angle = ((surface.Angle()) * 0.017453292519943295);
        double cos = Math.Cos(angle);
        double sin = Math.Sin(angle);
        double dx = moving.CenterX() - surface.CenterX();
        double dy = moving.CenterY() - surface.CenterY();
        double c = JavaOps.abs(cos);
        double s = JavaOps.abs(sin);
        if (2 * JavaOps.abs(dx) > moving.width + c * surface.width + s * surface.height || 2 * JavaOps.abs(dy) > moving.height + s * surface.width + c * surface.height) {
            return false;
        }
        double u = dx * cos + dy * sin;
        double v = dy * cos - dx * sin;
        double along = (surface.width + c * moving.width + s * moving.height) * 0.5 - JavaOps.abs(u);
        double across = (surface.height + s * moving.width + c * moving.height) * 0.5 - JavaOps.abs(v);
        if (along < 0.0 || across < 0.0) {
            return false;
        }
        if (contact.Length == 3) {
            double sign = Math.CopySign(1.0, (along < across ? u : v));
            contact[0] = sign * ((along < across ? cos : -sin));
            contact[1] = sign * ((along < across ? sin : cos));
            contact[2] = Math.Min(along, across) + 1;
        }
        return true;
    }

    private static bool fieldContact(GDMarchingField field, GDGameLayer body, double[] displacement)
    {
        double left = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft");
        double right = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight");
        double top = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop");
        double bottom = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom");
        double west = 0.0;
        double east = 0.0;
        double north = 0.0;
        double south = 0.0;
        int[] bounds = field.hitboxes();
        for (int i = 0; i < bounds.Length; i += 4) {
            int x = bounds[i];
            int y = bounds[i + 1];
            int endX = x + bounds[i + 2];
            int endY = y + bounds[i + 3];
            if (right <= ((double) x) || left >= ((double) endX) || top >= ((double) endY) || bottom <= ((double) y)) {
                continue;
            }
            if (displacement.Length == 0) {
                return true;
            }
            west = Math.Max(west, right - ((double) x));
            east = Math.Max(east, ((double) endX) - left);
            north = Math.Max(north, bottom - ((double) y));
            south = Math.Max(south, ((double) endY) - top);
        }
        if (west == 0.0) {
            return false;
        }
        double dx = (west < east ? -Math.Ceiling(west) : Math.Ceiling(east));
        double dy = (north < south ? -Math.Ceiling(north) : Math.Ceiling(south));
        displacement[0] = (JavaOps.abs(dx) < JavaOps.abs(dy) ? dx : 0);
        displacement[1] = (JavaOps.abs(dx) < JavaOps.abs(dy) ? 0 : dy);
        return true;
    }

    // throws Exception
    public static bool intersects(GDGameLayer first, GDGameLayer second)
    {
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
        GDObject a = first.gdObject;
        GDObject b = second.gdObject;
        if (b.orbitSurface && a.Angle() == 0) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT);
        }
        if (a.orbitSurface && b.Angle() == 0) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT);
        }
        if (a.Angle() == 0 && b.Angle() == 0 && a.width > 0 && a.height > 0 && b.width > 0 && b.height > 0) {
            if (a.collisionParts().Length > 0 && b.collisionParts().Length == 0) {
                return a.intersectsCenteredParts(b);
            }
            if (b.collisionParts().Length > 0 && a.collisionParts().Length == 0) {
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
        if (b.width == 0 && b.height == 0 && a.width > 0 && a.height > 0) {
            return second.getCollidableInferface().isCollision(second, first);
        }
        return first.getCollidableInferface().isCollision(first, second);
    }

    private bool pairSelection = false;
    private bool movingPair = false;
    private long pairFrame = unchecked(((long) (-1)));
    private int previousPairX = 0;
    private int previousPairY = 0;
    private static void restrictLinkSource(ArrayList<GDGameLayer> layers, GDGameLayer source)
    {
        if (layers.contains(source)) {
            layers.clear();
            layers.add(source);
        }
    }

    // throws Exception
    private bool followRectangleBorder(GDGameLayer[] picked)
    {
        this.collect(this.p(1), this.selection);
        if (picked.Length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked[0]);
        }
        ArrayList<GDGameLayer> centers = new ArrayList<GDGameLayer>();
        this.collect(this.p(3), centers);
        bool chooseCorner = this.type.Equals("RectangleMovement::MoveToNearestCorner");
        foreach (GDGameLayer moving in this.selection) {
            if (moving.isDestroyed() || moving.rectanglePath == GDRectanglePath.EMPTY) {
                continue;
            }
            int selectedCenter = -1;
            double distance = double.PositiveInfinity;
            for (int i = 0; i < centers.size(); i++) {
                GDGameLayer center_swtLocal88 = centers.get(i);
                if (moving == center_swtLocal88 || center_swtLocal88.isDestroyed()) {
                    continue;
                }
                if (moving.linkedGDGameLayerList.contains(center_swtLocal88)) {
                    selectedCenter = i;
                    break;
                }
                double nextDistance = GDInstructionOperands.distanceToClosestEdge(center_swtLocal88, moving);
                if (nextDistance < distance) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            }
            if (selectedCenter < 0) {
                continue;
            }
            GDGameLayer center_swtLocal89 = centers.get(selectedCenter);
            if (!moving.linkedGDGameLayerList.contains(center_swtLocal89)) {
                GDInstruction.link(moving, center_swtLocal89);
                this.variables.set(moving.gdObject, "__RectangleMovement.Linked", true);
                this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance);
            }
            GDRectanglePath path = moving.rectanglePath;
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center_swtLocal89, "BoundingBoxLeft"));
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center_swtLocal89, "BoundingBoxRight"));
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center_swtLocal89, "BoundingBoxTop"));
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center_swtLocal89, "BoundingBoxBottom"));
            if (chooseCorner) {
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false));
            }
        }
        return true;
    }

    private bool unlinkOnDelete = false;
    public virtual GDInstruction withUnlinkOnDelete()
    {
        this.unlinkOnDelete = true;
        return this;
    }

    // throws Exception
    private static void unlinkAll(GDGameLayer owner)
    {
        BasicArrayList links = owner.linkedGDGameLayerList;
        for (int n = links.size() - 1; n >= 0; n--) {
            GDGameLayer partner = ((GDGameLayer) links.get(n));
            partner.linkedGDGameLayerList.remove(owner);
        }
        links.clear();
    }

    // throws Exception
    public static void link(GDGameLayer first, GDGameLayer second)
    {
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

    private const int BOMB_CELL = 48;
    private const int BOMB_CLEARANCE = 59;
    private const int BOMB_DEPTH = 10;
    private static int bombCoordinate(int position)
    {
        return ((int) global::java.lang.JavaMath.round(((double) position) / ((double) GDInstruction.BOMB_CELL))) * GDInstruction.BOMB_CELL;
    }

    // throws Exception
    private bool canPutBomb(GDGameLayer player)
    {
        string settings = "__behavior." + this.p(1) + ".";
        int capacity = ((int) this.numericVariable(player.gdObject, JavaText.of(settings) + "BombCapacity"));
        int id = ((int) this.numericVariable(player.gdObject, JavaText.of(settings) + "Id"));
        int x = GDInstruction.bombCoordinate(player.gdObject.X());
        int y = GDInstruction.bombCoordinate(player.gdObject.Y());
        this.collectScene(this.p(2), this.state.bombCandidates);
        int owned = 0;
        foreach (GDGameLayer bomb in this.state.bombCandidates) {
            if (bomb.isDestroyed()) {
                continue;
            }
            if (bomb.gdObject.X() == x && bomb.gdObject.Y() == y) {
                return false;
            }
            if (this.numericVariable(bomb.gdObject, "__behavior." + this.p(3) + ".PlayerId") == id) {
                owned++;
            }
        }
        return owned < capacity;
    }

    // throws Exception
    private void putBomb(GDGameLayer player)
    {
        GDExtensionObjectList factory = this.namedObjects.get(this.p(2));
        if (factory == null || !this.canPutBomb(player)) {
            return;
        }
        string settings = "__behavior." + this.p(1) + ".";
        int id = ((int) this.numericVariable(player.gdObject, JavaText.of(settings) + "Id"));
        int range = ((int) this.numericVariable(player.gdObject, JavaText.of(settings) + "BombRange"));
        int x = GDInstruction.bombCoordinate(player.gdObject.X());
        int y = GDInstruction.bombCoordinate(player.gdObject.Y());
        GDGameLayer bomb = factory.create(this.state, x, y, "");
        string behavior = "__behavior." + this.p(3) + ".";
        this.variables.set(bomb.gdObject, JavaText.of(behavior) + "PlayerId", id);
        this.variables.set(bomb.gdObject, this.p(3) + "::PlayerId", id);
        this.variables.set(bomb.gdObject, JavaText.of(behavior) + "ExplosionRange", range);
        this.variables.set(bomb.gdObject, "IsOverlaping." + id, true);
        this.state.resetObjectTimer(bomb, "Detonator");
        bomb.gdObject.zOrder = JavaOps.plus(bomb.gdObject.placementDepthBase + y, GDInstruction.BOMB_DEPTH);
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP());
        this.state.updateDepth(bomb);
    }

    // throws Exception
    private void bombContact(GDGameLayer player, bool allow)
    {
        string key = "IsOverlaping." + ((int) this.numericVariable(player.gdObject, "__behavior." + this.p(1) + ".Id"));
        this.collectScene(this.p(2), this.state.bombCandidates);
        foreach (GDGameLayer bomb in this.state.bombCandidates) {
            if (bomb.isDestroyed()) {
                continue;
            }
            bool touching = GDInstruction.intersects(player, bomb);
            if (allow) {
                if (touching) {
                    this.variables.set(bomb.gdObject, key, true);
                }
                continue;
            }
            if (true.Equals(this.variables.get(bomb.gdObject, key))) {
                double distance = global::java.lang.JavaMath.hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY());
                if (distance <= GDInstruction.BOMB_CLEARANCE) {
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
    private bool calculateGridNeighbors()
    {
        this.collect(this.p(1), this.selection);
        ArrayList<GDGameLayer> neighbors = new ArrayList<GDGameLayer>();
        this.collect(this.p(2), neighbors);
        foreach (GDGameLayer cell in this.selection) {
            if (cell.isDestroyed()) {
                continue;
            }
            GDObject tile = cell.gdObject;
            int centerX = tile.CenterX();
            int centerY = tile.CenterY();
            int count = 0;
            for (int row = -1; row <= 1; row++) {
                for (int column = -1; column <= 1; column++) {
                    int x = centerX + column * tile.width;
                    int y = centerY + row * tile.width;
                    foreach (GDGameLayer neighbor in neighbors) {
                        if (neighbor == cell || neighbor.isDestroyed()) {
                            continue;
                        }
                        if (this.linkPoint(neighbor, x + this.originX * JavaOps.abs(neighbor.gdObject.scaleX), y + this.originY * JavaOps.abs(neighbor.gdObject.scaleY))) {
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
    private bool linkHexagonalNeighbors(GDGameLayer[] picked)
    {
        this.collect(this.p(1), this.selection);
        if (picked.Length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked[0]);
        }
        ArrayList<GDGameLayer> neighbors = new ArrayList<GDGameLayer>();
        this.collect(this.p(2), neighbors);
        double width = this.n(3);
        double row = this.n(4) * 0.75;
        foreach (GDGameLayer source in this.selection) {
            if (source.isDestroyed()) {
                continue;
            }
            foreach (GDGameLayer neighbor in neighbors) {
                if (neighbor == source || neighbor.isDestroyed()) {
                    continue;
                }
                double x = source.gdObject.X() + this.originX * JavaOps.abs(neighbor.gdObject.scaleX);
                double y = source.gdObject.Y() + this.originY * JavaOps.abs(neighbor.gdObject.scaleY);
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }

    private bool linkPoint(GDGameLayer neighbor, double x, double y)
    {
        return this.state.platforms.contains(neighbor, ((int) global::java.lang.JavaMath.round(x)), ((int) global::java.lang.JavaMath.round(y)));
    }

    // throws Exception
    private bool canReach(GDGameLayer[] picked)
    {
        GDInstanceSelection result = this.state.picks(this.resultNode);
        result.reset();
        this.collectScene(this.p(1), this.selection);
        foreach (GDGameLayer candidate_swtLocal90 in this.selection) {
            result.consider(candidate_swtLocal90);
        }
        this.collect(this.p(1), this.selection);
        IdentityHashMap<GDGameLayer, bool?> remaining = new IdentityHashMap<GDGameLayer, bool?>();
        foreach (GDGameLayer candidate_swtLocal91 in this.selection) {
            if (!candidate_swtLocal91.isDestroyed()) {
                remaining.put(candidate_swtLocal91, true);
            }
        }
        ArrayList<GDGameLayer> queue = new ArrayList<GDGameLayer>();
        this.collect(this.p(2), queue);
        int head = 0;
        int distance = 0;
        bool found = false;
        while (head < queue.size()) {
            int end = queue.size();
            while (head < end) {
                GDGameLayer source = queue.get(head++);
                if (source.isDestroyed()) {
                    continue;
                }
                if (distance == 0) {
                    this.variables.set(source.gdObject, "__linkTools.weightSum", 0);
                }
                BasicArrayList links = source.linkedGDGameLayerList;
                for (int i = 0; i < links.size(); i++) {
                    GDGameLayer adjacent = ((GDGameLayer) links.get(i));
                    if (remaining.remove(adjacent) == null) {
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

    public virtual GDInstruction withCollisionPair(int output, bool moving)
    {
        this.resultNode = output;
        this.pairSelection = true;
        this.movingPair = moving;
        return this;
    }

    // throws Exception
    private bool selectPhysicsPairs()
    {
        GDInstanceSelection matches = this.state.picks(this.resultNode);
        matches.reset();
        ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
        this.collect(this.p(2), targets);
        bool started = this.type.Equals("Physics2::CollisionStarted");
        foreach (GDGameLayer layer_swtLocal92 in this.selection) {
            matches.consider(layer_swtLocal92);
        }
        if (!this.inverted) {
            foreach (GDGameLayer target_swtLocal94 in targets) {
                matches.consider(target_swtLocal94);
            }
        }
        bool found = false;
        foreach (GDGameLayer layer_swtLocal93 in this.selection) {
            if (layer_swtLocal93.isDestroyed()) {
                continue;
            }
            bool hit = false;
            foreach (GDGameLayer target_swtLocal95 in targets) {
                if (layer_swtLocal93 != target_swtLocal95 && !target_swtLocal95.isDestroyed() && this.state.physics().touching(layer_swtLocal93, target_swtLocal95, started)) {
                    hit = true;
                    if (!this.inverted) {
                        matches.include(target_swtLocal95);
                    }
                }
            }
            if (hit != this.inverted) {
                matches.include(layer_swtLocal93);
                found = true;
            }
        }
        return found;
    }

    // throws Exception
    private bool selectPair()
    {
        GDInstanceSelection matches = this.state.picks(this.resultNode);
        matches.reset();
        ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
        this.collect(this.p(1), targets);
        foreach (GDGameLayer layer_swtLocal96 in this.selection) {
            matches.consider(layer_swtLocal96);
        }
        foreach (GDGameLayer layer_swtLocal97 in targets) {
            matches.consider(layer_swtLocal97);
        }
        bool found = false;
        foreach (GDGameLayer source in this.selection) {
            if (source.isDestroyed()) {
                continue;
            }
            bool blocked = false;
            foreach (GDGameLayer target in targets) {
                if (source == target || target.isDestroyed()) {
                    continue;
                }
                GDObject a = source.gdObject;
                GDObject b = target.gdObject;
                double x = a.X() - a.boxOriginX * JavaOps.abs(a.scaleX);
                double y = a.Y() - a.boxOriginY * JavaOps.abs(a.scaleY);
                double u = b.X() - b.boxOriginX * JavaOps.abs(b.scaleX);
                double v = b.Y() - b.boxOriginY * JavaOps.abs(b.scaleY);
                if (x + a.width <= u || x >= u + b.width || y + a.height <= v || y >= v + b.height) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if (this.pairFrame == this.state.frameIndex() && this.previousPairX == a.X() && this.previousPairY == a.Y()) {
                        throw new InvalidOperationException("Collision loop did not move " + JavaText.of(a.name));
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

    private void saveActionPair(GDGameLayer source, GDGameLayer target)
    {
        this.collisionContext[0] = source;
        this.collisionContext[1] = target;
        this.pick(this.collisionContext, source);
        int targetIndex = this.collisionActionOffset + this.collisionSlot;
        if (this.collisionSlot >= 0 && targetIndex < this.collisionContext.Length) {
            this.collisionContext[targetIndex] = target;
        }
    }

    // throws Exception
    private bool filteredContact(GDGameLayer source, GDGameLayer target)
    {
        GDObject a = source.gdObject;
        GDObject b = target.gdObject;
        if (this.parameters.Length > 4 && a.Angle() == 0 && b.Angle() == 0) {
            int tolerance = ("yes".Equals(this.p(4)) ? 1 : 0);
            return a.X() + a.width >= b.X() + tolerance && b.X() + b.width >= a.X() + tolerance && a.Y() + a.height >= b.Y() + tolerance && b.Y() + b.height >= a.Y() + tolerance;
        }
        return GDInstruction.intersects(source, target);
    }

    // throws Exception
    private bool collisionSelection(GDGameLayer[] picked)
    {
        ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
        this.collect(this.p(1), targets);
        bool filter = this.type.Equals("CollisionNP");
        GDInstanceSelection selection = this.state.picks(this.resultNode);
        if (filter) {
            selection.reset();
        }
        bool matched = false;
        foreach (GDGameLayer source in this.selection) {
            if (source.isDestroyed()) {
                continue;
            }
            bool overlap = false;
            foreach (GDGameLayer target in targets) {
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
            } else if (overlap != this.type.Equals("AllCollide")) {
                return this.inverted;
            }
        }
        return (filter ? matched : !this.inverted);
    }

    // throws Exception
    private bool colliding(GDGameLayer[] picked)
    {
        ArrayList<GDGameLayer> candidates = new ArrayList<GDGameLayer>();
        this.collect(this.p(1), candidates);
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < picked.Length) {
            GDGameLayer iteration = picked[this.collisionSlot];
            if (!candidates.contains(iteration)) {
                return this.inverted;
            }
            candidates.clear();
            candidates.add(iteration);
        }
        if (this.targetCollision >= 0) {
            GDInstanceSelection hits = this.state.picks(this.targetCollision);
            hits.reset();
            bool found = false;
            foreach (GDGameLayer second_swtLocal98 in candidates) {
                hits.consider(second_swtLocal98);
                if (second_swtLocal98.isDestroyed()) {
                    continue;
                }
                bool contact = false;
                foreach (GDGameLayer first_swtLocal100 in this.selection) {
                    if (first_swtLocal100 != second_swtLocal98 && !first_swtLocal100.isDestroyed() && this.filteredContact(first_swtLocal100, second_swtLocal98)) {
                        contact = true;
                        if (this.collisionActionOffset >= 0) {
                            this.saveActionPair(first_swtLocal100, second_swtLocal98);
                        } else {
                            this.pick(this.collisionContext, first_swtLocal100);
                        }
                        if (this.collisionSlot >= 0 && this.collisionSlot < this.collisionContext.Length) {
                            this.collisionContext[this.collisionSlot] = second_swtLocal98;
                        }
                        break;
                    }
                }
                if (contact != this.inverted) {
                    hits.include(second_swtLocal98);
                    found = true;
                }
            }
            return found;
        }
        foreach (GDGameLayer first_swtLocal101 in this.selection) {
            if (first_swtLocal101.isDestroyed()) {
                continue;
            }
            foreach (GDGameLayer second_swtLocal99 in candidates) {
                if (first_swtLocal101 == second_swtLocal99 || second_swtLocal99.isDestroyed()) {
                    continue;
                }
                if (GDInstruction.intersects(first_swtLocal101, second_swtLocal99)) {
                    if (this.inverted) {
                        return false;
                    }
                    if (this.collisionActionOffset >= 0) {
                        this.saveActionPair(first_swtLocal101, second_swtLocal99);
                    }
                    this.pick(picked, first_swtLocal101);
                    if (this.collisionSlot >= 0 && this.collisionSlot < picked.Length) {
                        picked[this.collisionSlot] = second_swtLocal99;
                    }
                    return true;
                }
            }
        }
        return this.inverted;
    }

    private int cameraPointer = -1;
    private int previousPointerX = 0;
    private int previousPointerY = 0;
    // throws Exception
    private void dragCamera()
    {
        if (this.state.startedTouches() > 0 && !this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = this.state.startedId(0);
            this.previousPointerX = this.state.touchCoordinate(this.cameraPointer, true);
            this.previousPointerY = this.state.touchCoordinate(this.cameraPointer, false);
        }
        if (!this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = -1;
            return;
        }
        string name = this.s(2);
        string direction = this.s(3);
        int x = this.state.touchCoordinate(this.cameraPointer, true);
        int y = this.state.touchCoordinate(this.cameraPointer, false);
        int dx = (direction.Equals("vertical") ? 0 : this.previousPointerX - x);
        int dy = (direction.Equals("horizontal") ? 0 : this.previousPointerY - y);
        this.previousPointerX = x;
        this.previousPointerY = y;
        if (this.roomView) {
            double zoom = this.state.cameraZoom(name);
            this.state.centerWorldView(name, this.state.cameraLeft(name) + ((int) global::java.lang.JavaMath.round(((double) dx) / zoom)), this.state.cameraTop(name) + ((int) global::java.lang.JavaMath.round(((double) dy) / zoom)));
            return;
        }
        this.setCameraOrigin(name, this.state.cameraLeft(name) + dx, this.state.cameraTop(name) + dy);
    }

    private bool distanceTargets = false;
    public virtual GDInstruction withDistanceTargets(int output)
    {
        this.distanceTargets = true;
        this.resultNode = output;
        return this;
    }

    // throws Exception
    private bool selectDistanceTargets()
    {
        GDInstanceSelection result = this.state.picks(this.resultNode);
        result.reset();
        this.collect(this.p(1), this.selection);
        GDGameLayer nearest = this.state.nearestByNode.get(this.nearestNode);
        bool matched = false;
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            GDGameLayer target = this.selection.get(this.selected);
            result.consider(target);
            if (nearest == null || nearest == target || nearest.isDestroyed() || target.isDestroyed()) {
                continue;
            }
            double dx = target.gdObject.CenterX() - nearest.gdObject.CenterX();
            double dy = target.gdObject.CenterY() - nearest.gdObject.CenterY();
            if (this.inverted != (global::java.lang.JavaMath.hypot(dx, dy) < this.n(2))) {
                result.include(target);
                matched = true;
            }
        }
        return matched;
    }

    public virtual GDInstruction withNearestNode(int node)
    {
        this.nearestNode = node;
        return this;
    }

    public virtual GDInstruction withObjectSlot(int slot)
    {
        this.objectSlot = slot;
        return this;
    }

    private void pick(GDGameLayer[] picked, GDGameLayer layer)
    {
        if (this.objectSlot >= 0 && this.objectSlot < picked.Length) {
            picked[this.objectSlot] = layer;
        }
    }

    // throws Exception
    private bool objects(string name, int index, GDGameLayer[] picked)
    {
        bool sceneIndex = index >= 0 && name.Equals(this.pointerSelection) && !(name.Length == 0);
        if (this.arguments.get(name) is GDGameLayer) {
            this.selection.add(((GDGameLayer) this.arguments.get(name)));
        } else if (sceneIndex) {
            this.collectScene(name, this.selection);
        } else {
            this.collect(name, this.selection);
        }
        if ((this.type.Equals("VarObjet") && this.p(3).Contains(".Variable(") && !this.p(3).startsWith(JavaText.of(name) + ".")) || this.platformCollisionSelection || this.type.Equals("Raycast") || this.type.Equals("RaycastToPosition") || this.type.Equals("CollisionPoint") || this.type.Equals("PickRandomInstance") || this.type.Equals("AjoutHasard") || this.type.startsWith("ObjectStack::Contains") || this.type.Equals("ObjectStack::HasOnTop")) {
        } else if (this.objectSlot >= 0 && this.objectSlot < picked.Length) {
            GDGameLayer layer_swtLocal103 = picked[this.objectSlot];
            if (layer_swtLocal103 != null && this.instanceFilters.Length > 0 && name.Equals(layer_swtLocal103.gdObject.name) && !this.selection.contains(layer_swtLocal103)) {
                return false;
            }
            if (layer_swtLocal103 != null && (name.Equals(layer_swtLocal103.gdObject.name) || this.selection.contains(layer_swtLocal103))) {
                this.selection.clear();
                this.selection.add(layer_swtLocal103);
            }
        } else {
            foreach (GDGameLayer layer_swtLocal102 in picked) {
                if (layer_swtLocal102 != null && this.instanceFilters.Length > 0 && name.Equals(layer_swtLocal102.gdObject.name) && !this.selection.contains(layer_swtLocal102)) {
                    return false;
                }
                if (layer_swtLocal102 != null && (name.Equals(layer_swtLocal102.gdObject.name) || this.selection.contains(layer_swtLocal102))) {
                    this.selection.clear();
                    this.selection.add(layer_swtLocal102);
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
                GDGameLayer layer_swtLocal104 = this.selection.get(index);
                this.selection.clear();
                if (!sceneIndex || this.state.overPointer(layer_swtLocal104, this.util.MouseX(), this.util.MouseY())) {
                    this.selection.add(layer_swtLocal104);
                    if (sceneIndex) {
                        foreach (int node in this.instanceFilters) {
                            this.state.picks(node).restrict(this.selection);
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            GDExtensionExpression action_swtLocal107 = ((GDExtensionExpression) this.behaviorExpressions.get(this.type));
            for (int i = 0; i < this.selection.size(); i++) {
                this.selected = i;
                action_swtLocal107.applyTo(this, this.selection.get(i), this.healthDefaults);
            }
            return true;
        }
        if (this.pairSelection) {
            return this.selectPair();
        }
        if (this.resultNode >= 0 && (this.type.Equals("Physics2::Collision") || this.type.Equals("Physics2::CollisionStarted"))) {
            return this.selectPhysicsPairs();
        }
        if (this.type.Equals("NoneCollide") || this.type.Equals("AllCollide") || (this.type.Equals("CollisionNP") && this.resultNode >= 0)) {
            return this.collisionSelection(picked);
        }
        if (this.type.Equals("CollisionNP")) {
            return this.colliding(picked);
        }
        if (this.type.Equals("RaycastToPosition") || this.type.Equals("Raycast")) {
            if (this.resultNode >= 0) {
                this.state.picks(this.resultNode).reset();
            }
            return this.raycast(picked);
        }
        if (this.resultNode >= 0 || this.type.Equals("PickRandomInstance") || this.type.Equals("AjoutHasard") || this.type.Equals("EstTourne")) {
            GDInstanceSelection matches = this.state.picks(this.resultNode);
            matches.reset();
            if (this.type.Equals("PickRandomInstance") || this.type.Equals("AjoutHasard")) {
                bool chosen = matches.choose(this.selection, this.state.instanceRandom);
                if (chosen && !this.inverted) {
                    matches.restrict(this.selection);
                    this.pick(picked, this.selection.get(0));
                }
                return this.inverted != chosen;
            }
            if (this.type.Equals("EstTourne")) {
                ArrayList<GDGameLayer> targets = new ArrayList<GDGameLayer>();
                this.collect(this.p(1), targets);
                return matches.facing(this.selection, targets, this.n(2), this.inverted);
            }
            bool found = false;
            for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
                GDGameLayer layer_swtLocal105 = this.selection.get(this.selected);
                matches.consider(layer_swtLocal105);
                if (!layer_swtLocal105.isDestroyed() && this.inverted != this.test(layer_swtLocal105)) {
                    matches.include(layer_swtLocal105);
                    if (!found) {
                        if ("CollisionPoint".Equals(this.type)) {
                            this.pick(picked, layer_swtLocal105);
                        }
                        this.pick(this.createSource, layer_swtLocal105);
                    }
                    found = true;
                }
            }
            return found;
        }
        if (this.type.Equals("PickNearest")) {
            this.state.nearestByNode.remove(this.nearestNode);
            if (this.selection.isEmpty()) {
                return false;
            }
            double x = this.n(1);
            double y = this.n(2);
            GDGameLayer nearest = this.selection.get(0);
            double best = global::java.lang.JavaMath.hypot(nearest.gdObject.CenterX() - x, nearest.gdObject.CenterY() - y);
            foreach (GDGameLayer candidate in this.selection) {
                double distance = global::java.lang.JavaMath.hypot(candidate.gdObject.CenterX() - x, candidate.gdObject.CenterY() - y);
                if ((this.inverted ? distance > best : distance < best)) {
                    nearest = candidate;
                    best = distance;
                }
            }
            this.pick(picked, nearest);
            if (this.nearestNode >= 0) {
                this.state.nearestByNode.put(this.nearestNode, nearest);
            }
            return true;
        }
        if (this.nearestNode >= 0 && this.selection.contains(this.state.nearestByNode.get(this.nearestNode))) {
            this.selection.clear();
            this.selection.add(this.state.nearestByNode.get(this.nearestNode));
        }
        if (this.type.Equals("PickedInstancesCount")) {
            return this.inverted != this.matches(this.pickedCount(name, this.selection), 1);
        }
        bool action_swtLocal108 = (this.type.startsWith("LevelSelector::LevelSelector::") && !this.type.endsWith("::IsAnyLevelChosen")) || this.orbitDefaults != GDInstruction.NO_ORBIT || this.type.Equals("ObjectStack::ObjectStack::AddOnTop") || this.type.Equals("ObjectStack::ObjectStack::Remove") || this.type.Equals("ObjectStack::ObjectStack::Clear") || this.type.startsWith("Recolorizer::") || this.type.Equals("PlayingCard::PlayingCard::SetCardId") || this.type.Equals("GamepadTester::GamepadTester::SetPlayerId") || this.type.Equals("CancellableDraggable::CancellableDraggable::CancelLastDragging") || this.type.Equals("CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || this.type.Equals("Sticker::Sticker::Unstick") || this.type.Equals("ObjectStack::ObjectStack::MoveInto") || this.type.Equals("ObjectStack::ObjectStack::Shuffle") || this.type.Equals("ThreeDFlip::ThreeDFlip::Flip") || this.type.Equals("Territory::Territory::Initialize") || this.type.Equals("PathPainter::PathPainter::Abort") || this.type.Equals("PathPainter::PathPainter::Reset") || this.type.Equals("PathPainter::PathPainter::DrawPathOnField") || this.type.Equals("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (this.type.startsWith("Turret::Turret::") && !this.type.Equals("Turret::Turret::IsMoving")) || this.type.Equals("ThreeDFlip::ThreeDFlip::FlipToSecond") || (this.type.startsWith("Flash::Flash") && !this.type.endsWith("::IsFlashing")) || this.type.Equals("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || this.type.startsWith("VideoAction::") || this.type.Equals("ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || this.type.Equals("ObjectSpawner::ObjectSpawner::SpawnObject") || (this.type.startsWith("MarchingSquares::MarchingSquaresBehavior::") && !this.type.endsWith("::ContainsPoint") && !this.type.endsWith("::CheckFieldValue") && !this.type.endsWith("::CheckFillOutside")) || this.type.startsWith("PrimitiveDrawing::") || (this.type.startsWith("Physics2::Add") && this.type.Contains("Joint")) || this.type.Equals("Physics2::SetFixedRotation") || this.type.Equals("Physics2::SetDynamic") || this.type.Equals("Physics2::ApplyImpulse") || this.type.Equals("Physics2::ApplyForceTowardPosition") || this.type.Equals("Physics2::SetStatic") || this.type.Equals("Physics2::LinearVelocityX") || this.type.Equals("Physics2::LinearVelocityY") || this.type.Equals("Physics2::LinearVelocityAngle") || this.type.Equals("Physics2::LinearDamping") || this.type.Equals("Physics2::ApplyForce") || this.type.Equals("Physics2::ApplyImpulseTowardPosition") || this.type.Equals("Physics2::ApplyPolarImpulse") || this.type.Equals("Physics2::ApplyPolarForce") || this.type.Equals("Physics2::ApplyTorque") || this.type.Equals("ModVarObjet") || this.type.Equals("OpacityCapability::OpacityBehavior::SetValue") || this.type.Equals("Player::PlayerBehavior::PutBomb") || this.type.Equals("Player::PlayerBehavior::AllowToWalkOnBomb") || this.type.Equals("Player::PlayerBehavior::SeparateFromBomb") || this.type.Equals("PauseObjectTimer") || this.type.Equals("UnPauseObjectTimer") || this.type.Equals("RemoveObjectTimer") || this.type.Equals("Delete") || this.type.Equals("ResetObjectTimer") || this.type.Equals("SetNumberObjectVariable") || this.type.Equals("Tween::TweenBehavior::AddObjectPositionTween2") || this.type.Equals("Tween::TweenBehavior::AddObjectOpacityTween2") || this.type.Equals("Tween::AddObjectOpacityTween") || this.type.Equals("Tween::AddObjectScaleTween") || this.type.Equals("Tween::AddObjectAngleTween") || this.type.Equals("Tween::AddObjectPositionTween") || this.type.Equals("Tween::AddObjectPositionXTween") || this.type.Equals("Tween::AddObjectPositionYTween") || this.type.Equals("Tween::TweenBehavior::AddObjectPositionXTween2") || this.type.Equals("Tween::TweenBehavior::AddObjectPositionYTween2") || this.type.Equals("Tween::TweenBehavior::AddObjectScaleTween2") || this.type.Equals("SetCenter") || this.type.Equals("SetCenterX") || this.type.Equals("SetCenterY") || this.type.Equals("FlippableCapability::FlippableBehavior::FlipY") || this.type.Equals("FlippableCapability::FlippableBehavior::FlipX") || this.type.Equals("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || this.type.Equals("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || this.type.Equals("ActivateBehavior") || this.type.startsWith("TopDownMovementBehavior::Simulate") || this.type.Equals("AdvancedJump::HorizontalDash::SimulateDashKey") || this.type.Equals("AdvancedJump::DiveDash::SimulateDiveKey") || this.type.startsWith("HedgehogPlatformer::HedgehogCharacter::Simulate") || this.type.Equals("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || this.type.Equals("PlatformBehavior::SimulateLeftKey") || this.type.Equals("PlatformBehavior::SimulateRightKey") || this.type.Equals("PlatformBehavior::SimulateJumpKey") || this.type.Equals("PlatformBehavior::SimulateUpKey") || this.type.Equals("PlatformBehavior::SimulateDownKey") || this.type.Equals("PlatformBehavior::SimulateLadderKey") || this.type.Equals("TextContainerCapability::TextContainerBehavior::SetValue") || this.type.Equals("TextInput::TextInputObject::SetText") || this.type.Equals("TextInput::TextInputObject::Focus") || this.type.Equals("TextObject::String") || this.type.Equals("EnableEffect") || this.type.Equals("SetEffectStringParameter") || this.type.Equals("SetEffectDoubleParameter") || this.type.Equals("SnapToGrid::SnapObjectToVirtualGrid") || this.type.Equals("SetStringObjectVariable") || this.type.Equals("SetBooleanObjectVariable") || this.type.Equals("SetObjectVariableAsBoolean") || this.type.Equals("Sticker::Sticker::Stick") || this.type.Equals("ToggleObjectVariableAsBoolean") || this.type.Equals("PushStringToObjectVariable") || this.type.Equals("PushNumberToObjectVariable") || this.type.Equals("ObjectVariableRemoveAt") || this.type.Equals("PlatformBehavior::SetCanJump") || this.type.Equals("PlatformBehavior::JumpSpeed") || this.type.Equals("PlatformBehavior::SimulateControl") || this.type.Equals("PlatformBehavior::JumpSustainTime") || this.type.Equals("PlatformBehavior::Gravity") || this.type.Equals("PlatformBehavior::MaxFallingSpeed") || this.type.Equals("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || this.type.Equals("PlatformerTrajectory::PlatformerEvaluator::DrawJump") || this.type.Equals("SetX") || this.type.Equals("SetY") || this.type.Equals("Show") || this.type.Equals("Hide") || this.type.Equals("BehaviorRemapper::RemapForPlatformer::SetCustom") || this.type.Equals("PauseAnimation") || this.type.Equals("PlayAnimation") || this.type.Equals("AnimatableCapability::AnimatableBehavior::PauseAnimation") || this.type.Equals("AnimatableCapability::AnimatableBehavior::PlayAnimation") || this.type.Equals("BBText::SetWrappingWidth") || this.type.Equals("BBText::SetColor") || this.type.Equals("TextObject::Text::SetFontSize") || this.type.Equals("TextObject::Scale") || this.type.Equals("TextObject::WrappingWidth") || this.type.Equals("ResourceBar::ResourceBar::SetValue") || this.type.Equals("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || this.type.Equals("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || this.type.Equals("Tween::StopTween") || this.type.Equals("Tween::TweenBehavior::AddObjectVariableTween3") || this.type.Equals("Tween::TweenBehavior::AddObjectOpacityTween3") || (this.type.startsWith("AbilityBar::AbilityBar::") && !this.type.endsWith("::WasTriggered")) || this.type.Equals("ScoreCounter::ScoreCounter::SetScore") || this.type.Equals("PanelSpriteButton::PanelSpriteButton::SetLabelText") || this.type.Equals("PanelSpriteButton::PanelSpriteButton::SetOpacity") || this.type.Equals("PanelSpriteButton::PanelSpriteButton::Activate") || this.type.Equals("TopDownMovementBehavior::MaxSpeed") || this.type.Equals("TopDownMovementBehavior::Deceleration") || this.type.startsWith("TileMap::Set") || this.type.Equals("TopDownMovementBehavior::IgnoreDefaultControls") || this.type.Equals("ChangeLayer") || this.type.Equals("ChangeScaleWidth") || this.type.Equals("ChangeScaleHeight") || this.type.Equals("SetXY") || this.type.Equals("MettreXY") || this.type.Equals("MettreX") || this.type.Equals("MettreY") || this.type.Equals("Health::Health::Hit") || this.type.Equals("Health::Health::SetHealth") || this.type.Equals("MagneticEffect::MagneticEffect::Attraction") || this.type.Equals("MagneticEffect::MagneticEffect::StopAttraction") || (this.type.startsWith("RectangleMovement::RectangleMovement::") && !this.type.Contains("::Is")) || this.type.Equals("CurvedMovement::SpeedPathMovement::SetPath") || this.type.Equals("CurvedMovement::SpeedPathMovement::SetPositionOnPath") || this.type.Equals("CurvedMovement::SpeedPathMovement::AccelarateAt") || this.type.Equals("AddForceVers") || this.type.Equals("AddForceTowardObject") || this.type.Equals("PutAroundPosition") || this.type.Equals("PutAroundObject") || this.type.Equals("AddForceAL") || this.type.Equals("AddForceXY") || this.type.Equals("ChangeScale") || this.type.Equals("ChangePlan") || this.type.Equals("SetZOrder") || this.type.Equals("AnimatableCapability::AnimatableBehavior::SetSpeedScale") || this.type.Equals("SpineObject::SpineObject::SetAnimation") || this.type.Equals("ChangeAnimationSpeedScale") || this.type.Equals("PlatformBehavior::MaxSpeed") || this.type.Equals("FlipX") || this.type.Equals("AnimatableCapability::AnimatableBehavior::SetName") || this.type.startsWith("Bounce::Bounce::BounceOff") || this.type.Equals("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || this.type.Equals("DraggablePhysics::DraggablePhysics::SetMaxForce") || this.type.Equals("DraggablePhysics::DraggablePhysics::SetMouseButton") || this.type.Equals("DraggablePhysics::DraggablePhysics::SetFrequency") || this.type.Equals("DraggablePhysics::DraggablePhysics::SetDamping") || this.type.Equals("DraggablePhysics::DraggablePhysics::ReleaseDrag") || this.type.Equals("PanelSpriteSlider::PanelSpriteSlider::SetValue") || this.type.Equals("PanelSpriteSlider::PanelSpriteSlider::Activate") || this.type.Equals("ScalableCapability::ScalableBehavior::SetX") || this.type.Equals("ScalableCapability::ScalableBehavior::SetY") || this.type.Equals("ResizableCapability::ResizableBehavior::SetWidth") || this.type.Equals("ResizableCapability::ResizableBehavior::SetHeight") || this.type.Equals("FaceForward::FaceForward::SetRotationSpeed") || this.type.Equals("Checkbox::Checkbox::SetChecked") || this.type.Equals("DraggableSliderControl::DraggableSliderControl::SetValue") || this.type.Equals("DraggableSliderControl::DraggableSliderControl::SetValueMax") || this.type.Equals("BitmapText::SetTint") || this.type.Equals("BitmapText::BitmapTextObject::SetText") || this.type.Equals("BitmapText::BitmapTextObject::SetOpacity") || this.type.Equals("ScalableCapability::ScalableBehavior::SetValue") || this.type.Equals("ChangeColor") || this.type.Equals("Opacity") || this.type.Equals("Rotate") || this.type.Equals("RotateTowardPosition") || this.type.Equals("TourneVersPos") || this.type.Equals("TourneVers") || this.type.Equals("MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || this.type.Equals("RotateTowardAngle") || this.type.Equals("TiledUnitsBar::TiledUnitsBar::SetValue") || this.type.Equals("TiledSpriteObject::Width") || this.type.Equals("TiledSpriteObject::SetOpacity") || this.type.Equals("TiledSpriteObject::XOffset") || this.type.Equals("TiledSpriteObject::YOffset") || this.type.Equals("SeparateFromObjects") || this.type.Equals("AddForceTowardPosition") || this.type.Equals("PathfindingBehavior::MaxSpeed") || this.type.Equals("PathfindingBehavior::SetDestination") || this.type.Equals("NavMeshPathfinding::MoveTo") || this.type.Equals("CharacterMovement::ChooseAnimationDirection") || this.type.Equals("DrawPathfinding::DrawPathfinding::DrawPathfinding") || this.type.Equals("SetAngle") || this.type.Equals("ChangeDirection") || this.type.Equals("Arreter") || this.type.Equals("ClearForces") || this.type.Equals("ChangeSprite") || this.type.Equals("ChangeAnimation") || this.type.Equals("SetAnimationName") || this.type.Equals("AnimatableCapability::AnimatableBehavior::SetIndex");
        int end = this.selection.size();
        for (this.selected = 0; this.selected < end; this.selected++) {
            GDGameLayer layer_swtLocal106 = this.selection.get(this.selected);
            if (action_swtLocal108) {
                if (!(this.buttonFilter.Length == 0) && this.buttonInverted == this.buttonMatches(layer_swtLocal106, this.buttonFilter)) {
                    continue;
                }
                if (this.matchesNumbers(layer_swtLocal106.gdObject) && this.matchesStrings(layer_swtLocal106.gdObject) && this.matchesCaptions(layer_swtLocal106)) {
                    this.change(layer_swtLocal106);
                }
            } else if (this.pointerFilter && !this.state.overPointer(layer_swtLocal106, this.util.MouseX(), this.util.MouseY())) {
                continue;
            } else if (this.inverted != this.test(layer_swtLocal106)) {
                this.pick(picked, layer_swtLocal106);
                return true;
            }
        }
        return action_swtLocal108;
    }

    // throws Exception
    private bool test(GDGameLayer layer)
    {
        if ("GamepadTester::GamepadTester::PlayerId".Equals(this.type)) {
            return layer.gamepadTester.Length > 0 && this.matches(layer.gamepadTester[0].player, 1);
        }
        if ("ResizableCapability::ResizableBehavior::Width".Equals(this.type)) {
            return this.matches((layer.strokeSurface == GDStrokeSurface.EMPTY ? layer.gdObject.width : layer.strokeSurface.width()), 2);
        }
        if ("ResizableCapability::ResizableBehavior::Height".Equals(this.type)) {
            return this.matches((layer.strokeSurface == GDStrokeSurface.EMPTY ? layer.gdObject.height : layer.strokeSurface.height()), 2);
        }
        if (this.type.startsWith("PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false;
            }
            GDFieldPath path = this.state.fieldPaths.get(layer);
            double x = this.number("CursorX()");
            double y = this.number("CursorY()");
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y);
            }
            if (this.type.endsWith("::HasIntersectionWithBall")) {
                ArrayList<GDGameLayer> fields = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), fields);
                foreach (GDGameLayer field in fields) {
                    if (!field.isDestroyed() && path.intersects(field.field, x, y)) {
                        return true;
                    }
                }
                return false;
            }
            return path.condition(this.type);
        }
        GDObject anyType = layer.gdObject;
        if (this.type.startsWith("PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, this.type, this.p(1), this.p(2));
        }
        if ("ObjectStack::ObjectStack::CheckHeight".Equals(this.type)) {
            return ((double) this.state.stack(layer).size()) == this.n(2);
        }
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint".Equals(this.type)) {
            return layer.field.contains(this.n(2), this.n(3));
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue".Equals(this.type)) {
            return layer.field.valueAt(this.n(2), this.n(3)) > this.n(4);
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside".Equals(this.type)) {
            return layer.field.fillOutside() == this.copySetting(2);
        }
        if ("ToggleSwitch::ToggleSwitch::IsChecked".Equals(this.type)) {
            return layer.control().@checked();
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled".Equals(this.type)) {
            return this.state.justSwitched(layer, this.state.@checked(layer));
        }
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated".Equals(this.type)) {
            return this.state.enabled(layer, "ButtonFSM");
        }
        if ((this.type.startsWith("ButtonStates::ButtonFSM::") || this.type.startsWith("PanelSpriteButton::PanelSpriteButton::")) && (this.type.endsWith("::IsIdle") || this.type.endsWith("::IsClicked") || this.type.endsWith("::IsPressed") || this.type.endsWith("::IsPressedOutside") || this.type.endsWith("::IsHovered"))) {
            string buttonBehavior = (this.type.startsWith("PanelSpriteButton::") ? "ButtonFSM" : this.p(1));
            return this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type);
        }
        if (this.type.Equals("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner(layer).spawned;
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked".Equals(this.type)) {
            return this.state.@checked(layer);
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked".Equals(this.type)) {
            return this.state.justSwitched(layer, true);
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked".Equals(this.type)) {
            return this.state.justSwitched(layer, false);
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered".Equals(this.type)) {
            return layer.isVisible() && this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        }
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged".Equals(this.type)) {
            return this.state.physics().dragging(layer);
        }
        if ("MultitouchJoystick::MultitouchJoystick::IsPressed".Equals(this.type) || "MultitouchJoystick::MultitouchButton::IsPressed".Equals(this.type)) {
            return this.state.pressing(layer);
        }
        if ("MultitouchJoystick::MultitouchButton::IsReleased".Equals(this.type)) {
            return this.state.clicked(layer);
        }
        if ("ObjectStack::ObjectStack::Height".Equals(this.type)) {
            return this.matches(this.state.stack(layer).size(), 2);
        }
        if ("ObjectStack::ObjectStack::IsEmpty".Equals(this.type)) {
            return this.state.stack(layer).isEmpty();
        }
        if ("ObjectStack::Contains".Equals(this.type) || "ObjectStack::ContainsAt".Equals(this.type) || "ObjectStack::HasOnTop".Equals(this.type) || "ObjectStack::ContainsBetween".Equals(this.type)) {
            ArrayList<GDGameLayer> owners = new ArrayList<GDGameLayer>();
            this.collect(this.p(1), owners);
            foreach (GDGameLayer candidate in this.context) {
                if (candidate != null && owners.contains(candidate)) {
                    owners.clear();
                    owners.add(candidate);
                    break;
                }
            }
            bool interval = this.type.Equals("ObjectStack::ContainsBetween");
            bool at = this.type.Equals("ObjectStack::ContainsAt");
            int low = (interval || at ? ((int) this.n(4)) : 0);
            int high = (interval ? ((int) this.n(5)) : (at ? low : int.MaxValue));
            foreach (GDGameLayer owner in owners) {
                ArrayList<GDGameLayer> stack = this.state.stack(owner);
                int position = stack.indexOf(layer);
                if (position < 0) {
                    continue;
                }
                if (this.type.Equals("ObjectStack::HasOnTop")) {
                    if (position == stack.size() - 1) {
                        return true;
                    }
                } else if (position >= low && position <= high) {
                    return true;
                }
            }
            return false;
        }
        if ("ThreeDFlip::ThreeDFlip::IsFlipped".Equals(this.type)) {
            return this.state.flipped(layer);
        }
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump".Equals(this.type)) {
            return this.state.platforms.canCoyoteJump(layer);
        }
        if ("AbilityBar::AbilityBar::WasTriggered".Equals(this.type)) {
            return layer.abilities.triggered(this.s(1));
        }
        if ("ScoreCounter::ScoreCounter::Score".Equals(this.type)) {
            return this.matches(layer.score(), 1);
        }
        if (this.type.Equals("Swipe::Swipe::IsDone")) {
            GDInstructionState.Swipe gesture = this.state.objectSwipe;
            gesture.enabled = true;
            return gesture.endFrame == this.state.frameIndex() && gesture.end - gesture.start <= this.swipeSeconds * 1000.0 && gesture.measure("Length") >= this.swipeDistance;
        }
        if ("DraggableSliderControl::DraggableSliderControl::IsBeingDragged".Equals(this.type) && this.state.hasViewControl(layer)) {
            return this.state.draggingControl(layer);
        }
        if (this.type.startsWith("RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(this.type.Substring(this.type.lastIndexOf(':') + 1));
        }
        if (this.type.startsWith("Flash::Flash") && this.type.endsWith("::IsFlashing")) {
            string kind = this.type.Substring(7, (this.type.lastIndexOf("::")) - (7));
            return this.state.flash(layer, this.p(1), kind, 0.1).running();
        }
        if (this.type.Equals("CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2);
        }
        if (this.type.Equals("Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer);
        }
        if (this.behaviorExpressions.containsKey(this.type)) {
            GDNode node = this.behaviorExpressions.get(this.type);
            object[] args = new object[this.parameters.Length + 1];
            args[1] = layer;
            args[2] = this.p(1);
            ArrayList<GDGameLayer> others = new ArrayList<GDGameLayer>();
            for (int p = 2; p < this.parameters.Length; p++) {
                this.collect(this.p(p), others);
                args[p + 1] = (others.isEmpty() ? this.s(p) : others.get(0));
            }
            node.processExtensionParams(args, new int[args.Length], new long[args.Length], new float[args.Length]);
            object result = node.getReturnValue();
            if (result is string && this.parameters.Length >= 4) {
                return GDInstructionOperands.compare((((string) result)).compareTo(this.s(3)), this.p(2), 0);
            }
            if (result is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal && this.parameters.Length >= 4 && ("=".Equals(this.p(2)) || "!=".Equals(this.p(2)) || this.p(2).startsWith("<") || this.p(2).startsWith(">"))) {
                return this.matches(global::java.lang.JavaNumber.doubleValue((((object) result))), 2);
            }
            return true.Equals(result);
        }
        switch (this.type) {
            case "Tween::Exists":
            case "Tween::HasFinished":
                return this.state.tweens.finished(layer, this.s(2));
            case "Tween::IsPlaying":
                return this.state.tweens.playing(layer, this.s(2));
            case "CompareObjectTimer":
                return this.matches(this.state.objectSeconds(layer, this.s(1)), 2);
            case "AnimatableCapability::AnimatableBehavior::Index":
                return this.matches(anyType.animation, 2);
            case "OpacityCapability::OpacityBehavior::Value":
                return this.matches(anyType.opacity, 2);
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way": {
                if (!(anyType is SoftJoystickInterface) || !this.state.pointerDown()) {
                    return false;
                }
                SoftJoystickInterface stick = ((SoftJoystickInterface) anyType);
                if (!this.state.hasPointer(stick.getId())) {
                    return false;
                }
                double stickX = stick.StickForceX();
                double stickY = stick.StickForceY();
                if (Math.Max(JavaOps.abs(stickX), JavaOps.abs(stickY)) < 0.1) {
                    return false;
                }
                if (this.type.endsWith("8Way")) {
                    string vertical = (JavaOps.abs(stickY) > 0.4142 * JavaOps.abs(stickX) ? ((stickY < 0.0 ? "Down" : "Up")) : "");
                    string horizontal = (JavaOps.abs(stickX) > 0.4142 * JavaOps.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : "");
                    return (JavaText.of(vertical) + JavaText.of(horizontal)).equalsIgnoreCase(this.s(1));
                }
                string pushed = (JavaOps.abs(stickX) > JavaOps.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")));
                return string.Equals(pushed, this.s(1), StringComparison.OrdinalIgnoreCase);
            }
            case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround":
                return this.state.topDown.movingAround(layer, this.n(2), this.n(3));
            case "TopDownMovementBehavior::IsMoving":
                return this.state.topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0;
            case "Distance": {
                ArrayList<GDGameLayer> distanceTargets = new ArrayList<GDGameLayer>();
                this.collect(this.p(1), distanceTargets);
                double limit = this.n(2);
                foreach (GDGameLayer otherLayer in distanceTargets) {
                    if (layer != otherLayer && !otherLayer.isDestroyed() && global::java.lang.JavaMath.hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY()) < limit) {
                        return true;
                    }
                }
                return false;
            }
            case "ZOrder":
            case "Plan":
                return this.matches(anyType.zOrder - anyType.placementDepthBase, 1);
            case "TileMap::TilemapJsonFile":
                return layer.tiledScene.file.Equals(this.p(1));
            case "TileMap::DisplayMode":
                return layer.tiledScene.mode.Equals(this.s(1));
            case "TileMap::LayerIndex":
                return this.matches(layer.tiledScene.index, 1);
            case "Sprite":
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1);
            case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround":
                return this.state.paths.movingAround(layer, this.n(2), this.n(3));
            case "PathfindingBehavior::Speed":
                return this.matches(this.state.paths.speed(layer), 2);
            case "BehaviorActivated":
                return this.state.enabled(layer, this.p(1));
            case "CharacterMovement::IsMoving":
                return this.state.topDown.moving(layer) || this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
            case "NavMeshPathfinding::DestinationReached":
                return this.state.navigation.reached(layer);
            case "NavMeshPathfinding::PathFound":
                return this.state.navigation.found(layer);
            case "Physics2::IsSleeping":
                return this.state.physics().sleeping(layer);
            case "Physics2::JointFirstObject":
                return this.state.physics().firstJointBody(layer, ((int) this.n(2)));
            case "PathfindingBehavior::PathFound":
                return this.state.paths.found(layer);
            case "ScalableCapability::ScalableBehavior::X":
                return this.matches(anyType.scaleX, 2);
            case "ScalableCapability::ScalableBehavior::Y":
                return this.matches(anyType.scaleY, 2);
            case "ResizableCapability::ResizableBehavior::Width":
                return this.matches(anyType.width, 2);
            case "ResizableCapability::ResizableBehavior::Height":
                return this.matches(anyType.height, 2);
            case "ScaleWidth":
                return this.matches(anyType.scaleX, 1);
            case "BBText::IsWrappingWidth":
                return this.matches(layer.textStyle().wrap, 1);
            case "Video::ToggleRequested":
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
                    ArrayList<GDGameLayer> videoControls = new ArrayList<GDGameLayer>();
                    this.collect(this.p(1), videoControls);
                    foreach (GDGameLayer button in videoControls) {
                        if (this.state.clicked(button)) {
                            return anyType.video.toggleRequested(true);
                        }
                    }
                    this.collect(this.p(2), videoControls);
                    foreach (GDGameLayer control in videoControls) {
                        if (this.state.clicked(control)) {
                            return anyType.video.toggleRequested(false);
                        }
                    }
                    return anyType.video.toggleRequested(this.state.clicked(layer));
                }
            case "Video::WasPlaying":
                return anyType.video.wasPlaying();
            case "Video::WasPaused":
                return !anyType.video.wasPlaying();
            case "Video::Play":
                return anyType.video.playing();
            case "Video::Pause":
                return !anyType.video.playing();
            case "Video::Mute":
                return anyType.video.muted();
            case "Video::Loop":
                return anyType.video.looping();
            case "Video::Volume":
                return this.matches(anyType.video.volume(), 1);
            case "Video::CurrentTime":
                return this.matches(anyType.video.time(), 1);
            case "Opacity":
            case "CompareOpacity":
            case "TextObject::Opacity":
                return this.matches(anyType.opacity, 1);
            case "PosX":
                return this.matches(anyType.X(), 1);
            case "PosY":
                return this.matches(anyType.Y(), 1);
            case "ObjectVariableChildCount":
                return this.matches(this.variables.count(anyType, this.structurePath(this.p(1))), 2);
            case "BooleanObjectVariable": {
                string booleanPath = (this.p(1).Contains("[") ? this.structurePath(this.p(1)) : this.p(1));
                return (this.variables.has(anyType, booleanPath) && true.Equals(this.variables.get(anyType, booleanPath))) == JavaOps.parseBoolean(this.p(2));
            }
            case "ObjectVariableAsBoolean":
                return true.Equals(this.variables.get(anyType, this.p(1))) == JavaOps.parseBoolean(this.p(2));
            case "TextInput::TextInputObject::IsInputSubmitted":
                return this.isSubmitted(layer);
            case "TextInput::TextInputObject::Focused":
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus();
            case "CompareObjectText":
            case "TextInput::TextInputObject::Text":
                return GDInstructionOperands.compare(layer.Text().compareTo(this.s(2)), this.p(1), 0);
            case "TextContainerCapability::TextContainerBehavior::Value":
                return GDInstructionOperands.compare(layer.Text().compareTo(this.s(3)), this.p(2), 0);
            case "VarObjet":
                if (this.p(3).Contains(".Variable(") || this.variables.get(anyType, this.p(1)) is string) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                }
                goto case "NumberObjectVariable";
            case "NumberObjectVariable": {
                object objectNumber = this.variables.get(anyType, this.p(1));
                return this.matches((objectNumber is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal ? global::java.lang.JavaNumber.doubleValue((((object) objectNumber))) : 0), 2);
            }
            case "StringObjectVariable": {
                string value = (this.variables.has(anyType, this.p(1)) ? JavaText.toString(this.variables.get(anyType, this.p(1))) : "");
                return GDInstructionOperands.compare(value.compareTo(this.s(3)), this.p(2), 0);
            }
            case "IsEffectEnabled": {
                string effect = this.s(1);
                return anyType.hasEffect(effect) && !"false".Equals(this.state.effects(layer).get(effect));
            }
            case "Checkbox::Checkbox::IsChecked":
                return layer.control().@checked();
            case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
                return this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer);
            case "LevelSelector::LevelSelector::IsAnyLevelChosen":
                return layer.selector.chosen > 0;
            case "TopDownMovementBehavior::XVelocity":
                return this.matches(this.state.topDown.velocity(layer, true), 2);
            case "TopDownMovementBehavior::YVelocity":
                return this.matches(this.state.topDown.velocity(layer, false), 2);
            case "Visible":
                return layer.isVisible();
            case "Invisible":
                return !layer.isVisible();
            case "Arret":
                return layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0;
            case "Animation":
                return this.matches(anyType.animation, 1);
            case "PlatformBehavior::CanJump":
                return this.state.platforms.canJump(layer);
            case "PlatformBehavior::IsJumping":
                return this.state.platforms.jumping(layer);
            case "Turret::Turret::IsMoving":
                return layer.gdObject.turret(this.p(1)).moving();
            case "PlatformBehavior::IsMoving":
                return this.state.platforms.moving(layer);
            case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                return this.state.platforms.movingEvenALittle(layer);
            case "PlatformBehavior::IsFalling":
                return this.state.platforms.falling(layer);
            case "PlatformBehavior::IsOnLadder":
                return this.state.platforms.onLadder(layer);
            case "PlatformBehavior::IsOnFloor":
                return this.state.platforms.grounded(layer);
            case "PanelSpriteButton::PanelSpriteButton::IsClicked":
            case "ButtonStates::ButtonFSM::IsClicked":
                return this.state.clicked(layer);
            case "ObjectTimerPaused":
                return this.state.objectTimerPaused(layer, this.s(1));
            case "ObjectTimer":
                return this.state.objectTimerReached(layer, this.s(1), this.n(2));
            case "ButtonStates::ButtonFSM::IsHovered":
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
            case "PanelSpriteButton::PanelSpriteButton::IsPressed":
            case "ButtonStates::ButtonFSM::IsPressed":
                return this.state.pressing(layer);
            case "FlippableCapability::FlippableBehavior::FlippedX":
                return anyType.scaleX < 0;
            case "FlippableCapability::FlippableBehavior::FlippedY":
                return anyType.scaleY < 0;
            case "HasNoForces":
                return this.state.eventForces.speed(layer) == 0 && layer.isMovingX() == 0 && layer.isMovingY() == 0;
            case "DraggableBehavior::Dragged":
                return this.state.dragging(layer, this.p(1));
            case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
                return this.state.dragCancelled(layer);
            case "DraggableBehavior::Dropped":
                return this.state.dropped(layer);
            case "Physics2::IsStatic":
                return this.state.physics().stationary(layer);
            case "Physics2::LinearVelocityLength":
                return this.matches(global::java.lang.JavaMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false)), 2);
            case "Physics2::CollisionStarted":
            case "Physics2::Collision": {
                ArrayList<GDGameLayer> colliders = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), colliders);
                return this.state.physics().touching(layer, colliders, "Physics2::CollisionStarted".Equals(this.type));
            }
            case "CollisionPoint":
                return this.state.platforms.contains(layer, ((int) global::java.lang.JavaMath.round(this.n(1) + this.originX * JavaOps.abs(anyType.scaleX))), ((int) global::java.lang.JavaMath.round(this.n(2) + this.originY * JavaOps.abs(anyType.scaleY))));
            case "SpineObject::SpineObject::Animation":
                return GDInstructionOperands.compare(anyType.animationMixingDuration, this.p(1), ((float) this.n(2)));
            case "AnimatableCapability::AnimatableBehavior::Name":
                return GDInstructionOperands.compare(anyType.getAnimationFromIndex(anyType.animation).compareTo(this.s(3)), this.p(2), 0);
            case "AnimationName":
                return this.s(1).Equals(anyType.getAnimationFromIndex(anyType.animation));
            case "SourisSurObjet":
            case "IsCursorOnObject":
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
            case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                return layer.singleFrameEnded() || layer.hasAnimationEnded();
            case "AnimationEnded":
            case "AnimationEnded2":
                return layer.hasAnimationEnded();
            case "AngleOfDisplacement":
            case "IsTotalForceAngleAround": {
                double vx = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                double vy = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                double angle = (this.state.eventForces.speed(layer) > 0 ? this.state.eventForces.angle(layer) : ((Math.Atan2(vy, vx)) * 57.29577951308232));
                if ("AngleOfDisplacement".Equals(this.type)) {
                    return JavaOps.abs(this.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))) < this.n(2) / 2.0;
                }
                return GDInstruction.around(angle, this.n(1), this.n(2));
            }
            default:
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1);
        }
    }

    public static bool around(double angle, double target, double tolerance)
    {
        return JavaOps.abs(global::java.lang.JavaMath.IEEEremainder(angle - target, 360)) <= tolerance;
    }

    // throws Exception
    private int centerPosition(int position, int size, int op)
    {
        double center = ((double) position) + ((double) size) * 0.5;
        double value = this.n(op + 1);
        switch (this.p(op)) {
            case "+":
                return position + ((int) value);
            case "-":
                return position - ((int) value);
            case "*":
                return ((int) (center * value - ((double) size) * 0.5));
            case "/":
                return (value == 0.0 ? position : ((int) (center / value - ((double) size) * 0.5)));
            default:
                return ((int) (value - ((double) size) * 0.5));
        }
    }

    // throws Exception
    public virtual bool reflect(GDExtensionObjectList factory)
    {
        this.collect(this.p(5), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        int surface = this.selection.get(0).getYP();
        this.collect(this.p(2), this.selection);
        for (this.selected = 0; this.selected < this.selection.size(); this.selected++) {
            GDGameLayer source = this.selection.get(this.selected);
            if (source.isDestroyed()) {
                continue;
            }
            if (!this.state.reflections.containsKey(source)) {
                this.state.reflections.put(source, new HashMap<string, GDGameLayer>());
            }
            HashMap<string, GDGameLayer> copies = this.state.reflections.get(source);
            string target = this.p(1);
            int x = source.getXP();
            int y = 2 * surface - source.getYP() - source.gdObject.height + ((int) this.n(3));
            if (!copies.containsKey(target) || copies.get(target).isDestroyed()) {
                copies.put(target, factory.create(this.state, x, y, this.s(7)));
            }
            GDGameLayer mirror = copies.get(target);
            if ("yes".Equals(this.p(8)) || "true".Equals(this.p(8))) {
                mirror.setDestroyed(true);
                copies.remove(target);
                continue;
            }
            mirror.setVisible(source.isVisible() && y >= source.getYP() + this.n(9));
            mirror.reflect(source, x, y, ((int) this.n(4)));
        }
        return true;
    }

    // throws Exception
    private void bounce(GDGameLayer layer)
    {
        ArrayList<GDGameLayer> obstacles = new ArrayList<GDGameLayer>();
        this.collect(this.p(2), obstacles);
        foreach (GDGameLayer obstacle in obstacles) {
            if (obstacle == layer || obstacle.isDestroyed()) {
                continue;
            }
            if (obstacle.field != GDMarchingField.EMPTY) {
                double[] shift = new double[2];
                if (!GDInstruction.fieldContact(obstacle.field, layer, shift)) {
                    continue;
                }
                bool horizontal_swtLocal109 = shift[0] != 0.0;
                int sign_swtLocal111 = (((horizontal_swtLocal109 ? shift[0] : shift[1])) < 0.0 ? -1 : 1);
                if (horizontal_swtLocal109) {
                    long value_swtLocal115 = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign_swtLocal111 * ((int) JavaOps.abs(value_swtLocal115)));
                } else {
                    long value_swtLocal114 = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign_swtLocal111 * ((int) JavaOps.abs(value_swtLocal114)));
                }
                this.state.eventForces.reflect(layer, horizontal_swtLocal109, sign_swtLocal111);
                layer.setPosition(layer.getXP() + ((int) shift[0]), layer.getYP() + ((int) shift[1]), layer.getZP());
                layer.gdObject.forceAngle = layer.linearVelocityAngle();
                layer.updateGDObject(0);
                break;
            }
            if (obstacle.gdObject.orbitSurface && layer.gdObject.Angle() == 0 && this.state.eventForces.speed(layer) > 0 && this.type.Equals("Bounce::Bounce::BounceOff")) {
                double[] contact = new double[3];
                if (!GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                    continue;
                }
                this.state.eventForces.reflectNormal(layer, contact[0], contact[1]);
                layer.setPosition(layer.getXP() + ((int) global::java.lang.JavaMath.round(contact[0] * contact[2])), layer.getYP() + ((int) global::java.lang.JavaMath.round(contact[1] * contact[2])), layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            int dx = Math.Min(layer.getX2(), obstacle.getX2()) - Math.Max(layer.getXP(), obstacle.getXP());
            int dy = Math.Min(layer.getY2(), obstacle.getY2()) - Math.Max(layer.getYP(), obstacle.getYP());
            if (dx < 0 || dy < 0) {
                continue;
            }
            bool horizontal_swtLocal110 = this.type.endsWith("Horizontally") || (!this.type.endsWith("Vertically") && dx < dy);
            int x = layer.getXP();
            int y = layer.getYP();
            if (horizontal_swtLocal110) {
                int sign_swtLocal113 = (x + layer.getX2() < obstacle.getXP() + obstacle.getX2() ? -1 : 1);
                long value_swtLocal117 = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign_swtLocal113 * ((int) JavaOps.abs(value_swtLocal117)));
                this.state.eventForces.reflect(layer, true, sign_swtLocal113);
                layer.setPosition(x + sign_swtLocal113 * (dx + 1), y, layer.getZP());
            } else {
                int sign_swtLocal112 = (y + layer.getY2() < obstacle.getYP() + obstacle.getY2() ? -1 : 1);
                long value_swtLocal116 = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign_swtLocal112 * ((int) JavaOps.abs(value_swtLocal116)));
                this.state.eventForces.reflect(layer, false, sign_swtLocal112);
                layer.setPosition(x, y + sign_swtLocal112 * (dy + 1), layer.getZP());
            }
            layer.gdObject.forceAngle = layer.linearVelocityAngle();
            layer.updateGDObject(0);
            break;
        }
    }

    // throws Exception
    public virtual double speedValue(double current, int @operator)
    {
        double operand = this.n(@operator + 1);
        switch (this.p(@operator)) {
            case "+":
                return current + operand;
            case "-":
                return current - operand;
            case "*":
                return current * operand;
            case "/":
                return (operand == 0.0 ? current : current / operand);
            default:
                return operand;
        }
    }

    private readonly GDExtensionObjectList[] spawnTarget = new GDExtensionObjectList[1];
    // throws Exception
    public virtual bool spawn(int index, GDGameLayer[] picked, GDExtensionObjectList target)
    {
        this.spawnTarget[0] = target;
        return this.execute(index, picked);
    }

    public static void moveStackRange(ArrayList<GDGameLayer> destination, int height, ArrayList<GDGameLayer> source, int lower, int upper)
    {
        int first = Math.Max(0, lower);
        int last = Math.Min(upper, source.size() - 1);
        if (first > last) {
            return;
        }
        int position = (height < 0 ? Math.Max(0, destination.size() + height) : Math.Min(height, destination.size()));
        ArrayList<GDGameLayer> moved = new ArrayList<GDGameLayer>(source.subList(first, last + 1));
        source.subList(first, last + 1).clear();
        destination.addAll(Math.Min(position, destination.size()), moved);
    }

    // throws Exception
    private void change(GDGameLayer layer)
    {
        if (layer.strokeSurface != GDStrokeSurface.EMPTY && this.type.startsWith("PrimitiveDrawing::")) {
            GDStrokeSurface surface = layer.strokeSurface;
            switch (this.type) {
                case "PrimitiveDrawing::Drawer::ClearShapes":
                    surface.clear();
                    return;
                case "PrimitiveDrawing::OutlineColor":
                case "PrimitiveDrawing::FillColor":
                    surface.setColor(GDRichText.rgb(this.s(1)));
                    return;
                case "PrimitiveDrawing::LineV2":
                    {
                        double x_swtLocal118 = this.n(3);
                        double y_swtLocal121 = this.n(4);
                        bool start = surface.width() == 0 && this.state.pressNumber() > 0;
                        double priorX = (start ? x_swtLocal118 : this.n(1));
                        double priorY = (start ? y_swtLocal121 : this.n(2));
                        surface.stroke(priorX - layer.getXP(), priorY - layer.getYP(), x_swtLocal118 - layer.getXP(), y_swtLocal121 - layer.getYP(), this.n(5));
                        return;
                    }
                case "PrimitiveDrawing::Circle": {
                    double centerX = this.n(1) - layer.getXP();
                    double centerY = this.n(2) - layer.getYP();
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3));
                    return;
                }
                default:
                    break;
            }
        }
        if (this.fieldCellWidth > 0 && layer.field == GDMarchingField.EMPTY) {
            layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight);
            layer.field.setInterpolated(true);
            layer.field.setFill(255, 255, 255, 255);
        }
        if (this.type.startsWith("Flash::Flash")) {
            string kind = this.type.Substring(7, (this.type.lastIndexOf("::")) - (7));
            GDFlash flash = this.state.flash(layer, this.p(1), kind, 0.1);
            if (this.type.endsWith("::Stop")) {
                flash.stop(layer, this.state);
            } else if (this.type.endsWith("::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2));
            } else if (this.type.endsWith("::Flash")) {
                bool opacity_swtLocal124 = kind.Equals("FlashOpacity");
                flash.start(layer, this.state, this.n((opacity_swtLocal124 ? 3 : 2)), (kind.Equals("FlashColor") ? this.util.createTint(GDInstruction.tintColor(this.s(3))) : layer.gdObject.basicColor), (opacity_swtLocal124 ? this.n(4) : 0), (kind.Equals("FlashEffect") ? this.s(3) : ""));
            }
            return;
        }
        switch (this.type) {
            case "PlayingCard::PlayingCard::SetCardId":
                this.setCardId(layer, this.p(1), this.n(2));
                break;
            case "GamepadTester::GamepadTester::SetPlayerId": {
                int priorId = (layer.gamepadTester.Length == 0 ? 1 : layer.gamepadTester[0].player);
                int playerId = ((int) this.adjusted(priorId, 1));
                layer.gamepadTester = new GDGamepadTester[] { new GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight) };
                layer.setTextGeometry(this.testerWidth, this.testerHeight);
                break;
            }
            case "Player::PlayerBehavior::PutBomb":
                this.putBomb(layer);
                break;
            case "Player::PlayerBehavior::AllowToWalkOnBomb":
                this.bombContact(layer, true);
                break;
            case "Player::PlayerBehavior::SeparateFromBomb":
                this.bombContact(layer, false);
                break;
            case "ObjectStack::ObjectStack::MoveInto":
                {
                    ArrayList<GDGameLayer> sources = new ArrayList<GDGameLayer>();
                    this.collect(this.p(3), sources);
                    int height = ((int) this.n(2));
                    int lower = ((int) this.n(5));
                    int upper = ((int) this.n(6));
                    foreach (GDGameLayer source in sources) {
                        GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper);
                    }
                    break;
                }
            case "ObjectStack::ObjectStack::AddOnTop": {
                ArrayList<GDGameLayer> additions = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), additions);
                if (this.newestStackMember && additions.size() > 1) {
                    additions.subList(0, additions.size() - 1).clear();
                }
                ArrayList<GDGameLayer> stack = this.state.stack(layer);
                foreach (GDGameLayer addition in additions) {
                    if (!stack.contains(addition)) {
                        stack.add(addition);
                    }
                }
                break;
            }
            case "ObjectStack::ObjectStack::Remove": {
                ArrayList<GDGameLayer> removals = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), removals);
                this.state.stack(layer).removeAll(removals);
                break;
            }
            case "ObjectStack::ObjectStack::Clear":
                this.state.stack(layer).clear();
                break;
            case "ObjectStack::ObjectStack::Shuffle":
                {
                    ArrayList<GDGameLayer> cards = this.state.stack(layer);
                    for (int i = cards.size() - 1; i > 0; i--) {
                        int otherIndex = ((int) (global::java.lang.JavaMath.random() * (i + 1)));
                        GDGameLayer card = cards.get(i);
                        cards.set(i, cards.get(otherIndex));
                        cards.set(otherIndex, card);
                    }
                    break;
                }
            case "ThreeDFlip::ThreeDFlip::Flip":
                layer.gdObject.scaleX = -layer.gdObject.scaleX;
                break;
            case "ThreeDFlip::ThreeDFlip::FlipToSecond":
                this.state.flip(layer, "yes".Equals(this.p(2)) || "true".Equals(this.p(2)));
                break;
            case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity": {
                GDObjectSpawner owner = this.state.spawner(layer);
                owner.capacityField = ((int) this.adjusted(owner.capacityField, 2));
                break;
            }
            case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod":
                this.state.spawner(layer).periodField = Math.Max(0, this.n(2));
                break;
            case "ObjectSpawner::ObjectSpawner::SpawnObject":
                this.state.spawner(layer).spawn(this.state, layer, this.spawnTarget[0]);
                break;
            case "FlipX": {
                bool legacyFlip = "yes".Equals(this.p(1)) || "oui".Equals(this.p(1)) || JavaOps.parseBoolean(this.p(1));
                layer.gdObject.scaleX = JavaOps.abs(layer.gdObject.scaleX) * ((legacyFlip ? -1 : 1));
                break;
            }
            case "FlippableCapability::FlippableBehavior::FlipX":
            case "FlippableCapability::FlippableBehavior::FlipY": {
                bool flip = "yes".Equals(this.p(2)) || "oui".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2));
                if (this.type.endsWith("FlipY")) {
                    layer.gdObject.scaleY = JavaOps.abs(layer.gdObject.scaleY) * ((flip ? -1 : 1));
                } else {
                    layer.gdObject.scaleX = JavaOps.abs(layer.gdObject.scaleX) * ((flip ? -1 : 1));
                }
                break;
            }
            case "MarchingSquares::MarchingSquaresBehavior::ClearField":
                layer.field.clear();
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth":
                layer.field.setCellSize(this.n(2), layer.field.cellHeight());
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight":
                layer.field.setCellSize(layer.field.cellWidth(), this.n(2));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside":
                layer.field.setFillOutside(this.copySetting(2));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetThreshold":
                layer.field.setThreshold(this.n(2));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::MergeField":
                {
                    ArrayList<GDGameLayer> fields_swtLocal126 = new ArrayList<GDGameLayer>();
                    this.collect(this.p(2), fields_swtLocal126);
                    string operation = this.s(4);
                    foreach (GDGameLayer field_swtLocal128 in fields_swtLocal126) {
                        if (!field_swtLocal128.isDestroyed()) {
                            layer.field.merge(field_swtLocal128.field, operation);
                        }
                    }
                    break;
                }
            case "MarchingSquares::MarchingSquaresBehavior::TransformField":
                layer.field.transform(this.n(2), this.n(3));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
            case "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom":
                layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), ((this.p(6).Length == 0) ? 0 : this.n(6)), this.type.endsWith("::UpsidedownFloodFrom"));
                break;
            case "Territory::Territory::Initialize":
                layer.field.initializeTerritory(19);
                break;
            case "PathPainter::PathPainter::DrawPathOnField":
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    ArrayList<GDGameLayer> fields_swtLocal127 = new ArrayList<GDGameLayer>();
                    this.collect(this.p(2), fields_swtLocal127);
                    foreach (GDGameLayer field_swtLocal129 in fields_swtLocal127) {
                        if (!field_swtLocal129.isDestroyed()) {
                            this.state.fieldPaths.get(layer).deposit(field_swtLocal129.field);
                        }
                    }
                    break;
                }
            case "PathPainter::PathPainter::Abort":
            case "PathPainter::PathPainter::Reset":
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    GDFieldPath path = this.state.fieldPaths.get(layer);
                    double cursorX = this.number("CursorX()");
                    double cursorY = this.number("CursorY()");
                    path.reset(this.type.endsWith("::Reset") && this.state.pointerDown("Left"), cursorX, cursorY);
                    path.display(layer, cursorX, cursorY);
                    break;
                }
            case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
                this.state.setSwitch(layer, !this.state.@checked(layer));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::ClampField":
                layer.field.clamp(this.n(2), this.n(3));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetGridValue":
                layer.field.setGridValue(((int) this.n(2)), ((int) this.n(3)), this.n(4));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddHill":
                layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddLine":
                layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false);
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddDisk":
            case "MarchingSquares::MarchingSquaresBehavior::MaskDisk": {
                double diskX = this.n(2);
                double diskY = this.n(3);
                layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), this.type.endsWith("MaskDisk"), this.type.endsWith("AddDisk") && "Addition".Equals(this.s(6)));
                break;
            }
            case "MarchingSquares::MarchingSquaresBehavior::DrawField":
                layer.field.draw();
                break;
            case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
                layer.field.updateHitboxes();
                break;
            case "SnapToGrid::SnapObjectToVirtualGrid":
                {
                    double cellWidth = this.n(2);
                    double cellHeight = this.n(3);
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break;
                    }
                    double offsetX = this.n(4);
                    double offsetY = this.n(5);
                    int x_swtLocal119 = ((int) global::java.lang.JavaMath.round(cellWidth * Math.Floor((layer.gdObject.X() - offsetX) / cellWidth + 0.5) + offsetX));
                    int y_swtLocal122 = ((int) global::java.lang.JavaMath.round(cellHeight * Math.Floor((layer.gdObject.Y() - offsetY) / cellHeight + 0.5) + offsetY));
                    layer.setPosition(x_swtLocal119, y_swtLocal122, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case "PrimitiveDrawing::OutlineOpacity":
                if (layer.primitiveDrawing is GDPrimitiveDrawing) {
                    GDPrimitiveDrawing outline = ((GDPrimitiveDrawing) layer.primitiveDrawing);
                    outline.outlineOpacity = Math.Max(0, Math.Min(255, ((int) this.adjusted(outline.outlineOpacity, 1))));
                }
                break;
            case "PrimitiveDrawing::OutlineSize":
                if (this.drawingStyle && layer.primitiveDrawing is GDPrimitiveDrawing) {
                    GDPrimitiveDrawing outlines = ((GDPrimitiveDrawing) layer.primitiveDrawing);
                    outlines.outlineSize = Math.Max(0, ((int) this.adjusted(outlines.outlineSize, 1)));
                    break;
                }
                layer.control().thickness = Math.Max(0, ((int) global::java.lang.JavaMath.round(this.adjusted(layer.control().thickness, 1))));
                break;
            case "PrimitiveDrawing::Rectangle": {
                if (this.drawingStyle && layer.primitiveDrawing is GDPrimitiveDrawing) {
                    GDPrimitiveDrawing rectangles = ((GDPrimitiveDrawing) layer.primitiveDrawing);
                    int ox = (rectangles.absolute ? layer.getXP() : 0);
                    int oy = (rectangles.absolute ? layer.getYP() : 0);
                    rectangles.rectangle(((int) this.n(1)) - ox, ((int) this.n(2)) - oy, ((int) this.n(3)) - ox, ((int) this.n(4)) - oy);
                    break;
                }
                this.state.addViewControl(layer);
                bool absolute = layer.primitiveDrawing is GDPrimitiveDrawing && (((GDPrimitiveDrawing) layer.primitiveDrawing)).absolute;
                int shiftX = (absolute ? layer.getXP() : 0);
                int shiftY = (absolute ? layer.getYP() : 0);
                layer.control().rectangle(((int) this.n(1)) - shiftX, ((int) this.n(2)) - shiftY, ((int) this.n(3)) - shiftX, ((int) this.n(4)) - shiftY, layer.control().outline);
                break;
            }
            case "PrimitiveDrawing::FillOpacity":
                if (layer.field != GDMarchingField.EMPTY) {
                    layer.field.setFillOpacity(((int) this.adjusted(layer.field.fillOpacity(), 1)));
                }
                if (layer.primitiveDrawing is GDPrimitiveDrawing) {
                    GDPrimitiveDrawing painter = ((GDPrimitiveDrawing) layer.primitiveDrawing);
                    painter.fillOpacity = Math.Max(0, Math.Min(255, ((int) this.adjusted(painter.fillOpacity, 1))));
                }
                break;
            case "PrimitiveDrawing::OutlineColor":
            case "PrimitiveDrawing::FillColor":
            case "PrimitiveDrawing::LineV2":
            case "PrimitiveDrawing::Line":
            case "PrimitiveDrawing::Circle":
                if (layer.field != GDMarchingField.EMPTY && this.type.Equals("PrimitiveDrawing::FillColor")) {
                    layer.field.setFillColor(GDRichText.rgb(this.s(1)));
                    break;
                }
                if (layer.primitiveDrawing is GDPrimitiveDrawing) {
                    GDPrimitiveDrawing drawing = ((GDPrimitiveDrawing) layer.primitiveDrawing);
                    if (this.type.endsWith("Color")) {
                        string rgb = this.s(1);
                        drawing.color(this.type.endsWith("FillColor"), (";;".Equals(rgb) ? 0 : GDRichText.rgb(rgb)));
                    } else {
                        int originX = (drawing.absolute ? layer.getXP() : 0);
                        int originY = (drawing.absolute ? layer.getYP() : 0);
                        bool circle = this.type.endsWith("Circle");
                        drawing.draw(circle, ((int) global::java.lang.JavaMath.round(this.n(1))) - originX, ((int) global::java.lang.JavaMath.round(this.n(2))) - originY, (circle ? 0 : ((int) global::java.lang.JavaMath.round(this.n(3))) - originX), (circle ? 0 : ((int) global::java.lang.JavaMath.round(this.n(4))) - originY), ((int) global::java.lang.JavaMath.round(this.n((circle ? 3 : 5)))));
                    }
                }
                break;
            case "Physics2::AddDistanceJoint":
            case "Physics2::AddRevoluteJointBetweenTwoBodies":
            case "Physics2::AddPrismaticJoint":
            case "Physics2::AddPulleyJoint":
            case "Physics2::AddGearJoint":
            case "Physics2::AddWheelJoint":
            case "Physics2::AddWeldJoint":
            case "Physics2::AddRopeJoint":
            case "Physics2::AddFrictionJoint":
            case "Physics2::AddMotorJoint": {
                int jointId = 0;
                if ("Physics2::AddGearJoint".Equals(this.type)) {
                    jointId = this.state.physics().gear(this);
                } else {
                    ArrayList<GDGameLayer> partners = new ArrayList<GDGameLayer>();
                    this.collect(this.p(("Physics2::AddMotorJoint".Equals(this.type) ? 2 : 4)), partners);
                    if (partners.isEmpty()) {
                        break;
                    }
                    jointId = this.state.physics().connect(this.type, layer, this.sourceLayer(partners), this);
                }
                string output = this.p(this.parameters.Length - 1);
                if (jointId > 0 && !(output.Length == 0)) {
                    this.variables.set(this.scene, output, jointId);
                }
                break;
            }
            case "Physics2::AddMouseJoint": {
                int handle = this.state.physics().mouse(layer, this.n(2), this.n(3), ((this.p(4).Length == 0) ? 500 : this.n(4)), ((this.p(5).Length == 0) ? 10 : this.n(5)), ((this.p(6).Length == 0) ? 1 : this.n(6)));
                if (!(this.p(7).Length == 0)) {
                    this.variables.set(this.scene, this.p(7), handle);
                }
                break;
            }
            case "Physics2::AddRevoluteJoint": {
                if (!this.state.physics().ready()) {
                    this.state.afterSeconds(0, new __SwtClosure_N247937((__swtSelf_N247937) => {
                            try {
                                this.execute();
                            } catch (Exception error) when (error.isException()) {
                                throw new InvalidOperationException(JavaText.of(error), error);
                            }
                        }));
                    break;
                }
                int joint = this.state.physics().pivot(layer, this.n(2), this.n(3), "yes".Equals(this.p(4)), this.n(5), this.n(6), this.n(7), "yes".Equals(this.p(8)), this.n(9), this.n(10));
                if (!(this.p(11).Length == 0)) {
                    this.variables.set(this.scene, this.p(11), joint);
                }
                break;
            }
            case "Physics2::SetFixedRotation":
                this.state.physics().fixedRotation(layer, "yes".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2)));
                break;
            case "Physics2::SetDynamic":
                this.state.physics().dynamic(layer);
                break;
            case "Physics2::SetStatic":
                this.state.physics().stationaryMode(layer);
                break;
            case "Physics2::LinearVelocityX":
            case "Physics2::LinearVelocityY": {
                GDPhysicsWorld physics = this.state.physics();
                bool velocityX = this.type.endsWith("X");
                double v = this.speedValue(physics.velocity(layer, velocityX), 2);
                physics.velocity(layer, (velocityX ? v : physics.velocity(layer, true)), (velocityX ? physics.velocity(layer, false) : v));
                break;
            }
            case "Physics2::LinearVelocityAngle": {
                double radians = ((this.n(2)) * 0.017453292519943295);
                double velocity = this.n(3);
                this.state.physics().velocity(layer, velocity * Math.Cos(radians), velocity * Math.Sin(radians));
                break;
            }
            case "Physics2::LinearDamping":
                this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2));
                break;
            case "Physics2::ApplyForce":
                this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
            case "Physics2::ApplyPolarImpulse":
            case "Physics2::ApplyPolarForce": {
                double forceAngleRadians = ((this.n(2)) * 0.017453292519943295);
                double magnitude = this.n(3);
                if (this.type.Equals("Physics2::ApplyPolarImpulse")) {
                    this.state.physics().impulseAt(layer, Math.Cos(forceAngleRadians) * magnitude, Math.Sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                } else {
                    this.state.physics().forceAt(layer, Math.Cos(forceAngleRadians) * magnitude, Math.Sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                }
                break;
            }
            case "Physics2::ApplyTorque":
                this.state.physics().torque(layer, this.n(2));
                break;
            case "Physics2::ApplyImpulse":
                this.state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
            case "Physics2::ApplyImpulseTowardPosition":
                this.state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
            case "Physics2::ApplyForceTowardPosition":
                this.state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
            case "ActivateBehavior": {
                bool enabled = "yes".Equals(this.p(2)) || "oui".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2));
                if ("PlatformerObject".Equals(this.p(1))) {
                    this.state.platforms.active(layer, enabled);
                } else {
                    this.state.enableBehavior(layer, this.p(1), enabled);
                }
                break;
            }
            case "PanelSpriteButton::PanelSpriteButton::Activate":
                this.state.enableBehavior(layer, "ButtonFSM", "yes".Equals(this.p(1)) || "oui".Equals(this.p(1)) || JavaOps.parseBoolean(this.p(1)));
                break;
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                this.state.enableBehavior(layer, "Joystick", "yes".Equals(this.p(1)) || JavaOps.parseBoolean(this.p(1)));
                break;
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
                if (layer.gdObject is SoftJoystickInterface && this.state.startedTouches() > 0) {
                    int id = this.state.startedId(0);
                    (((SoftJoystickInterface) layer.gdObject)).setId(id);
                    layer.setPosition(this.state.touchCoordinate(id, true) - layer.gdObject.width / 2, this.state.touchCoordinate(id, false) - layer.gdObject.height / 2, layer.getZP());
                    layer.updateGDObject(0);
                    this.state.enableBehavior(layer, "Joystick", true);
                }
                break;
            case "TileMap::SetAnimationSpeedScale":
                layer.tiledScene.speed = this.adjusted(layer.tiledScene.speed, 1);
                break;
            case "TileMap::SetDisplayMode":
                layer.tiledScene.mode = this.s(1);
                break;
            case "TileMap::SetLayerIndex":
                layer.tiledScene.index = ((int) this.adjusted(layer.tiledScene.index, 1));
                break;
            case "TileMap::SetTilemapJsonFile":
                layer.tiledScene.file = this.p(1);
                break;
            case "TopDownMovementBehavior::IgnoreDefaultControls":
                this.state.topDown.ignoreDefaultControls(layer, "yes".Equals(this.p(2)) || string.Equals("true", this.p(2), StringComparison.OrdinalIgnoreCase));
                break;
            case "TopDownMovementBehavior::MaxSpeed":
            case "TopDownMovementBehavior::Deceleration": {
                bool speedSetting = this.type.endsWith("::MaxSpeed");
                double motionSetting = this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting);
                this.state.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2));
                break;
            }
            case "TopDownMovementBehavior::SimulateLeftKey":
                this.state.topDown.control(layer, "Left");
                break;
            case "TopDownMovementBehavior::SimulateRightKey":
                this.state.topDown.control(layer, "Right");
                break;
            case "TopDownMovementBehavior::SimulateUpKey":
                this.state.topDown.control(layer, "Up");
                break;
            case "TopDownMovementBehavior::SimulateDownKey":
                this.state.topDown.control(layer, "Down");
                break;
            case "TopDownMovementBehavior::SimulateControl":
                this.state.topDown.control(layer, this.s(2));
                break;
            case "AdvancedJump::HorizontalDash::SimulateDashKey":
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dash(layer);
                }
                break;
            case "AdvancedJump::DiveDash::SimulateDiveKey":
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dive(layer);
                }
                break;
            case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey":
                this.state.hedgehog.control(layer, "Left");
                break;
            case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey":
                this.state.hedgehog.control(layer, "Right");
                break;
            case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey":
            case "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey":
                this.state.hedgehog.control(layer, "Jump");
                break;
            case "PlatformBehavior::SimulateLeftKey":
                this.state.platforms.control(layer, "Left");
                break;
            case "PlatformBehavior::SimulateRightKey":
                this.state.platforms.control(layer, "Right");
                break;
            case "PlatformBehavior::SimulateUpKey":
                this.state.platforms.control(layer, "Up");
                break;
            case "PlatformBehavior::SimulateDownKey":
                this.state.platforms.control(layer, "Down");
                break;
            case "PlatformBehavior::SimulateLadderKey":
                this.state.platforms.control(layer, "Ladder");
                break;
            case "PlatformBehavior::SimulateJumpKey":
                this.state.platforms.control(layer, "Jump");
                break;
            case "Tween::StopTween":
                this.state.tweens.stop(layer, this.s(2), "yes".Equals(this.p(3)) || JavaOps.parseBoolean(this.p(3)));
                break;
            case "Tween::TweenBehavior::AddObjectVariableTween3":
                this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), ((long) (1000.0 * this.n(6))), "yes".Equals(this.p(7)) || JavaOps.parseBoolean(this.p(7)));
                break;
            case "Tween::TweenBehavior::AddObjectOpacityTween3":
                this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), ((long) (1000.0 * this.n(6))), "yes".Equals(this.p(7)) || JavaOps.parseBoolean(this.p(7)));
                break;
            case "Tween::TweenBehavior::AddObjectOpacityTween2":
            case "Tween::AddObjectOpacityTween":
                this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), ((long) (this.n(5) * ((double) ((this.type.endsWith("Tween2") ? 1000 : 1))))), "yes".Equals(this.p(6)) || "oui".Equals(this.p(6)) || JavaOps.parseBoolean(this.p(6)));
                break;
            case "Tween::TweenBehavior::AddObjectScaleTween2":
            case "Tween::AddObjectScaleTween":
                this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), global::java.lang.JavaMath.round(this.n(6) * ((double) ((this.type.endsWith("Tween2") ? 1000 : 1)))), "yes".Equals(this.p(7)) || "oui".Equals(this.p(7)) || JavaOps.parseBoolean(this.p(7)));
                break;
            case "Tween::AddObjectAngleTween":
                this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), ((long) this.n(5)), "yes".Equals(this.p(6)) || "oui".Equals(this.p(6)));
                break;
            case "Tween::TweenBehavior::AddObjectPositionTween2":
            case "Tween::AddObjectPositionTween":
                this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), ((long) (this.n(6) * ((double) ((this.type.endsWith("Tween2") ? 1000 : 1))))), "yes".Equals(this.p(7)) || "oui".Equals(this.p(7)));
                break;
            case "Tween::TweenBehavior::AddObjectPositionXTween2":
            case "Tween::TweenBehavior::AddObjectPositionYTween2":
                this.state.tweens.start(layer, this.s(2), this.type.endsWith("XTween2"), this.n(3), this.s(4), this.state.sceneTime(), ((long) (this.n(5) * 1000.0)), "yes".Equals(this.p(6)) || "oui".Equals(this.p(6)) || JavaOps.parseBoolean(this.p(6)));
                break;
            case "Tween::AddObjectPositionXTween":
            case "Tween::AddObjectPositionYTween":
                this.state.tweens.start(layer, this.s(2), this.type.endsWith("XTween"), this.n(3), this.s(4), this.state.sceneTime(), ((long) this.n(5)), "yes".Equals(this.p(6)) || "oui".Equals(this.p(6)));
                break;
            case "SetCenter":
            case "SetCenterX":
            case "SetCenterY": {
                int x_swtLocal120 = (this.type.Equals("SetCenterY") ? layer.getXP() : this.centerPosition(layer.getXP(), layer.gdObject.width, 1));
                int y_swtLocal123 = (this.type.Equals("SetCenterX") ? layer.getYP() : this.centerPosition(layer.getYP(), layer.gdObject.height, (this.type.Equals("SetCenter") ? 3 : 1)));
                layer.setPosition(x_swtLocal120, y_swtLocal123, layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            case "PlatformBehavior::MaxSpeed":
                this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2));
                break;
            case "SpineObject::SpineObject::SetAnimation": {
                float duration = ((float) this.adjusted(layer.gdObject.animationMixingDuration, 1));
                if (float.IsFinite(duration)) {
                    layer.gdObject.animationMixingDuration = Math.Max(0f, duration);
                }
                break;
            }
            case "ChangeAnimationSpeedScale":
            case "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
                layer.gdObject.timeScale = ((float) this.speedValue(layer.gdObject.timeScale, ("ChangeAnimationSpeedScale".Equals(this.type) ? 1 : 2)));
                break;
            case "Show":
            case "Hide":
                layer.setVisible(this.type.Equals("Show"));
                break;
            case "PauseAnimation":
            case "AnimatableCapability::AnimatableBehavior::PauseAnimation":
                layer.pauseAnimation();
                break;
            case "PlayAnimation":
            case "AnimatableCapability::AnimatableBehavior::PlayAnimation":
                layer.animationPaused = false;
                break;
            case "ChangeSprite":
                layer.changeFrame(((int) this.n(2)));
                break;
            case "ChangeAnimation":
            case "AnimatableCapability::AnimatableBehavior::SetIndex": {
                int animationOperand = ("ChangeAnimation".Equals(this.type) ? 2 : 3);
                if ("=".Equals(this.p(animationOperand - 1)) && this.p(animationOperand).startsWith("\"")) {
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation();
                    }
                    break;
                }
                int oldAnimation = layer.gdObject.animation;
                int change = ((int) this.n(animationOperand));
                int nextAnimation = 0;
                switch (this.p(animationOperand - 1)) {
                    case "+":
                        nextAnimation = oldAnimation + change;
                        break;
                    case "-":
                        nextAnimation = oldAnimation - change;
                        break;
                    case "*":
                        nextAnimation = oldAnimation * change;
                        break;
                    case "/":
                        if (change == 0) {
                            return;
                        }
                        nextAnimation = JavaOps.div(oldAnimation, change);
                        break;
                    default:
                        nextAnimation = change;
                        break;
                }
                if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation();
                }
                break;
            }
            case "AnimatableCapability::AnimatableBehavior::SetName":
            case "SetAnimationName": {
                int nameIndex = (this.type.Equals("SetAnimationName") ? 1 : 3);
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation();
                }
                break;
            }
            case "TextContainerCapability::TextContainerBehavior::SetValue":
                layer.setText(this.s(3));
                break;
            case "TextInput::TextInputObject::Focus":
                GDTextInputFocus.getInstance().focus(layer);
                break;
            case "TextInput::TextInputObject::SetText":
            case "TextObject::String":
                layer.setText(("+".Equals(this.p(1)) ? JavaText.of(layer.Text()) + this.s(2) : this.s(2)));
                break;
            case "PlatformBehavior::JumpSpeed":
                this.state.platforms.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2));
                break;
            case "PlatformBehavior::Gravity":
                this.state.platforms.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2));
                break;
            case "PlatformBehavior::MaxFallingSpeed":
                this.state.platforms.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2));
                break;
            case "PlatformBehavior::JumpSustainTime":
                this.state.platforms.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2));
                break;
            case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight":
                this.state.platforms.jumpHeight(layer, this.n(2));
                break;
            case "PlatformerTrajectory::PlatformerEvaluator::DrawJump":
                {
                    ArrayList<GDGameLayer> jumpPainters = new ArrayList<GDGameLayer>();
                    this.collect(this.p(2), jumpPainters);
                    foreach (GDGameLayer jumpPainter in jumpPainters) {
                        if (jumpPainter.primitiveDrawing is GDPrimitiveDrawing) {
                            this.state.platforms.drawJump(layer, ((GDPrimitiveDrawing) jumpPainter.primitiveDrawing));
                        }
                    }
                    break;
                }
            case "PrimitiveDrawing::Drawer::ClearShapes":
                if (layer.primitiveDrawing is GDPrimitiveDrawing) {
                    (((GDPrimitiveDrawing) layer.primitiveDrawing)).clearShapes();
                }
                break;
            case "PlatformBehavior::SetCanJump":
                this.state.platforms.allowJump(layer);
                break;
            case "PlatformBehavior::SimulateControl":
                this.state.platforms.control(layer, this.s(2));
                break;
            case "ChangeLayer":
                {
                    string destination_swtLocal131 = this.s(1);
                    GDObject anyType = layer.gdObject;
                    if (destination_swtLocal131.Equals(anyType.gdLayerName)) {
                        break;
                    }
                    int offset = this.state.layerDepthOffset(destination_swtLocal131);
                    anyType.gdLayerName = destination_swtLocal131;
                    if (offset > 200 || anyType.placementDepthBase > 200) {
                        int logical = anyType.zOrder - anyType.placementDepthBase;
                        anyType.placementDepthBase = offset;
                        anyType.zOrder = logical + offset;
                        if (layer.getZP() != anyType.zOrder) {
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder);
                            this.state.updateDepth(layer);
                        }
                    }
                    break;
                }
            case "SetXY":
            case "MettreXY": {
                if ("+".Equals(this.p(1)) && "+".Equals(this.p(3))) {
                    this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    break;
                }
                int nextX = ((int) (this.n(2) * (("*".Equals(this.p(1)) ? layer.gdObject.X() : 1))));
                int nextY = ((int) (this.n(4) * (("*".Equals(this.p(3)) ? layer.gdObject.Y() : 1))));
                layer.gdObject.setX(nextX);
                layer.gdObject.setY(nextY);
                layer.updatePosition();
                break;
            }
            case "SetX":
            case "SetY":
            case "MettreX":
            case "MettreY": {
                bool horizontal = this.type.Equals("MettreX") || this.type.Equals("SetX");
                int current = (horizontal ? layer.gdObject.X() : layer.gdObject.Y());
                double operand = this.n(2);
                int result = 0;
                switch (this.p(1)) {
                    case "=":
                    case "":
                        result = ((int) operand);
                        break;
                    case "+":
                        result = ((int) (((double) current) + operand));
                        break;
                    case "-":
                        result = ((int) (((double) current) - operand));
                        break;
                    case "*":
                        result = ((int) (((double) current) * operand));
                        break;
                    case "/":
                        if (operand == 0.0) {
                            return;
                        }
                        result = ((int) (((double) current) / operand));
                        break;
                    default:
                        throw new ArgumentException(this.p(1));
                }
                if (horizontal) {
                    layer.gdObject.setX(result);
                } else {
                    layer.gdObject.setY(result);
                }
                layer.updatePosition();
                break;
            }
            case "VideoAction::Play":
                layer.gdObject.video.play();
                break;
            case "VideoAction::Pause":
                layer.gdObject.video.pause();
                break;
            case "VideoAction::Mute":
                layer.gdObject.video.mute(string.Equals("yes", this.p(1), StringComparison.OrdinalIgnoreCase) || string.Equals("true", this.p(1), StringComparison.OrdinalIgnoreCase));
                break;
            case "VideoAction::Loop":
                layer.gdObject.video.loop(string.Equals("yes", this.p(1), StringComparison.OrdinalIgnoreCase) || string.Equals("true", this.p(1), StringComparison.OrdinalIgnoreCase));
                break;
            case "VideoAction::SetVolume":
                layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1));
                break;
            case "VideoAction::SetTime":
                layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1));
                break;
            case "ModVarObjet":
            case "SetNumberObjectVariable": {
                string field_swtLocal130 = (this.p(1).Contains("[") ? this.structurePath(this.p(1)) : this.p(1));
                double number = this.n(3);
                double priorNumber = ("=".Equals(this.p(2)) || !this.variables.has(layer.gdObject, field_swtLocal130) ? 0 : global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(layer.gdObject, field_swtLocal130)))));
                double updated = 0.0;
                switch (this.p(2)) {
                    case "+":
                        updated = priorNumber + number;
                        break;
                    case "-":
                        updated = priorNumber - number;
                        break;
                    case "*":
                        updated = priorNumber * number;
                        break;
                    case "/":
                        if (number == 0.0) {
                            return;
                        }
                        updated = priorNumber / number;
                        break;
                    default:
                        updated = number;
                        break;
                }
                this.variables.set(layer.gdObject, field_swtLocal130, updated);
                break;
            }
            case "Bounce::Bounce::BounceOff":
            case "Bounce::Bounce::BounceOffHorizontally":
            case "Bounce::Bounce::BounceOffVertically":
                this.bounce(layer);
                break;
            case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue":
                layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1));
                break;
            case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
                if (layer.viewControl.isMeter()) {
                    layer.control().setValue(this.adjusted(layer.control().value(), 1));
                    break;
                }
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
            case "ResourceBar::ResourceBar::SetValue":
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
            case "AbilityBar::AbilityBar::AddAbility":
                layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), ((int) this.n(6)));
                break;
            case "AbilityBar::AbilityBar::SetLocked":
                layer.abilities.@lock(this.s(1), "yes".Equals(this.p(2)) || "oui".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2)));
                break;
            case "AbilityBar::AbilityBar::SetHighlighted":
                layer.abilities.highlight(this.s(1), "yes".Equals(this.p(2)) || "oui".Equals(this.p(2)) || JavaOps.parseBoolean(this.p(2)));
                break;
            case "AbilityBar::AbilityBar::ResetAllCooldowns":
                layer.abilities.reset();
                break;
            case "ScoreCounter::ScoreCounter::SetScore":
                layer.setScore(this.adjusted(layer.score(), 1));
                break;
            case "PanelSpriteButton::PanelSpriteButton::SetLabelText":
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(1)))) {
                    layer.resetAnimation();
                }
                break;
            case "TextObject::Text::SetFontSize":
                layer.textStyle().fontPixels = this.adjusted(layer.textStyle().fontPixels, 1);
                layer.textStyle().refreshDimensions();
                break;
            case "TextObject::Scale":
                layer.textStyle().fontScale = JavaOps.abs(this.adjusted(layer.textStyle().fontScale, 1));
                layer.textStyle().refreshDimensions();
                break;
            case "TextObject::WrappingWidth":
                layer.textStyle().naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1);
                layer.textStyle().refreshDimensions();
                break;
            case "BBText::SetWrappingWidth":
                layer.textStyle().wrap = Math.Max(0, ((int) this.adjusted(layer.textStyle().wrap, 1)));
                break;
            case "BBText::SetColor":
                layer.textStyle().color = GDRichText.rgb(this.s(1));
                break;
            case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX":
            case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY":
            case "OrbitingObjects::OrbitingObjectEmitter::SetQuantity":
            case "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed":
            case "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed":
            case "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects":
                this.orbit(layer);
                break;
            case "ScalableCapability::ScalableBehavior::SetY":
            case "ChangeScaleHeight":
                layer.gdObject.scaleY = ((float) Math.Max(0, this.adjusted(layer.gdObject.scaleY, (this.type.Equals("ChangeScaleHeight") ? 1 : 2))));
                layer.setScalable();
                layer.updateGDObject(0);
                layer.updateSize();
                break;
            case "ScalableCapability::ScalableBehavior::SetX":
            case "ChangeScaleWidth":
                layer.setScaleWidth(((float) Math.Max(0, this.adjusted(layer.gdObject.scaleX, (this.type.Equals("ChangeScaleWidth") ? 1 : 2)))));
                break;
            case "ChangeScale": {
                float scaleValue = ((float) this.n(2));
                layer.gdObject.scaleX = scaleValue;
                layer.gdObject.scaleY = scaleValue;
                layer.updateSize();
                break;
            }
            case "LevelSelector::LevelSelector::SetUnlockedLevelCount":
                layer.selector.unlocked = ((int) this.adjusted(layer.selector.unlocked, 1));
                break;
            case "LevelSelector::LevelSelector::SetStarsFromArray": {
                string starPath = this.structurePath(this.p(1));
                object stars = this.variables.get(this.owner(starPath), starPath);
                if (stars is object[]) {
                    layer.selector.setStars(((object[]) stars));
                }
                break;
            }
            case "LevelSelector::LevelSelector::GoToPageOfLevel":
                layer.selector.goToLevel(((int) this.n(1)));
                break;
            case "SetZOrder":
            case "ChangePlan": {
                double operandZ = this.n(2);
                layer.gdObject.zOrder = ((int) (("+".Equals(this.p(1)) ? layer.gdObject.zOrder + operandZ : ("-".Equals(this.p(1)) ? layer.gdObject.zOrder - operandZ : operandZ))));
                if ("=".Equals(this.p(1))) {
                    layer.gdObject.zOrder += layer.gdObject.placementDepthBase;
                }
                if (layer.getZP() != layer.gdObject.zOrder) {
                    layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP());
                    this.state.updateDepth(layer);
                }
                break;
            }
            case "Health::Health::Hit": {
                object[] hitArgs = new object[] { this.healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4) };
                this.behaviorExpressions.get(this.type).processExtensionParams(hitArgs, new int[6], new long[6], new float[6]);
                break;
            }
            case "Health::Health::SetHealth": {
                object[] healthArgs = new object[] { "", layer, this.p(1), this.n(2) };
                this.behaviorExpressions.get(this.type).processExtensionParams(healthArgs, new int[4], new long[4], new float[4]);
                break;
            }
            case "Turret::Turret::MoveClockwise":
                layer.gdObject.turret(this.p(1)).moveClockwise();
                break;
            case "Turret::Turret::MoveCounterClockwise":
                layer.gdObject.turret(this.p(1)).moveCounterClockwise();
                break;
            case "Turret::Turret::MoveToward":
                layer.gdObject.turret(this.p(1)).moveToward(layer.gdObject, this.n(2), this.n(3), this.n(4));
                break;
            case "Turret::Turret::SetAimingAngleToward":
                layer.gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3));
                break;
            case "Turret::Turret::SetAimingAngle":
                layer.gdObject.turret(this.p(1)).aim(layer, this.n(2));
                break;
            case "PutAroundObject":
                {
                    ArrayList<GDGameLayer> centers = new ArrayList<GDGameLayer>();
                    this.collect(this.p(1), centers);
                    if (centers.isEmpty()) {
                        break;
                    }
                    GDObject pivot = this.sourceLayer(centers).gdObject;
                    double radius_swtLocal133 = this.n(2);
                    double bearing_swtLocal135 = ((this.n(3)) * 0.017453292519943295);
                    layer.setPosition(((int) global::java.lang.JavaMath.round(JavaOps.plus(pivot.CenterX(), radius_swtLocal133 * Math.Cos(bearing_swtLocal135)))) - layer.gdObject.width / 2, ((int) global::java.lang.JavaMath.round(JavaOps.plus(pivot.CenterY(), radius_swtLocal133 * Math.Sin(bearing_swtLocal135)))) - layer.gdObject.height / 2, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case "PutAroundPosition":
                {
                    double radius_swtLocal134 = this.n(3);
                    double bearing_swtLocal136 = ((this.n(4)) * 0.017453292519943295);
                    layer.setPosition(((int) global::java.lang.JavaMath.round(this.n(1) + radius_swtLocal134 * Math.Cos(bearing_swtLocal136))) - layer.gdObject.width / 2, ((int) global::java.lang.JavaMath.round(this.n(2) + radius_swtLocal134 * Math.Sin(bearing_swtLocal136))) - layer.gdObject.height / 2, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case "MagneticEffect::MagneticEffect::StopAttraction":
                this.state.attracted.remove(layer);
                break;
            case "MagneticEffect::MagneticEffect::Attraction": {
                ArrayList<GDGameLayer> magnets = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), magnets);
                if (magnets.isEmpty()) {
                    break;
                }
                GDGameLayer magnet = this.sourceLayer(magnets);
                double magneticX = magnet.gdObject.CenterX() - layer.gdObject.CenterX();
                double magneticY = magnet.gdObject.CenterY() - layer.gdObject.CenterY();
                double separation = global::java.lang.JavaMath.hypot(magneticX, magneticY);
                if (separation < this.n(3)) {
                    this.state.attracted.put(layer, true);
                }
                if (this.state.attracted.containsKey(layer)) {
                    if (separation == 0.0 || GDInstruction.intersects(layer, magnet)) {
                        this.state.eventForces.stop(layer);
                    } else {
                        double speed_swtLocal137 = this.n(4);
                        if (double.IsFinite(speed_swtLocal137)) {
                            this.state.eventForces.impulse(layer, ((Math.Atan2(magneticY, magneticX)) * 57.29577951308232), speed_swtLocal137, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                        }
                    }
                    if (!"yes".Equals(this.p(5)) && !JavaOps.parseBoolean(this.p(5)) && separation >= this.n(3)) {
                        this.state.attracted.remove(layer);
                    }
                }
                break;
            }
            case "RectangleMovement::RectangleMovement::ToogleClockwise":
                layer.rectanglePath.toggle();
                break;
            case "RectangleMovement::RectangleMovement::TeleportToCorner":
                layer.rectanglePath.corner(this.s(2));
                break;
            case "RectangleMovement::RectangleMovement::SetLeft":
            case "RectangleMovement::RectangleMovement::SetRight":
            case "RectangleMovement::RectangleMovement::SetTop":
            case "RectangleMovement::RectangleMovement::SetBottom":
            case "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration":
            case "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration":
                layer.rectanglePath.set(this.type.Substring(this.type.lastIndexOf(':') + 1), this.n(2));
                break;
            case "CurvedMovement::SpeedPathMovement::SetPath":
                this.state.curves.assign(layer, this.s(2), "yes".Equals(this.p(4)) || "true".Equals(this.p(4)));
                break;
            case "CurvedMovement::SpeedPathMovement::SetPositionOnPath":
                this.state.curves.position(layer, this.n(3));
                break;
            case "CurvedMovement::SpeedPathMovement::AccelarateAt":
                this.state.curves.accelerate(layer, this.n(2), this.n(3));
                break;
            case "TourneVers":
            case "AddForceTowardObject":
            case "AddForceVers": {
                ArrayList<GDGameLayer> destinations = new ArrayList<GDGameLayer>();
                this.collect(this.p(1), destinations);
                if (destinations.isEmpty()) {
                    break;
                }
                GDObject target = destinations.get(0).gdObject;
                double heading = ((Math.Atan2(target.CenterY() - layer.gdObject.CenterY(), target.CenterX() - layer.gdObject.CenterX())) * 57.29577951308232);
                if ("TourneVers".Equals(this.type)) {
                    if (target.CenterX() != layer.gdObject.CenterX() || target.CenterY() != layer.gdObject.CenterY()) {
                        layer.gdObject.setAngle(((short) global::java.lang.JavaMath.round(heading)), layer);
                    }
                    break;
                }
                if (this.n(3) == 0.0) {
                    this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else if (this.type.Equals("AddForceTowardObject") && "1".Equals(this.p(3))) {
                    this.state.eventForces.add(layer, heading, this.n(2));
                } else {
                    layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3));
                }
                break;
            }
            case "AddForceAL":
                if ((this.accumulatedForce || this.createdOrbitTarget || this.p(2).Contains(".Value(")) && this.n(3) != 0.0) {
                    this.state.eventForces.add(layer, this.n(1), this.n(2));
                } else if (this.n(3) == 0.0 && !this.p(1).Contains("LinearVelocityAngle(")) {
                    this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else {
                    layer.AddForceUsingPolarCoordinates((this.p(1).Contains("LinearVelocityAngle(") ? layer.linearVelocityAngle() : this.n(1)), this.n(2), this.n(3));
                }
                break;
            case "AddForceXY": {
                double forceX = this.n(1);
                double forceY = this.n(2);
                if ("1".Equals(this.p(3))) {
                    this.state.eventForces.setVelocity(layer, forceX, forceY);
                } else {
                    this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex());
                }
                break;
            }
            case "Delete":
                if (this.unlinkOnDelete) {
                    GDInstruction.unlinkAll(layer);
                }
                this.state.forgetStroke(layer);
                this.state.flock.remove(layer);
                layer.setDestroyed(true);
                break;
            case "PauseObjectTimer":
            case "UnPauseObjectTimer":
                this.state.pauseObjectTimer(layer, this.s(1), "PauseObjectTimer".Equals(this.type));
                break;
            case "RemoveObjectTimer":
                this.state.removeObjectTimer(layer, this.s(1));
                break;
            case "ResetObjectTimer":
                this.state.resetObjectTimer(layer, this.s(1));
                break;
            case "DrawPathfinding::DrawPathfinding::DrawPathfinding":
                layer.pathOverlay = this.state.paths;
                break;
            case "PathfindingBehavior::MaxSpeed":
                this.state.paths.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2));
                break;
            case "CharacterMovement::ChooseAnimationDirection": {
                bool walking = this.state.topDown.moving(layer);
                bool navigating = this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
                this.state.enableBehavior(layer, this.p(4), walking);
                this.state.enableBehavior(layer, this.p(5), navigating);
                if (!walking && !navigating && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))) {
                    layer.resetAnimation();
                }
                break;
            }
            case "NavMeshPathfinding::MoveTo":
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.navigation.destination(layer, ((int) global::java.lang.JavaMath.round(this.n(2))), ((int) global::java.lang.JavaMath.round(this.n(3))));
                }
                break;
            case "PathfindingBehavior::SetDestination":
                this.state.paths.destination(layer, ((int) this.n(3)), ((int) this.n(4)));
                break;
            case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
                if (!this.creationBindings.isEmpty()) {
                    this.state.activateJoystick(layer, this.creationBindings.get(0));
                }
                break;
            case "RotateTowardAngle": {
                double fromAngle = layer.gdObject.Angle();
                double angleDistance = global::java.lang.JavaMath.IEEEremainder(this.n(1) - fromAngle, 360);
                double turnLimit = (this.n(2) == 0.0 ? 180 : JavaOps.abs(this.n(2)) * this.util.TimeDelta());
                layer.gdObject.setAngle(((short) global::java.lang.JavaMath.round(fromAngle + Math.Max(-turnLimit, Math.Min(turnLimit, angleDistance)))), layer);
                break;
            }
            case "TiledUnitsBar::TiledUnitsBar::SetValue":
                layer.setUnits(this.n(2));
                break;
            case "TiledSpriteObject::XOffset":
                layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1);
                break;
            case "TiledSpriteObject::YOffset":
                layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1);
                break;
            case "SeparateFromObjects": {
                ArrayList<GDGameLayer> barriers = new ArrayList<GDGameLayer>();
                this.collect(this.p(1), barriers);
                foreach (GDGameLayer barrier in barriers) {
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
            case "AddForceTowardPosition": {
                double aimX = this.n(1) - layer.gdObject.CenterX();
                double aimY = this.n(2) - layer.gdObject.CenterY();
                if (aimX != 0.0 || aimY != 0.0) {
                    double targetHeading = ((Math.Atan2(aimY, aimX)) * 57.29577951308232);
                    if ("1".Equals(this.p(4))) {
                        this.state.eventForces.add(layer, targetHeading, this.n(3));
                    } else {
                        this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
                break;
            }
            case "TourneVersPos":
            case "RotateTowardPosition": {
                double dx = this.n(1) - layer.gdObject.X() - layer.gdObject.width * 0.5;
                double dy = this.n(2) - layer.gdObject.Y() - layer.gdObject.height * 0.5;
                if (dx != 0.0 || dy != 0.0) {
                    double destination_swtLocal132 = ((Math.Atan2(dy, dx)) * 57.29577951308232);
                    double speed_swtLocal138 = JavaOps.abs(this.n(3));
                    double limit = (speed_swtLocal138 == 0.0 ? 180 : speed_swtLocal138 * this.util.TimeDelta());
                    double rotation = global::java.lang.JavaMath.IEEEremainder(destination_swtLocal132 - layer.gdObject.Angle(), 360);
                    double angle = layer.gdObject.Angle() + Math.Max(-limit, Math.Min(limit, rotation));
                    layer.gdObject.setAngle(((short) global::java.lang.JavaMath.round(angle)), layer);
                }
                break;
            }
            case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked": {
                string setting = (this.parameters.Length > 2 && !(this.p(2).Length == 0) ? this.p(2) : this.p(1));
                this.state.setSwitch(layer, string.Equals("yes", setting, StringComparison.OrdinalIgnoreCase) || JavaOps.parseBoolean(setting));
                break;
            }
            case "DraggablePhysics::DraggablePhysics::SetMouseButton":
                this.state.physics().dragButton(layer, this.s(3));
                break;
            case "DraggablePhysics::DraggablePhysics::ReleaseDrag":
                this.state.physics().release(layer);
                break;
            case "DraggablePhysics::DraggablePhysics::SetMaxForce":
            case "DraggablePhysics::DraggablePhysics::SetFrequency":
            case "DraggablePhysics::DraggablePhysics::SetDamping":
                this.state.physics().dragSetting(layer, this.type.Substring(this.type.lastIndexOf("::") + 2), this.n(3));
                break;
            case "FaceForward::FaceForward::SetRotationSpeed":
                this.variables.set(layer.gdObject, "__behavior." + this.p(1) + ".RotationSpeed", this.n(2));
                break;
            case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                this.state.panelControls.set(layer, this.n(2));
                break;
            case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                this.state.enableBehavior(layer, "PanelSpriteSlider", "yes".Equals(this.p(1)) || "oui".Equals(this.p(1)) || JavaOps.parseBoolean(this.p(1)));
                break;
            case "Checkbox::Checkbox::SetChecked":
                layer.control().setChecked(this.copySetting(2));
                break;
            case "DraggableSliderControl::DraggableSliderControl::SetValue": {
                double inputValue = Math.Min(this.n(2), ((double) this.state.sliderMaximum.getOrDefault(layer, double.MaxValue)));
                this.state.sliderValues.put(layer, inputValue);
                if (this.state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue);
                }
                break;
            }
            case "DraggableSliderControl::DraggableSliderControl::SetValueMax":
                {
                    double maximum = this.n(2);
                    this.state.sliderMaximum.put(layer, maximum);
                    this.state.sliderValues.put(layer, Math.Min(maximum, ((double) this.state.sliderValues.getOrDefault(layer, 0.0))));
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum);
                    }
                    break;
                }
            case "BitmapText::SetTint":
                layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)));
                break;
            case "BitmapText::BitmapTextObject::SetText":
                layer.bitmapText.setText(JavaText.of((("+".Equals(this.p(1)) ? layer.bitmapText.text() : ""))) + this.s(2));
                break;
            case "BehaviorRemapper::RemapForPlatformer::SetCustom":
                this.state.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6));
                break;
            case "Recolorizer::SpriteRecolorizer::Recolorize":
            case "Recolorizer::PanelSpriteRecolorizer::Recolorize":
            case "Recolorizer::TiledSpriteRecolorizer::Recolorize":
                this.recolor(layer);
                break;
            case "Recolorizer::SpriteRecolorizer::ResetColor":
            case "Recolorizer::PanelSpriteRecolorizer::ResetColor":
            case "Recolorizer::TiledSpriteRecolorizer::ResetColor":
                layer.recolorizer = GDRecolorizer.EMPTY;
                break;
            case "ChangeColor": {
                int tint = (this.p(1).Contains("RandomColor::") ? (unchecked((int) 0xff000000) | this.util.Random(0xffffff)) : GDInstruction.tintColor(this.s(1)));
                layer.gdObject.basicColor = this.util.createTint(tint);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
            }
            case "ResizableCapability::ResizableBehavior::SetWidth":
            case "ResizableCapability::ResizableBehavior::SetHeight": {
                bool changeWidth = this.type.endsWith("::SetWidth");
                int dimension = Math.Max(0, ((int) global::java.lang.JavaMath.round(this.adjusted((changeWidth ? layer.gdObject.width : layer.gdObject.height), 2))));
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension));
                layer.updateSize();
                break;
            }
            case "TiledSpriteObject::Width":
                layer.gdObject.updateSize(Math.Max(0, ((int) global::java.lang.JavaMath.round(this.adjusted(layer.gdObject.width, 1)))), layer.gdObject.height);
                layer.updateSize();
                break;
            case "OpacityCapability::OpacityBehavior::SetValue":
            case "TiledSpriteObject::SetOpacity":
            case "PanelSpriteButton::PanelSpriteButton::SetOpacity":
            case "BitmapText::BitmapTextObject::SetOpacity":
            case "Opacity": {
                int operatorIndex = (this.type.Equals("OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                double value = this.n(operatorIndex + 1);
                double opacity_swtLocal125 = 0.0;
                switch (this.p(operatorIndex)) {
                    case "+":
                        opacity_swtLocal125 = layer.gdObject.opacity + value;
                        break;
                    case "-":
                        opacity_swtLocal125 = layer.gdObject.opacity - value;
                        break;
                    case "*":
                        opacity_swtLocal125 = layer.gdObject.opacity * value;
                        break;
                    case "/":
                        opacity_swtLocal125 = (value == 0.0 ? layer.gdObject.opacity : layer.gdObject.opacity / value);
                        break;
                    default:
                        opacity_swtLocal125 = value;
                        break;
                }
                layer.gdObject.opacity = ((float) Math.Max(0, Math.Min(255, opacity_swtLocal125)));
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
            }
            case "ScalableCapability::ScalableBehavior::SetValue": {
                float scale = ((float) this.adjusted(layer.gdObject.scaleX, 2));
                layer.gdObject.scaleX = scale;
                layer.gdObject.scaleY = scale;
                layer.setScalable();
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
            }
            case "Rotate":
                this.state.eventForces.rotate(layer, this.n(1) * this.util.TimeDelta());
                break;
            case "ChangeDirection":
            case "SetAngle": {
                double delta = this.n(2);
                short previous = layer.gdObject.Angle();
                layer.gdObject.setAngle(((short) (("+".Equals(this.p(1)) ? ((double) previous) + delta : ("-".Equals(this.p(1)) ? ((double) previous) - delta : delta)))), layer);
                break;
            }
            case "Arreter":
            case "ClearForces":
                this.state.eventForces.stop(layer);
                break;
            case "SetStringObjectVariable": {
                string prefix = ("+".Equals(this.p(2)) && this.variables.has(layer.gdObject, this.p(1)) ? JavaText.toString(this.variables.get(layer.gdObject, this.p(1))) : "");
                this.variables.set(layer.gdObject, this.p(1), JavaText.of(prefix) + this.s(3));
                break;
            }
            case "CancellableDraggable::CancellableDraggable::CancelLastDragging":
            case "CancellableDraggable::CancellableDraggable::CancelLastDraggingS":
                if (this.selection.size() == 1 || this.state.dropped(layer)) {
                    double milliseconds = this.n(2) * ((double) ((this.type.endsWith("DraggingS") ? 1000 : 1)));
                    this.state.cancelDrag(layer, global::java.lang.JavaMath.round(milliseconds), this.s(3));
                }
                break;
            case "Sticker::Sticker::Unstick":
                this.state.unstick(layer);
                break;
            case "Sticker::Sticker::Stick": {
                ArrayList<GDGameLayer> bases = new ArrayList<GDGameLayer>();
                this.collect(this.p(2), bases);
                if (!bases.isEmpty()) {
                    GDGameLayer @base = this.sourceLayer(bases);
                    if (this.instanceFilters.Length > 0 && bases.size() > 1) {
                        foreach (GDGameLayer candidate in bases) {
                            if (GDInstruction.intersects(layer, candidate)) {
                                @base = candidate;
                                break;
                            }
                        }
                    }
                    this.state.stick(layer, @base);
                }
                break;
            }
            case "SetObjectVariableAsBoolean":
            case "SetBooleanObjectVariable":
                if (string.Equals("Toggle", this.p(2), StringComparison.OrdinalIgnoreCase)) {
                    this.toggle(layer.gdObject, this.p(1));
                } else {
                    this.variables.set(layer.gdObject, this.p(1), JavaOps.parseBoolean(this.p(2)) || "yes".Equals(this.p(2)));
                }
                break;
            case "ToggleObjectVariableAsBoolean":
                this.toggle(layer.gdObject, this.p(1));
                break;
            case "PushStringToObjectVariable":
                this.variables.pushString(layer.gdObject, this.p(1), this.s(2));
                break;
            case "ObjectVariableRemoveAt":
                this.variables.resize(layer.gdObject, this.p(1), ((int) this.n(2)), 0, false);
                break;
            case "PushNumberToObjectVariable":
                this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true);
                break;
            default: {
                string effect = this.s(1);
                if (!layer.gdObject.hasEffect(effect)) {
                    return;
                }
                HashMap<string, string> effects = this.state.effects(layer);
                if (this.type.Equals("EnableEffect")) {
                    effects.put(effect, JavaText.valueOf("yes".Equals(this.p(2)) || "oui".Equals(this.p(2))));
                } else {
                    effects.put(JavaText.of(effect) + "/" + this.s(2), (this.type.Equals("SetEffectDoubleParameter") ? JavaText.valueOf(this.n(3)) : this.s(3)));
                }
                this.applyEffectColor(layer, effect, effects);
            }
                break;
        }
    }

    public static int tintColor(string color)
    {
        if (color.Length == 7 && color.startsWith("#")) {
            return unchecked((int) 0xff000000) | JavaOps.parseInt(color.Substring(1), 16);
        }
        int first = color.indexOf(';');
        int last = color.lastIndexOf(';');
        if (first < 1 || last <= first) {
            throw new FormatException(color);
        }
        return BasicColorUtil.getInstance().getARGB(255, JavaOps.parseInt(color.Substring(0, (first) - (0)).trim()), JavaOps.parseInt(color.Substring(first + 1, (last) - (first + 1)).trim()), JavaOps.parseInt(color.Substring(last + 1).trim()));
    }

    private void applyEffectColor(GDGameLayer layer, string effect, HashMap<string, string> effects)
    {
        string color = effects.getOrDefault(JavaText.of(effect) + "/color", "");
        if ("false".Equals(effects.get(effect))) {
            if (effect.Equals(effects.get("/activeColor")) && this.state.originalColors.containsKey(layer)) {
                layer.gdObject.basicColor = this.state.originalColors.remove(layer);
                layer.setBasicColor(layer.gdObject.basicColor);
                effects.remove("/activeColor");
            }
            return;
        }
        if ((color.Length == 0)) {
            return;
        }
        int argb = 0;
        try {
            argb = GDInstruction.tintColor(color);
        } catch (FormatException invalidColor) {
            return;
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor);
        }
        effects.put("/activeColor", effect);
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb);
        layer.setBasicColor(layer.gdObject.basicColor);
    }

    public static int clamp(int offset, int min, int max, int size)
    {
        if (max - min < size) {
            return min + (max - min - size) / 2;
        }
        return Math.Max(min, Math.Min(offset, max - size));
    }

    public override double expressionProperty(GDObject anyType, string name)
    {
        if ("ClampCamera".Equals(this.type) || "SetCameraCenterX".Equals(this.type) || "SetCameraCenterY".Equals(this.type)) {
            if ("X".Equals(name)) {
                return anyType.X() + this.state.cameraLeft(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, true);
            }
            if ("Y".Equals(name)) {
                return anyType.Y() + this.state.cameraTop(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, false);
            }
        }
        return base.expressionProperty(anyType, name);
    }

    private GDGameLayer pickedViewLayer()
    {
        foreach (GDGameLayer layer in this.context) {
            if (layer != null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return this.selection.get(0);
    }

    // throws Exception
    private void clampCamera()
    {
        string name = this.s(5);
        int width = this.util.SceneWindowWidth();
        int height = this.util.SceneWindowHeight();
        double zoom = this.state.cameraZoom(name);
        int visibleWidth = Math.Max(1, ((int) global::java.lang.JavaMath.round(((double) width) / zoom)));
        int visibleHeight = Math.Max(1, ((int) global::java.lang.JavaMath.round(((double) height) / zoom)));
        int dx = (width - visibleWidth) / 2;
        int dy = (height - visibleHeight) / 2;
        int left = ((int) this.n(1)) - dx;
        int top = ((int) this.n(2)) - dy;
        int right = ((int) this.n(3)) - dx;
        int bottom = ((int) this.n(4)) - dy;
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight);
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight));
    }

    // throws Exception
    public virtual bool moveCamera(bool horizontal)
    {
        string name = this.s(3);
        int left = this.state.cameraLeft(name);
        int top = this.state.cameraTop(name);
        int halfSize = ((horizontal ? this.util.SceneWindowWidth() : this.util.SceneWindowHeight())) / 2;
        int center = ((horizontal ? left : top)) + halfSize;
        double operand = this.n(2);
        int next = 0;
        switch (this.p(1)) {
            case "+":
                next = ((int) (((double) center) + operand));
                break;
            case "-":
                next = ((int) (((double) center) - operand));
                break;
            case "*":
                next = ((int) (((double) center) * operand));
                break;
            case "/":
                if (operand == 0.0) {
                    return false;
                }
                next = ((int) (((double) center) / operand));
                break;
            case "=":
            case "":
                next = ((int) operand);
                break;
            default:
                throw new ArgumentException("Camera operator " + this.p(1));
        }
        if (this.roomView) {
            this.state.centerWorldView(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        } else {
            this.setCameraOrigin(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        }
        return true;
    }

    // throws Exception
    private void setCameraOrigin(string name, int nextX, int nextY)
    {
        if (this.state.hasPhysics() || this.state.platforms.hasBodies()) {
            this.state.centerWorldView(name, nextX, nextY);
            return;
        }
        int deltaX = this.state.cameraLeft(name) - nextX;
        int deltaY = this.state.cameraTop(name) - nextY;
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        AllBinaryGameLayerManager manager = this.state.layerManager;
        if (manager != null) {
            for (int i = 0; i < manager.getSize(); i++) {
                if (manager.getLayerAt(i) is GDGameLayer) {
                    GDGameLayer layer = ((GDGameLayer) manager.getLayerAt(i));
                    if (name.Equals(layer.gdObject.gdLayerName)) {
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP());
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
            }
        }
        this.state.cameraX.put(name, nextX);
        this.state.cameraY.put(name, nextY);
    }

    public static double hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far)
    {
        double enter = 0.0;
        double exit = 1.0;
        if (dx == 0.0) {
            if (x < left || x > right) {
                return double.NaN;
            }
        } else {
            enter = Math.Max(enter, (((dx > 0.0 ? left : right)) - x) / dx);
            exit = Math.Min(exit, (((dx > 0.0 ? right : left)) - x) / dx);
        }
        if (dy == 0.0) {
            if (y < top || y > bottom) {
                return double.NaN;
            }
        } else {
            enter = Math.Max(enter, (((dy > 0.0 ? top : bottom)) - y) / dy);
            exit = Math.Min(exit, (((dy > 0.0 ? bottom : top)) - y) / dy);
        }
        return (enter > exit ? double.NaN : (far ? exit : enter));
    }

    public static double boxHit(GDInstructionState state, double distance, double left, double top, double right, double bottom, double z, double depth)
    {
        double dx = state.rayDX * distance;
        double dy = state.rayDY * distance;
        double entry = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false);
        double exit = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true);
        double dz = state.rayDZ * distance;
        if (dz == 0.0) {
            if (state.rayZ < z || state.rayZ > z + depth) {
                return double.NaN;
            }
        } else {
            entry = Math.Max(entry, (((dz > 0.0 ? z : z + depth)) - state.rayZ) / dz);
            exit = Math.Min(exit, (((dz > 0.0 ? z + depth : z)) - state.rayZ) / dz);
        }
        return (entry <= exit ? entry * distance : double.NaN);
    }

    // throws Exception
    private bool castViewRay(GDGameLayer[] picked)
    {
        if (!this.state.hasViewRay) {
            throw new InvalidOperationException("Camera view ray unavailable");
        }
        double range = this.n(2);
        if (!(range > 0.0)) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        int best = -1;
        double nearest = double.PositiveInfinity;
        for (int index = 0; index < this.selection.size(); index++) {
            GDGameLayer layer = this.selection.get(index);
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            if (!this.variables.has(anyType, "ProjectionDepth")) {
                continue;
            }
            double z = global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(anyType, "ProjectionZ"))));
            double depth = global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(anyType, "ProjectionDepth"))));
            double hit = GDInstruction.boxHit(this.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth);
            if (hit < nearest) {
                nearest = hit;
                best = index;
            }
        }
        if (best < 0) {
            return false;
        }
        this.state.intersectionX = JavaOps.plus(this.state.rayX, nearest * this.state.rayDX);
        this.state.intersectionY = JavaOps.plus(this.state.rayY, nearest * this.state.rayDY);
        this.pick(picked, this.selection.get(best));
        return true;
    }

    public class RayMask
    {
        public readonly string name;
        public readonly int animation;
        public readonly double[][] polygons;
        public RayMask(string name, int animation, double[][] polygons)
        {
            this.name = name;
            this.animation = animation;
            this.polygons = polygons;
        }

    }
    private static readonly RayMask[] NO_MASKS = new RayMask[0];
    private RayMask[] rayMasks = GDInstruction.NO_MASKS;
    public virtual GDInstruction withRayMask(string name, int animation, double[][] polygons)
    {
        RayMask[] masks = new RayMask[this.rayMasks.Length + 1];
        Array.Copy((Array) this.rayMasks, 0, (Array) masks, 0, this.rayMasks.Length);
        masks[this.rayMasks.Length] = new RayMask(name, animation, polygons);
        this.rayMasks = masks;
        return this;
    }

    public static double hitPolygon(double[] points, double x, double y, double dx, double dy, bool far)
    {
        double best = double.NaN;
        for (int i = 0; i < points.Length; i += 2) {
            int next = JavaOps.rem((i + 2), points.Length);
            double edgeX = points[next] - points[i];
            double edgeY = points[next + 1] - points[i + 1];
            double cross = dx * edgeY - dy * edgeX;
            if (JavaOps.abs(cross) < 1e-10) {
                continue;
            }
            double px = points[i] - x;
            double py = points[i + 1] - y;
            double t = (px * edgeY - py * edgeX) / cross;
            double u = (px * dy - py * dx) / cross;
            if (u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0) {
                continue;
            }
            if (double.IsNaN(best) || ((far ? t > best : t < best))) {
                best = t;
            }
        }
        return best;
    }

    private double spriteHit(GDObject anyType, double x, double y, double dx, double dy, bool far)
    {
        foreach (RayMask mask in this.rayMasks) {
            if (!mask.name.Equals(anyType.name) || mask.animation != anyType.animation) {
                continue;
            }
            if (anyType.scaleX == 0 || anyType.scaleY == 0) {
                return double.NaN;
            }
            double originX = (anyType.scaleX < 0 ? anyType.X2() : anyType.X());
            double originY = (anyType.scaleY < 0 ? anyType.Y2() : anyType.Y());
            double best = double.NaN;
            foreach (double[] polygon in mask.polygons) {
                double t = GDInstruction.hitPolygon(polygon, (x - originX) / anyType.scaleX, (y - originY) / anyType.scaleY, dx / anyType.scaleX, dy / anyType.scaleY, far);
                if (double.IsNaN(best) || ((far ? t > best : t < best))) {
                    best = t;
                }
            }
            return best;
        }
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far);
    }

    // throws Exception
    private bool raycast(GDGameLayer[] picked)
    {
        double x = this.n(1);
        double y = this.n(2);
        bool polar = this.type.Equals("Raycast");
        double first = this.n(3);
        double second = this.n(4);
        double dx = (polar ? Math.Cos(((first) * 0.017453292519943295)) * second : first - x);
        double dy = (polar ? Math.Sin(((first) * 0.017453292519943295)) * second : second - y);
        bool far = this.inverted;
        double best = ((double) ((far ? -1 : 2)));
        int found = -1;
        for (int i = 0; i < this.selection.size(); i++) {
            GDObject anyType = this.selection.get(i).gdObject;
            double radians = (((polar ? anyType.Angle() : 0)) * 0.017453292519943295);
            double cos = Math.Cos(radians);
            double sin = Math.Sin(radians);
            double ox = x + this.originX * JavaOps.abs(anyType.scaleX) - anyType.CenterX();
            double oy = y + this.originY * JavaOps.abs(anyType.scaleY) - anyType.CenterY();
            double fraction = this.spriteHit(anyType, anyType.CenterX() + ox * cos + oy * sin, anyType.CenterY() + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far);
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
            GDInstanceSelection hits = this.state.picks(this.resultNode);
            foreach (GDGameLayer target in this.selection) {
                hits.consider(target);
            }
            hits.include(this.selection.get(found));
        }
        this.pick(picked, this.selection.get(found));
        return true;
    }

    private sealed class __SwtClosure_N247937 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N247937> callback1;

        public __SwtClosure_N247937(global::System.Action<__SwtClosure_N247937> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

}


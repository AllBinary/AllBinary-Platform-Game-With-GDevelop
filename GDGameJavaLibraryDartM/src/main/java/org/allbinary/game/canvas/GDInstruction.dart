// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/lang/reflect/Array.dart';
import 'package:allbinary/java/lang/reflect/Field.dart';
import 'package:allbinary/java/lang/reflect/Modifier.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/GDStructure.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/java/util/Map.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMarchingField.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRectanglePath.dart';
import 'package:allbinary/org/allbinary/game/layer/GDStrokeSurface.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRenderView.dart';
import 'package:allbinary/org/allbinary/game/layer/GDChatBubble.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDPrimitiveDrawing.dart';
import 'package:allbinary/org/allbinary/game/layer/SoftJoystickInterface.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/game/layout/GDScreenshot.dart';
import 'package:allbinary/org/allbinary/game/layout/GDPointer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchScreenFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/TouchScreenTypesFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorUtil.dart';
import 'package:allbinary/org/allbinary/graphics/color/SmallBasicColorCacheFactory.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/json/me/JSONArray.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionOperands.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDTextInputFocus.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart' hide ObjectTimer;
import 'package:allbinary/org/allbinary/game/canvas/GDRecolorizer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneSave.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFlashTransition.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDialogueBox.dart' hide Line;
import 'package:allbinary/org/allbinary/game/canvas/GDWeaponHud.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDUpgradePicker.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDShopDialog.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart' hide Item;
import 'package:allbinary/org/allbinary/game/canvas/GDDirectories.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDAbsorbus.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDJointConnector.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDungeonGenerator.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameOverDialog.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDCharacterSelector.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDTitleMenu.dart';
import 'package:allbinary/org/allbinary/game/canvas/ABToGBUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstanceSelection.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDLinkedGrid.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionExpression.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFieldPath.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFlash.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGamepadTester.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDObjectSpawner.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsWorld.dart' hide Entry;

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
class GDInstruction extends GDInstructionOperands {
    static final List<GDGameLayer?> NO_PICK = List<GDGameLayer?>.filled(0, null);
    static final Orbit NO_ORBIT = Orbit();
    static final List<List<GDWorldImage?>?> NO_RECOLOR_IMAGES = List<List<GDWorldImage?>>.generate(0, (_) => List<GDWorldImage?>.filled(0, null));
    static final List<List<String?>?> NO_RECOLOR_NAMES = List<List<String?>>.generate(0, (_) => List<String?>.filled(0, null));
    static final Definition NO_SAVE_BINDINGS = Definition();
    static final List<List<String?>?> NO_TESTER_CONTROLS = List<List<String?>>.generate(0, (_) => List<String?>.filled(0, null));
    static final List<String?> NO_DEFAULTS = List<String?>.filled(0, null);
    static final List<List<String?>?> NO_HEALTH_DEFAULTS = List<List<String?>>.generate(0, (_) => List<String?>.filled(0, null));
    static final List<double> NO_CONTACT = jTagJavaArray('DOUBLE', List<double>.filled(0, 0.0));
    static const int BOMB_CELL = 48;
    static const int BOMB_CLEARANCE = 59;
    static const int BOMB_DEPTH = 10;
    static final List<RayMask?> NO_MASKS = List<RayMask?>.filled(0, null);
    late String type;
    late List<String?> parameters;
    bool inverted = false;
    late List<BasicArrayList?> channels;
    int seenSubmissions = 0;
    late ArrayList creationBindings;
    late Orbit orbitDefaults;
    late HashMap namedObjects;
    late HashMap dungeonImages;
    late HashMap sliceImages;
    late List<List<GDWorldImage?>?> recolorImages;
    late List<List<String?>?> recolorNames;
    int targetCollision = 0;
    double maskAnchorX = 0.0;
    double maskAnchorY = 0.0;
    late List<GDGameLayer?> collisionContext;
    late List<GDGameLayer?> createSource;
    int collisionActionOffset = 0;
    late List<int> choiceBounds;
    late String choiceName;
    late List<GDExtensionObjectList?> selectionBoxes;
    int boxColor = 0;
    bool drawingStyle = false;
    bool roomView = false;
    double initialMotionSetting = 0.0;
    late List<GDExtensionObjectList?> floodTiles;
    dynamic bubble;
    late List<GDExtensionObjectList?> bubbleText;
    late List<String?> bubbleInitial;
    int resultNode = 0;
    dynamic saveBindings;
    int sceneConditionArguments = 0;
    double noticeDistance = 0.0;
    double noticeSeconds = 0.0;
    late String directoryResult;
    late List<List<String?>?> testerControls;
    int testerWidth = 0;
    int testerHeight = 0;
    int testerSceneWidth = 0;
    int testerSceneHeight = 0;
    int absorptionSource = 0;
    int absorptionTarget = 0;
    late ArrayList numberFilters;
    late ArrayList stringFilters;
    late ArrayList captionFilters;
    late HashMap behaviorExpressions;
    bool behaviorAction = false;
    late List<String?> behaviorDefaults;
    bool accumulatedForce = false;
    late List<List<String?>?> healthDefaults;
    double swipeSeconds = 0.0;
    double swipeDistance = 0.0;
    bool pointerFilter = false;
    late String buttonFilter;
    bool buttonInverted = false;
    double originX = 0.0;
    double originY = 0.0;
    int objectSlot = 0;
    bool createdOrbitTarget = false;
    int fieldCellWidth = 0;
    int fieldCellHeight = 0;
    bool newestStackMember = false;
    bool platformCollisionSelection = false;
    int collisionSlot = 0;
    bool iteratedCollisionTarget = false;
    bool pairSelection = false;
    bool movingPair = false;
    int pairFrame = 0;
    int previousPairX = 0;
    int previousPairY = 0;
    bool unlinkOnDelete = false;
    int cameraPointer = 0;
    int previousPointerX = 0;
    int previousPointerY = 0;
    bool distanceTargets = false;
    late List<GDExtensionObjectList?> spawnTarget;
    late List<RayMask?> rayMasks;

    // Java field initializers run after the base constructor
    void initFieldsGDInstruction() {
    
    
    
    
    this.seenSubmissions = 0;
    this.creationBindings = ArrayList();
    this.orbitDefaults = GDInstruction.NO_ORBIT;
    this.namedObjects = HashMap();
    this.dungeonImages = HashMap();
    this.sliceImages = HashMap();
    this.recolorImages = GDInstruction.NO_RECOLOR_IMAGES;
    this.recolorNames = GDInstruction.NO_RECOLOR_NAMES;
    this.targetCollision = -1;
    this.maskAnchorX = 0.0;
    this.maskAnchorY = 0.0;
    this.collisionContext = GDInstruction.NO_PICK;
    this.createSource = GDInstruction.NO_PICK;
    this.collisionActionOffset = -1;
    this.choiceBounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.choiceName = "";
    this.selectionBoxes = List<GDExtensionObjectList?>.filled(0, null);
    this.boxColor = 0;
    this.drawingStyle = false;
    this.roomView = false;
    this.initialMotionSetting = 0.0;
    this.floodTiles = List<GDExtensionObjectList?>.filled(0, null);
    this.bubble = GDChatBubble.NONE;
    this.bubbleText = List<GDExtensionObjectList?>.filled(0, null);
    this.bubbleInitial = List<String?>.filled(0, null);
    this.resultNode = -1;
    this.saveBindings = GDInstruction.NO_SAVE_BINDINGS;
    this.sceneConditionArguments = -1;
    this.noticeDistance = 0.0;
    this.noticeSeconds = 0.0;
    this.directoryResult = "";
    this.testerControls = GDInstruction.NO_TESTER_CONTROLS;
    this.testerWidth = 0;
    this.testerHeight = 0;
    this.testerSceneWidth = 0;
    this.testerSceneHeight = 0;
    this.absorptionSource = -1;
    this.absorptionTarget = -1;
    this.numberFilters = ArrayList();
    this.stringFilters = ArrayList();
    this.captionFilters = ArrayList();
    this.behaviorExpressions = HashMap();
    this.behaviorAction = false;
    this.behaviorDefaults = GDInstruction.NO_DEFAULTS;
    this.accumulatedForce = false;
    this.healthDefaults = GDInstruction.NO_HEALTH_DEFAULTS;
    this.swipeSeconds = 0.0;
    this.swipeDistance = 0.0;
    this.pointerFilter = false;
    this.buttonFilter = "";
    this.buttonInverted = false;
    this.originX = 0.0;
    this.originY = 0.0;
    this.objectSlot = -1;
    this.createdOrbitTarget = false;
    this.fieldCellWidth = 0;
    this.fieldCellHeight = 0;
    this.newestStackMember = false;
    this.platformCollisionSelection = false;
    this.collisionSlot = -1;
    this.iteratedCollisionTarget = false;
    this.pairSelection = false;
    this.movingPair = false;
    this.pairFrame = -1;
    this.previousPairX = 0;
    this.previousPairY = 0;
    this.unlinkOnDelete = false;
    this.cameraPointer = -1;
    this.previousPointerX = 0;
    this.previousPointerY = 0;
    this.distanceTargets = false;
    this.spawnTarget = List<GDExtensionObjectList?>.filled(1, null);
    this.rayMasks = GDInstruction.NO_MASKS;
    }
    

    GDInstruction(GDSceneGlobals scene, GDGlobals game, List<BasicArrayList?> channels, String type, bool inverted, List<String?> parameters) : super(scene, game) {
        this.initFieldsGDInstruction();
        
        this.type = type;
        if (("DialogueTree::KeyPressed" == type) || ("DialogueTree::KeyReleased" == type) || ("KeyFromTextPressed" == type) || ("KeyFromTextReleased" == type) || ("AnyKeyPressed" == type) || ("AnyKeyReleased" == type)) {
            GDGameInputProcessor.registerLetterInput(scene);
        }
        this.inverted = inverted;
        this.channels = channels;
        this.parameters = parameters;
    }
    

    bool isSubmitted(GDGameLayer layer) {
        final int submissions = GDTextInputFocus.getInstance().submissions(layer);
        final bool submitted = submissions > this.seenSubmissions;
        this.seenSubmissions = submissions;
        return submitted;
    }
    

    GDInstruction withDungeonObject(String name, String image, GDExtensionObjectList binding) {
        this.dungeonImages.put(name, image);
        return this.withNamedObject(name, binding);
    }
    

    GDInstruction withRecolorFrames(List<List<String?>?> names) {
        this.recolorNames = names;
        return this;
    }
    

    void recolor(dynamic layer) {
        if (this.recolorImages.length == 0) {
            if (this.recolorNames.length == 0) {
                throw JException('IllegalStateException', "Missing Recolorizer frames " + jfieldstr(() => layer.gdObject.name));
            }
            final List<List<GDWorldImage?>?> images = List<List<GDWorldImage?>?>.filled(this.recolorNames.length, null);
            for (int i = 0; i < this.recolorNames.length; i++) {
                final List<String?> names = this.recolorNames[i]!;
                if (names.length == 0) {
                    throw JException('IllegalStateException', "Empty Recolorizer animation " + jstr(i));
                }
                images[i] = List<GDWorldImage?>.filled(names.length, null);
                for (int j = 0; j < names.length; j++) {
                    images[i]![j] = (this.state.worldImage((names[j] as dynamic))[0] as dynamic);
                }
            }
            this.recolorImages = images;
        }
        final int from = GDInstruction.tintColor(this.s(2));
        final int to = (this.p(3).contains("RandomColor::") ? this.util.Random(0xffffff) : GDInstruction.tintColor(this.s(3)));
        layer.recolorizer = GDRecolorizer.with3(layer.recolorizer, this.recolorImages, Rule(from, to, this.n(4), this.n(5), this.n(6)));
    }
    

    GDInstruction withSliceSource(String name, String resource) {
        this.sliceImages.put(name, resource);
        return this;
    }
    

    bool sliceObjects(dynamic picked) {
        final dynamic factory = this.namedObjects.get(this.p(2));
        if (factory == null) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        final dynamic source = this.sourceLayer(this.selection);
        if (source == null || !source.isVisible()) {
            return false;
        }
        final dynamic path = this.sliceImages.get(source.gdObject.name);
        if (path == null || path.isEmpty) {
            return false;
        }
        final Image image = GDWorldImage.load(path);
        final int width = source.gdObject.width;
        final int height = source.gdObject.height;
        final int columns = JMath.maxInt(1, JMath.toInt32(this.n(3)));
        final int rows = JMath.maxInt(1, JMath.toInt32(this.n((this.p(6).isEmpty ? 4 : 6))));
        final int dx = JMath.maxInt(1, jsaturate(JMath.round(jfloat(jfloat((width).toDouble()) / jfloat((columns).toDouble())))));
        final int dy = JMath.maxInt(1, jsaturate(JMath.round(jfloat(jfloat((height).toDouble()) / jfloat((rows).toDouble())))));
        final List<int> pixels = jTagJavaArray('INT', List<int>.filled(jint(image.getWidth() * (image.getHeight() as int)), 0));
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        final List<GDWorldImage?> surface = <GDWorldImage?>[GDWorldImage.with1_2(Image.createRGBImage(jTagJavaArray('INT', <int>[-1]), 1, 1, true))];
        bool created = false;
        for (int y = 0; y < height; y = jint(y + dy)) {
            final int h = JMath.minInt(jint(height - y), dy);
            final int scan = jint(jint((y + h ~/ 2) * (image.getHeight() as int)) ~/ height * (image.getWidth() as int));
            for (int x = 0; x < width; x = jint(x + dx)) {
                final int w = JMath.minInt(jint(width - x), dx);
                final int pixel = pixels[scan + jint((x + w ~/ 2) * (image.getWidth() as int)) ~/ width];
                if ((((pixel) & 0xFFFFFFFF) >> 24) == 0) {
                    continue;
                }
                final GDGameLayer part = factory.create(this.state, jint(source.gdObject.X() + x), jint(source.gdObject.Y() + y), source.gdObject.gdLayerName);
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
    

    GDInstruction withNamedObject(String name, GDExtensionObjectList binding) {
        this.namedObjects.put(name, binding);
        return this;
    }
    

    GDInstruction withMaskAnchor(double x, double y) {
        this.maskAnchorX = x;
        this.maskAnchorY = y;
        return this;
    }
    

    GDInstruction withCreateSource(List<GDGameLayer?> context) {
        this.createSource = context;
        return this;
    }
    

    GDInstruction withCollisionActionContext(List<GDGameLayer?> context, int secondOffset) {
        this.collisionContext = context;
        this.collisionActionOffset = secondOffset;
        return this;
    }
    

    GDInstruction withCollisionTargets(int node, List<GDGameLayer?> context) {
        this.targetCollision = node;
        this.collisionContext = context;
        return this;
    }
    

    GDInstruction withChoices(String name, List<int> bounds) {
        this.choiceName = name;
        this.choiceBounds = bounds;
        return this;
    }
    

    GDInstruction withDrawingStyle() {
        this.drawingStyle = true;
        return this;
    }
    

    GDInstruction withSelectionBox(GDExtensionObjectList binding, int color) {
        this.selectionBoxes = <GDExtensionObjectList?>[binding];
        this.boxColor = color;
        return this;
    }
    

    bool gridCell() {
        final bool snap = (this.type == "TileMapTools::SnapOnTile");
        final bool remove = (this.type == "TileMapTools::RemoveTileAtObject");
        final int cursorIndex = (snap || remove ? 1 : 3);
        this.collect(this.p(cursorIndex), this.selection);
        final ArrayList maps = ArrayList();
        this.collect(this.p(cursorIndex + 1), maps);
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false;
        }
        final GDGameLayer map = maps.get(0);
        final GDGameLayer cursor = this.sourceLayer(this.selection);
        final int cell = map.grid.at(map, cursor);
        if (snap) {
            map.grid.snap(map, cursor, cell);
        } else if (remove) {
            map.grid.set(map, cell, -1);
        } else if ((this.type == "TileMapTools::TileIdAtObject")) {
            return this.inverted != (cell >= 0 && this.matches((map.grid.id(cell)).toDouble(), 1));
        } else {
            map.grid.set(map, cell, JMath.toInt32(this.adjusted((map.grid.id(cell)).toDouble(), 1)));
        }
        return true;
    }
    

    GDInstruction withMotionSetting(double initial) {
        this.initialMotionSetting = initial;
        return this;
    }
    

    GDInstruction withRoomView() {
        this.roomView = true;
        return this;
    }
    

    GDInstruction withFloodTiles(GDExtensionObjectList tiles) {
        this.floodTiles = <GDExtensionObjectList?>[tiles];
        return this;
    }
    

    GDInstruction withBubbleText(GDExtensionObjectList binding, String initial) {
        final int count = this.bubbleText.length;
        final List<GDExtensionObjectList?> labels = List<GDExtensionObjectList?>.filled(jint(count + 1), null);
        final List<String?> initialValues = List<String?>.filled(jint(count + 1), null);
        JSystem.arraycopy(this.bubbleText, 0, labels, 0, count);
        JSystem.arraycopy(this.bubbleInitial, 0, initialValues, 0, count);
        labels[count] = binding;
        initialValues[count] = initial;
        this.bubbleText = labels;
        this.bubbleInitial = initialValues;
        return this;
    }
    

    GDInstruction withBubbleColor(String background, String tag) {
        this.bubble = GDChatBubble(background, tag);
        return this;
    }
    

    String bubbleString(int index) {
        if (index >= this.bubbleText.length) {
            return "";
        }
        final GDExtensionObjectList label = this.bubbleText[index]!;
        if (label.instances.size() == 0) {
            final GDGameLayer layer = label.create(this.state, 0, 0, this.s(5));
            layer.setText((this.bubbleInitial[index] as dynamic));
        }
        final GDGameLayer layer = jJavaCast<GDGameLayer>(label.instances.get(0));
        if (index == 0) {
            layer.chatBubble = this.bubble;
        } else {
            this.bubble.nameLayer(layer);
            layer.gdObject.setX(jint(-layer.gdObject.width - 32));
            layer.updatePosition();
        }
        return layer.Text_Method();
    }
    

    GDInstruction withSatellite(GDExtensionObjectList binding) {
        this.creationBindings.add(binding);
        return this;
    }
    

    GDInstruction withOrbit(double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap) {
        final Orbit defaults = Orbit();
        defaults.quantity = quantity;
        defaults.speed = speed;
        defaults.radiusX = radiusX;
        defaults.radiusY = radiusY;
        defaults.spin = spin;
        defaults.angle = offset;
        defaults.depth = JMath.toInt32(depth);
        defaults.fillGap = fillGap;
        this.orbitDefaults = defaults;
        return this;
    }
    

    void orbit(dynamic layer) {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, HashMap());
        }
        final HashMap behaviors = this.state.orbits.get(layer);
        final String name = this.p(1);
        if (!behaviors.containsKey(name)) {
            final Orbit defaults = this.orbitDefaults;
            final Orbit initial = Orbit();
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
        final Orbit orbit = behaviors.get(name);
        switch (this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2))) {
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
                throw JException('IllegalArgumentException', this.type);
        }
    }
    

    GDInstruction withJoystick(GDExtensionObjectList binding) {
        this.creationBindings.add(binding);
        return this;
    }
    

    GDInstruction withPoint(int x, int y) {
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }
    

    GDInstruction withInstanceFilters(int outputNode, List<int> inputs) {
        if (outputNode >= 0) {
            this.resultNode = outputNode;
        }
        if (this.instanceFilters.length == 0) {
            this.instanceFilters = inputs;
        } else if (inputs.length > 0) {
            final List<int> combined = jTagJavaArray('INT', List<int>.filled(jint(this.instanceFilters.length + (inputs.length as int)), 0));
            JSystem.arraycopy(this.instanceFilters, 0, combined, 0, this.instanceFilters.length);
            JSystem.arraycopy(inputs, 0, combined, this.instanceFilters.length, inputs.length);
            this.instanceFilters = combined;
        }
        return this;
    }
    

    GDInstruction withPositionFilter(String target, bool horizontal, String op, String threshold, bool inverted) {
        this.addPositionFilter(target, horizontal, op, threshold, inverted);
        return this;
    }
    

    int parameterCount() {
        return this.parameters.length;
    }
    

    String p(int index) {
        final String value = (index < this.parameters.length ? (this.parameters[index] as dynamic) : "");
        if (value.isEmpty && index < this.behaviorDefaults.length) {
            return (this.behaviorDefaults[index] as dynamic);
        }
        return value;
    }
    

    double n(int index) {
        return this.number(this.p(index));
    }
    

    String s(int index) {
        final String expression = this.p(index);
        if ((expression.startsWith("ObjectVarToJSON(") || expression.startsWith("this.gdUtil.ObjectVarToJSON(")) && expression.endsWith(")")) {
            final int comma = JString.indexOf(expression, 44);
            if (comma > 0) {
                final String source = this.structurePath(expression.substring(jint(JString.indexOf(expression, 40) + 1), comma));
                final String path = this.structurePath(expression.substring(jint(comma + 1), expression.length - 1));
                final ArrayList layers = ArrayList();
                this.collect(source, layers);
                if (layers.isEmpty()) {
                    return "";
                }
                final GDObject anyType = this.sourceLayer(layers).gdObject;
                if (!this.variables.has(anyType, path)) {
                    return "";
                }
                final JSONArray wrapper = JSONArray();
                wrapper.put$1$O(this.storageJson(this.variables.get(anyType, path)));
                final dynamic encoded = jToString(wrapper);
                return encoded.substring(1, encoded.length - 1);
            }
        }
        if ((expression.startsWith("GlobalVarToJSON(") || expression.startsWith("this.gdUtil.GlobalVarToJSON(")) && expression.endsWith(")")) {
            final String path = this.structurePath(expression.substring(jint(JString.indexOf(expression, 40) + 1), expression.length - 1));
            return (this.variables.has(this.game, path) ? GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path))) : "");
        }
        return this.text(expression);
    }
    

    bool executeAwaited(List<GDNode?> continuation) {
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation);
        return true;
    }
    

    bool execute([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            return this.execute$0();
        }
        if (!identical(p1, jnone) && p0 is int && (p1 == null || jIsList(p1))) {
            return this.execute$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'execute');
    }

    bool execute$0() {
        return this.execute(-1, GDInstruction.NO_PICK);
    }
    

    bool executeIndex(int index) {
        return this.execute(index, GDInstruction.NO_PICK);
    }
    

    bool executePicked(List<GDGameLayer?> picked) {
        return this.execute(-1, picked);
    }
    

    bool executeLinkSource(List<GDGameLayer?> picked, int slot) {
        if (slot < 0 || slot >= picked.length || picked[slot] == null || picked[slot]!.isDestroyed()) {
            return false;
        }
        return this.execute(-1, <GDGameLayer?>[(picked[slot] as dynamic)]);
    }
    

    bool linkCreated(dynamic created, dynamic source) {
        if (created == null || source == null || created.isDestroyed() || source.isDestroyed()) {
            return false;
        }
        GDInstruction.link(created, source);
        return true;
    }
    

    bool scaleCreatedText(List<GDGameLayer?> created) {
        this.context = GDInstruction.NO_PICK;
        this.selection.clear();
        for (GDGameLayer layer in jiterate<GDGameLayer>(created)) {
            if (layer != null && !layer.isDestroyed()) {
                this.selection.add(layer);
            }
        }
        for (this.selected = 0; this.selected < this.selection.size(); this.selected = jint(this.selected + 1)) {
            this.change(this.selection.get(this.selected));
        }
        return !this.selection.isEmpty();
    }
    

    bool executeExtension(List<String?> names, dynamic objects, dynamic ints, dynamic longs, dynamic floats) {
        this.arguments.clear();
        final int first = (names.length > 0 && names[0]!.isEmpty ? 1 : 0);
        if ((this.type == "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (first == 1 && objects != null && objects.length > 0 && ((objects[0] as dynamic) is Runnable)) {
                (((objects[0] as dynamic) as Runnable)).run();
            }
            return true;
        }
        for (int i = first; i < names.length; i++) {
            if (objects != null && i < objects.length && objects[i] != null) {
                final dynamic argument = objects[i]!;
                if ((this.type == "CopyArgumentToVariable2") && jClassName(argument).isArray()) {
                    final int length = Array.getLength(argument);
                    final dynamic copy = Array.newInstance(jClassName(argument).getComponentType(), length);
                    JSystem.arraycopy(argument, 0, copy, 0, length);
                    this.arguments.put((names[i] as dynamic), copy);
                } else {
                    this.arguments.put((names[i] as dynamic), argument);
                }
            } else if (ints != null && i < ints.length) {
                this.arguments.put((names[i] as dynamic), ints[i]);
            } else if (floats != null && i < floats.length) {
                this.arguments.put((names[i] as dynamic), floats[i]);
            } else if (longs != null && i < longs.length) {
                this.arguments.put((names[i] as dynamic), longs[i]);
            }
        }
        return this.execute();
    }
    

    bool storagePicked(dynamic client, List<GDGameLayer?> layers) {
        this.context = layers;
        try {
            return this.storage(((client as dynamic) as AbeClientInformationInterface));
        } finally {
            this.context = GDInstruction.NO_PICK;
        }
    }
    

    bool storageExists(dynamic client) {
        return this.storagePicked(client, GDInstruction.NO_PICK);
    }
    

    GDInstruction withSavedVariable(String name, bool global) {
        if (identical(this.saveBindings, GDInstruction.NO_SAVE_BINDINGS)) {
            this.saveBindings = Definition();
        }
        this.saveBindings.variable(name, global);
        return this;
    }
    

    GDInstruction withSavedSprite(String name, GDExtensionObjectList factory, bool standard, String profiles) {
        if (identical(this.saveBindings, GDInstruction.NO_SAVE_BINDINGS)) {
            this.saveBindings = Definition();
        }
        this.saveBindings.anyType(name, factory, standard, profiles);
        return this;
    }
    

    bool storage(AbeClientInformationInterface client) {
        if (("SaveState::CreateGameSaveStateInStorage" == this.type) || ("SaveState::RestoreGameSaveStateFromStorage" == this.type)) {
            this.state.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), ("SaveState::CreateGameSaveStateInStorage" == this.type), client);
            return true;
        }
        if (("DeleteFichier" == this.type)) {
            this.state.deleteStorage(this.s(0), client);
            return true;
        }
        final bool cache = (this.type == "LoadFile");
        final JSONObject record = this.state.load(this.s(0), client, cache);
        if (("GroupExists" == this.type)) {
            JSONObject current = record;
            String key = this.s(1);
            while (!current.has(key)) {
                final int split = JString.indexOf(key, 47);
                if (split < 0) {
                    return false;
                }
                final String group = key.substring(0, split);
                if (!current.has(group) || !((current.get(group) is JSONObject))) {
                    return false;
                }
                current = current.getJSONObject(group);
                key = key.substring(jint(split + 1));
            }
            return true;
        }
        if (("EcrireFichierExp" == this.type)) {
            this.state.storeValue(this.s(0), record, this.s(1), this.n(2), client);
            return true;
        }
        if (("EcrireFichierTxt" == this.type)) {
            final String text = this.p(2);
            late String serialized;
            if ((text.startsWith("ToJSON(") || text.startsWith("this.gdUtil.ToJSON(")) && text.endsWith(")")) {
                final String path = this.structurePath(text.substring(jint(JString.indexOf(text, 40) + 1), text.length - 1));
                serialized = jToString(this.storageJson(this.variables.get(this.owner(path), path)));
            } else {
                serialized = this.s(2);
            }
            this.state.storeValue(this.s(0), record, this.s(1), serialized, client);
            return true;
        }
        return cache || this.readNumber(record, this.s(1));
    }
    

    dynamic storageJson(dynamic value) {
        if (value == null) {
            return 0;
        }
        if ((value is Map)) {
            final JSONObject fields = JSONObject();
            for (Entry entry in jiterate<Entry>((value).entrySet())) {
                fields.put$2$S_O(jToString(entry.getKey()), this.storageJson(entry.getValue()));
            }
            return fields;
        }
        if (jClassName(value).isArray()) {
            final JSONArray items = JSONArray();
            for (int index = 0; index < Array.getLength(value); index++) {
                items.put$1$O(this.storageJson(Array.get(value, index)));
            }
            return items;
        }
        if ((value is GDStructure)) {
            final JSONObject fields = JSONObject();
            for (Field field in jiterate<Field>(jClassName(value).getDeclaredFields())) {
                final dynamic key = field.getName();
                if (!Modifier.isPublic(field.getModifiers()) || Modifier.isStatic(field.getModifiers()) || field.isSynthetic() || (key.endsWith("Index") && this.variables.has(value, key.substring(0, key.length - 5)))) {
                    continue;
                }
                if (!key.endsWith("JSONObject") && !key.endsWith("JSONArray")) {
                    fields.put$2$S_O(key, this.storageJson(field.get(value)));
                }
            }
            for (String member in jiterate<String>(this.variables.structureKeys(value, List<String?>.filled(0, null)))) {
                if (!fields.has(member)) {
                    fields.put$2$S_O(member, this.storageJson(this.variables.get(value, member)));
                }
            }
            return fields;
        }
        return value;
    }
    

    bool readNumber(JSONObject record, dynamic path) {
        JSONObject current = record;
        String key = path;
        while (!current.has(key)) {
            final int slash = JString.indexOf(key, 47);
            if (slash < 0) {
                return false;
            }
            final String segment = key.substring(0, slash);
            if (!current.has(segment) || !((current.get(segment) is JSONObject))) {
                return false;
            }
            current = current.getJSONObject(segment);
            key = key.substring(jint(slash + 1));
        }
        if ((current.get(key) is JSONObject)) {
            current = current.getJSONObject(key);
            key = "value";
            if (!current.has(key)) {
                return false;
            }
        }
        final dynamic value = current.get(key);
        if (("ReadStringFromStorage" == this.type) || ("LireFichierTxt" == this.type)) {
            this.variables.set(this.owner(this.p(3)), this.p(3), jToString(value));
            return true;
        }
        if (!((value is num)) && !((value is String))) {
            return false;
        }
        double number = 0.0;
        try {
            number = Double.parseDouble(jToString(value));
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            if (jIsException(jcaught, 'NumberFormatException')) {
                final dynamic invalid = jcaught;
            return false;
            } else {
                rethrow;
            }
        }
        if (Double.isNaN(number) || Double.isInfinite(number)) {
            return false;
        }
        this.variables.set(this.scene, this.p(3), number);
        return true;
    }
    

    static dynamic copyValue(dynamic source) {
        if ((source is Map)) {
            final HashMap result = HashMap();
            final Map values = source;
            for (Object key in jiterate<Object>(values.keySet())) {
                result.put(jToString(key), GDInstruction.copyValue(values.get(key)));
            }
            return result;
        }
        if ((source is ArrayList)) {
            final ArrayList copy = ArrayList();
            for (Object child in jiterate<Object>(source)) {
                copy.add(GDInstruction.copyValue(child));
            }
            return copy;
        }
        if (jClassName(source).isArray()) {
            final int length = Array.getLength(source);
            final String component = jClassName(source).getComponentType();
            final dynamic copy = Array.newInstance(component, length);
            if (component.isPrimitive()) {
                JSystem.arraycopy(source, 0, copy, 0, length);
            } else {
                for (int i = 0; i < length; i++) {
                    final dynamic child = Array.get(source, i);
                    if (child != null) {
                        Array.set(copy, i, GDInstruction.copyValue(child));
                    }
                }
            }
            return copy;
        }
        return source;
    }
    

    bool copyToArgument(String argument, dynamic source) {
        final dynamic target = this.arguments.get(GDInstructionOperands.unquote(argument));
        if (target == null) {
            return false;
        }
        final dynamic owner = ((this.type == "CopyVariableToArgument") ? this.scene : this.owner(source));
        if (!this.variables.has(owner, source)) {
            return false;
        }
        final dynamic copy = GDInstruction.copyValue(this.variables.get(owner, source));
        if ((target is String)) {
            final String path = target;
            this.variables.set(this.owner(path), path, copy);
            return true;
        }
        if ((target is Map) && (copy is Map)) {
            final Map destination = target;
            destination.clear();
            destination.putAll(copy);
            return true;
        }
        if ((target is ArrayList) && (copy is ArrayList)) {
            final ArrayList destination = target;
            destination.clear();
            destination.addAll(copy);
            return true;
        }
        if (jClassName(target) == jClassName(copy) && jClassName(target).isArray() && Array.getLength(target) == Array.getLength(copy)) {
            JSystem.arraycopy(copy, 0, target, 0, Array.getLength(copy));
            return true;
        }
        return false;
    }
    

    double adjusted([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is double) {
            return this.adjusted$1(p0);
        }
        if (!identical(p1, jnone) && p0 is double && p1 is int) {
            return this.adjusted$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'adjusted');
    }

    double adjusted$1(double original) {
        return this.adjusted(original, 2);
    }
    

    double adjusted$2(double original, int operator) {
        final double delta = this.n(jint(operator + 1));
        switch (this.p(operator)) {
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
                throw JException('IllegalArgumentException', "Audio operator " + jstr(this.p(operator)));
        }
    }
    

    bool adjustAudioChannel() {
        final int index = JMath.toInt32(this.n(1));
        final dynamic channel = ((("ModPlayingOffsetSoundChannel" == this.type) || ("SetSoundChannelPitch" == this.type) || ("SetSoundChannelVolume" == this.type) ? this.game.soundChannels : this.game.musicChannels)).get(index);
        if (channel == null) {
            return false;
        }
        if (("ModPitchMusicChannel" == this.type) || ("SetSoundChannelPitch" == this.type)) {
            GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)));
        } else if (this.type.startsWith("ModPlayingOffset")) {
            final double position = this.adjusted((channel.player.getMediaTime()).toDouble() / 1000000.0);
            channel.player.setMediaTime(JMath.toInt64((JMath.maxDouble(0.0, position) * 1000000.0)));
        } else {
            final Channel music = channel;
            final double volume = JMath.maxDouble(0.0, JMath.minDouble(100.0, this.adjusted((music.volume).toDouble() + music.volumeFraction)));
            final int rounded = jint(JMath.round(volume));
            if (rounded != music.volume) {
                music.setVolume(rounded);
            }
            music.volume = rounded;
            music.volumeFraction = volume - (rounded).toDouble();
        }
        return true;
    }
    

    bool flag(bool current) {
        return (("Toggle" == this.p(1)) ? !current : Boolean.parseBoolean(this.p(1)));
    }
    

    void toggle(dynamic owner, String path) {
        this.variables.set(owner, path, !JBox.equals(true, this.variables.get(owner, path)));
    }
    

    bool matches(double left, int op) {
        return GDInstructionOperands.compare(left, this.p(op), this.n(jint(op + 1)));
    }
    

    void readStructure(dynamic destination, JSONObject source) {
        for (Object key in jiterate<Object>(source.keysAsArray())) {
            final dynamic child = jToString(key);
            final dynamic value = source.get(child);
            if ((value is JSONObject) && this.variables.has(destination, child)) {
                final dynamic nested = this.variables.get(destination, child);
                if (!((nested is String)) && !((nested is num)) && !((nested is bool))) {
                    this.readStructure(nested, (value as JSONObject));
                    continue;
                }
            }
            this.variables.set(destination, child, this.jsonValue(value));
        }
    }
    

    dynamic jsonValue(dynamic item) {
        if (jsame(item, JSONObject.NULL)) {
            return "";
        }
        if ((item is JSONObject)) {
            final HashMap structure = HashMap();
            this.readStructure(structure, item);
            return structure;
        }
        if ((item is JSONArray)) {
            final JSONArray array = item;
            final List<Object?> values = List<Object?>.filled(array.length(), null);
            for (int i = 0; i < array.length(); i++) {
                values[i] = this.jsonValue(array.get(i));
            }
            return values;
        }
        return item;
    }
    

    bool followGroup() {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        final String layerName = this.selection.get(0).gdObject.gdLayerName;
        double left = Double.POSITIVE_INFINITY;
        double top = Double.POSITIVE_INFINITY;
        double right = Double.NEGATIVE_INFINITY;
        double bottom = Double.NEGATIVE_INFINITY;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            final GDObject anyType = layer.gdObject;
            left = JMath.minDouble(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"));
            top = JMath.minDouble(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"));
            right = JMath.maxDouble(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"));
            bottom = JMath.maxDouble(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"));
        }
        if (!Double.isFinite(left)) {
            return false;
        }
        final double width = right - left + 2.0 * this.n(2);
        final double height = bottom - top + 2.0 * this.n(3);
        final bool wrapper = (this.type == "FollowObjectsWithCamera::FollowObjectsWithCamera");
        final double maximum = this.n((wrapper ? 5 : 4));
        final double speed = this.n((wrapper ? 8 : 5));
        final double ratio = (speed > 0.0 ? speed : 0.05);
        final int screenWidth = this.util.SceneWindowWidth();
        final int screenHeight = this.util.SceneWindowHeight();
        final double targetZoom = JMath.minDouble((maximum == 0.0 ? 1.0 : maximum), JMath.minDouble((screenWidth).toDouble() / JMath.maxDouble(1.0, width), (screenHeight).toDouble() / JMath.maxDouble(1.0, height)));
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", width);
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", height);
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", targetZoom);
        this.state.easeView(layerName, (left + right - (screenWidth).toDouble()) / 2.0, (top + bottom - (screenHeight).toDouble()) / 2.0, targetZoom, ratio);
        return true;
    }
    

    bool copyView() {
        final String source = this.s(1);
        final String destination = this.s(3);
        final int left = (this.copySetting(5) ? this.state.cameraLeft(source) : this.state.cameraLeft(destination));
        final int top = (this.copySetting(6) ? this.state.cameraTop(source) : this.state.cameraTop(destination));
        this.state.centerWorldView(destination, left, top);
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source));
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(destination, this.state.cameraAngles.getOrDefault(source, 0.0));
        }
        return true;
    }
    

    bool copySetting(int index) {
        final String flag = this.p(index);
        return flag.isEmpty || ("yes".toLowerCase() == flag.toLowerCase()) || ("true".toLowerCase() == flag.toLowerCase()) || ("oui".toLowerCase() == flag.toLowerCase());
    }
    

    bool travel(int index, dynamic picked) {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        for (this.selected = 0; this.selected < this.selection.size(); this.selected = jint(this.selected + 1)) {
            final GDGameLayer actor = this.selection.get(this.selected);
            if (index >= 0 && index != this.selected) {
                continue;
            }
            if (picked.length > 0 && !identical(actor, this.sourceLayerForTravel(picked))) {
                continue;
            }
            if (this.state.paths.speed(actor) > 0.0 || this.state.paths.found(actor)) {
                continue;
            }
            final int minimum = JMath.toInt32((this.n(3)).abs());
            final int maximum = JMath.toInt32((this.n(4)).abs());
            final int distance = this.util.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum));
            final int spread = JMath.toInt32((180.0 * (1.0 - this.n(6))));
            final double direction = JMath.toRadians(this.n(5) + (this.util.RandomInRange(jint(-spread), spread)).toDouble());
            this.state.paths.destination(actor, jint(actor.getXP() + jint(JMath.round((distance).toDouble() * JMath.cos(direction)))), jint(actor.getYP() + jint(JMath.round((distance).toDouble() * JMath.sin(direction)))));
        }
        return true;
    }
    

    dynamic sourceLayerForTravel(dynamic picked) {
        for (GDGameLayer layer in jiterate<GDGameLayer>(picked)) {
            if (layer != null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return this.selection.get(this.selected);
    }
    

    GDInstruction withSceneCondition(GDNode node, int count) {
        this.behaviorExpressions.put(this.type, node);
        this.sceneConditionArguments = count;
        return this;
    }
    

    bool evaluateSceneCondition(int index, dynamic picked) {
        final GDNode node = this.behaviorExpressions.get(this.type);
        if (this.sceneConditionArguments == 0) {
            node.processExtensionParams(List<Object?>.filled(1, null), jTagJavaArray('INT', List<int>.filled(1, 0)), jTagJavaArray('LONG', List<int>.filled(1, 0)), jTagJavaArray('FLOAT', List<double>.filled(1, 0.0)));
            return this.inverted != JBox.equals(true, node.getReturnValue());
        }
        this.collect(this.p(1), this.selection);
        for (int i = 0; i < this.selection.size(); i++) {
            final GDGameLayer layer = this.selection.get(i);
            if (index >= 0 && index != i) {
                continue;
            }
            if (picked.length > 0 && !identical(this.sourceLayer(this.selection), layer)) {
                continue;
            }
            node.processExtensionParams(<Object?>["", layer], jTagJavaArray('INT', List<int>.filled(2, 0)), jTagJavaArray('LONG', List<int>.filled(2, 0)), jTagJavaArray('FLOAT', List<double>.filled(2, 0.0)));
            if (JBox.equals(true, node.getReturnValue())) {
                return !this.inverted;
            }
        }
        return this.inverted;
    }
    

    GDInstruction withSettingsClient(AbeClientInformationInterface client) {
        this.state.dialogs.bind(client);
        return this;
    }
    

    GDInstruction withFloatingLabel(double distance, double seconds) {
        this.noticeDistance = distance;
        this.noticeSeconds = seconds;
        return this;
    }
    

    GDInstruction afterDirectoryCreation(String result) {
        this.directoryResult = result;
        return this;
    }
    

    bool transition(bool start) {
        this.collect(this.p(0), this.selection);
        bool matched = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            if (!start) {
                matched |= layer.transition.length != 0 && layer.transition[0]!.ended();
            } else if (layer.transition.length == 0 || layer.transition[0]!.ended()) {
                final String color = this.s(2);
                layer.transition = <GDFlashTransition?>[GDFlashTransition(this.state, (color.isEmpty ? 0 : GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (this.p(6).isEmpty ? 255 : JMath.toInt32(this.n(6))))];
                matched = true;
            }
        }
        return this.inverted != matched;
    }
    

    bool dialogueBox() {
        this.collect(this.p(0), this.selection);
        final String operation = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
        final int frame = this.state.frameIndex();
        bool matches = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            final GDDialogueBox box = layer.dialogueBox;
            if (identical(box, GDDialogueBox.EMPTY)) {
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
                    matches |= box.chose(frame) && (box.picked(frame) == this.s(1));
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
                    box.addLine(this.state, this.s(1), this.s(2), this.s(3), (operation == "ShowLine"));
                    break;
                case "AddChoice":
                    box.addChoice(this.s(1), this.s(2));
                    break;
                case "SetTypingSpeed":
                    box.setSpeed(this.n(1));
                    break;
                case "SetShouldPauseGame":
                    box.setPause(this.state, ("yes".toLowerCase() == this.p(1).toLowerCase()) || Boolean.parseBoolean(this.p(1)));
                    break;
                case "SetShouldShowPortrait":
                    box.setPortrait(("yes".toLowerCase() == this.p(1).toLowerCase()) || Boolean.parseBoolean(this.p(1)));
                    break;
                default:
                    return false;
            }
            matches = true;
        }
        return this.inverted != matches;
    }
    

    GDInstruction withGamepadTester(List<List<String?>?> controls, int width, int height, int sceneWidth, int sceneHeight) {
        this.testerControls = controls;
        this.testerWidth = width;
        this.testerHeight = height;
        this.testerSceneWidth = sceneWidth;
        this.testerSceneHeight = sceneHeight;
        return this;
    }
    

    bool weaponHud() {
        this.collect(this.p(0), this.selection);
        final String operation = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
        bool matched = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            final GDWeaponHud hud = layer.weaponHud;
            if (identical(hud, GDWeaponHud.EMPTY)) {
                continue;
            }
            switch (operation) {
                case "WasWeaponChanged":
                    matched |= hud.changed(this.state, layer);
                    continue;
                case "SetSlot":
                    hud.setSlot(JMath.toInt32(this.n(1)), this.s(3), JMath.toInt32(this.n(5)), JMath.toInt32(this.n(6)), JMath.toInt32(this.n(7)), ("yes" == this.p(8)) || Boolean.parseBoolean(this.p(8)));
                    break;
                case "SelectSlot":
                    hud.select(JMath.toInt32(this.n(1)), this.state.frameIndex());
                    break;
                case "SetAmmo":
                    hud.ammo(JMath.toInt32(this.n(1)), JMath.toInt32(this.n(2)), JMath.toInt32(this.n(3)));
                    break;
                case "SetReloadTimeLeft":
                    hud.reload(this.n(1), this.n(2));
                    break;
                case "TriggerFireFlash":
                case "TriggerEmptyFlash":
                    hud.flash(JSystem.currentTimeMillis(), (operation == "TriggerEmptyFlash"));
                    break;
                default:
                    return false;
            }
            matched = true;
        }
        return this.inverted != matched;
    }
    

    bool upgradePicker() {
        this.collect(this.p(0), this.selection);
        final String operation = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
        final int frame = this.state.frameIndex();
        bool matches = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            final GDUpgradePicker picker = layer.upgradePicker;
            if (identical(picker, GDUpgradePicker.EMPTY)) {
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
                    picker.rerolls = JMath.maxInt(0, JMath.toInt32(this.n(1)));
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
    

    bool inventory() {
        this.collect(this.p(0), this.selection);
        final String op = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
        bool matched = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            final GDShopDialog shop = layer.shop;
            if (identical(shop, GDShopDialog.EMPTY)) {
                continue;
            }
            shop.input(this.state, layer);
            switch (op) {
                case "IsOpen":
                    matched |= layer.isVisible();
                    continue;
                case "IsItemBought":
                    matched |= !shop.bought().isEmpty;
                    continue;
                case "WasItemBought":
                    matched |= (shop.bought() == this.s(1));
                    continue;
                case "IsPurchaseFailed":
                    matched |= !shop.failure().isEmpty;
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
                    matched |= this.matches((shop.amount()).toDouble(), 1);
                    continue;
                case "SetAmount":
                    shop.amount(JMath.toInt32(this.adjusted((shop.amount()).toDouble(), 1)));
                    break;
                case "SetAmountInstantly":
                    shop.amount(JMath.toInt32(this.n(1)));
                    break;
                case "SetMoney":
                    shop.money(this.s(1), JMath.toInt32(this.n(2)));
                    break;
                case "AddItem":
                    shop.add(this.s(1), this.s(2), this.s(3), JMath.toInt32(this.n(4)), this.s(5), this.s(6));
                    break;
                case "AddItemsFromVariable":
                    final String source = this.p(1);
                    final dynamic values = this.variables.get(this.owner(source), source);
                    for (int i = 0; this.variables.has(values, jstr(i)); i = jint(i + 1)) {
                        final dynamic row = this.variables.get(values, jstr(i));
                        shop.add(jToString(this.variables.get(row, "Id")), jToString(this.variables.get(row, "Title")), jToString(this.variables.get(row, "Description")), JMath.toInt32(this.numericVariable(row, "Price")), jToString(this.variables.get(row, "Icon")), jToString(this.variables.get(row, "Category")));
                    }
                    break;
                case "SaveToVariable":
                case "LoadFromVariable":
                    final String path = jstr(this.p(1)) + ".ShopInventory";
                    if (("SaveToVariable" == op)) {
                        this.variables.set(this.owner(path), path, shop.save());
                    } else if (this.variables.has(this.owner(path), path)) {
                        shop.load(jToString(this.variables.get(this.owner(path), path)));
                    }
                    break;
                default:
                    final String id = this.s(1);
                    if (!shop.known(id)) {
                        continue;
                    }
                    final Item item = shop.item(id);
                    switch (op) {
                        case "SetItemMaxLevel":
                            item.max = JMath.maxInt(0, JMath.toInt32(this.n(2)));
                            break;
                        case "SetItemLevel":
                            item.level = JMath.maxInt(0, JMath.toInt32(this.n(2)));
                            break;
                        case "SetItemPriceMultiplier":
                            item.multiplier = JMath.maxDouble(0.0, this.n(2));
                            break;
                        case "SetItemCurrency":
                            item.currency = this.s(2);
                            break;
                        case "SetItemCanBeEquipped":
                            item.equip = ("yes" == this.p(2)) || Boolean.parseBoolean(this.p(2));
                            break;
                        case "EquipItem":
                            shop.equip(item);
                            break;
                        case "LockItem":
                            item.locked = ("yes" == this.p(2)) || Boolean.parseBoolean(this.p(2));
                            item.lockReason = this.s(3);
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
    

    bool dialog() {
        if ((this.type == "SettingsDialog::IsToggleOn")) {
            return this.inverted != (this.state.dialogs.number(this.s(1)) >= 0.5);
        }
        if ((this.type == "SettingsDialog::ChoiceValue")) {
            return this.inverted != GDInstructionOperands.compare((this.state.dialogs.label(this.s(3)).compareTo(this.s(2))).toDouble(), this.p(1), 0.0);
        }
        this.collect(this.p(0), this.selection);
        final String operation = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
        bool matched = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            final GDSettingsDialog dialog = layer.dialog;
            if (identical(dialog, GDSettingsDialog.EMPTY)) {
                continue;
            }
            dialog.input(this.state, layer);
            switch (operation) {
                case "AddSlider":
                    dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8));
                    break;
                case "AddChoice":
                    dialog.choice(this.state, this.s(1), this.s(2), this.s(3), JMath.toInt32(this.n(4)), this.s(5));
                    break;
                case "AddToggle":
                    dialog.toggle(this.state, this.s(1), this.s(2), ("yes".toLowerCase() == this.p(3).toLowerCase()) || Boolean.parseBoolean(this.p(3)), this.s(4));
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
    

    GDInstruction withAbsorptionSlots(int source, int target) {
        this.absorptionSource = source;
        this.absorptionTarget = target;
        return this;
    }
    

    bool execute$2(int index, dynamic picked) {
        this.context = picked;
        this.selection.clear();
        this.selected = 0;
        if (!this.directoryResult.isEmpty && !(GDDirectories.OK == this.variables.get(this.scene, this.directoryResult))) {
            return false;
        }
        if ((this.type == "Absorbus::PlaceImage") || (this.type == "Absorbus::RemoveWithImage") || (this.type == "Absorbus::Absorb") || (this.type == "Absorbus::AreGoingNearer")) {
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget);
        }
        if (this.type.startsWith("JointConnector::")) {
            return GDJointConnector.execute(this, this.type, picked, index);
        }
        if ((this.type == "DungeonGenerator::GenerateDungeonRooms") || (this.type == "DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator.generate(this, this.type.endsWith("Cave"), this.namedObjects, this.dungeonImages);
        }
        if ((this.type == "DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection);
            return this.inverted != (!this.selection.isEmpty() && this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0);
        }
        if (this.type.startsWith("DialogueTree::")) {
            return this.inverted != this.state.dialogue.execute(this, this.type.substring("DialogueTree::".length), this.state.frameIndex());
        }
        if (this.type.startsWith("BoidsMovement::BoidsMovement::")) {
            final String operation = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
            if (("MoveToObject" == operation)) {
                this.collect(this.p(2), this.selection);
                if (this.selection.isEmpty()) {
                    return false;
                }
                final GDGameLayer target = this.selection.get(0);
                this.collect(this.p(0), this.selection);
                final double weight = this.n(3);
                for (GDGameLayer bird in jiterate<GDGameLayer>(this.selection)) {
                    this.state.flock.seek(bird, target, weight);
                }
            } else if (("MoveToPosition" == operation)) {
                final double x = this.n(2);
                final double y = this.n(3);
                final double weight = this.n(4);
                this.collect(this.p(0), this.selection);
                for (GDGameLayer bird in jiterate<GDGameLayer>(this.selection)) {
                    this.state.flock.seek(bird, x, y, weight);
                }
            } else if (("AvoidObject" == operation)) {
                final double radius = this.n(3);
                final double weight = this.n(4);
                final ArrayList obstacles = ArrayList();
                this.collect(this.p(2), obstacles);
                this.collect(this.p(0), this.selection);
                for (GDGameLayer bird in jiterate<GDGameLayer>(this.selection)) {
                    for (GDGameLayer obstacle in jiterate<GDGameLayer>(obstacles)) {
                        if (!identical(bird, obstacle)) {
                            this.state.flock.avoid(bird, (obstacle.gdObject.CenterX()).toDouble(), (obstacle.gdObject.CenterY()).toDouble(), radius, weight);
                        }
                    }
                }
            } else if (operation.startsWith("Set")) {
                this.collect(this.p(0), this.selection);
                final String key = operation.substring(3);
                final double value = this.n(2);
                for (GDGameLayer bird in jiterate<GDGameLayer>(this.selection)) {
                    this.state.flock.set(bird, key, value);
                }
            }
            return true;
        }
        if ((this.type == "GameOverDialog::GameOverDialog::SetScore") || (this.type == "GameOverDialog::GameOverDialog::IsRetryClicked")) {
            this.collect(this.p(0), this.selection);
            bool accepted = false;
            for (GDGameLayer dialogLayer in jiterate<GDGameLayer>(this.selection)) {
                final GDGameOverDialog gameOver = dialogLayer.gameOverDialog;
                if (identical(gameOver, GDGameOverDialog.EMPTY)) {
                    continue;
                }
                if (this.type.endsWith("::SetScore")) {
                    gameOver.setScore(JMath.toInt32(this.n(1)));
                    accepted = true;
                } else {
                    accepted |= gameOver.retryClicked(this.state, dialogLayer);
                }
            }
            return this.inverted != accepted;
        }
        if (this.state.quests.enabled && (this.type.startsWith("InventoryUI::") || this.type.startsWith("Objectives::") || this.type.startsWith("ObjectiveMarker::") || this.type.startsWith("PauseMenu::PauseDialog::") || (this.type == "Inventories::SetItemCount") || (this.type == "Inventories::SetIsItemEquipped") || (this.type == "Inventories::RemoveItem"))) {
            return this.inverted != this.state.quests.process(this, this.type);
        }
        if (this.type.startsWith("CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection);
            final String operation = this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2));
            bool matched = false;
            for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
                if (!identical(layer.characterSelector, GDCharacterSelector.EMPTY)) {
                    matched |= layer.characterSelector.process(this, layer, operation);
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
        if ((this.type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true);
        }
        if ((this.type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false);
        }
        if (this.type.startsWith("Shop::ShopDialog::") || this.type.startsWith("Shop::CurrencyCounter::")) {
            return this.inventory();
        }
        if ((this.type == "FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection);
            if (this.selection.isEmpty()) {
                return false;
            }
            final GDGameLayer label = this.selection.get(this.selection.size() - 1);
            label.floatingLabel = this.s(2);
            this.state.tweens.start(label, "Notice", false, (label.getYP()).toDouble() - this.noticeDistance, "easeOutQuad", this.state.sceneTime(), JMath.toInt64((1000.0 * this.noticeSeconds)), true);
            return true;
        }
        if (this.type.startsWith("SettingsDialog::") || this.type.startsWith("PauseMenu::PauseDialog::")) {
            return this.dialog();
        }
        if (this.type.startsWith("TitleMenu::TitleMenu::")) {
            final String name = this.p(0);
            this.collect(name, this.selection);
            final bool check = this.type.endsWith("::WasAnyButtonClicked");
            bool clicked = false;
            for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
                final GDTitleMenu menu = layer.titleMenu;
                if (identical(menu, GDTitleMenu.EMPTY)) {
                    continue;
                }
                if (check && menu.input(this.state, layer)) {
                    this.state.titleClicks.put(name, menu.clicked());
                    clicked = true;
                } else if (this.type.endsWith("::SetButtonEnabled")) {
                    menu.enable(this.s(1), ("yes".toLowerCase() == this.p(2).toLowerCase()) || ("true".toLowerCase() == this.p(2).toLowerCase()));
                } else if (this.type.endsWith("::ShowMenu") || this.type.endsWith("::HideMenu")) {
                    menu.show(layer, this.type.endsWith("::ShowMenu"));
                }
            }
            if (check && !clicked) {
                this.state.titleClicks.remove(name);
            }
            return !check || this.inverted != clicked;
        }
        if (this.choiceBounds.length > 0) {
            this.collect(this.choiceName, this.selection);
            for (GDGameLayer choice in jiterate<GDGameLayer>(this.selection)) {
                if (this.state.choiceClicked(choice, this.choiceBounds)) {
                    return !this.inverted;
                }
            }
            return this.inverted;
        }
        if (("RTSUnitSelection::IsSelected" == this.type) || ("RTSUnitSelection::IsPreSelected" == this.type)) {
            this.collect(this.p(1), this.selection);
            final bool pending = this.type.endsWith("::IsPreSelected");
            for (GDGameLayer unit in jiterate<GDGameLayer>(picked)) {
                if (unit != null && this.selection.contains(unit)) {
                    return this.inverted != this.state.unitSelection.contains(unit, pending);
                }
            }
            for (int i = 0; i < this.selection.size(); i++) {
                final GDGameLayer candidate = this.selection.get(i);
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
        final String name = this.p(0);
        switch (this.type) {
            case "ObjectSlicer::SliceObjectIntoPieces":
                return this.sliceObjects(picked);
            case "CreateByName":
                {
                    final String requested = this.s(2);
                    if (!this.namedObjects.containsKey(requested)) {
                        return false;
                    }
                    final GDGameLayer created = this.namedObjects.get(requested).create(this.state, JMath.toInt32(this.n(3)), JMath.toInt32(this.n(4)), this.s(5));
                    this.pick(picked, created);
                    return true;
                }
            case "TileMapTools::SnapOnTile":
            case "TileMapTools::SetTileIdAtObject":
            case "TileMapTools::RemoveTileAtObject":
                return this.gridCell();
            case "RTSUnitSelection::RTSUnitSelection":
                {
                    if (this.selectionBoxes.length == 0) {
                        return false;
                    }
                    final GDExtensionObjectList boxes = this.selectionBoxes[0]!;
                    if (boxes.instances.size() == 0) {
                        boxes.create(this.state, 0, 0, this.s(3));
                    }
                    final GDGameLayer painter = jJavaCast<GDGameLayer>(boxes.instances.get(0));
                    painter.gdObject.zOrder = JMath.toInt32(this.n(4));
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder);
                    this.state.updateDepth(painter);
                    this.collect(this.p(1), this.selection);
                    this.state.unitSelection.update(this.state, this.selection, painter, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor);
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
                    final ArrayList triggers = ArrayList();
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
                this.state.noise.setSeed(JMath.toInt32(this.n(1)));
                return true;
            case "Noise::SetFrequency":
                this.state.noiseFrequencies.put(this.s(2), this.n(1));
                return true;
            case "Noise::SetOctaves":
                this.state.noiseOctaves.put(this.s(2), JMath.maxInt(1, JMath.toInt32(this.n(1))));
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
                    final bool save = this.type.endsWith("::SaveCheckpoint");
                    final bool exists = this.type.endsWith("::CheckpointExist");
                    if (this.selection.isEmpty()) {
                        return exists && this.inverted;
                    }
                    final String key = this.s((save ? 4 : (exists ? 2 : 3)));
                    final String horizontal = "__Checkpoints.Position.X" + jstr(key);
                    final String vertical = "__Checkpoints.Position.Y" + jstr(key);
                    if (save) {
                        final double x = this.n(2);
                        final double y = this.n(3);
                        bool selectedOwner = false;
                        for (GDGameLayer candidate in jiterate<GDGameLayer>(this.context)) {
                            if (this.selection.contains(candidate)) {
                                selectedOwner = true;
                                break;
                            }
                        }
                        for (GDGameLayer owner in jiterate<GDGameLayer>(this.selection)) {
                            if (selectedOwner && !identical(owner, this.sourceLayer(this.selection))) {
                                continue;
                            }
                            this.variables.set(owner.gdObject, horizontal, x);
                            this.variables.set(owner.gdObject, vertical, y);
                        }
                        return true;
                    }
                    final GDObject owner = this.sourceLayer(this.selection).gdObject;
                    final bool present = this.variables.has(owner, horizontal) && this.variables.has(owner, vertical);
                    if (exists) {
                        return this.inverted != present;
                    }
                    if (!present && (("yes".toLowerCase() == this.p(4).toLowerCase()) || ("true".toLowerCase() == this.p(4).toLowerCase()))) {
                        return true;
                    }
                    final int x = (present ? JMath.toInt32(this.numericVariable(owner, horizontal)) : 0);
                    final int y = (present ? JMath.toInt32(this.numericVariable(owner, vertical)) : 0);
                    final ArrayList targets = ArrayList();
                    this.collect(this.p(2), targets);
                    for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
                        target.setPosition(x, y, target.getZP());
                        target.updateGDObject(0);
                    }
                    return true;
                }
            case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject":
                {
                    final dynamic copies = this.namedObjects.get(this.p(1));
                    if (copies == null) {
                        return false;
                    }
                    copies.createGrid(this.state, JMath.toInt32(this.n(2)), JMath.toInt32(this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), JMath.toInt32(this.n(10)));
                    return true;
                }
            case "RectangularFloodFill::RectangularFloodFill":
                {
                    if (this.floodTiles.length == 0) {
                        return false;
                    }
                    this.collect(this.p(1), this.selection);
                    for (GDGameLayer rectangle in jiterate<GDGameLayer>(this.selection)) {
                        this.floodTiles[0]!.fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), JMath.toInt32(this.n(6)));
                    }
                    return true;
                }
            case "ChatBubble::ChatBubble::DrawChatBubble":
            case "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag":
                this.collect(name, this.selection);
                if (this.selection.isEmpty() || identical(this.bubble, GDChatBubble.NONE)) {
                    return false;
                }
                this.bubble.update(JMath.toInt32(this.n(2)), JMath.toInt32(this.n(3)), this.bubbleString(0), this.bubbleString(1));
                return true;
            case "SpriteMasking::Mask":
                final ArrayList masks = ArrayList();
                this.collect(this.p(2), masks);
                if (masks.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                for (GDGameLayer masked in jiterate<GDGameLayer>(this.selection)) {
                    masked.clipToSprite(masks.get(0), this.maskAnchorX, this.maskAnchorY);
                }
                return !this.selection.isEmpty();
            case "SpriteMasking::MaskWithShapePainter":
                final ArrayList painters = ArrayList();
                this.collect(this.p(2), painters);
                if (painters.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                for (GDGameLayer masked in jiterate<GDGameLayer>(this.selection)) {
                    masked.fieldMask = painters.get(0).field;
                }
                return !this.selection.isEmpty();
            case "CurvedMovement::CreatePathFromSvg":
                this.state.curves.create(this.s(1), this.s(2));
                return true;
            case "CurvedMovement::ScalePath":
                this.state.curves.scale(this.s(1), this.n(2), this.n(3));
                return true;
            case "SetSceneVariableAsBoolean":
                final dynamic beforeFlag = (this.variables.has(this.scene, name) ? this.variables.get(this.scene, name) : null);
                final bool sceneFlag = this.flag(((beforeFlag is num) ? JBox.doubleValue(((beforeFlag as num))) != 0.0 : JBox.equals(true, beforeFlag)));
                if ((beforeFlag is num)) {
                    this.variables.set(this.scene, name, (sceneFlag ? 1 : 0));
                } else {
                    this.variables.set(this.scene, name, sceneFlag);
                }
                return true;
            case "SceneVariableAsBoolean":
                final dynamic flagValue = this.variables.get(this.scene, name);
                final bool actualFlag = ((flagValue is num) ? JBox.doubleValue(((flagValue as num))) != 0.0 : JBox.equals(true, flagValue));
                return this.inverted != (actualFlag == Boolean.parseBoolean(this.p(1)));
            case "ToggleSceneVariableAsBoolean":
                this.toggle(this.scene, name);
                return true;
            case "ToggleGlobalVariableAsBoolean":
                this.toggle(this.game, name);
                return true;
            case "PushNumber":
            case "SceneVariablePushNumber":
                this.variables.resize(((this.type == "PushNumber") ? this.owner(name) : this.scene), name, 0, this.n(1), true);
                return true;
            case "GlobalVariablePushString":
            case "PushString":
                this.variables.pushString(((this.type == "GlobalVariablePushString") ? this.game : this.owner(name)), name, this.s(1));
                return true;
            case "ArrayTools::AppendAll":
                this.variables.appendAll(this.scene, this.p(1), this.p(2));
                return true;
            case "ArrayTools::ObjectShuffle":
                this.collect(this.p(1), this.selection);
                for (GDGameLayer targetLayer in jiterate<GDGameLayer>(this.selection)) {
                    this.variables.reorder(targetLayer.gdObject, this.p(2), true);
                }
                return true;
            case "ArrayTools::Shuffle":
            case "ArrayTools::Sort":
                this.variables.reorder(this.scene, this.p(1), (this.type == "ArrayTools::Shuffle"));
                return true;
            case "VariableClearChildren":
            case "ClearVariableChildren":
                final dynamic owner = this.owner(name);
                final dynamic children = this.variables.get(owner, name);
                if ((children is List<List<String?>?>)) {
                    this.variables.set(owner, name, List<List<String?>>.generate(0, (_) => List<String?>.filled(0, null)));
                } else if (children != null && jClassName(children).isArray()) {
                    this.variables.set(owner, name, Array.newInstance(jClassName(children).getComponentType(), 0));
                } else if ((children is HashMap)) {
                    (children).clear();
                }
                return true;
            case "SceneVariableRemoveAt":
            case "GlobalVariableRemoveAt":
                this.variables.removeAt(((this.type == "GlobalVariableRemoveAt") ? this.game : this.scene), name, JMath.toInt32(this.n(1)));
                return true;
            case "SceneVariableChildCount":
                return this.inverted != this.matches((this.variables.count(this.scene, name)).toDouble(), 1);
            case "RemoveVariableAt":
                this.variables.resize(this.owner(name), name, JMath.toInt32(this.n(1)), 0.0, false);
                return true;
            case "VariableRemoveChild":
                this.variables.removeChild(this.owner(name), name, this.s(1));
                return true;
            case "VariableChildExists2":
                return this.inverted != this.variables.has(this.owner(name), jstr(name) + "." + jstr(this.s(1)));
            case "VariableChildCount":
                return this.inverted != this.matches((this.variables.count(this.owner(name), name)).toDouble(), 1);
            case "CompareArgumentAsNumber":
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1);
            case "CopyVariableToArgument":
            case "CopyVariableToArgument2":
                return this.copyToArgument(name, this.structurePath(this.p(1)));
            case "CopyArgumentToVariable2":
                final String key = GDInstructionOperands.unquote(name);
                if (!this.arguments.containsKey(key)) {
                    return false;
                }
                final String destination = this.structurePath(this.p(1));
                this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key)));
                return true;
            case "SendAsyncRequest":
                this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), List<GDNode?>.filled(0, null));
                return true;
            case "UnloadFile":
                this.state.unloadStorage(this.s(0));
                return true;
            case "SpatialSound::SetSoundPosition":
                this.game.positionSound(JMath.toInt32(this.n(1)), this.n(2), this.n(3), this.n(4));
                return true;
            case "SpatialSound::SetListenerPosition":
                this.game.moveListener(this.n(0), this.n(1), this.n(2));
                return true;
            case "GlobalVariableAsBoolean":
                final dynamic globalFlag = this.variables.get(this.game, name);
                final bool activeFlag = ((globalFlag is num) ? JBox.doubleValue(((globalFlag as num))) != 0.0 : JBox.equals(true, globalFlag));
                return this.inverted != (activeFlag == Boolean.parseBoolean(this.p(1)));
            case "SetGlobalVariableAsBoolean":
                this.variables.set(this.game, name, Boolean.parseBoolean(this.p(1)));
                return true;
            case "GlobalVolume":
                return this.inverted != this.matches(this.game.masterVolume(), 1);
            case "Toolbar::SelectedTool":
                return this.inverted != GDInstructionOperands.compare((this.state.selectedTool.compareTo(this.s(2))).toDouble(), this.p(1), 0.0);
            case "Toolbar::SetTool":
                this.state.selectedTool = this.s(2);
                this.collect(this.p(1), this.selection);
                for (GDGameLayer button in jiterate<GDGameLayer>(this.selection)) {
                    this.state.setSwitch(button, (this.state.selectedTool == this.variables.get(button.gdObject, "BuildingName")));
                }
                return true;
            case "Toolbar::UpdateToolSelection":
                this.collect(this.p(1), this.selection);
                for (GDGameLayer button in jiterate<GDGameLayer>(this.selection)) {
                    if (this.state.justSwitched(button, true)) {
                        for (GDGameLayer otherButton in jiterate<GDGameLayer>(this.selection)) {
                            if (!identical(otherButton, button)) {
                                this.state.setSwitch(otherButton, false);
                            }
                        }
                        break;
                    }
                }
                this.state.selectedTool = "None";
                for (GDGameLayer button in jiterate<GDGameLayer>(this.selection)) {
                    if (this.state.checked(button)) {
                        this.state.selectedTool = jstr(this.variables.get(button.gdObject, "BuildingName"));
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
            case "MusicChannelPlayingOffset":
                final dynamic playback = ((("SoundChannelPlayingOffset" == this.type) ? this.game.soundChannels : this.game.musicChannels)).get(JMath.toInt32(this.n(1)));
                return this.inverted != this.matches((playback == null ? 0.0 : (playback.player.getMediaTime()).toDouble() / 1000000.0), 2);
            case "SoundChannelPitch":
                return this.inverted != this.matches(GDGlobals.pitch(this.game.soundChannels.get(JMath.toInt32(this.n(1)))), 2);
            case "StopSoundChannel":
                this.game.stopSoundChannel(JMath.toInt32(this.n(1)));
                return true;
            case "StopMusicChannel":
                this.game.stopMusicChannel(JMath.toInt32(this.n(1)));
                return true;
            case "UnloadAllAudio":
                this.game.unloadAllAudio(this.channels);
                return true;
            case "MusicPlaying":
                return this.inverted != this.game.musicPlaying(JMath.toInt32(this.n(1)));
            case "MusicPaused":
                return this.inverted != this.game.musicPaused(JMath.toInt32(this.n(1)));
            case "SoundChannelVolume":
                {
                    final dynamic channel = this.game.soundChannels.get(JMath.toInt32(this.n(1)));
                    return this.inverted != this.matches((channel == null ? 0.0 : (channel.volume).toDouble() + channel.volumeFraction), 2);
                }
            case "MusicChannelVolume":
            case "MusicCanalVolume":
                final dynamic music = this.game.musicChannels.get(JMath.toInt32(this.n(1)));
                return this.inverted != this.matches((music == null ? 0.0 : (music.volume).toDouble() + music.volumeFraction), 2);
            case "FileSystem::MakeDirectory":
            case "FileSystem.MakeDirectory":
                {
                    final bool created = GDDirectories.getInstance().makeDirectory(this.s(0));
                    if (!this.p(1).isEmpty) {
                        this.variables.set(this.scene, this.p(1), (created ? GDDirectories.OK : GDDirectories.ERROR));
                    }
                    return created;
                }
            case "Screenshot::TakeScreenshot":
                GDScreenshot.getInstance().save(this.s(1));
                return true;
            case "ShowLayer":
            case "HideLayer":
                this.state.setLayerVisible(this.s(1), (this.type == "ShowLayer"));
                return true;
            case "LayerVisible":
                return this.inverted != this.state.layerVisible(this.s(1));
            case "SetWindowTitle":
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1));
                return true;
            case "SetAdaptGameResolutionAtRuntime":
                this.util.setAdaptResolution(("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean.parseBoolean(this.p(1)), (this.parameters.length >= 4 ? JMath.toInt32(this.n(2)) : 0), (this.parameters.length >= 4 ? JMath.toInt32(this.n(3)) : 0));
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
                return this.inverted != this.matches((this.state.cameraLeft(this.s(1))).toDouble(), 3);
            case "CameraBorderTop":
                return this.inverted != this.matches((this.state.cameraTop(this.s(1))).toDouble(), 3);
            case "CameraBorderRight":
                return this.inverted != this.matches((jint(this.state.cameraLeft(this.s(1)) + (this.util.SceneWindowWidth() as int))).toDouble(), 3);
            case "CameraBorderBottom":
                return this.inverted != this.matches((jint(this.state.cameraTop(this.s(1)) + (this.util.SceneWindowHeight() as int))).toDouble(), 3);
            case "CameraAngle":
                return this.inverted != this.matches(this.state.cameraAngles.getOrDefault(this.s(3), 0.0), 1);
            case "SetCameraAngle":
            case "RotateCamera":
                final String angleLayer = this.s(3);
                final double previousAngle = this.state.cameraAngles.getOrDefault(angleLayer, 0.0);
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
                        throw JException('IllegalArgumentException', "Camera rotation operator " + jstr(this.p(1)));
                }
                this.state.cameraAngles.put(angleLayer, angleValue);
                return true;
            case "SetGameResolutionSize":
                this.util.setResolution(JMath.toInt32(this.n(1)), JMath.toInt32(this.n(2)));
                return true;
            case "FollowObjectsWithCamera::FollowObjectsWithCamera":
            case "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
                return this.followGroup();
            case "CopyCameraSettings::CopyCameraSettings":
                return this.copyView();
            case "TravelToRandomPositions::TravelToRandomPositions":
                return this.travel(index, picked);
            case "Tween::TweenSceneVariableNumber3":
                this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), JMath.round(1000.0 * this.n(5)));
                return true;
            case "Tween::TweenCameraPosition":
                this.state.tweens.startCamera(this.state, this.s(1), this.s(4), this.n(2) - (this.util.SceneWindowWidth()).toDouble() / 2.0, this.n(3) - (this.util.SceneWindowHeight()).toDouble() / 2.0, this.s(6), JMath.round(this.n(5)));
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
            case "FadeSoundVolume":
                final int channel = JMath.toInt32(this.n(1));
                if (channel >= 0) {
                    this.state.channel(this.game, channel, this.type, JMath.toInt32(this.n(2)), this.n(3));
                }
                return true;
            case "MouseX":
            case "CursorX":
                return this.inverted != this.matches((jint(this.util.MouseX() + (this.state.cameraX.getOrDefault(this.s(3), 0) as int))).toDouble(), 1);
            case "MouseY":
            case "SourisY":
                return this.inverted != this.matches((jint(this.util.MouseY() + (this.state.cameraY.getOrDefault(this.s(3), 0) as int))).toDouble(), 1);
            case "SoundPaused":
                return this.inverted != this.game.soundPaused(JMath.toInt32(this.n(1)));
            case "SoundStopped":
                return this.inverted != this.game.soundStopped(JMath.toInt32(this.n(1)));
            case "SoundPlaying":
                final int soundIndex = JMath.toInt32(this.n(1));
                return this.inverted != (!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex));
            case "VarScene":
                if (name.contains("[")) {
                    final String reference = this.structurePath(name);
                    final double left = (this.variables.has(this.scene, reference) ? JBox.doubleValue((jJavaCast<num>(this.variables.get(this.scene, reference)))) : 0.0);
                    return this.inverted != this.matches(left, 1);
                }
            continue jcase_129;
            jcase_129:
            case "NumberVariable":
                return this.inverted != this.matches(this.number(name), 1);
            case "StringVariable":
                final String stringField = (name.contains("].") ? this.structurePath(name) : name);
                final dynamic stringOwner = this.owner(stringField);
                final String currentText = (this.variables.has(stringOwner, stringField) ? jToString(this.variables.get(stringOwner, stringField)) : "");
                return this.inverted != GDInstructionOperands.compare((currentText.compareTo(this.s(2))).toDouble(), this.p(1), 0.0);
            case "SetStringVariable":
                this.variables.set(this.owner(name), (name.contains("].") ? this.structurePath(name) : name), this.s(2));
                return true;
            case "JSONToVariableStructure2":
            case "JSONToGlobalVariableStructure":
                final String serialized = this.s(0);
                if (serialized.isEmpty) {
                    return false;
                }
                final JSONObject parsed = JSONObject.with1_3(serialized);
                final String destinationPath = this.p(1);
                final dynamic destinationOwner = ((this.type == "JSONToVariableStructure2") ? this.scene : this.game);
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed);
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed));
                }
                return true;
            case "ModVarGlobalTxt":
                final String globalTextPath = this.structurePath(name);
                final int fieldDot = JString.indexOf(globalTextPath, 46);
                final String rootField = (fieldDot > 0 ? globalTextPath.substring(0, fieldDot) : globalTextPath);
                if (this.game.implicitStructureStrings.containsKey(globalTextPath) || !this.variables.has(this.game, rootField)) {
                    this.game.implicitStructureStrings.put(globalTextPath, this.s(2));
                    return true;
                }
                this.variables.set(this.game, globalTextPath, this.s(2));
                return true;
            case "ModVarGlobal":
                this.variables.set(this.game, name, this.adjusted(this.numericVariable(this.game, name), 1));
                return true;
            case "ModVarSceneTxt":
                final String textPath = this.structurePath(name);
                final String textPrefix = (("+" == this.p(1)) && this.variables.has(this.scene, textPath) ? jstr(this.variables.get(this.scene, textPath)) : "");
                this.variables.set(this.scene, textPath, jstr(textPrefix) + jstr(this.s(2)));
                return true;
            case "ModVarScene":
                final String numericPath = this.structurePath(name);
                final double next = this.n(2);
                final bool accumulate = this.p(2).contains("TimeDelta(") && (("+" == this.p(1)) || ("-" == this.p(1)));
                final double stored = (("=" == this.p(1)) || !this.variables.has(this.scene, numericPath) ? 0.0 : JBox.doubleValue((jJavaCast<num>(this.variables.get(this.scene, numericPath)))));
                final double prior = (accumulate ? stored + this.state.sceneFractions.getOrDefault(numericPath, 0.0) : stored);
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
                }
                this.variables.set(this.scene, numericPath, result);
                if (this.p(2).contains(".DraggableSliderControl::") || (("=" == this.p(1)) && (this.p(2).contains("/") || this.p(2).contains("ExtendedMath::")) && result != JMath.rint(result))) {
                    this.state.sliderNumbers.put(numericPath, result);
                } else {
                    this.state.sliderNumbers.remove(numericPath);
                }
                if (accumulate) {
                    final double written = JBox.doubleValue((jJavaCast<num>(this.variables.get(this.scene, numericPath))));
                    this.state.sceneFractions.put(numericPath, result - written);
                } else {
                    this.state.sceneFractions.remove(numericPath);
                }
                return true;
            case "SetNumberVariable":
                if (name.contains("].") && JString.indexOf(name, 91) > 0) {
                    final String field = this.structurePath(name);
                    final dynamic root = this.owner(field);
                    final double priorChildValue = (("=" == this.p(1)) ? 0.0 : this.numericVariable(root, field));
                    this.variables.set(root, field, this.adjusted(priorChildValue, 1));
                    return true;
                }
                if ((name.contains(".") && !name.startsWith("this.") && this.variables.has(this.owner(name), name.substring(0, JString.indexOf(name, 46)))) || (JString.indexOf(name, 91) > 0 && name.endsWith("]") && this.variables.has(this.owner(name), name.substring(0, JString.indexOf(name, 91))))) {
                    final String path = this.structurePath(name);
                    final dynamic variableOwner = this.owner(path);
                    final double oldValue = (("=" == this.p(1)) ? 0.0 : this.numericVariable(variableOwner, path));
                    this.variables.set(variableOwner, path, this.adjusted(oldValue, 1));
                    return true;
                }
                if (("=" == this.p(1)) && this.variables.has(this.owner(name), name)) {
                    this.variables.set(this.owner(name), name, this.n(2));
                    return true;
                }
                final double previous = this.state.eventNumbers.getOrDefault(name, 0.0);
                final double operand = this.n(2);
                switch (this.p(1)) {
                    case "+":
                        this.state.eventNumbers.put(name, previous + operand);
                        break;
                    case "-":
                        this.state.eventNumbers.put(name, previous - operand);
                        break;
                    case "*":
                        this.state.eventNumbers.put(name, previous * operand);
                        break;
                    case "/":
                        this.state.eventNumbers.put(name, previous / operand);
                        break;
                    default:
                        this.state.eventNumbers.put(name, operand);
                }
                return true;
            case "PinchGesture::IsPinching":
                return this.inverted != this.state.pinching();
            case "TouchX":
            case "TouchY":
                final bool horizontal = (this.type == "TouchX");
                return this.inverted != this.matches((jint(this.state.touchCoordinate(JMath.toInt32(this.n(1)), horizontal) + (((horizontal ? this.state.cameraLeft(this.s(4)) : this.state.cameraTop(this.s(4)))) as int))).toDouble(), 2);
            case "HasTouchEnded":
                return this.inverted != this.state.ended(JMath.toInt32(this.n(1)));
            case "SystemInfo::HasTouchScreen":
                final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || !identical(touchScreenFactory.getTouchScreenType(), TouchScreenTypesFactory.getInstance().NOTOUCH)));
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
                return this.inverted != this.state.buttonHeld(JMath.toInt32(this.n(1)), "");
            case "Gamepads::C_Button_released":
                return this.inverted != this.state.buttonReleased(JMath.toInt32(this.n(1)), this.s(2));
            case "SpriteMultitouchJoystick::StickForce":
            case "SpriteMultitouchJoystick::StickAngle":
                return this.inverted != GDInstructionOperands.compare(this.state.touchStick(JMath.toInt32(this.n(3)), this.s(4), this.type.endsWith("StickAngle")), this.p(1), this.n(2));
            case "Gamepads::StickForce":
                return this.inverted != GDInstructionOperands.compare(this.state.stick(JMath.toInt32(this.n(3)), this.s(4), false), this.p(1), this.n(2));
            case "Gamepads::IsButtonJustPressed":
                return this.inverted != this.state.gamepadJustPressed(JMath.toInt32(this.n(1)), this.s(2));
            case "Gamepads::C_any_button_released":
                return this.inverted != this.state.anyGamepadButtonReleased(JMath.toInt32(this.n(1)));
            case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
                return this.inverted != this.state.touchBeganOnSide(("Left".toLowerCase() == this.s(2).toLowerCase()), this.util.SceneWindowWidth());
            case "Player::IsSteppingOnFloor":
                {
                    final int end = this.parameters.length - 1;
                    final int animationIndex = Integer.parseInt(this.p(end));
                    this.collect(this.p(1), this.selection);
                    for (GDGameLayer player in jiterate<GDGameLayer>(this.selection)) {
                        if (!this.state.platforms.grounded(player) || !(this.p(animationIndex) == player.gdObject.getAnimationFromIndex(player.gdObject.animation))) {
                            continue;
                        }
                        final int frame = player.getIndexedAnimationInterface().getFrame();
                        for (int i = jint(animationIndex + 1); i < end; i++) {
                            if (frame == Integer.parseInt(this.p(i))) {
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
                return this.inverted != (this.state.relativePointer.dx != 0.0 || this.state.relativePointer.dy != 0.0);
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
                return this.inverted != !this.state.gamepadType(JMath.toInt32(this.n(1))).isEmpty;
            case "Gamepads::C_Controller_type":
                {
                    final double controllerPlayer = this.n(1);
                    final String controllerType = this.s(2);
                    if (controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != (JMath.toInt32(controllerPlayer)).toDouble() || controllerType.isEmpty) {
                        return this.inverted;
                    }
                    final String controllerName = this.state.gamepadType(JMath.toInt32(controllerPlayer));
                    final int length = controllerType.length;
                    for (int offset = 0; offset <= controllerName.length - length; offset = jint(offset + 1)) {
                        if (JString.regionMatches(controllerName, true, offset, controllerType, 0, length)) {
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
                    return this.inverted != this.state.buttonHeld(JMath.toInt32(this.n(1)), this.s(2));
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
                this.state.vibration.start(JMath.toInt32(this.n(0)));
                return true;
            case "DeviceVibration::StartVibrationPattern":
                this.state.vibration.startPattern(this.s(0));
                return true;
            case "SaveState::SetVariableSaveConfiguration":
                this.state.saves.configure(this.p(1), ("yes".toLowerCase() == this.p(2).toLowerCase()) || Boolean.parseBoolean(this.p(2)), this.s(3));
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
                    final bool requireHit = (this.type == "AnyCollisionPoint");
                    final double pointX = this.n(1);
                    final double pointY = this.n(2);
                    this.collect(name, this.selection);
                    for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
                        if (!candidate.isDestroyed() && this.state.platforms.contains(candidate, jint(JMath.round(pointX + this.originX * (candidate.gdObject.scaleX).abs())), jint(JMath.round(pointY + this.originY * (candidate.gdObject.scaleY).abs())))) {
                            return this.inverted != requireHit;
                        }
                    }
                    return this.inverted == requireHit;
                }
            case "NoCursorOnVisibleObject":
            case "NoCursorOnObject":
            case "CursorOnAny":
                final bool matchRequired = (this.type == "CursorOnAny");
                final bool visibleOnly = (this.type == "NoCursorOnVisibleObject");
                this.collect(name, this.selection);
                for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
                    if (visibleOnly && !candidate.isVisible()) {
                        continue;
                    }
                    if (!candidate.isDestroyed() && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                        return this.inverted != matchRequired;
                    }
                }
                return this.inverted == matchRequired;
            case "NoJoystickPressed":
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed":
                this.collect(name, this.selection);
                bool joystickPressed = false;
                for (GDGameLayer joystick in jiterate<GDGameLayer>(this.selection)) {
                    if (this.state.pressing(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                }
                return this.inverted != ((("NoJoystickPressed" == this.type) ? !joystickPressed : joystickPressed));
            case "MouseButtonFromTextPressed":
            case "SourisBouton":
            case "MouseButtonPressed":
                return this.inverted != this.state.pointerDown(this.s(1));
            case "SwipeGesture::EnableSwipeDetection":
                this.state.swipe.enabled = Boolean.parseBoolean(this.p(1));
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
                    for (GDGameLayer painter in jiterate<GDGameLayer>(this.selection)) {
                        if ((painter.primitiveDrawing is GDPrimitiveDrawing)) {
                            final Swipe swipe = this.state.swipe;
                            ((painter.primitiveDrawing as GDPrimitiveDrawing)).draw(false, jint(swipe.x - (painter.getXP() as int)), jint(swipe.y - (painter.getYP() as int)), jint(swipe.lastX - (painter.getXP() as int)), jint(swipe.lastY - (painter.getYP() as int)), JMath.toInt32(this.n(2)));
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
                return this.inverted != this.matches((this.countInstances(name, this.instanceFilters.length > 0)).toDouble(), 1);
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
                return this.inverted != (this.state.physics().jointValue(this.type.substring("Physics2::".length), JMath.toInt32(this.n(2))) != 0.0);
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
                return this.inverted != this.matches(this.state.physics().reactionForce(JMath.toInt32(this.n(2))), 3);
            case "Physics2::MouseJointTarget":
                this.state.physics().target(JMath.toInt32(this.n(2)), this.n(3), this.n(4));
                return true;
            case "Physics2::Remove joint":
                this.state.physics().remove(JMath.toInt32(this.n(2)));
                return true;
            case "HasAnyTouchOrMouseStarted":
            case "HasAnyTouchStarted":
                return this.inverted != this.state.touchStarted;
            case "KeyFromTextJustPressed":
                return this.inverted != this.state.justPressed(this.s(1));
            case "SetBooleanVariable":
                if (name.contains(".")) {
                    final dynamic booleanOwner = this.owner(name);
                    final bool current = this.variables.has(booleanOwner, name) && JBox.equals(true, this.variables.get(booleanOwner, name));
                    this.variables.set(booleanOwner, name, this.flag(current));
                    return true;
                }
                this.state.eventNumbers.put(name, (this.flag(this.state.eventNumbers.getOrDefault(name, 0.0) != 0.0) ? 1.0 : 0.0));
                return true;
            case "BooleanVariable":
                if (name.contains(".")) {
                    final dynamic booleanOwner = this.owner(name);
                    final bool current = this.variables.has(booleanOwner, name) && JBox.equals(true, this.variables.get(booleanOwner, name));
                    return this.inverted != (current == Boolean.parseBoolean(this.p(1)));
                }
                return this.inverted != ((this.state.eventNumbers.getOrDefault(name, 0.0) != 0.0) == Boolean.parseBoolean(this.p(1)));
            case "VarGlobalTxt":
                {
                    final String variable = this.structurePath(name);
                    final String value = (this.variables.has(this.game, variable) ? jstr(this.variables.get(this.game, variable)) : this.game.implicitStructureStrings.getOrDefault(variable, ""));
                    return this.inverted != GDInstructionOperands.compare((value.compareTo(this.s(2))).toDouble(), this.p(1), 0.0);
                }
            case "BuiltinCommonInstructions::CompareStrings":
                if (name.endsWith(".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(name.substring(0, name.length - (".ObjectName()".length as int)), this.selection);
                    for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
                        if ((this.state.pressing(candidate) || this.state.clicked(candidate)) && GDInstructionOperands.compare((candidate.gdObject.name.compareTo(this.s(2))).toDouble(), this.p(1), 0.0)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                return this.inverted != GDInstructionOperands.compare((this.s(0).compareTo(this.s(2))).toDouble(), this.p(1), 0.0);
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
            case "Inventories::HasItem":
                final String item = this.s(2);
                final String itemCount = "Inventories." + jstr(this.s(1)) + "." + jstr(item) + ".Count";
                return this.inverted != (!item.isEmpty && this.variables.has(this.scene, itemCount) && JBox.doubleValue((jJavaCast<num>(this.variables.get(this.scene, itemCount)))) > 0.0);
            case "Inventories::AddItem":
            case "Inventories::RemoveItem":
                return this.behaviorExpressions.get(this.type).processExtensionParams(<Object?>["", this.s(1), this.s(2)], jTagJavaArray('INT', List<int>.filled(3, 0)), jTagJavaArray('LONG', List<int>.filled(3, 0)), jTagJavaArray('FLOAT', List<double>.filled(3, 0.0)));
            case "Sticker::IsStuck":
            case "Sticker::Sticker::IsStuck":
                {
                    final int first = ((this.type == "Sticker::IsStuck") ? 1 : 0);
                    this.collect(this.p(first), this.selection);
                    final ArrayList parents = ArrayList();
                    this.collect(this.p(first + 2), parents);
                    if (this.resultNode >= 0) {
                        final GDInstanceSelection matches = this.state.picks(this.resultNode);
                        matches.reset();
                        bool found = false;
                        for (GDGameLayer child in jiterate<GDGameLayer>(this.selection)) {
                            matches.consider(child);
                            bool attached = false;
                            for (GDGameLayer parent in jiterate<GDGameLayer>(parents)) {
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
                    for (GDGameLayer child in jiterate<GDGameLayer>(this.selection)) {
                        for (GDGameLayer parent in jiterate<GDGameLayer>(parents)) {
                            if (this.state.attached(child, parent)) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
            case "Distance":
                if (this.distanceTargets) {
                    return this.selectDistanceTargets();
                }
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked);
                }
                this.collect(name, this.selection);
                final ArrayList destinationsForDistance = ArrayList();
                this.collect(this.p(1), destinationsForDistance);
                final double distanceLimit = this.n(2);
                for (GDGameLayer from in jiterate<GDGameLayer>(this.selection)) {
                    if (from.isDestroyed()) {
                        continue;
                    }
                    for (GDGameLayer to in jiterate<GDGameLayer>(destinationsForDistance)) {
                        if (identical(from, to) || to.isDestroyed()) {
                            continue;
                        }
                        final double dx = (jint(to.gdObject.CenterX() - (from.gdObject.CenterX() as int))).toDouble();
                        final double dy = (jint(to.gdObject.CenterY() - (from.gdObject.CenterY() as int))).toDouble();
                        if (this.inverted != (JMath.sqrt(dx * dx + dy * dy) < distanceLimit)) {
                            this.pick(picked, from);
                            return true;
                        }
                    }
                }
                return false;
            case "LinkTools::LinkPathFinding::MoveTo":
            case "LinkTools::LinkPathFinding::ForgetPath":
            case "LinkTools::LinkPathFinding::HasReachedNode":
            case "LinkTools::LinkPathFinding::HasReachedDestination":
            case "LinkTools::LinkPathFinding::IsMoving":
                return this.inverted != GDLinkedGrid.pathAction(this, this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2)));
            case "LinkTools::CanReach":
                return this.canReach(picked);
            case "LinkTools::CanReachWithMaxWeight":
            case "LinkTools::CanReachWithMaxLength":
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, (this.type == "LinkTools::CanReachWithMaxWeight"));
            case "Isometry::SnapObjectToIsometricVirtualGrid":
                return GDLinkedGrid.snap(this);
            case "LinkTools::LinkIsometricRectangularNeighbors":
                return GDLinkedGrid.linkIsometric(this);
            case "MinesweeperFunctions::CalculateGridNeighbors":
                return this.calculateGridNeighbors();
            case "LinkTools::LinkHexagonalNeighbors":
                return this.linkHexagonalNeighbors(picked);
            case "LinkedObjects::PickObjectsLinkedTo":
                this.collect(this.p(1), this.selection);
                final ArrayList sources = ArrayList();
                this.collect(this.p(2), sources);
                if (!sources.isEmpty() && picked.length > 0) {
                    final GDGameLayer source = this.sourceLayer(sources);
                    sources.clear();
                    sources.add(source);
                }
                final GDInstanceSelection linked = this.state.picks(this.resultNode);
                linked.reset();
                bool foundLink = false;
                for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
                    linked.consider(candidate);
                    for (GDGameLayer source in jiterate<GDGameLayer>(sources)) {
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
            case "LinkedObjects::RemoveLinkBetween":
                this.collect(this.p(1), this.selection);
                final ArrayList linkedPartners = ArrayList();
                this.collect(this.p(2), linkedPartners);
                for (GDGameLayer source in jiterate<GDGameLayer>(this.selection)) {
                    for (GDGameLayer partner in jiterate<GDGameLayer>(linkedPartners)) {
                        source.linkedGDGameLayerList.remove(partner);
                        partner.linkedGDGameLayerList.remove(source);
                    }
                }
                return true;
            case "LinkedObjects::RemoveAllLinksOf":
                this.collect(this.p(1), this.selection);
                for (GDGameLayer selectedOwner in jiterate<GDGameLayer>(picked)) {
                    if (selectedOwner != null && this.selection.contains(selectedOwner)) {
                        this.selection.clear();
                        this.selection.add(selectedOwner);
                        break;
                    }
                }
                for (GDGameLayer linkedOwner in jiterate<GDGameLayer>(this.selection)) {
                    GDInstruction.unlinkAll(linkedOwner);
                }
                return true;
            case "RectangleMovement::MoveToNearestCorner":
            case "RectangleMovement::MoveAlongBorderOfObject":
                return this.followRectangleBorder(picked);
            case "LinkedObjects::LinkObjects":
                this.collect(this.p(1), this.selection);
                if (this.createdOrbitTarget && this.selection.size() > 1) {
                    this.selection.subList(0, this.selection.size() - 1).clear();
                }
                final ArrayList partners = ArrayList();
                this.collect(this.p(2), partners);
                if (this.instanceFilters.length > 0 && picked.length == 1) {
                    GDInstruction.restrictLinkSource(this.selection, (picked[0] as dynamic));
                    GDInstruction.restrictLinkSource(partners, (picked[0] as dynamic));
                }
                if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(this.nearestNode)) {
                    final GDGameLayer nearest = this.state.nearestByNode.get(this.nearestNode);
                    if (this.selection.contains(nearest)) {
                        this.selection.clear();
                        this.selection.add(nearest);
                    }
                    if (partners.contains(nearest)) {
                        partners.clear();
                        partners.add(nearest);
                    }
                }
                for (GDGameLayer first in jiterate<GDGameLayer>(this.selection)) {
                    for (GDGameLayer second in jiterate<GDGameLayer>(partners)) {
                        GDInstruction.link(first, second);
                    }
                }
                return true;
            case "CharacterMovement::ChooseAnimationDirection":
                return this.objects(this.p(1), index, picked);
            case "PickRandomInstance":
            case "AjoutHasard":
                return this.objects((this.p(1).isEmpty ? name : this.p(1)), index, picked);
            case "ObjectStack::Contains":
            case "ObjectStack::ContainsAt":
            case "ObjectStack::HasOnTop":
            case "ObjectStack::ContainsBetween":
                return this.objects(this.p(3), index, picked);
            case "SnapToGrid::SnapObjectToVirtualGrid":
                return this.objects(this.p(1), index, picked);
            case "AjoutObjConcern":
            case "PickAllInstances":
                this.collect((this.p(1).isEmpty ? name : this.p(1)), this.selection);
                return !this.inverted;
            case "Raycaster3D::RaycastFromCameraCenter":
                return this.inverted != this.castViewRay(picked);
            case "SceneInstancesCount":
                return this.inverted != this.matches((this.countInstances(this.p(1), false)).toDouble(), 2);
            case "BuiltinCommonInstructions::CompareNumbers":
            case "Egal":
                return this.inverted != this.matches(this.n(0), 1);
            case "RenderToSprite::RenderObject":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return false;
                    }
                    final ArrayList sprites = ArrayList();
                    this.collect(this.p(2), sprites);
                    if (sprites.isEmpty()) {
                        return false;
                    }
                    final GDGameLayer target = (this.createdOrbitTarget ? sprites.get(sprites.size() - 1) : this.sourceLayer(sprites));
                    return this.state.renderStroke(this.sourceLayer(this.selection), target);
                }
            case "AllBinaryProject::Show":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    final GDGameLayer canvas = this.pickedViewLayer();
                    if (identical(canvas.renderView, GDRenderView.EMPTY)) {
                        canvas.renderView = GDRenderView();
                    }
                    canvas.renderView.showProject(this.s(2), JMath.toInt32(this.n(3)), JMath.toInt32(this.n(4)));
                    return true;
                }
            case "RenderToSprite::RenderScene":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    final GDGameLayer target = this.pickedViewLayer();
                    if (identical(target.renderView, GDRenderView.EMPTY)) {
                        target.renderView = GDRenderView();
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2));
                    return true;
                }
            case "FixCamera":
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    final GDObject focus = this.pickedViewLayer().gdObject;
                    final String camera = this.s(6);
                    final int width = this.util.SceneWindowWidth();
                    final int height = this.util.SceneWindowHeight();
                    final int left = JMath.maxInt(JMath.toInt32(this.n(2)), JMath.minInt(jint(JMath.toInt32(this.n(4)) - width), jint(focus.X() + jint((focus.width - width)) ~/ 2)));
                    final int top = JMath.maxInt(JMath.toInt32(this.n(3)), JMath.minInt(jint(JMath.toInt32(this.n(5)) - height), jint(focus.Y() + jint((focus.height - height)) ~/ 2)));
                    this.state.centerWorldView(camera, left, top);
                    return true;
                }
            case "CentreCamera":
            case "CenterCameraOnObject":
                this.collect(this.p(1), this.selection);
                if (!this.selection.isEmpty()) {
                    final GDObject focus = this.selection.get(0).gdObject;
                    final String camera = this.s(3);
                    final int left = jint(focus.X() + (focus.width ~/ 2 as int) - (this.util.SceneWindowWidth() ~/ 2 as int));
                    final int top = jint(focus.Y() + (focus.height ~/ 2 as int) - (this.util.SceneWindowHeight() ~/ 2 as int));
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top);
                        return true;
                    }
                    final bool physicsTarget = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center");
                    if (physicsTarget && (("yes".toLowerCase() == this.p(2).toLowerCase()) || ("true".toLowerCase() == this.p(2).toLowerCase()))) {
                        this.state.physics().followCamera(camera, this.selection.get(0));
                    }
                    if (this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies() || this.state.topDown.usesGrid(this.selection.get(0)) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top);
                    } else {
                        this.setCameraOrigin(camera, jint(this.state.cameraLeft(camera) + left), jint(this.state.cameraTop(camera) + top));
                    }
                }
                return true;
            case "SceneJustResumed":
                return this.inverted != this.state.resumed;
            case "WithThreeJS::Rotate3DCameraLikeHead":
                final int sign = (("-" == this.p(1)) ? -1 : 1);
                if (("=" == this.p(1))) {
                    this.state.cameraPitch = 0.0;
                    this.state.cameraYaw = 0.0;
                }
                if (!this.p(2).isEmpty) {
                    this.state.cameraPitch += (sign).toDouble() * this.n(2);
                }
                if (!this.p(3).isEmpty) {
                    this.state.cameraYaw += (sign).toDouble() * this.n(3);
                }
                return true;
            case "ChangeTimeScale":
                final double scale = this.n(1);
                if (scale >= 0.0 && Double.isFinite(scale)) {
                    this.state.timeScale = scale;
                }
                return true;
            case "ChangeLayerTimeScale":
                final double layerScale = this.n(2);
                if (layerScale >= 0.0 && Double.isFinite(layerScale)) {
                    this.state.layerTimeScale.put(this.s(1), layerScale);
                }
                return true;
            case "TimeScale":
                return this.inverted != this.matches(this.state.timeScale, 1);
            case "CameraCenterX":
                return this.inverted != this.matches((this.state.cameraLeft(this.s(3))).toDouble() + (this.util.SceneWindowWidth()).toDouble() / 2.0, 1);
            case "CameraCenterY":
                return this.inverted != this.matches((this.state.cameraTop(this.s(3))).toDouble() + (this.util.SceneWindowHeight()).toDouble() / 2.0, 1);
            case "LayerTimeScale":
                return this.inverted != this.matches(this.state.layerTimeScale.getOrDefault(this.s(1), 1.0), 2);
            default:
                return this.objects(name, index, picked);
        }
    }
    

    GDInstruction withNumberFilter(String name, String operator, String value, bool inverted) {
        this.numberFilters.add(<String?>[name, operator, value, jstr(inverted)]);
        return this;
    }
    

    bool matchesNumbers(GDObject anyType) {
        for (List<String?> filter in jiterate<List<String?>>(this.numberFilters)) {
            final double value = this.numericVariable(anyType, (filter[0] as dynamic));
            if (Boolean.parseBoolean((filter[3] as dynamic)) == GDInstructionOperands.compare(value, (filter[1] as dynamic), this.number((filter[2] as dynamic)))) {
                return false;
            }
        }
        return true;
    }
    

    GDInstruction withStringFilter(String name, String operator, String text, bool inverted) {
        this.stringFilters.add(<String?>[name, operator, text, jstr(inverted)]);
        return this;
    }
    

    GDInstruction withCaptionFilter(String operator, String text, bool inverted) {
        this.captionFilters.add(<String?>[operator, text, jstr(inverted)]);
        return this;
    }
    

    bool matchesCaptions(GDGameLayer layer) {
        for (List<String?> filter in jiterate<List<String?>>(this.captionFilters)) {
            final int comparison = layer.Text_Method().compareTo(this.text((filter[1] as dynamic)));
            if (Boolean.parseBoolean((filter[2] as dynamic)) == GDInstructionOperands.compare((comparison).toDouble(), (filter[0] as dynamic), 0.0)) {
                return false;
            }
        }
        return true;
    }
    

    bool matchesStrings(GDObject anyType) {
        for (List<String?> filter in jiterate<List<String?>>(this.stringFilters)) {
            final String stored = (this.variables.has(anyType, (filter[0] as dynamic)) ? jToString(this.variables.get(anyType, (filter[0] as dynamic))) : "");
            if (Boolean.parseBoolean((filter[3] as dynamic)) == GDInstructionOperands.compare((stored.compareTo(this.text((filter[2] as dynamic)))).toDouble(), (filter[1] as dynamic), 0.0)) {
                return false;
            }
        }
        return true;
    }
    

    GDInstruction withAccumulatedForce() {
        this.accumulatedForce = true;
        return this;
    }
    

    GDInstruction withBehaviorAction(GDNode node, List<String> defaults) {
        this.behaviorAction = true;
        this.behaviorExpressions.put(this.type, node);
        this.behaviorDefaults = defaults;
        return this;
    }
    

    GDInstruction withHealthDefaults(String initial, String maximum) {
        this.healthDefaults = <List<String?>>[<String?>["Health", "Number", initial], <String?>["CurrentHealth", "Number", initial], <String?>["MaxHealth", "Number", maximum]];
        return this;
    }
    

    GDInstruction withSwipe(double seconds, double distance) {
        this.swipeSeconds = seconds;
        this.swipeDistance = distance;
        return this;
    }
    

    GDInstruction withBehaviorExpression(String function, GDNode node) {
        this.behaviorExpressions.put(function, node);
        return this;
    }
    

    @override
    double behaviorValue(covariant GDGameLayer layer, covariant String function, covariant String argument) {
        final String name = JString.replace(function, "::this.gdUtil.", "::");
        if (name.endsWith("::JoystickAngle")) {
            return this.state.joystick(layer, true);
        }
        if (name.endsWith("::JoystickForce")) {
            return this.state.joystick(layer, false);
        }
        if (name.endsWith(".ObjectStack::Height")) {
            return (this.state.stack(layer).size()).toDouble();
        }
        if (name.endsWith(".ObjectStack::HeightOf")) {
            final ArrayList elements = ArrayList();
            this.collect(argument.trim(), elements);
            if (elements.isEmpty()) {
                return (-1).toDouble();
            }
            final ArrayList stack = this.state.stack(layer);
            if (this.selected < this.selection.size() && elements.contains(this.selection.get(this.selected))) {
                return (stack.indexOf(this.selection.get(this.selected))).toDouble();
            }
            return (stack.indexOf(this.sourceLayer(elements))).toDouble();
        }
        if (name.endsWith(".ObjectSpawner::SpawnerCapacity")) {
            return (this.state.spawner(layer).capacity_jfield).toDouble();
        }
        if (name.endsWith(".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner(layer).period_jfield;
        }
        if (name.endsWith("::AimingAngle") || name.contains(".PlayingCard::")) {
            return super.behaviorValue(layer, function, argument);
        }
        final dynamic expression = this.behaviorExpressions.get(name);
        if (expression == null) {
            return super.behaviorValue(layer, function, argument);
        }
        final String behavior = name.substring(jint(JString.indexOf(name, 46) + 1), JString.indexOf(name, "::"));
        final List<Object?> arguments = (argument.isEmpty ? <Object?>["", layer, behavior] : <Object?>["", layer, behavior, this.number(argument)]);
        expression.processExtensionParams(arguments, jTagJavaArray('INT', List<int>.filled(arguments.length, 0)), jTagJavaArray('LONG', List<int>.filled(arguments.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(arguments.length, 0.0)));
        return JBox.doubleValue((jJavaCast<num>(expression.getReturnValue())));
    }
    

    GDInstruction withButtonFilter(String type, bool inverted) {
        this.buttonFilter = type;
        this.buttonInverted = inverted;
        return this;
    }
    

    bool buttonMatches(GDGameLayer layer, String type) {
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
        final bool over = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        if (type.endsWith("::IsHovered")) {
            return over && !this.state.pressing(layer);
        }
        return !over && !this.state.pressing(layer) && !this.state.pressedOutside(layer);
    }
    

    GDInstruction withPointerSelection(String name) {
        this.pointerSelection = name;
        return this;
    }
    

    GDInstruction withCollisionOrigin(double x, double y) {
        this.originX = x;
        this.originY = y;
        return this;
    }
    

    GDInstruction withPointerSource() {
        this.pointerSource = true;
        return this;
    }
    

    GDInstruction withPointerFilter() {
        this.pointerFilter = true;
        return this;
    }
    

    GDInstruction withCreatedMarchingField(int width, int height) {
        this.fieldCellWidth = width;
        this.fieldCellHeight = height;
        return this.withNewestInstance();
    }
    

    GDInstruction withNewestStackMember() {
        this.newestStackMember = true;
        return this;
    }
    

    GDInstruction withCreatedOrbitTarget() {
        return this.withNewestInstance();
    }
    

    GDInstruction withNewestInstance() {
        this.createdOrbitTarget = true;
        return this;
    }
    

    GDInstruction withPlatformCollisionSelection() {
        this.platformCollisionSelection = true;
        return this;
    }
    

    GDInstruction withIteratedCollisionTarget() {
        this.iteratedCollisionTarget = true;
        return this;
    }
    

    GDInstruction withCollisionSlot(int slot) {
        this.collisionSlot = slot;
        return this;
    }
    

    static bool tileOverlap(dynamic map, double left, double top, double right, double bottom) {
        final List<int> surfaces = map.tileSurfaces;
        for (int i = 0; i < surfaces.length; i = jint(i + 4)) {
            if (right > (jint(map.getXP() + (surfaces[i] as int))).toDouble() && bottom > (jint(map.getYP() + (surfaces[i + 1] as int))).toDouble() && left < (jint(map.getXP() + (surfaces[i + 2] as int))).toDouble() && top < (jint(map.getYP() + (surfaces[i + 3] as int))).toDouble()) {
                return true;
            }
        }
        return false;
    }
    

    static bool intersectsTiles(dynamic map, dynamic other) {
        final List<int> surfaces = other.tileSurfaces;
        if (identical(surfaces, GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"));
        }
        for (int i = 0; i < surfaces.length; i = jint(i + 4)) {
            if (GDInstruction.tileOverlap(map, (jint(other.getXP() + (surfaces[i] as int))).toDouble(), (jint(other.getYP() + (surfaces[i + 1] as int))).toDouble(), (jint(other.getXP() + (surfaces[i + 2] as int))).toDouble(), (jint(other.getYP() + (surfaces[i + 3] as int))).toDouble())) {
                return true;
            }
        }
        return false;
    }
    

    static bool orbitContact(GDObject surface, GDObject moving, List<double> contact) {
        final double angle = JMath.toRadians((surface.Angle_Method()).toDouble());
        final double cos = JMath.cos(angle);
        final double sin = JMath.sin(angle);
        final double dx = (jint(moving.CenterX() - (surface.CenterX() as int))).toDouble();
        final double dy = (jint(moving.CenterY() - (surface.CenterY() as int))).toDouble();
        final double c = (cos).abs();
        final double s = (sin).abs();
        if (2.0 * (dx).abs() > (moving.width).toDouble() + c * (surface.width).toDouble() + s * (surface.height).toDouble() || 2.0 * (dy).abs() > (moving.height).toDouble() + s * (surface.width).toDouble() + c * (surface.height).toDouble()) {
            return false;
        }
        final double u = dx * cos + dy * sin;
        final double v = dy * cos - dx * sin;
        final double along = ((surface.width).toDouble() + c * (moving.width).toDouble() + s * (moving.height).toDouble()) * 0.5 - (u).abs();
        final double across = ((surface.height).toDouble() + s * (moving.width).toDouble() + c * (moving.height).toDouble()) * 0.5 - (v).abs();
        if (along < 0.0 || across < 0.0) {
            return false;
        }
        if (contact.length == 3) {
            final double sign = JMath.copySign(1.0, (along < across ? u : v));
            contact[0] = sign * ((along < across ? cos : -sin));
            contact[1] = sign * ((along < across ? sin : cos));
            contact[2] = JMath.minDouble(along, across) + 1.0;
        }
        return true;
    }
    

    static bool fieldContact(GDMarchingField field, dynamic body, List<double> displacement) {
        final double left = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft");
        final double right = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight");
        final double top = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop");
        final double bottom = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom");
        double west = 0.0;
        double east = 0.0;
        double north = 0.0;
        double south = 0.0;
        final List<int> bounds = field.hitboxes();
        for (int i = 0; i < bounds.length; i = jint(i + 4)) {
            final int x = bounds[i];
            final int y = bounds[i + 1];
            final int endX = jint(x + (bounds[i + 2] as int));
            final int endY = jint(y + (bounds[i + 3] as int));
            if (right <= (x).toDouble() || left >= (endX).toDouble() || top >= (endY).toDouble() || bottom <= (y).toDouble()) {
                continue;
            }
            if (displacement.length == 0) {
                return true;
            }
            west = JMath.maxDouble(west, right - (x).toDouble());
            east = JMath.maxDouble(east, (endX).toDouble() - left);
            north = JMath.maxDouble(north, bottom - (y).toDouble());
            south = JMath.maxDouble(south, (endY).toDouble() - top);
        }
        if (west == 0.0) {
            return false;
        }
        final double dx = (west < east ? -JMath.ceil(west) : JMath.ceil(east));
        final double dy = (north < south ? -JMath.ceil(north) : JMath.ceil(south));
        displacement[0] = ((dx).abs() < (dy).abs() ? dx : 0.0);
        displacement[1] = ((dx).abs() < (dy).abs() ? 0.0 : dy);
        return true;
    }
    

    static bool intersects(dynamic first, GDGameLayer second) {
        if (identical(first, second) || first.isDestroyed() || second.isDestroyed()) {
            return false;
        }
        if (!identical(first.field, GDMarchingField.EMPTY)) {
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT);
        }
        if (!identical(second.field, GDMarchingField.EMPTY)) {
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT);
        }
        if (first.hasPathBox() && second.hasPathBox()) {
            return first.pathContact(second);
        }
        final GDObject a = first.gdObject;
        final GDObject b = second.gdObject;
        if (b.orbitSurface && a.Angle_Method() == 0) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT);
        }
        if (a.orbitSurface && b.Angle_Method() == 0) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT);
        }
        if (a.Angle_Method() == 0 && b.Angle_Method() == 0 && a.width > 0 && a.height > 0 && b.width > 0 && b.height > 0) {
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
        if (!identical(first.tileSurfaces, GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.intersectsTiles(first, second);
        }
        if (!identical(second.tileSurfaces, GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.intersectsTiles(second, first);
        }
        if (b.width == 0 && b.height == 0 && a.width > 0 && a.height > 0) {
            return second.getCollidableInferface().isCollision(second, first);
        }
        return first.getCollidableInferface().isCollision(first, second);
    }
    

    static void restrictLinkSource(ArrayList layers, GDGameLayer source) {
        if (layers.contains(source)) {
            layers.clear();
            layers.add(source);
        }
    }
    

    bool followRectangleBorder(dynamic picked) {
        this.collect(this.p(1), this.selection);
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, (picked[0] as dynamic));
        }
        final ArrayList centers = ArrayList();
        this.collect(this.p(3), centers);
        final bool chooseCorner = (this.type == "RectangleMovement::MoveToNearestCorner");
        for (GDGameLayer moving in jiterate<GDGameLayer>(this.selection)) {
            if (moving.isDestroyed() || identical(moving.rectanglePath, GDRectanglePath.EMPTY)) {
                continue;
            }
            int selectedCenter = -1;
            double distance = Double.POSITIVE_INFINITY;
            for (int i = 0; i < centers.size(); i++) {
                final GDGameLayer center = centers.get(i);
                if (identical(moving, center) || center.isDestroyed()) {
                    continue;
                }
                if (moving.linkedGDGameLayerList.contains(center)) {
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
            if (!moving.linkedGDGameLayerList.contains(center)) {
                GDInstruction.link(moving, center);
                this.variables.set(moving.gdObject, "__RectangleMovement.Linked", true);
                this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance);
            }
            final GDRectanglePath path = moving.rectanglePath;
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
    

    GDInstruction withUnlinkOnDelete() {
        this.unlinkOnDelete = true;
        return this;
    }
    

    static void unlinkAll(dynamic owner) {
        final BasicArrayList links = owner.linkedGDGameLayerList;
        for (int n = jint(links.size() - 1); n >= 0; n--) {
            final GDGameLayer partner = jJavaCast<GDGameLayer>(links.get(n));
            partner.linkedGDGameLayerList.remove(owner);
        }
        links.clear();
    }
    

    static void link(GDGameLayer first, dynamic second) {
        if (identical(first, second) || first.isDestroyed() || second.isDestroyed()) {
            return;
        }
        if (!first.linkedGDGameLayerList.contains(second)) {
            first.linkedGDGameLayerList.add(second);
        }
        if (!second.linkedGDGameLayerList.contains(first)) {
            second.linkedGDGameLayerList.add(first);
        }
    }
    

    static int bombCoordinate(int position) {
        return jint(jint(JMath.round((position).toDouble() / (GDInstruction.BOMB_CELL).toDouble())) * GDInstruction.BOMB_CELL);
    }
    

    bool canPutBomb(dynamic player) {
        final String settings = "__behavior." + jstr(this.p(1)) + ".";
        final int capacity = JMath.toInt32(this.numericVariable(player.gdObject, jstr(settings) + "BombCapacity"));
        final int id = JMath.toInt32(this.numericVariable(player.gdObject, jstr(settings) + "Id"));
        final int x = GDInstruction.bombCoordinate(player.gdObject.X());
        final int y = GDInstruction.bombCoordinate(player.gdObject.Y());
        this.collectScene(this.p(2), this.state.bombCandidates);
        int owned = 0;
        for (GDGameLayer bomb in jiterate<GDGameLayer>(this.state.bombCandidates)) {
            if (bomb.isDestroyed()) {
                continue;
            }
            if (bomb.gdObject.X() == x && bomb.gdObject.Y() == y) {
                return false;
            }
            if (this.numericVariable(bomb.gdObject, "__behavior." + jstr(this.p(3)) + ".PlayerId") == (id).toDouble()) {
                owned = jint(owned + 1);
            }
        }
        return owned < capacity;
    }
    

    void putBomb(dynamic player) {
        final dynamic factory = this.namedObjects.get(this.p(2));
        if (factory == null || !this.canPutBomb(player)) {
            return;
        }
        final String settings = "__behavior." + jstr(this.p(1)) + ".";
        final int id = JMath.toInt32(this.numericVariable(player.gdObject, jstr(settings) + "Id"));
        final int range = JMath.toInt32(this.numericVariable(player.gdObject, jstr(settings) + "BombRange"));
        final int x = GDInstruction.bombCoordinate(player.gdObject.X());
        final int y = GDInstruction.bombCoordinate(player.gdObject.Y());
        final GDGameLayer bomb = factory.create(this.state, x, y, "");
        final String behavior = "__behavior." + jstr(this.p(3)) + ".";
        this.variables.set(bomb.gdObject, jstr(behavior) + "PlayerId", id);
        this.variables.set(bomb.gdObject, jstr(this.p(3)) + "::PlayerId", id);
        this.variables.set(bomb.gdObject, jstr(behavior) + "ExplosionRange", range);
        this.variables.set(bomb.gdObject, "IsOverlaping." + jstr(id), true);
        this.state.resetObjectTimer(bomb, "Detonator");
        bomb.gdObject.zOrder = jint(bomb.gdObject.placementDepthBase + y + GDInstruction.BOMB_DEPTH);
        bomb.moveDXYZ(0, 0, jint(bomb.gdObject.zOrder - (bomb.getZP() as int)));
        this.state.updateDepth(bomb);
    }
    

    void bombContact(dynamic player, bool allow) {
        final String key = "IsOverlaping." + jstr(JMath.toInt32(this.numericVariable(player.gdObject, "__behavior." + jstr(this.p(1)) + ".Id")));
        this.collectScene(this.p(2), this.state.bombCandidates);
        for (GDGameLayer bomb in jiterate<GDGameLayer>(this.state.bombCandidates)) {
            if (bomb.isDestroyed()) {
                continue;
            }
            final bool touching = GDInstruction.intersects(player, bomb);
            if (allow) {
                if (touching) {
                    this.variables.set(bomb.gdObject, key, true);
                }
                continue;
            }
            if (JBox.equals(true, this.variables.get(bomb.gdObject, key))) {
                final double distance = JMath.hypot((jint(player.gdObject.CenterX() - (bomb.gdObject.CenterX() as int))).toDouble(), (jint(player.gdObject.CenterY() - (bomb.gdObject.CenterY() as int))).toDouble());
                if (distance <= (GDInstruction.BOMB_CLEARANCE).toDouble()) {
                    continue;
                }
                this.variables.set(bomb.gdObject, key, false);
            }
            if (touching) {
                this.state.topDown.separate(player, bomb);
            }
        }
    }
    

    bool calculateGridNeighbors() {
        this.collect(this.p(1), this.selection);
        final ArrayList neighbors = ArrayList();
        this.collect(this.p(2), neighbors);
        for (GDGameLayer cell in jiterate<GDGameLayer>(this.selection)) {
            if (cell.isDestroyed()) {
                continue;
            }
            final GDObject tile = cell.gdObject;
            final int centerX = tile.CenterX();
            final int centerY = tile.CenterY();
            int count = 0;
            for (int row = -1; row <= 1; row++) {
                for (int column = -1; column <= 1; column++) {
                    final int x = jint(centerX + column * (tile.width as int));
                    final int y = jint(centerY + row * (tile.width as int));
                    for (GDGameLayer neighbor in jiterate<GDGameLayer>(neighbors)) {
                        if (identical(neighbor, cell) || neighbor.isDestroyed()) {
                            continue;
                        }
                        if (this.linkPoint(neighbor, (x).toDouble() + this.originX * (neighbor.gdObject.scaleX).abs(), (y).toDouble() + this.originY * (neighbor.gdObject.scaleY).abs())) {
                            count = jint(count + 1);
                            break;
                        }
                    }
                }
            }
            this.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, count);
        }
        return true;
    }
    

    bool linkHexagonalNeighbors(dynamic picked) {
        this.collect(this.p(1), this.selection);
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, (picked[0] as dynamic));
        }
        final ArrayList neighbors = ArrayList();
        this.collect(this.p(2), neighbors);
        final double width = this.n(3);
        final double row = this.n(4) * 0.75;
        for (GDGameLayer source in jiterate<GDGameLayer>(this.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            for (GDGameLayer neighbor in jiterate<GDGameLayer>(neighbors)) {
                if (identical(neighbor, source) || neighbor.isDestroyed()) {
                    continue;
                }
                final double x = (source.gdObject.X()).toDouble() + this.originX * (neighbor.gdObject.scaleX).abs();
                final double y = (source.gdObject.Y()).toDouble() + this.originY * (neighbor.gdObject.scaleY).abs();
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }
    

    bool linkPoint(GDGameLayer neighbor, double x, double y) {
        return this.state.platforms.contains(neighbor, jint(JMath.round(x)), jint(JMath.round(y)));
    }
    

    bool canReach(dynamic picked) {
        final GDInstanceSelection result = this.state.picks(this.resultNode);
        result.reset();
        this.collectScene(this.p(1), this.selection);
        for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
            result.consider(candidate);
        }
        this.collect(this.p(1), this.selection);
        final IdentityHashMap remaining = IdentityHashMap();
        for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
            if (!candidate.isDestroyed()) {
                remaining.put(candidate, true);
            }
        }
        final ArrayList queue = ArrayList();
        this.collect(this.p(2), queue);
        int head = 0;
        int distance = 0;
        bool found = false;
        while (head < queue.size()) {
            final int end = queue.size();
            while (head < end) {
                final GDGameLayer source = queue.get(jold(head, head = jint(head + 1)));
                if (source.isDestroyed()) {
                    continue;
                }
                if (distance == 0) {
                    this.variables.set(source.gdObject, "__linkTools.weightSum", 0);
                }
                final BasicArrayList links = source.linkedGDGameLayerList;
                for (int i = 0; i < links.size(); i++) {
                    final GDGameLayer adjacent = jJavaCast<GDGameLayer>(links.get(i));
                    if (remaining.remove(adjacent) == null) {
                        continue;
                    }
                    result.include(adjacent);
                    this.variables.set(adjacent.gdObject, "__linkTools.weightSum", jint(distance + 1));
                    queue.add(adjacent);
                    if (!found) {
                        this.pick(picked, adjacent);
                    }
                    found = true;
                }
            }
            distance = jint(distance + 1);
        }
        return this.inverted != found;
    }
    

    GDInstruction withCollisionPair(int output, bool moving) {
        this.resultNode = output;
        this.pairSelection = true;
        this.movingPair = moving;
        return this;
    }
    

    bool selectPhysicsPairs() {
        final GDInstanceSelection matches = this.state.picks(this.resultNode);
        matches.reset();
        final ArrayList targets = ArrayList();
        this.collect(this.p(2), targets);
        final bool started = (this.type == "Physics2::CollisionStarted");
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            matches.consider(layer);
        }
        if (!this.inverted) {
            for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
                matches.consider(target);
            }
        }
        bool found = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            bool hit = false;
            for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
                if (!identical(layer, target) && !target.isDestroyed() && this.state.physics().touching(layer, target, started)) {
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
    

    bool selectPair() {
        final GDInstanceSelection matches = this.state.picks(this.resultNode);
        matches.reset();
        final ArrayList targets = ArrayList();
        this.collect(this.p(1), targets);
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.selection)) {
            matches.consider(layer);
        }
        for (GDGameLayer layer in jiterate<GDGameLayer>(targets)) {
            matches.consider(layer);
        }
        bool found = false;
        for (GDGameLayer source in jiterate<GDGameLayer>(this.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            bool blocked = false;
            for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
                if (identical(source, target) || target.isDestroyed()) {
                    continue;
                }
                final GDObject a = source.gdObject;
                final GDObject b = target.gdObject;
                final double x = (a.X()).toDouble() - a.boxOriginX * (a.scaleX).abs();
                final double y = (a.Y()).toDouble() - a.boxOriginY * (a.scaleY).abs();
                final double u = (b.X()).toDouble() - b.boxOriginX * (b.scaleX).abs();
                final double v = (b.Y()).toDouble() - b.boxOriginY * (b.scaleY).abs();
                if (x + (a.width).toDouble() <= u || x >= u + (b.width).toDouble() || y + (a.height).toDouble() <= v || y >= v + (b.height).toDouble()) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if (this.pairFrame == this.state.frameIndex() && this.previousPairX == a.X() && this.previousPairY == a.Y()) {
                        throw JException('IllegalStateException', "Collision loop did not move " + jfieldstr(() => a.name));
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
    

    void saveActionPair(GDGameLayer source, GDGameLayer target) {
        this.collisionContext[0] = source;
        this.collisionContext[1] = target;
        this.pick(this.collisionContext, source);
        final int targetIndex = jint(this.collisionActionOffset + this.collisionSlot);
        if (this.collisionSlot >= 0 && targetIndex < this.collisionContext.length) {
            this.collisionContext[targetIndex] = target;
        }
    }
    

    bool filteredContact(GDGameLayer source, GDGameLayer target) {
        final GDObject a = source.gdObject;
        final GDObject b = target.gdObject;
        if (this.parameters.length > 4 && a.Angle_Method() == 0 && b.Angle_Method() == 0) {
            final int tolerance = (("yes" == this.p(4)) ? 1 : 0);
            return jint(a.X() + (a.width as int)) >= jint(b.X() + tolerance) && jint(b.X() + (b.width as int)) >= jint(a.X() + tolerance) && jint(a.Y() + (a.height as int)) >= jint(b.Y() + tolerance) && jint(b.Y() + (b.height as int)) >= jint(a.Y() + tolerance);
        }
        return GDInstruction.intersects(source, target);
    }
    

    bool collisionSelection(dynamic picked) {
        final ArrayList targets = ArrayList();
        this.collect(this.p(1), targets);
        final bool filter = (this.type == "CollisionNP");
        final GDInstanceSelection selection = this.state.picks(this.resultNode);
        if (filter) {
            selection.reset();
        }
        bool matched = false;
        for (GDGameLayer source in jiterate<GDGameLayer>(this.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            bool overlap = false;
            for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
                if (identical(source, target) || target.isDestroyed()) {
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
    

    bool colliding(dynamic picked) {
        final ArrayList candidates = ArrayList();
        this.collect(this.p(1), candidates);
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < picked.length) {
            final GDGameLayer iteration = picked[this.collisionSlot]!;
            if (!candidates.contains(iteration)) {
                return this.inverted;
            }
            candidates.clear();
            candidates.add(iteration);
        }
        if (this.targetCollision >= 0) {
            final GDInstanceSelection hits = this.state.picks(this.targetCollision);
            hits.reset();
            bool found = false;
            for (GDGameLayer second in jiterate<GDGameLayer>(candidates)) {
                hits.consider(second);
                if (second.isDestroyed()) {
                    continue;
                }
                bool contact = false;
                for (GDGameLayer first in jiterate<GDGameLayer>(this.selection)) {
                    if (!identical(first, second) && !first.isDestroyed() && this.filteredContact(first, second)) {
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
        for (GDGameLayer first in jiterate<GDGameLayer>(this.selection)) {
            if (first.isDestroyed()) {
                continue;
            }
            for (GDGameLayer second in jiterate<GDGameLayer>(candidates)) {
                if (identical(first, second) || second.isDestroyed()) {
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
    

    void dragCamera() {
        if (this.state.startedTouches() > 0 && !this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = this.state.startedId(0);
            this.previousPointerX = this.state.touchCoordinate(this.cameraPointer, true);
            this.previousPointerY = this.state.touchCoordinate(this.cameraPointer, false);
        }
        if (!this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = -1;
            return;
        }
        final String name = this.s(2);
        final String direction = this.s(3);
        final int x = this.state.touchCoordinate(this.cameraPointer, true);
        final int y = this.state.touchCoordinate(this.cameraPointer, false);
        final int dx = ((direction == "vertical") ? 0 : jint(this.previousPointerX - x));
        final int dy = ((direction == "horizontal") ? 0 : jint(this.previousPointerY - y));
        this.previousPointerX = x;
        this.previousPointerY = y;
        if (this.roomView) {
            final double zoom = this.state.cameraZoom(name);
            this.state.centerWorldView(name, jint(this.state.cameraLeft(name) + jint(JMath.round((dx).toDouble() / zoom))), jint(this.state.cameraTop(name) + jint(JMath.round((dy).toDouble() / zoom))));
            return;
        }
        this.setCameraOrigin(name, jint(this.state.cameraLeft(name) + dx), jint(this.state.cameraTop(name) + dy));
    }
    

    GDInstruction withDistanceTargets(int output) {
        this.distanceTargets = true;
        this.resultNode = output;
        return this;
    }
    

    bool selectDistanceTargets() {
        final GDInstanceSelection result = this.state.picks(this.resultNode);
        result.reset();
        this.collect(this.p(1), this.selection);
        final dynamic nearest = this.state.nearestByNode.get(this.nearestNode);
        bool matched = false;
        for (this.selected = 0; this.selected < this.selection.size(); this.selected = jint(this.selected + 1)) {
            final GDGameLayer target = this.selection.get(this.selected);
            result.consider(target);
            if (nearest == null || identical(nearest, target) || nearest.isDestroyed() || target.isDestroyed()) {
                continue;
            }
            final double dx = (jint(target.gdObject.CenterX() - (nearest.gdObject.CenterX() as int))).toDouble();
            final double dy = (jint(target.gdObject.CenterY() - (nearest.gdObject.CenterY() as int))).toDouble();
            if (this.inverted != (JMath.hypot(dx, dy) < this.n(2))) {
                result.include(target);
                matched = true;
            }
        }
        return matched;
    }
    

    GDInstruction withNearestNode(int node) {
        this.nearestNode = node;
        return this;
    }
    

    GDInstruction withObjectSlot(int slot) {
        this.objectSlot = slot;
        return this;
    }
    

    void pick(dynamic picked, dynamic layer) {
        if (this.objectSlot >= 0 && this.objectSlot < picked.length) {
            picked[this.objectSlot] = layer;
        }
    }
    

    bool objects(String name, int index, dynamic picked) {
        final bool sceneIndex = index >= 0 && (name == this.pointerSelection) && !name.isEmpty;
        if ((this.arguments.get(name) is GDGameLayer)) {
            this.selection.add(jJavaCast<GDGameLayer>(this.arguments.get(name)));
        } else if (sceneIndex) {
            this.collectScene(name, this.selection);
        } else {
            this.collect(name, this.selection);
        }
        if (((this.type == "VarObjet") && this.p(3).contains(".Variable(") && !this.p(3).startsWith(jstr(name) + ".")) || this.platformCollisionSelection || (this.type == "Raycast") || (this.type == "RaycastToPosition") || (this.type == "CollisionPoint") || (this.type == "PickRandomInstance") || (this.type == "AjoutHasard") || this.type.startsWith("ObjectStack::Contains") || (this.type == "ObjectStack::HasOnTop")) {
        } else if (this.objectSlot >= 0 && this.objectSlot < picked.length) {
            final dynamic layer = picked[this.objectSlot];
            if (layer != null && this.instanceFilters.length > 0 && (name == layer.gdObject.name) && !this.selection.contains(layer)) {
                return false;
            }
            if (layer != null && ((name == layer.gdObject.name) || this.selection.contains(layer))) {
                this.selection.clear();
                this.selection.add(layer);
            }
        } else {
            for (GDGameLayer layer in jiterate<GDGameLayer>(picked)) {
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
                final dynamic layer = this.selection.get(index);
                this.selection.clear();
                if (!sceneIndex || this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                    this.selection.add(layer);
                    if (sceneIndex) {
                        for (int node in jiterate<int>(this.instanceFilters)) {
                            this.state.picks(node).restrict(this.selection);
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            final GDExtensionExpression action = jJavaCast<GDExtensionExpression>(this.behaviorExpressions.get(this.type));
            for (int i = 0; i < this.selection.size(); i++) {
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
            final GDInstanceSelection matches = this.state.picks(this.resultNode);
            matches.reset();
            if ((this.type == "PickRandomInstance") || (this.type == "AjoutHasard")) {
                final bool chosen = matches.choose(this.selection, this.state.instanceRandom);
                if (chosen && !this.inverted) {
                    matches.restrict(this.selection);
                    this.pick(picked, this.selection.get(0));
                }
                return this.inverted != chosen;
            }
            if ((this.type == "EstTourne")) {
                final ArrayList targets = ArrayList();
                this.collect(this.p(1), targets);
                return matches.facing(this.selection, targets, this.n(2), this.inverted);
            }
            bool found = false;
            for (this.selected = 0; this.selected < this.selection.size(); this.selected = jint(this.selected + 1)) {
                final dynamic layer = this.selection.get(this.selected);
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
            }
            return found;
        }
        if ((this.type == "PickNearest")) {
            this.state.nearestByNode.remove(this.nearestNode);
            if (this.selection.isEmpty()) {
                return false;
            }
            final double x = this.n(1);
            final double y = this.n(2);
            GDGameLayer nearest = this.selection.get(0);
            double best = JMath.hypot((nearest.gdObject.CenterX()).toDouble() - x, (nearest.gdObject.CenterY()).toDouble() - y);
            for (GDGameLayer candidate in jiterate<GDGameLayer>(this.selection)) {
                final double distance = JMath.hypot((candidate.gdObject.CenterX()).toDouble() - x, (candidate.gdObject.CenterY()).toDouble() - y);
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
        if ((this.type == "PickedInstancesCount")) {
            return this.inverted != this.matches((this.pickedCount(name, this.selection)).toDouble(), 1);
        }
        final bool action = (this.type.startsWith("LevelSelector::LevelSelector::") && !this.type.endsWith("::IsAnyLevelChosen")) || !identical(this.orbitDefaults, GDInstruction.NO_ORBIT) || (this.type == "ObjectStack::ObjectStack::AddOnTop") || (this.type == "ObjectStack::ObjectStack::Remove") || (this.type == "ObjectStack::ObjectStack::Clear") || this.type.startsWith("Recolorizer::") || (this.type == "PlayingCard::PlayingCard::SetCardId") || (this.type == "GamepadTester::GamepadTester::SetPlayerId") || (this.type == "CancellableDraggable::CancellableDraggable::CancelLastDragging") || (this.type == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || (this.type == "Sticker::Sticker::Unstick") || (this.type == "ObjectStack::ObjectStack::MoveInto") || (this.type == "ObjectStack::ObjectStack::Shuffle") || (this.type == "ThreeDFlip::ThreeDFlip::Flip") || (this.type == "Territory::Territory::Initialize") || (this.type == "PathPainter::PathPainter::Abort") || (this.type == "PathPainter::PathPainter::Reset") || (this.type == "PathPainter::PathPainter::DrawPathOnField") || (this.type == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (this.type.startsWith("Turret::Turret::") && !(this.type == "Turret::Turret::IsMoving")) || (this.type == "ThreeDFlip::ThreeDFlip::FlipToSecond") || (this.type.startsWith("Flash::Flash") && !this.type.endsWith("::IsFlashing")) || (this.type == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || this.type.startsWith("VideoAction::") || (this.type == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || (this.type == "ObjectSpawner::ObjectSpawner::SpawnObject") || (this.type.startsWith("MarchingSquares::MarchingSquaresBehavior::") && !this.type.endsWith("::ContainsPoint") && !this.type.endsWith("::CheckFieldValue") && !this.type.endsWith("::CheckFillOutside")) || this.type.startsWith("PrimitiveDrawing::") || (this.type.startsWith("Physics2::Add") && this.type.contains("Joint")) || (this.type == "Physics2::SetFixedRotation") || (this.type == "Physics2::SetDynamic") || (this.type == "Physics2::ApplyImpulse") || (this.type == "Physics2::ApplyForceTowardPosition") || (this.type == "Physics2::SetStatic") || (this.type == "Physics2::LinearVelocityX") || (this.type == "Physics2::LinearVelocityY") || (this.type == "Physics2::LinearVelocityAngle") || (this.type == "Physics2::LinearDamping") || (this.type == "Physics2::ApplyForce") || (this.type == "Physics2::ApplyImpulseTowardPosition") || (this.type == "Physics2::ApplyPolarImpulse") || (this.type == "Physics2::ApplyPolarForce") || (this.type == "Physics2::ApplyTorque") || (this.type == "ModVarObjet") || (this.type == "OpacityCapability::OpacityBehavior::SetValue") || (this.type == "Player::PlayerBehavior::PutBomb") || (this.type == "Player::PlayerBehavior::AllowToWalkOnBomb") || (this.type == "Player::PlayerBehavior::SeparateFromBomb") || (this.type == "PauseObjectTimer") || (this.type == "UnPauseObjectTimer") || (this.type == "RemoveObjectTimer") || (this.type == "Delete") || (this.type == "ResetObjectTimer") || (this.type == "SetNumberObjectVariable") || (this.type == "Tween::TweenBehavior::AddObjectPositionTween2") || (this.type == "Tween::TweenBehavior::AddObjectOpacityTween2") || (this.type == "Tween::AddObjectOpacityTween") || (this.type == "Tween::AddObjectScaleTween") || (this.type == "Tween::AddObjectAngleTween") || (this.type == "Tween::AddObjectPositionTween") || (this.type == "Tween::AddObjectPositionXTween") || (this.type == "Tween::AddObjectPositionYTween") || (this.type == "Tween::TweenBehavior::AddObjectPositionXTween2") || (this.type == "Tween::TweenBehavior::AddObjectPositionYTween2") || (this.type == "Tween::TweenBehavior::AddObjectScaleTween2") || (this.type == "SetCenter") || (this.type == "SetCenterX") || (this.type == "SetCenterY") || (this.type == "FlippableCapability::FlippableBehavior::FlipY") || (this.type == "FlippableCapability::FlippableBehavior::FlipX") || (this.type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || (this.type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || (this.type == "ActivateBehavior") || this.type.startsWith("TopDownMovementBehavior::Simulate") || (this.type == "AdvancedJump::HorizontalDash::SimulateDashKey") || (this.type == "AdvancedJump::DiveDash::SimulateDiveKey") || this.type.startsWith("HedgehogPlatformer::HedgehogCharacter::Simulate") || (this.type == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || (this.type == "PlatformBehavior::SimulateLeftKey") || (this.type == "PlatformBehavior::SimulateRightKey") || (this.type == "PlatformBehavior::SimulateJumpKey") || (this.type == "PlatformBehavior::SimulateUpKey") || (this.type == "PlatformBehavior::SimulateDownKey") || (this.type == "PlatformBehavior::SimulateLadderKey") || (this.type == "TextContainerCapability::TextContainerBehavior::SetValue") || (this.type == "TextInput::TextInputObject::SetText") || (this.type == "TextInput::TextInputObject::Focus") || (this.type == "TextObject::String") || (this.type == "EnableEffect") || (this.type == "SetEffectStringParameter") || (this.type == "SetEffectDoubleParameter") || (this.type == "SnapToGrid::SnapObjectToVirtualGrid") || (this.type == "SetStringObjectVariable") || (this.type == "SetBooleanObjectVariable") || (this.type == "SetObjectVariableAsBoolean") || (this.type == "Sticker::Sticker::Stick") || (this.type == "ToggleObjectVariableAsBoolean") || (this.type == "PushStringToObjectVariable") || (this.type == "PushNumberToObjectVariable") || (this.type == "ObjectVariableRemoveAt") || (this.type == "PlatformBehavior::SetCanJump") || (this.type == "PlatformBehavior::JumpSpeed") || (this.type == "PlatformBehavior::SimulateControl") || (this.type == "PlatformBehavior::JumpSustainTime") || (this.type == "PlatformBehavior::Gravity") || (this.type == "PlatformBehavior::MaxFallingSpeed") || (this.type == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || (this.type == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || (this.type == "SetX") || (this.type == "SetY") || (this.type == "Show") || (this.type == "Hide") || (this.type == "BehaviorRemapper::RemapForPlatformer::SetCustom") || (this.type == "PauseAnimation") || (this.type == "PlayAnimation") || (this.type == "AnimatableCapability::AnimatableBehavior::PauseAnimation") || (this.type == "AnimatableCapability::AnimatableBehavior::PlayAnimation") || (this.type == "BBText::SetWrappingWidth") || (this.type == "BBText::SetColor") || (this.type == "TextObject::Text::SetFontSize") || (this.type == "TextObject::Scale") || (this.type == "TextObject::WrappingWidth") || (this.type == "ResourceBar::ResourceBar::SetValue") || (this.type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || (this.type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || (this.type == "Tween::StopTween") || (this.type == "Tween::TweenBehavior::AddObjectVariableTween3") || (this.type == "Tween::TweenBehavior::AddObjectOpacityTween3") || (this.type.startsWith("AbilityBar::AbilityBar::") && !this.type.endsWith("::WasTriggered")) || (this.type == "ScoreCounter::ScoreCounter::SetScore") || (this.type == "PanelSpriteButton::PanelSpriteButton::SetLabelText") || (this.type == "PanelSpriteButton::PanelSpriteButton::SetOpacity") || (this.type == "PanelSpriteButton::PanelSpriteButton::Activate") || (this.type == "TopDownMovementBehavior::MaxSpeed") || (this.type == "TopDownMovementBehavior::Deceleration") || this.type.startsWith("TileMap::Set") || (this.type == "TopDownMovementBehavior::IgnoreDefaultControls") || (this.type == "ChangeLayer") || (this.type == "ChangeScaleWidth") || (this.type == "ChangeScaleHeight") || (this.type == "SetXY") || (this.type == "MettreXY") || (this.type == "MettreX") || (this.type == "MettreY") || (this.type == "Health::Health::Hit") || (this.type == "Health::Health::SetHealth") || (this.type == "MagneticEffect::MagneticEffect::Attraction") || (this.type == "MagneticEffect::MagneticEffect::StopAttraction") || (this.type.startsWith("RectangleMovement::RectangleMovement::") && !this.type.contains("::Is")) || (this.type == "CurvedMovement::SpeedPathMovement::SetPath") || (this.type == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || (this.type == "CurvedMovement::SpeedPathMovement::AccelarateAt") || (this.type == "AddForceVers") || (this.type == "AddForceTowardObject") || (this.type == "PutAroundPosition") || (this.type == "PutAroundObject") || (this.type == "AddForceAL") || (this.type == "AddForceXY") || (this.type == "ChangeScale") || (this.type == "ChangePlan") || (this.type == "SetZOrder") || (this.type == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || (this.type == "SpineObject::SpineObject::SetAnimation") || (this.type == "ChangeAnimationSpeedScale") || (this.type == "PlatformBehavior::MaxSpeed") || (this.type == "FlipX") || (this.type == "AnimatableCapability::AnimatableBehavior::SetName") || this.type.startsWith("Bounce::Bounce::BounceOff") || (this.type == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (this.type == "DraggablePhysics::DraggablePhysics::SetMaxForce") || (this.type == "DraggablePhysics::DraggablePhysics::SetMouseButton") || (this.type == "DraggablePhysics::DraggablePhysics::SetFrequency") || (this.type == "DraggablePhysics::DraggablePhysics::SetDamping") || (this.type == "DraggablePhysics::DraggablePhysics::ReleaseDrag") || (this.type == "PanelSpriteSlider::PanelSpriteSlider::SetValue") || (this.type == "PanelSpriteSlider::PanelSpriteSlider::Activate") || (this.type == "ScalableCapability::ScalableBehavior::SetX") || (this.type == "ScalableCapability::ScalableBehavior::SetY") || (this.type == "ResizableCapability::ResizableBehavior::SetWidth") || (this.type == "ResizableCapability::ResizableBehavior::SetHeight") || (this.type == "FaceForward::FaceForward::SetRotationSpeed") || (this.type == "Checkbox::Checkbox::SetChecked") || (this.type == "DraggableSliderControl::DraggableSliderControl::SetValue") || (this.type == "DraggableSliderControl::DraggableSliderControl::SetValueMax") || (this.type == "BitmapText::SetTint") || (this.type == "BitmapText::BitmapTextObject::SetText") || (this.type == "BitmapText::BitmapTextObject::SetOpacity") || (this.type == "ScalableCapability::ScalableBehavior::SetValue") || (this.type == "ChangeColor") || (this.type == "Opacity") || (this.type == "Rotate") || (this.type == "RotateTowardPosition") || (this.type == "TourneVersPos") || (this.type == "TourneVers") || (this.type == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || (this.type == "RotateTowardAngle") || (this.type == "TiledUnitsBar::TiledUnitsBar::SetValue") || (this.type == "TiledSpriteObject::Width") || (this.type == "TiledSpriteObject::SetOpacity") || (this.type == "TiledSpriteObject::XOffset") || (this.type == "TiledSpriteObject::YOffset") || (this.type == "SeparateFromObjects") || (this.type == "AddForceTowardPosition") || (this.type == "PathfindingBehavior::MaxSpeed") || (this.type == "PathfindingBehavior::SetDestination") || (this.type == "NavMeshPathfinding::MoveTo") || (this.type == "CharacterMovement::ChooseAnimationDirection") || (this.type == "DrawPathfinding::DrawPathfinding::DrawPathfinding") || (this.type == "SetAngle") || (this.type == "ChangeDirection") || (this.type == "Arreter") || (this.type == "ClearForces") || (this.type == "ChangeSprite") || (this.type == "ChangeAnimation") || (this.type == "SetAnimationName") || (this.type == "AnimatableCapability::AnimatableBehavior::SetIndex");
        final int end = this.selection.size();
        for (this.selected = 0; this.selected < end; this.selected = jint(this.selected + 1)) {
            final dynamic layer = this.selection.get(this.selected);
            if (action) {
                if (!this.buttonFilter.isEmpty && this.buttonInverted == this.buttonMatches(layer, this.buttonFilter)) {
                    continue;
                }
                if (this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject) && this.matchesCaptions(layer)) {
                    this.change(layer);
                }
            } else if (this.pointerFilter && !this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                continue;
            } else if (this.inverted != this.test(layer)) {
                this.pick(picked, layer);
                return true;
            }
        }
        return action;
    }
    

    bool test(GDGameLayer layer) {
        if (("GamepadTester::GamepadTester::PlayerId" == this.type)) {
            return layer.gamepadTester.length > 0 && this.matches((layer.gamepadTester[0]!.player).toDouble(), 1);
        }
        if (("ResizableCapability::ResizableBehavior::Width" == this.type)) {
            return this.matches(((identical(layer.strokeSurface, GDStrokeSurface.EMPTY) ? layer.gdObject.width : layer.strokeSurface.width())).toDouble(), 2);
        }
        if (("ResizableCapability::ResizableBehavior::Height" == this.type)) {
            return this.matches(((identical(layer.strokeSurface, GDStrokeSurface.EMPTY) ? layer.gdObject.height : layer.strokeSurface.height())).toDouble(), 2);
        }
        if (this.type.startsWith("PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false;
            }
            final GDFieldPath path = this.state.fieldPaths.get(layer);
            final double x = this.number("CursorX()");
            final double y = this.number("CursorY()");
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y);
            }
            if (this.type.endsWith("::HasIntersectionWithBall")) {
                final ArrayList fields = ArrayList();
                this.collect(this.p(2), fields);
                for (GDGameLayer field in jiterate<GDGameLayer>(fields)) {
                    if (!field.isDestroyed() && path.intersects(field.field, x, y)) {
                        return true;
                    }
                }
                return false;
            }
            return path.condition(this.type);
        }
        final GDObject anyType = layer.gdObject;
        if (this.type.startsWith("PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, this.type, this.p(1), this.p(2));
        }
        if (("ObjectStack::ObjectStack::CheckHeight" == this.type)) {
            return (this.state.stack(layer).size()).toDouble() == this.n(2);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == this.type)) {
            return layer.field.contains(this.n(2), this.n(3));
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == this.type)) {
            return layer.field.valueAt(this.n(2), this.n(3)) > this.n(4);
        }
        if (("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == this.type)) {
            return layer.field.fillOutside() == this.copySetting(2);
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
        if ((this.type.startsWith("ButtonStates::ButtonFSM::") || this.type.startsWith("PanelSpriteButton::PanelSpriteButton::")) && (this.type.endsWith("::IsIdle") || this.type.endsWith("::IsClicked") || this.type.endsWith("::IsPressed") || this.type.endsWith("::IsPressedOutside") || this.type.endsWith("::IsHovered"))) {
            final String buttonBehavior = (this.type.startsWith("PanelSpriteButton::") ? "ButtonFSM" : this.p(1));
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
            return this.matches((this.state.stack(layer).size()).toDouble(), 2);
        }
        if (("ObjectStack::ObjectStack::IsEmpty" == this.type)) {
            return this.state.stack(layer).isEmpty();
        }
        if (("ObjectStack::Contains" == this.type) || ("ObjectStack::ContainsAt" == this.type) || ("ObjectStack::HasOnTop" == this.type) || ("ObjectStack::ContainsBetween" == this.type)) {
            final ArrayList owners = ArrayList();
            this.collect(this.p(1), owners);
            for (GDGameLayer candidate in jiterate<GDGameLayer>(this.context)) {
                if (candidate != null && owners.contains(candidate)) {
                    owners.clear();
                    owners.add(candidate);
                    break;
                }
            }
            final bool interval = (this.type == "ObjectStack::ContainsBetween");
            final bool at = (this.type == "ObjectStack::ContainsAt");
            final int low = (interval || at ? JMath.toInt32(this.n(4)) : 0);
            final int high = (interval ? JMath.toInt32(this.n(5)) : (at ? low : Integer.MAX_VALUE));
            for (GDGameLayer owner in jiterate<GDGameLayer>(owners)) {
                final ArrayList stack = this.state.stack(owner);
                final int position = stack.indexOf(layer);
                if (position < 0) {
                    continue;
                }
                if ((this.type == "ObjectStack::HasOnTop")) {
                    if (position == stack.size() - 1) {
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
            final Swipe gesture = this.state.objectSwipe;
            gesture.enabled = true;
            return gesture.endFrame == this.state.frameIndex() && (gesture.end - (gesture.start as int)).toDouble() <= this.swipeSeconds * 1000.0 && gesture.measure("Length") >= this.swipeDistance;
        }
        if (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == this.type) && this.state.hasViewControl(layer)) {
            return this.state.draggingControl(layer);
        }
        if (this.type.startsWith("RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(this.type.substring(jint(JString.lastIndexOf(this.type, 58) + 1)));
        }
        if (this.type.startsWith("Flash::Flash") && this.type.endsWith("::IsFlashing")) {
            final String kind = this.type.substring(7, JString.lastIndexOf(this.type, "::"));
            return this.state.flash(layer, this.p(1), kind, 0.1).running();
        }
        if ((this.type == "CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2);
        }
        if ((this.type == "Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer);
        }
        if (this.behaviorExpressions.containsKey(this.type)) {
            final GDNode node = this.behaviorExpressions.get(this.type);
            final List<Object?> args = List<Object?>.filled(jint(this.parameters.length + 1), null);
            args[1] = layer;
            args[2] = this.p(1);
            final ArrayList others = ArrayList();
            for (int p = 2; p < this.parameters.length; p++) {
                this.collect(this.p(p), others);
                args[p + 1] = (others.isEmpty() ? this.s(p) : others.get(0));
            }
            node.processExtensionParams(args, jTagJavaArray('INT', List<int>.filled(args.length, 0)), jTagJavaArray('LONG', List<int>.filled(args.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(args.length, 0.0)));
            final dynamic result = node.getReturnValue();
            if ((result is String) && this.parameters.length >= 4) {
                return GDInstructionOperands.compare(((result).compareTo(this.s(3))).toDouble(), this.p(2), 0.0);
            }
            if ((result is num) && this.parameters.length >= 4 && (("=" == this.p(2)) || ("!=" == this.p(2)) || this.p(2).startsWith("<") || this.p(2).startsWith(">"))) {
                return this.matches(JBox.doubleValue((result)), 2);
            }
            return JBox.equals(true, result);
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
                return this.matches((anyType.animation).toDouble(), 2);
            case "OpacityCapability::OpacityBehavior::Value":
                return this.matches(anyType.opacity, 2);
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way":
                if (!((anyType is SoftJoystickInterface)) || !this.state.pointerDown()) {
                    return false;
                }
                final SoftJoystickInterface stick = (anyType as SoftJoystickInterface);
                if (!this.state.hasPointer(stick.getId())) {
                    return false;
                }
                final double stickX = stick.StickForceX();
                final double stickY = stick.StickForceY();
                if (JMath.maxDouble((stickX).abs(), (stickY).abs()) < 0.1) {
                    return false;
                }
                if (this.type.endsWith("8Way")) {
                    final String vertical = ((stickY).abs() > 0.4142 * (stickX).abs() ? ((stickY < 0.0 ? "Down" : "Up")) : "");
                    final String horizontal = ((stickX).abs() > 0.4142 * (stickY).abs() ? ((stickX < 0.0 ? "Left" : "Right")) : "");
                    return ((jstr(vertical) + jstr(horizontal)).toLowerCase() == this.s(1).toLowerCase());
                }
                final String pushed = ((stickX).abs() > (stickY).abs() ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")));
                return (pushed.toLowerCase() == this.s(1).toLowerCase());
            case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround":
                return this.state.topDown.movingAround(layer, this.n(2), this.n(3));
            case "TopDownMovementBehavior::IsMoving":
                return this.state.topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0;
            case "Distance":
                final ArrayList distanceTargets = ArrayList();
                this.collect(this.p(1), distanceTargets);
                final double limit = this.n(2);
                for (GDGameLayer otherLayer in jiterate<GDGameLayer>(distanceTargets)) {
                    if (!identical(layer, otherLayer) && !otherLayer.isDestroyed() && JMath.hypot((jint(otherLayer.gdObject.CenterX() - (anyType.CenterX() as int))).toDouble(), (jint(otherLayer.gdObject.CenterY() - (anyType.CenterY() as int))).toDouble()) < limit) {
                        return true;
                    }
                }
                return false;
            case "ZOrder":
            case "Plan":
                return this.matches((jint(anyType.zOrder - (anyType.placementDepthBase as int))).toDouble(), 1);
            case "TileMap::TilemapJsonFile":
                return (layer.tiledScene.file == this.p(1));
            case "TileMap::DisplayMode":
                return (layer.tiledScene.mode == this.s(1));
            case "TileMap::LayerIndex":
                return this.matches((layer.tiledScene.index).toDouble(), 1);
            case "Sprite":
                return this.matches((layer.getIndexedAnimationInterface().getFrame()).toDouble(), 1);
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
                return this.state.physics().firstJointBody(layer, JMath.toInt32(this.n(2)));
            case "PathfindingBehavior::PathFound":
                return this.state.paths.found(layer);
            case "ScalableCapability::ScalableBehavior::X":
                return this.matches(anyType.scaleX, 2);
            case "ScalableCapability::ScalableBehavior::Y":
                return this.matches(anyType.scaleY, 2);
            case "ResizableCapability::ResizableBehavior::Width":
                return this.matches((anyType.width).toDouble(), 2);
            case "ResizableCapability::ResizableBehavior::Height":
                return this.matches((anyType.height).toDouble(), 2);
            case "ScaleWidth":
                return this.matches(anyType.scaleX, 1);
            case "BBText::IsWrappingWidth":
                return this.matches((layer.textStyle().wrap).toDouble(), 1);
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
                    final ArrayList videoControls = ArrayList();
                    this.collect(this.p(1), videoControls);
                    for (GDGameLayer button in jiterate<GDGameLayer>(videoControls)) {
                        if (this.state.clicked(button)) {
                            return anyType.video.toggleRequested(true);
                        }
                    }
                    this.collect(this.p(2), videoControls);
                    for (GDGameLayer control in jiterate<GDGameLayer>(videoControls)) {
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
                return this.matches((anyType.X()).toDouble(), 1);
            case "PosY":
                return this.matches((anyType.Y()).toDouble(), 1);
            case "ObjectVariableChildCount":
                return this.matches((this.variables.count(anyType, this.structurePath(this.p(1)))).toDouble(), 2);
            case "BooleanObjectVariable":
                final String booleanPath = (this.p(1).contains("[") ? this.structurePath(this.p(1)) : this.p(1));
                return (this.variables.has(anyType, booleanPath) && JBox.equals(true, this.variables.get(anyType, booleanPath))) == Boolean.parseBoolean(this.p(2));
            case "ObjectVariableAsBoolean":
                return JBox.equals(true, this.variables.get(anyType, this.p(1))) == Boolean.parseBoolean(this.p(2));
            case "TextInput::TextInputObject::IsInputSubmitted":
                return this.isSubmitted(layer);
            case "TextInput::TextInputObject::Focused":
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus();
            case "CompareObjectText":
            case "TextInput::TextInputObject::Text":
                return GDInstructionOperands.compare((layer.Text_Method().compareTo(this.s(2))).toDouble(), this.p(1), 0.0);
            case "TextContainerCapability::TextContainerBehavior::Value":
                return GDInstructionOperands.compare((layer.Text_Method().compareTo(this.s(3))).toDouble(), this.p(2), 0.0);
            case "VarObjet":
                if (this.p(3).contains(".Variable(") || (this.variables.get(anyType, this.p(1)) is String)) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                }
            continue jcase_55;
            jcase_55:
            case "NumberObjectVariable":
                final dynamic objectNumber = this.variables.get(anyType, this.p(1));
                return this.matches(((objectNumber is num) ? JBox.doubleValue(((objectNumber as num))) : 0.0), 2);
            case "StringObjectVariable":
                final String value = (this.variables.has(anyType, this.p(1)) ? jToString(this.variables.get(anyType, this.p(1))) : "");
                return GDInstructionOperands.compare((value.compareTo(this.s(3))).toDouble(), this.p(2), 0.0);
            case "IsEffectEnabled":
                final String effect = this.s(1);
                return anyType.hasEffect(effect) && !("false" == this.state.effects(layer).get(effect));
            case "Checkbox::Checkbox::IsChecked":
                return layer.control().checked();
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
                return this.matches((anyType.animation).toDouble(), 1);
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
                return anyType.scaleX < 0.0;
            case "FlippableCapability::FlippableBehavior::FlippedY":
                return anyType.scaleY < 0.0;
            case "HasNoForces":
                return this.state.eventForces.speed(layer) == 0.0 && layer.isMovingX() == 0 && layer.isMovingY() == 0;
            case "DraggableBehavior::Dragged":
                return this.state.dragging(layer, this.p(1));
            case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
                return this.state.dragCancelled(layer);
            case "DraggableBehavior::Dropped":
                return this.state.dropped(layer);
            case "Physics2::IsStatic":
                return this.state.physics().stationary(layer);
            case "Physics2::LinearVelocityLength":
                return this.matches(JMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false)), 2);
            case "Physics2::CollisionStarted":
            case "Physics2::Collision":
                final ArrayList colliders = ArrayList();
                this.collect(this.p(2), colliders);
                return this.state.physics().touching(layer, colliders, ("Physics2::CollisionStarted" == this.type));
            case "CollisionPoint":
                return this.state.platforms.contains(layer, jint(JMath.round(this.n(1) + this.originX * (anyType.scaleX).abs())), jint(JMath.round(this.n(2) + this.originY * (anyType.scaleY).abs())));
            case "SpineObject::SpineObject::Animation":
                return GDInstructionOperands.compare(anyType.animationMixingDuration, this.p(1), jfloat(this.n(2)));
            case "AnimatableCapability::AnimatableBehavior::Name":
                return GDInstructionOperands.compare((anyType.getAnimationFromIndex(anyType.animation).compareTo(this.s(3))).toDouble(), this.p(2), 0.0);
            case "AnimationName":
                return (this.s(1) == anyType.getAnimationFromIndex(anyType.animation));
            case "SourisSurObjet":
            case "IsCursorOnObject":
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
            case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                return layer.singleFrameEnded() || layer.hasAnimationEnded();
            case "AnimationEnded":
            case "AnimationEnded2":
                return layer.hasAnimationEnded();
            case "AngleOfDisplacement":
            case "IsTotalForceAngleAround":
                final double vx = (layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()).toDouble();
                final double vy = (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()).toDouble();
                final double angle = (this.state.eventForces.speed(layer) > 0.0 ? this.state.eventForces.angle(layer) : JMath.toDegrees(JMath.atan2(vy, vx)));
                if (("AngleOfDisplacement" == this.type)) {
                    return (this.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))).abs() < this.n(2) / 2.0;
                }
                return GDInstruction.around(angle, this.n(1), this.n(2));
            default:
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1);
        }
    }
    

    static bool around(double angle, double target, double tolerance) {
        return (JMath.IEEEremainder(angle - target, 360.0)).abs() <= tolerance;
    }
    

    int centerPosition(int position, int size, int op) {
        final double center = (position).toDouble() + (size).toDouble() * 0.5;
        final double value = this.n(jint(op + 1));
        switch (this.p(op)) {
            case "+":
                return jint(position + JMath.toInt32(value));
            case "-":
                return jint(position - JMath.toInt32(value));
            case "*":
                return JMath.toInt32((center * value - (size).toDouble() * 0.5));
            case "/":
                return (value == 0.0 ? position : JMath.toInt32((center / value - (size).toDouble() * 0.5)));
            default:
                return JMath.toInt32((value - (size).toDouble() * 0.5));
        }
    }
    

    bool reflect(GDExtensionObjectList factory) {
        this.collect(this.p(5), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        final int surface = this.selection.get(0).getYP();
        this.collect(this.p(2), this.selection);
        for (this.selected = 0; this.selected < this.selection.size(); this.selected = jint(this.selected + 1)) {
            final GDGameLayer source = this.selection.get(this.selected);
            if (source.isDestroyed()) {
                continue;
            }
            if (!this.state.reflections.containsKey(source)) {
                this.state.reflections.put(source, HashMap());
            }
            final HashMap copies = this.state.reflections.get(source);
            final String target = this.p(1);
            final int x = source.getXP();
            final int y = jint(2 * surface - (source.getYP() as int) - (source.gdObject.height as int) + JMath.toInt32(this.n(3)));
            if (!copies.containsKey(target) || copies.get(target).isDestroyed()) {
                copies.put(target, factory.create(this.state, x, y, this.s(7)));
            }
            final GDGameLayer mirror = copies.get(target);
            if (("yes" == this.p(8)) || ("true" == this.p(8))) {
                mirror.setDestroyed(true);
                copies.remove(target);
                continue;
            }
            mirror.setVisible(source.isVisible() && (y).toDouble() >= (source.getYP()).toDouble() + this.n(9));
            mirror.reflect(source, x, y, JMath.toInt32(this.n(4)));
        }
        return true;
    }
    

    void bounce(dynamic layer) {
        final ArrayList obstacles = ArrayList();
        this.collect(this.p(2), obstacles);
        for (GDGameLayer obstacle in jiterate<GDGameLayer>(obstacles)) {
            if (identical(obstacle, layer) || obstacle.isDestroyed()) {
                continue;
            }
            if (!identical(obstacle.field, GDMarchingField.EMPTY)) {
                final List<double> shift = jTagJavaArray('DOUBLE', List<double>.filled(2, 0.0));
                if (!GDInstruction.fieldContact(obstacle.field, layer, shift)) {
                    continue;
                }
                final bool horizontal = shift[0] != 0.0;
                final int sign = (((horizontal ? shift[0] : shift[1])) < 0.0 ? -1 : 1);
                if (horizontal) {
                    final int value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(jint(sign * jint((value).abs())));
                } else {
                    final int value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(jint(sign * jint((value).abs())));
                }
                this.state.eventForces.reflect(layer, horizontal, sign);
                layer.setPosition(jint(layer.getXP() + JMath.toInt32(shift[0])), jint(layer.getYP() + JMath.toInt32(shift[1])), layer.getZP());
                layer.gdObject.forceAngle = layer.linearVelocityAngle();
                layer.updateGDObject(0);
                break;
            }
            if (obstacle.gdObject.orbitSurface && layer.gdObject.Angle_Method() == 0 && this.state.eventForces.speed(layer) > 0.0 && (this.type == "Bounce::Bounce::BounceOff")) {
                final List<double> contact = jTagJavaArray('DOUBLE', List<double>.filled(3, 0.0));
                if (!GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                    continue;
                }
                this.state.eventForces.reflectNormal(layer, contact[0], contact[1]);
                layer.setPosition(jint(layer.getXP() + jint(JMath.round(contact[0] * contact[2]))), jint(layer.getYP() + jint(JMath.round(contact[1] * contact[2]))), layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            final int dx = jint(JMath.minInt(layer.getX2(), obstacle.getX2()) - (JMath.maxInt(layer.getXP(), obstacle.getXP()) as int));
            final int dy = jint(JMath.minInt(layer.getY2(), obstacle.getY2()) - (JMath.maxInt(layer.getYP(), obstacle.getYP()) as int));
            if (dx < 0 || dy < 0) {
                continue;
            }
            final bool horizontal = this.type.endsWith("Horizontally") || (!this.type.endsWith("Vertically") && dx < dy);
            final int x = layer.getXP();
            final int y = layer.getYP();
            if (horizontal) {
                final int sign = (jint(x + (layer.getX2() as int)) < jint(obstacle.getXP() + (obstacle.getX2() as int)) ? -1 : 1);
                final int value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(jint(sign * jint((value).abs())));
                this.state.eventForces.reflect(layer, true, sign);
                layer.setPosition(jint(x + sign * (dx + 1)), y, layer.getZP());
            } else {
                final int sign = (jint(y + (layer.getY2() as int)) < jint(obstacle.getYP() + (obstacle.getY2() as int)) ? -1 : 1);
                final int value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(jint(sign * jint((value).abs())));
                this.state.eventForces.reflect(layer, false, sign);
                layer.setPosition(x, jint(y + sign * (dy + 1)), layer.getZP());
            }
            layer.gdObject.forceAngle = layer.linearVelocityAngle();
            layer.updateGDObject(0);
            break;
        }
    }
    

    double speedValue(double current, int operator) {
        final double operand = this.n(jint(operator + 1));
        switch (this.p(operator)) {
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
    

    bool spawn(int index, dynamic picked, GDExtensionObjectList target) {
        this.spawnTarget[0] = target;
        return this.execute(index, picked);
    }
    

    static void moveStackRange(ArrayList destination, int height, ArrayList source, int lower, int upper) {
        final int first = (0 > lower ? 0 : lower);
        final int last = JMath.minInt(upper, source.size() - 1);
        if (first > last) {
            return;
        }
        final int position = (height < 0 ? JMath.maxInt(0, jint(destination.size() + height)) : JMath.minInt(height, destination.size()));
        final ArrayList moved = ArrayList(source.subList(first, last + 1));
        source.subList(first, last + 1).clear();
        destination.addAll(JMath.minInt(position, destination.size()), moved);
    }
    

    void change(dynamic layer) {
        if (!identical(layer.strokeSurface, GDStrokeSurface.EMPTY) && this.type.startsWith("PrimitiveDrawing::")) {
            final GDStrokeSurface surface = layer.strokeSurface;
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
                        final double x = this.n(3);
                        final double y = this.n(4);
                        final bool start = surface.width() == 0 && this.state.pressNumber() > 0;
                        final double priorX = (start ? x : this.n(1));
                        final double priorY = (start ? y : this.n(2));
                        surface.stroke(priorX - (layer.getXP()).toDouble(), priorY - (layer.getYP()).toDouble(), x - (layer.getXP()).toDouble(), y - (layer.getYP()).toDouble(), this.n(5));
                        return;
                    }
                case "PrimitiveDrawing::Circle":
                    final double centerX = this.n(1) - (layer.getXP()).toDouble();
                    final double centerY = this.n(2) - (layer.getYP()).toDouble();
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3));
                    return;
                default:
                    break;
            }
        }
        if (this.fieldCellWidth > 0 && identical(layer.field, GDMarchingField.EMPTY)) {
            layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight);
            layer.field.setInterpolated(true);
            layer.field.setFill(255, 255, 255, 255);
        }
        if (this.type.startsWith("Flash::Flash")) {
            final String kind = this.type.substring(7, JString.lastIndexOf(this.type, "::"));
            final GDFlash flash = this.state.flash(layer, this.p(1), kind, 0.1);
            if (this.type.endsWith("::Stop")) {
                flash.stop(layer, this.state);
            } else if (this.type.endsWith("::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2));
            } else if (this.type.endsWith("::Flash")) {
                final bool opacity = (kind == "FlashOpacity");
                flash.start(layer, this.state, this.n((opacity ? 3 : 2)), ((kind == "FlashColor") ? this.util.createTint(GDInstruction.tintColor(this.s(3))) : layer.gdObject.basicColor), (opacity ? this.n(4) : 0.0), ((kind == "FlashEffect") ? this.s(3) : ""));
            }
            return;
        }
        switch (this.type) {
            case "PlayingCard::PlayingCard::SetCardId":
                this.setCardId(layer, this.p(1), this.n(2));
                break;
            case "GamepadTester::GamepadTester::SetPlayerId":
                final int priorId = (layer.gamepadTester.length == 0 ? 1 : layer.gamepadTester[0]!.player);
                final int playerId = JMath.toInt32(this.adjusted((priorId).toDouble(), 1));
                layer.gamepadTester = <GDGamepadTester?>[GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)];
                layer.setTextGeometry(this.testerWidth, this.testerHeight);
                break;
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
                    final ArrayList sources = ArrayList();
                    this.collect(this.p(3), sources);
                    final int height = JMath.toInt32(this.n(2));
                    final int lower = JMath.toInt32(this.n(5));
                    final int upper = JMath.toInt32(this.n(6));
                    for (GDGameLayer source in jiterate<GDGameLayer>(sources)) {
                        GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper);
                    }
                    break;
                }
            case "ObjectStack::ObjectStack::AddOnTop":
                final ArrayList additions = ArrayList();
                this.collect(this.p(2), additions);
                if (this.newestStackMember && additions.size() > 1) {
                    additions.subList(0, additions.size() - 1).clear();
                }
                final ArrayList stack = this.state.stack(layer);
                for (GDGameLayer addition in jiterate<GDGameLayer>(additions)) {
                    if (!stack.contains(addition)) {
                        stack.add(addition);
                    }
                }
                break;
            case "ObjectStack::ObjectStack::Remove":
                final ArrayList removals = ArrayList();
                this.collect(this.p(2), removals);
                this.state.stack(layer).removeAll(removals);
                break;
            case "ObjectStack::ObjectStack::Clear":
                this.state.stack(layer).clear();
                break;
            case "ObjectStack::ObjectStack::Shuffle":
                {
                    final ArrayList cards = this.state.stack(layer);
                    for (int i = cards.size() - 1; i > 0; i--) {
                        final int otherIndex = JMath.toInt32((JMath.random() * ((i + 1)).toDouble()));
                        final GDGameLayer card = cards.get(i);
                        cards.set(i, cards.get(otherIndex));
                        cards.set(otherIndex, card);
                    }
                    break;
                }
            case "ThreeDFlip::ThreeDFlip::Flip":
                layer.gdObject.scaleX = -layer.gdObject.scaleX;
                break;
            case "ThreeDFlip::ThreeDFlip::FlipToSecond":
                this.state.flip(layer, ("yes" == this.p(2)) || ("true" == this.p(2)));
                break;
            case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity":
                final GDObjectSpawner owner = this.state.spawner(layer);
                owner.capacity_jfield = JMath.toInt32(this.adjusted((owner.capacity_jfield).toDouble(), 2));
                break;
            case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod":
                this.state.spawner(layer).period_jfield = JMath.maxDouble(0.0, this.n(2));
                break;
            case "ObjectSpawner::ObjectSpawner::SpawnObject":
                this.state.spawner(layer).spawn(this.state, layer, (this.spawnTarget[0] as dynamic));
                break;
            case "FlipX":
                final bool legacyFlip = ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean.parseBoolean(this.p(1));
                layer.gdObject.scaleX = jfloat((layer.gdObject.scaleX).abs() * (((legacyFlip ? -1 : 1))).toDouble());
                break;
            case "FlippableCapability::FlippableBehavior::FlipX":
            case "FlippableCapability::FlippableBehavior::FlipY":
                final bool flip = ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean.parseBoolean(this.p(2));
                if (this.type.endsWith("FlipY")) {
                    layer.gdObject.scaleY = jfloat((layer.gdObject.scaleY).abs() * (((flip ? -1 : 1))).toDouble());
                } else {
                    layer.gdObject.scaleX = jfloat((layer.gdObject.scaleX).abs() * (((flip ? -1 : 1))).toDouble());
                }
                break;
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
                    final ArrayList fields = ArrayList();
                    this.collect(this.p(2), fields);
                    final String operation = this.s(4);
                    for (GDGameLayer field in jiterate<GDGameLayer>(fields)) {
                        if (!field.isDestroyed()) {
                            layer.field.merge(field.field, operation);
                        }
                    }
                    break;
                }
            case "MarchingSquares::MarchingSquaresBehavior::TransformField":
                layer.field.transform(this.n(2), this.n(3));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
            case "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom":
                layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), (this.p(6).isEmpty ? 0.0 : this.n(6)), this.type.endsWith("::UpsidedownFloodFrom"));
                break;
            case "Territory::Territory::Initialize":
                layer.field.initializeTerritory(19.0);
                break;
            case "PathPainter::PathPainter::DrawPathOnField":
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    final ArrayList fields = ArrayList();
                    this.collect(this.p(2), fields);
                    for (GDGameLayer field in jiterate<GDGameLayer>(fields)) {
                        if (!field.isDestroyed()) {
                            this.state.fieldPaths.get(layer).deposit(field.field);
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
                    final GDFieldPath path = this.state.fieldPaths.get(layer);
                    final double cursorX = this.number("CursorX()");
                    final double cursorY = this.number("CursorY()");
                    path.reset(this.type.endsWith("::Reset") && this.state.pointerDown("Left"), cursorX, cursorY);
                    path.display(layer, cursorX, cursorY);
                    break;
                }
            case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
                this.state.setSwitch(layer, !this.state.checked(layer));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::ClampField":
                layer.field.clamp(this.n(2), this.n(3));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetGridValue":
                layer.field.setGridValue(JMath.toInt32(this.n(2)), JMath.toInt32(this.n(3)), this.n(4));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddHill":
                layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddLine":
                layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false);
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddDisk":
            case "MarchingSquares::MarchingSquaresBehavior::MaskDisk":
                final double diskX = this.n(2);
                final double diskY = this.n(3);
                layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), this.type.endsWith("MaskDisk"), this.type.endsWith("AddDisk") && ("Addition" == this.s(6)));
                break;
            case "MarchingSquares::MarchingSquaresBehavior::DrawField":
                layer.field.draw();
                break;
            case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
                layer.field.updateHitboxes();
                break;
            case "SnapToGrid::SnapObjectToVirtualGrid":
                {
                    final double cellWidth = this.n(2);
                    final double cellHeight = this.n(3);
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break;
                    }
                    final double offsetX = this.n(4);
                    final double offsetY = this.n(5);
                    final int x = jint(JMath.round(cellWidth * JMath.floor(((layer.gdObject.X()).toDouble() - offsetX) / cellWidth + 0.5) + offsetX));
                    final int y = jint(JMath.round(cellHeight * JMath.floor(((layer.gdObject.Y()).toDouble() - offsetY) / cellHeight + 0.5) + offsetY));
                    layer.setPosition(x, y, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case "PrimitiveDrawing::OutlineOpacity":
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    final GDPrimitiveDrawing outline = (layer.primitiveDrawing as GDPrimitiveDrawing);
                    outline.outlineOpacity = JMath.maxInt(0, JMath.minInt(255, JMath.toInt32(this.adjusted((outline.outlineOpacity).toDouble(), 1))));
                }
                break;
            case "PrimitiveDrawing::OutlineSize":
                if (this.drawingStyle && (layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    final GDPrimitiveDrawing outlines = (layer.primitiveDrawing as GDPrimitiveDrawing);
                    outlines.outlineSize = JMath.maxInt(0, JMath.toInt32(this.adjusted((outlines.outlineSize).toDouble(), 1)));
                    break;
                }
                layer.control().thickness = JMath.maxInt(0, jint(JMath.round(this.adjusted((layer.control().thickness).toDouble(), 1))));
                break;
            case "PrimitiveDrawing::Rectangle":
                if (this.drawingStyle && (layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    final GDPrimitiveDrawing rectangles = (layer.primitiveDrawing as GDPrimitiveDrawing);
                    final int ox = (rectangles.absolute ? layer.getXP() : 0);
                    final int oy = (rectangles.absolute ? layer.getYP() : 0);
                    rectangles.rectangle(jint(JMath.toInt32(this.n(1)) - ox), jint(JMath.toInt32(this.n(2)) - oy), jint(JMath.toInt32(this.n(3)) - ox), jint(JMath.toInt32(this.n(4)) - oy));
                    break;
                }
                this.state.addViewControl(layer);
                final bool absolute = (layer.primitiveDrawing is GDPrimitiveDrawing) && ((layer.primitiveDrawing as GDPrimitiveDrawing)).absolute;
                final int shiftX = (absolute ? layer.getXP() : 0);
                final int shiftY = (absolute ? layer.getYP() : 0);
                layer.control().rectangle(jint(JMath.toInt32(this.n(1)) - shiftX), jint(JMath.toInt32(this.n(2)) - shiftY), jint(JMath.toInt32(this.n(3)) - shiftX), jint(JMath.toInt32(this.n(4)) - shiftY), layer.control().outline);
                break;
            case "PrimitiveDrawing::FillOpacity":
                if (!identical(layer.field, GDMarchingField.EMPTY)) {
                    layer.field.setFillOpacity(JMath.toInt32(this.adjusted((layer.field.fillOpacity()).toDouble(), 1)));
                }
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    final GDPrimitiveDrawing painter = (layer.primitiveDrawing as GDPrimitiveDrawing);
                    painter.fillOpacity = JMath.maxInt(0, JMath.minInt(255, JMath.toInt32(this.adjusted((painter.fillOpacity).toDouble(), 1))));
                }
                break;
            case "PrimitiveDrawing::OutlineColor":
            case "PrimitiveDrawing::FillColor":
            case "PrimitiveDrawing::LineV2":
            case "PrimitiveDrawing::Line":
            case "PrimitiveDrawing::Circle":
                if (!identical(layer.field, GDMarchingField.EMPTY) && (this.type == "PrimitiveDrawing::FillColor")) {
                    layer.field.setFillColor(GDRichText.rgb(this.s(1)));
                    break;
                }
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    final GDPrimitiveDrawing drawing = (layer.primitiveDrawing as GDPrimitiveDrawing);
                    if (this.type.endsWith("Color")) {
                        final String rgb = this.s(1);
                        drawing.color(this.type.endsWith("FillColor"), ((";;" == rgb) ? 0 : GDRichText.rgb(rgb)));
                    } else {
                        final int originX = (drawing.absolute ? layer.getXP() : 0);
                        final int originY = (drawing.absolute ? layer.getYP() : 0);
                        final bool circle = this.type.endsWith("Circle");
                        drawing.draw(circle, jint(jint(JMath.round(this.n(1))) - originX), jint(jint(JMath.round(this.n(2))) - originY), (circle ? 0 : jint(jint(JMath.round(this.n(3))) - originX)), (circle ? 0 : jint(jint(JMath.round(this.n(4))) - originY)), jint(JMath.round(this.n((circle ? 3 : 5)))));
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
            case "Physics2::AddMotorJoint":
                int jointId = 0;
                if (("Physics2::AddGearJoint" == this.type)) {
                    jointId = this.state.physics().gear(this);
                } else {
                    final ArrayList partners = ArrayList();
                    this.collect(this.p((("Physics2::AddMotorJoint" == this.type) ? 2 : 4)), partners);
                    if (partners.isEmpty()) {
                        break;
                    }
                    jointId = this.state.physics().connect(this.type, layer, this.sourceLayer(partners), this);
                }
                final String output = this.p(this.parameters.length - 1);
                if (jointId > 0 && !output.isEmpty) {
                    this.variables.set(this.scene, output, jointId);
                }
                break;
            case "Physics2::AddMouseJoint":
                final int handle = this.state.physics().mouse(layer, this.n(2), this.n(3), (this.p(4).isEmpty ? 500.0 : this.n(4)), (this.p(5).isEmpty ? 10.0 : this.n(5)), (this.p(6).isEmpty ? 1.0 : this.n(6)));
                if (!this.p(7).isEmpty) {
                    this.variables.set(this.scene, this.p(7), handle);
                }
                break;
            case "Physics2::AddRevoluteJoint":
                if (!this.state.physics().ready()) {
                    this.state.afterSeconds(0.0, JGDInstructionAnon1((JGDInstructionAnon1 jthis) {
                            try {
                                this.execute();
                            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                                {
                                    final dynamic error = jcaught;
                                throw JException('IllegalStateException', error);
                                }
                            }
                        }));
                    break;
                }
                final int joint = this.state.physics().pivot(layer, this.n(2), this.n(3), ("yes" == this.p(4)), this.n(5), this.n(6), this.n(7), ("yes" == this.p(8)), this.n(9), this.n(10));
                if (!this.p(11).isEmpty) {
                    this.variables.set(this.scene, this.p(11), joint);
                }
                break;
            case "Physics2::SetFixedRotation":
                this.state.physics().fixedRotation(layer, ("yes" == this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
            case "Physics2::SetDynamic":
                this.state.physics().dynamic$(layer);
                break;
            case "Physics2::SetStatic":
                this.state.physics().stationaryMode(layer);
                break;
            case "Physics2::LinearVelocityX":
            case "Physics2::LinearVelocityY":
                final GDPhysicsWorld physics = this.state.physics();
                final bool velocityX = this.type.endsWith("X");
                final double v = this.speedValue(physics.velocity(layer, velocityX), 2);
                physics.velocity(layer, (velocityX ? v : physics.velocity(layer, true)), (velocityX ? physics.velocity(layer, false) : v));
                break;
            case "Physics2::LinearVelocityAngle":
                final double radians = JMath.toRadians(this.n(2));
                final double velocity = this.n(3);
                this.state.physics().velocity(layer, velocity * JMath.cos(radians), velocity * JMath.sin(radians));
                break;
            case "Physics2::LinearDamping":
                this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2));
                break;
            case "Physics2::ApplyForce":
                this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
            case "Physics2::ApplyPolarImpulse":
            case "Physics2::ApplyPolarForce":
                final double forceAngleRadians = JMath.toRadians(this.n(2));
                final double magnitude = this.n(3);
                if ((this.type == "Physics2::ApplyPolarImpulse")) {
                    this.state.physics().impulseAt(layer, JMath.cos(forceAngleRadians) * magnitude, JMath.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                } else {
                    this.state.physics().forceAt(layer, JMath.cos(forceAngleRadians) * magnitude, JMath.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                }
                break;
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
            case "ActivateBehavior":
                final bool enabled = ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean.parseBoolean(this.p(2));
                if (("PlatformerObject" == this.p(1))) {
                    this.state.platforms.active(layer, enabled);
                } else {
                    this.state.enableBehavior(layer, this.p(1), enabled);
                }
                break;
            case "PanelSpriteButton::PanelSpriteButton::Activate":
                this.state.enableBehavior(layer, "ButtonFSM", ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                this.state.enableBehavior(layer, "Joystick", ("yes" == this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
                if ((layer.gdObject is SoftJoystickInterface) && this.state.startedTouches() > 0) {
                    final int id = this.state.startedId(0);
                    ((layer.gdObject as SoftJoystickInterface)).setId(id);
                    layer.setPosition(jint(this.state.touchCoordinate(id, true) - (layer.gdObject.width ~/ 2 as int)), jint(this.state.touchCoordinate(id, false) - (layer.gdObject.height ~/ 2 as int)), layer.getZP());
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
                layer.tiledScene.index = JMath.toInt32(this.adjusted((layer.tiledScene.index).toDouble(), 1));
                break;
            case "TileMap::SetTilemapJsonFile":
                layer.tiledScene.file = this.p(1);
                break;
            case "TopDownMovementBehavior::IgnoreDefaultControls":
                this.state.topDown.ignoreDefaultControls(layer, ("yes" == this.p(2)) || ("true".toLowerCase() == this.p(2).toLowerCase()));
                break;
            case "TopDownMovementBehavior::MaxSpeed":
            case "TopDownMovementBehavior::Deceleration":
                final bool speedSetting = this.type.endsWith("::MaxSpeed");
                final double motionSetting = this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting);
                this.state.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2));
                break;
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
                this.state.tweens.stop(layer, this.s(2), ("yes" == this.p(3)) || Boolean.parseBoolean(this.p(3)));
                break;
            case "Tween::TweenBehavior::AddObjectVariableTween3":
                this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), JMath.toInt64((1000.0 * this.n(6))), ("yes" == this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
            case "Tween::TweenBehavior::AddObjectOpacityTween3":
                this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), JMath.toInt64((1000.0 * this.n(6))), ("yes" == this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
            case "Tween::TweenBehavior::AddObjectOpacityTween2":
            case "Tween::AddObjectOpacityTween":
                this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), JMath.toInt64((this.n(5) * (((this.type.endsWith("Tween2") ? 1000 : 1))).toDouble())), ("yes" == this.p(6)) || ("oui" == this.p(6)) || Boolean.parseBoolean(this.p(6)));
                break;
            case "Tween::TweenBehavior::AddObjectScaleTween2":
            case "Tween::AddObjectScaleTween":
                this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), JMath.round(this.n(6) * (((this.type.endsWith("Tween2") ? 1000 : 1))).toDouble()), ("yes" == this.p(7)) || ("oui" == this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
            case "Tween::AddObjectAngleTween":
                this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), JMath.toInt64(this.n(5)), ("yes" == this.p(6)) || ("oui" == this.p(6)));
                break;
            case "Tween::TweenBehavior::AddObjectPositionTween2":
            case "Tween::AddObjectPositionTween":
                this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), JMath.toInt64((this.n(6) * (((this.type.endsWith("Tween2") ? 1000 : 1))).toDouble())), ("yes" == this.p(7)) || ("oui" == this.p(7)));
                break;
            case "Tween::TweenBehavior::AddObjectPositionXTween2":
            case "Tween::TweenBehavior::AddObjectPositionYTween2":
                this.state.tweens.start(layer, this.s(2), this.type.endsWith("XTween2"), this.n(3), this.s(4), this.state.sceneTime(), JMath.toInt64((this.n(5) * 1000.0)), ("yes" == this.p(6)) || ("oui" == this.p(6)) || Boolean.parseBoolean(this.p(6)));
                break;
            case "Tween::AddObjectPositionXTween":
            case "Tween::AddObjectPositionYTween":
                this.state.tweens.start(layer, this.s(2), this.type.endsWith("XTween"), this.n(3), this.s(4), this.state.sceneTime(), JMath.toInt64(this.n(5)), ("yes" == this.p(6)) || ("oui" == this.p(6)));
                break;
            case "SetCenter":
            case "SetCenterX":
            case "SetCenterY":
                final int x = ((this.type == "SetCenterY") ? layer.getXP() : this.centerPosition(layer.getXP(), layer.gdObject.width, 1));
                final int y = ((this.type == "SetCenterX") ? layer.getYP() : this.centerPosition(layer.getYP(), layer.gdObject.height, ((this.type == "SetCenter") ? 3 : 1)));
                layer.setPosition(x, y, layer.getZP());
                layer.updateGDObject(0);
                break;
            case "PlatformBehavior::MaxSpeed":
                this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2));
                break;
            case "SpineObject::SpineObject::SetAnimation":
                final double duration = jfloat(this.adjusted(layer.gdObject.animationMixingDuration, 1));
                if (Float.isFinite(duration)) {
                    layer.gdObject.animationMixingDuration = JMath.maxDouble(0.0, duration);
                }
                break;
            case "ChangeAnimationSpeedScale":
            case "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
                layer.gdObject.timeScale = jfloat(this.speedValue(layer.gdObject.timeScale, (("ChangeAnimationSpeedScale" == this.type) ? 1 : 2)));
                break;
            case "Show":
            case "Hide":
                layer.setVisible((this.type == "Show"));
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
                layer.changeFrame(JMath.toInt32(this.n(2)));
                break;
            case "ChangeAnimation":
            case "AnimatableCapability::AnimatableBehavior::SetIndex":
                final int animationOperand = (("ChangeAnimation" == this.type) ? 2 : 3);
                if (("=" == this.p(animationOperand - 1)) && this.p(animationOperand).startsWith("\"")) {
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation();
                    }
                    break;
                }
                final int oldAnimation = layer.gdObject.animation;
                final int change = JMath.toInt32(this.n(animationOperand));
                int nextAnimation = 0;
                switch (this.p(animationOperand - 1)) {
                    case "+":
                        nextAnimation = jint(oldAnimation + change);
                        break;
                    case "-":
                        nextAnimation = jint(oldAnimation - change);
                        break;
                    case "*":
                        nextAnimation = jint(oldAnimation * change);
                        break;
                    case "/":
                        if (change == 0) {
                            return;
                        }
                        nextAnimation = jint(oldAnimation ~/ change);
                        break;
                    default:
                        nextAnimation = change;
                }
                if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation();
                }
                break;
            case "AnimatableCapability::AnimatableBehavior::SetName":
            case "SetAnimationName":
                final int nameIndex = ((this.type == "SetAnimationName") ? 1 : 3);
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation();
                }
                break;
            case "TextContainerCapability::TextContainerBehavior::SetValue":
                layer.setText(this.s(3));
                break;
            case "TextInput::TextInputObject::Focus":
                GDTextInputFocus.getInstance().focus(layer);
                break;
            case "TextInput::TextInputObject::SetText":
            case "TextObject::String":
                layer.setText((("+" == this.p(1)) ? jstr(layer.Text_Method()) + jstr(this.s(2)) : this.s(2)));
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
                    final ArrayList jumpPainters = ArrayList();
                    this.collect(this.p(2), jumpPainters);
                    for (GDGameLayer jumpPainter in jiterate<GDGameLayer>(jumpPainters)) {
                        if ((jumpPainter.primitiveDrawing is GDPrimitiveDrawing)) {
                            this.state.platforms.drawJump(layer, (jumpPainter.primitiveDrawing as GDPrimitiveDrawing));
                        }
                    }
                    break;
                }
            case "PrimitiveDrawing::Drawer::ClearShapes":
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    ((layer.primitiveDrawing as GDPrimitiveDrawing)).clearShapes();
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
                    final String destination = this.s(1);
                    final GDObject anyType = layer.gdObject;
                    if ((destination == anyType.gdLayerName)) {
                        break;
                    }
                    final int offset = this.state.layerDepthOffset(destination);
                    anyType.gdLayerName = destination;
                    if (offset > 200 || anyType.placementDepthBase > 200) {
                        final int logical = jint(anyType.zOrder - (anyType.placementDepthBase as int));
                        anyType.placementDepthBase = offset;
                        anyType.zOrder = jint(logical + offset);
                        if (layer.getZP() != anyType.zOrder) {
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder);
                            this.state.updateDepth(layer);
                        }
                    }
                    break;
                }
            case "SetXY":
            case "MettreXY":
                if (("+" == this.p(1)) && ("+" == this.p(3))) {
                    this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    break;
                }
                final int nextX = JMath.toInt32((this.n(2) * (((("*" == this.p(1)) ? layer.gdObject.X() : 1))).toDouble()));
                final int nextY = JMath.toInt32((this.n(4) * (((("*" == this.p(3)) ? layer.gdObject.Y() : 1))).toDouble()));
                layer.gdObject.setX(nextX);
                layer.gdObject.setY(nextY);
                layer.updatePosition();
                break;
            case "SetX":
            case "SetY":
            case "MettreX":
            case "MettreY":
                final bool horizontal = (this.type == "MettreX") || (this.type == "SetX");
                final int current = (horizontal ? layer.gdObject.X() : layer.gdObject.Y());
                final double operand = this.n(2);
                int result = 0;
                switch (this.p(1)) {
                    case "=":
                    case "":
                        result = JMath.toInt32(operand);
                        break;
                    case "+":
                        result = JMath.toInt32(((current).toDouble() + operand));
                        break;
                    case "-":
                        result = JMath.toInt32(((current).toDouble() - operand));
                        break;
                    case "*":
                        result = JMath.toInt32(((current).toDouble() * operand));
                        break;
                    case "/":
                        if (operand == 0.0) {
                            return;
                        }
                        result = JMath.toInt32(((current).toDouble() / operand));
                        break;
                    default:
                        throw JException('IllegalArgumentException', this.p(1));
                }
                if (horizontal) {
                    layer.gdObject.setX(result);
                } else {
                    layer.gdObject.setY(result);
                }
                layer.updatePosition();
                break;
            case "VideoAction::Play":
                layer.gdObject.video.play();
                break;
            case "VideoAction::Pause":
                layer.gdObject.video.pause();
                break;
            case "VideoAction::Mute":
                layer.gdObject.video.mute(("yes".toLowerCase() == this.p(1).toLowerCase()) || ("true".toLowerCase() == this.p(1).toLowerCase()));
                break;
            case "VideoAction::Loop":
                layer.gdObject.video.loop(("yes".toLowerCase() == this.p(1).toLowerCase()) || ("true".toLowerCase() == this.p(1).toLowerCase()));
                break;
            case "VideoAction::SetVolume":
                layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1));
                break;
            case "VideoAction::SetTime":
                layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1));
                break;
            case "ModVarObjet":
            case "SetNumberObjectVariable":
                final String field = (this.p(1).contains("[") ? this.structurePath(this.p(1)) : this.p(1));
                final double number = this.n(3);
                final double priorNumber = (("=" == this.p(2)) || !this.variables.has(layer.gdObject, field) ? 0.0 : JBox.doubleValue((jJavaCast<num>(this.variables.get(layer.gdObject, field)))));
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
                }
                this.variables.set(layer.gdObject, field, updated);
                break;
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
                layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), JMath.toInt32(this.n(6)));
                break;
            case "AbilityBar::AbilityBar::SetLocked":
                layer.abilities.lock(this.s(1), ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
            case "AbilityBar::AbilityBar::SetHighlighted":
                layer.abilities.highlight(this.s(1), ("yes" == this.p(2)) || ("oui" == this.p(2)) || Boolean.parseBoolean(this.p(2)));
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
                layer.textStyle().fontScale = (this.adjusted(layer.textStyle().fontScale, 1)).abs();
                layer.textStyle().refreshDimensions();
                break;
            case "TextObject::WrappingWidth":
                layer.textStyle().naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1);
                layer.textStyle().refreshDimensions();
                break;
            case "BBText::SetWrappingWidth":
                layer.textStyle().wrap = JMath.maxInt(0, JMath.toInt32(this.adjusted((layer.textStyle().wrap).toDouble(), 1)));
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
                layer.gdObject.scaleY = jfloat(JMath.maxDouble(0.0, this.adjusted(layer.gdObject.scaleY, ((this.type == "ChangeScaleHeight") ? 1 : 2))));
                layer.setScalable();
                layer.updateGDObject(0);
                layer.updateSize();
                break;
            case "ScalableCapability::ScalableBehavior::SetX":
            case "ChangeScaleWidth":
                layer.setScaleWidth(jfloat(JMath.maxDouble(0.0, this.adjusted(layer.gdObject.scaleX, ((this.type == "ChangeScaleWidth") ? 1 : 2)))));
                break;
            case "ChangeScale":
                final double scaleValue = jfloat(this.n(2));
                layer.gdObject.scaleX = scaleValue;
                layer.gdObject.scaleY = scaleValue;
                layer.updateSize();
                break;
            case "LevelSelector::LevelSelector::SetUnlockedLevelCount":
                layer.selector.unlocked = JMath.toInt32(this.adjusted((layer.selector.unlocked).toDouble(), 1));
                break;
            case "LevelSelector::LevelSelector::SetStarsFromArray":
                final String starPath = this.structurePath(this.p(1));
                final dynamic stars = this.variables.get(this.owner(starPath), starPath);
                if ((stars is List<Object?>)) {
                    layer.selector.setStars((stars as List<Object?>));
                }
                break;
            case "LevelSelector::LevelSelector::GoToPageOfLevel":
                layer.selector.goToLevel(JMath.toInt32(this.n(1)));
                break;
            case "SetZOrder":
            case "ChangePlan":
                final double operandZ = this.n(2);
                layer.gdObject.zOrder = JMath.toInt32(((("+" == this.p(1)) ? (layer.gdObject.zOrder).toDouble() + operandZ : (("-" == this.p(1)) ? (layer.gdObject.zOrder).toDouble() - operandZ : operandZ))));
                if (("=" == this.p(1))) {
                    layer.gdObject.zOrder = jint(layer.gdObject.zOrder + (layer.gdObject.placementDepthBase as int));
                }
                if (layer.getZP() != layer.gdObject.zOrder) {
                    layer.moveDXYZ(0, 0, jint(layer.gdObject.zOrder - (layer.getZP() as int)));
                    this.state.updateDepth(layer);
                }
                break;
            case "Health::Health::Hit":
                final List<Object?> hitArgs = <Object?>[this.healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4)];
                this.behaviorExpressions.get(this.type).processExtensionParams(hitArgs, jTagJavaArray('INT', List<int>.filled(6, 0)), jTagJavaArray('LONG', List<int>.filled(6, 0)), jTagJavaArray('FLOAT', List<double>.filled(6, 0.0)));
                break;
            case "Health::Health::SetHealth":
                final List<Object?> healthArgs = <Object?>["", layer, this.p(1), this.n(2)];
                this.behaviorExpressions.get(this.type).processExtensionParams(healthArgs, jTagJavaArray('INT', List<int>.filled(4, 0)), jTagJavaArray('LONG', List<int>.filled(4, 0)), jTagJavaArray('FLOAT', List<double>.filled(4, 0.0)));
                break;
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
                    final ArrayList centers = ArrayList();
                    this.collect(this.p(1), centers);
                    if (centers.isEmpty()) {
                        break;
                    }
                    final GDObject pivot = this.sourceLayer(centers).gdObject;
                    final double radius = this.n(2);
                    final double bearing = JMath.toRadians(this.n(3));
                    layer.setPosition(jint(jint(JMath.round((pivot.CenterX()).toDouble() + radius * JMath.cos(bearing))) - (layer.gdObject.width ~/ 2 as int)), jint(jint(JMath.round((pivot.CenterY()).toDouble() + radius * JMath.sin(bearing))) - (layer.gdObject.height ~/ 2 as int)), layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case "PutAroundPosition":
                {
                    final double radius = this.n(3);
                    final double bearing = JMath.toRadians(this.n(4));
                    layer.setPosition(jint(jint(JMath.round(this.n(1) + radius * JMath.cos(bearing))) - (layer.gdObject.width ~/ 2 as int)), jint(jint(JMath.round(this.n(2) + radius * JMath.sin(bearing))) - (layer.gdObject.height ~/ 2 as int)), layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
            case "MagneticEffect::MagneticEffect::StopAttraction":
                this.state.attracted.remove(layer);
                break;
            case "MagneticEffect::MagneticEffect::Attraction":
                final ArrayList magnets = ArrayList();
                this.collect(this.p(2), magnets);
                if (magnets.isEmpty()) {
                    break;
                }
                final GDGameLayer magnet = this.sourceLayer(magnets);
                final double magneticX = (jint(magnet.gdObject.CenterX() - (layer.gdObject.CenterX() as int))).toDouble();
                final double magneticY = (jint(magnet.gdObject.CenterY() - (layer.gdObject.CenterY() as int))).toDouble();
                final double separation = JMath.hypot(magneticX, magneticY);
                if (separation < this.n(3)) {
                    this.state.attracted.put(layer, true);
                }
                if (this.state.attracted.containsKey(layer)) {
                    if (separation == 0.0 || GDInstruction.intersects(layer, magnet)) {
                        this.state.eventForces.stop(layer);
                    } else {
                        final double speed = this.n(4);
                        if (Double.isFinite(speed)) {
                            this.state.eventForces.impulse(layer, JMath.toDegrees(JMath.atan2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                        }
                    }
                    if (!("yes" == this.p(5)) && !Boolean.parseBoolean(this.p(5)) && separation >= this.n(3)) {
                        this.state.attracted.remove(layer);
                    }
                }
                break;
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
                layer.rectanglePath.set(this.type.substring(jint(JString.lastIndexOf(this.type, 58) + 1)), this.n(2));
                break;
            case "CurvedMovement::SpeedPathMovement::SetPath":
                this.state.curves.assign(layer, this.s(2), ("yes" == this.p(4)) || ("true" == this.p(4)));
                break;
            case "CurvedMovement::SpeedPathMovement::SetPositionOnPath":
                this.state.curves.position(layer, this.n(3));
                break;
            case "CurvedMovement::SpeedPathMovement::AccelarateAt":
                this.state.curves.accelerate(layer, this.n(2), this.n(3));
                break;
            case "TourneVers":
            case "AddForceTowardObject":
            case "AddForceVers":
                final ArrayList destinations = ArrayList();
                this.collect(this.p(1), destinations);
                if (destinations.isEmpty()) {
                    break;
                }
                final GDObject target = destinations.get(0).gdObject;
                final double heading = JMath.toDegrees(JMath.atan2((jint(target.CenterY() - (layer.gdObject.CenterY() as int))).toDouble(), (jint(target.CenterX() - (layer.gdObject.CenterX() as int))).toDouble()));
                if (("TourneVers" == this.type)) {
                    if (target.CenterX() != layer.gdObject.CenterX() || target.CenterY() != layer.gdObject.CenterY()) {
                        layer.gdObject.setAngle(jshort(JMath.round(heading)), layer);
                    }
                    break;
                }
                if (this.n(3) == 0.0) {
                    this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else if ((this.type == "AddForceTowardObject") && ("1" == this.p(3))) {
                    this.state.eventForces.add(layer, heading, this.n(2));
                } else {
                    layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3));
                }
                break;
            case "AddForceAL":
                if ((this.accumulatedForce || this.createdOrbitTarget || this.p(2).contains(".Value(")) && this.n(3) != 0.0) {
                    this.state.eventForces.add(layer, this.n(1), this.n(2));
                } else if (this.n(3) == 0.0 && !this.p(1).contains("LinearVelocityAngle(")) {
                    this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else {
                    layer.AddForceUsingPolarCoordinates((this.p(1).contains("LinearVelocityAngle(") ? (layer.linearVelocityAngle()).toDouble() : this.n(1)), this.n(2), this.n(3));
                }
                break;
            case "AddForceXY":
                final double forceX = this.n(1);
                final double forceY = this.n(2);
                if (("1" == this.p(3))) {
                    this.state.eventForces.setVelocity(layer, forceX, forceY);
                } else {
                    this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex());
                }
                break;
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
                this.state.pauseObjectTimer(layer, this.s(1), ("PauseObjectTimer" == this.type));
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
            case "CharacterMovement::ChooseAnimationDirection":
                final bool walking = this.state.topDown.moving(layer);
                final bool navigating = this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
                this.state.enableBehavior(layer, this.p(4), walking);
                this.state.enableBehavior(layer, this.p(5), navigating);
                if (!walking && !navigating && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))) {
                    layer.resetAnimation();
                }
                break;
            case "NavMeshPathfinding::MoveTo":
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.navigation.destination(layer, jint(JMath.round(this.n(2))), jint(JMath.round(this.n(3))));
                }
                break;
            case "PathfindingBehavior::SetDestination":
                this.state.paths.destination(layer, JMath.toInt32(this.n(3)), JMath.toInt32(this.n(4)));
                break;
            case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
                if (!this.creationBindings.isEmpty()) {
                    this.state.activateJoystick(layer, this.creationBindings.get(0));
                }
                break;
            case "RotateTowardAngle":
                final double fromAngle = (layer.gdObject.Angle_Method()).toDouble();
                final double angleDistance = JMath.IEEEremainder(this.n(1) - fromAngle, 360.0);
                final double turnLimit = (this.n(2) == 0.0 ? 180.0 : (this.n(2)).abs() * this.util.TimeDelta());
                layer.gdObject.setAngle(jshort(JMath.round(fromAngle + JMath.maxDouble(-turnLimit, JMath.minDouble(turnLimit, angleDistance)))), layer);
                break;
            case "TiledUnitsBar::TiledUnitsBar::SetValue":
                layer.setUnits(this.n(2));
                break;
            case "TiledSpriteObject::XOffset":
                layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1);
                break;
            case "TiledSpriteObject::YOffset":
                layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1);
                break;
            case "SeparateFromObjects":
                final ArrayList barriers = ArrayList();
                this.collect(this.p(1), barriers);
                for (GDGameLayer barrier in jiterate<GDGameLayer>(barriers)) {
                    if (!identical(barrier, layer) && !barrier.isDestroyed()) {
                        if (this.state.navigation.containsObstacle(barrier)) {
                            this.state.topDown.useNavigationCollision(layer);
                        } else {
                            this.state.topDown.separate(layer, barrier);
                        }
                    }
                }
                break;
            case "AddForceTowardPosition":
                final double aimX = this.n(1) - (layer.gdObject.CenterX()).toDouble();
                final double aimY = this.n(2) - (layer.gdObject.CenterY()).toDouble();
                if (aimX != 0.0 || aimY != 0.0) {
                    final double targetHeading = JMath.toDegrees(JMath.atan2(aimY, aimX));
                    if (("1" == this.p(4))) {
                        this.state.eventForces.add(layer, targetHeading, this.n(3));
                    } else {
                        this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
                break;
            case "TourneVersPos":
            case "RotateTowardPosition":
                final double dx = this.n(1) - (layer.gdObject.X()).toDouble() - (layer.gdObject.width).toDouble() * 0.5;
                final double dy = this.n(2) - (layer.gdObject.Y()).toDouble() - (layer.gdObject.height).toDouble() * 0.5;
                if (dx != 0.0 || dy != 0.0) {
                    final double destination = JMath.toDegrees(JMath.atan2(dy, dx));
                    final double speed = (this.n(3)).abs();
                    final double limit = (speed == 0.0 ? 180.0 : speed * this.util.TimeDelta());
                    final double rotation = JMath.IEEEremainder(destination - (layer.gdObject.Angle_Method()).toDouble(), 360.0);
                    final double angle = (layer.gdObject.Angle_Method()).toDouble() + JMath.maxDouble(-limit, JMath.minDouble(limit, rotation));
                    layer.gdObject.setAngle(jshort(JMath.round(angle)), layer);
                }
                break;
            case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked":
                final String setting = (this.parameters.length > 2 && !this.p(2).isEmpty ? this.p(2) : this.p(1));
                this.state.setSwitch(layer, ("yes".toLowerCase() == setting.toLowerCase()) || Boolean.parseBoolean(setting));
                break;
            case "DraggablePhysics::DraggablePhysics::SetMouseButton":
                this.state.physics().dragButton(layer, this.s(3));
                break;
            case "DraggablePhysics::DraggablePhysics::ReleaseDrag":
                this.state.physics().release(layer);
                break;
            case "DraggablePhysics::DraggablePhysics::SetMaxForce":
            case "DraggablePhysics::DraggablePhysics::SetFrequency":
            case "DraggablePhysics::DraggablePhysics::SetDamping":
                this.state.physics().dragSetting(layer, this.type.substring(jint(JString.lastIndexOf(this.type, "::") + 2)), this.n(3));
                break;
            case "FaceForward::FaceForward::SetRotationSpeed":
                this.variables.set(layer.gdObject, "__behavior." + jstr(this.p(1)) + ".RotationSpeed", this.n(2));
                break;
            case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                this.state.panelControls.set(layer, this.n(2));
                break;
            case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                this.state.enableBehavior(layer, "PanelSpriteSlider", ("yes" == this.p(1)) || ("oui" == this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
            case "Checkbox::Checkbox::SetChecked":
                layer.control().setChecked(this.copySetting(2));
                break;
            case "DraggableSliderControl::DraggableSliderControl::SetValue":
                final double inputValue = JMath.minDouble(this.n(2), this.state.sliderMaximum.getOrDefault(layer, Double.MAX_VALUE));
                this.state.sliderValues.put(layer, inputValue);
                if (this.state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue);
                }
                break;
            case "DraggableSliderControl::DraggableSliderControl::SetValueMax":
                {
                    final double maximum = this.n(2);
                    this.state.sliderMaximum.put(layer, maximum);
                    this.state.sliderValues.put(layer, JMath.minDouble(maximum, this.state.sliderValues.getOrDefault(layer, 0.0)));
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum);
                    }
                    break;
                }
            case "BitmapText::SetTint":
                layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)));
                break;
            case "BitmapText::BitmapTextObject::SetText":
                layer.bitmapText.setText(jstr(((("+" == this.p(1)) ? layer.bitmapText.text() : ""))) + jstr(this.s(2)));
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
            case "ChangeColor":
                final int tint = (this.p(1).contains("RandomColor::") ? (-16777216 | this.util.Random(0xffffff)) : GDInstruction.tintColor(this.s(1)));
                layer.gdObject.basicColor = this.util.createTint(tint);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
            case "ResizableCapability::ResizableBehavior::SetWidth":
            case "ResizableCapability::ResizableBehavior::SetHeight":
                final bool changeWidth = this.type.endsWith("::SetWidth");
                final int dimension = JMath.maxInt(0, jint(JMath.round(this.adjusted(((changeWidth ? layer.gdObject.width : layer.gdObject.height)).toDouble(), 2))));
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension));
                layer.updateSize();
                break;
            case "TiledSpriteObject::Width":
                layer.gdObject.updateSize(JMath.maxInt(0, jint(JMath.round(this.adjusted((layer.gdObject.width).toDouble(), 1)))), layer.gdObject.height);
                layer.updateSize();
                break;
            case "OpacityCapability::OpacityBehavior::SetValue":
            case "TiledSpriteObject::SetOpacity":
            case "PanelSpriteButton::PanelSpriteButton::SetOpacity":
            case "BitmapText::BitmapTextObject::SetOpacity":
            case "Opacity":
                final int operatorIndex = ((this.type == "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                final double value = this.n(operatorIndex + 1);
                double opacity = 0.0;
                switch (this.p(operatorIndex)) {
                    case "+":
                        opacity = layer.gdObject.opacity + value;
                        break;
                    case "-":
                        opacity = layer.gdObject.opacity - value;
                        break;
                    case "*":
                        opacity = layer.gdObject.opacity * value;
                        break;
                    case "/":
                        opacity = (value == 0.0 ? layer.gdObject.opacity : layer.gdObject.opacity / value);
                        break;
                    default:
                        opacity = value;
                }
                layer.gdObject.opacity = jfloat(JMath.maxDouble(0.0, JMath.minDouble(255.0, opacity)));
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
            case "ScalableCapability::ScalableBehavior::SetValue":
                final double scale = jfloat(this.adjusted(layer.gdObject.scaleX, 2));
                layer.gdObject.scaleX = scale;
                layer.gdObject.scaleY = scale;
                layer.setScalable();
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
            case "Rotate":
                this.state.eventForces.rotate(layer, this.n(1) * this.util.TimeDelta());
                break;
            case "ChangeDirection":
            case "SetAngle":
                final double delta = this.n(2);
                final int previous = layer.gdObject.Angle_Method();
                layer.gdObject.setAngle(jshort(JMath.toInt32(((("+" == this.p(1)) ? (previous).toDouble() + delta : (("-" == this.p(1)) ? (previous).toDouble() - delta : delta))))), layer);
                break;
            case "Arreter":
            case "ClearForces":
                this.state.eventForces.stop(layer);
                break;
            case "SetStringObjectVariable":
                final String prefix = (("+" == this.p(2)) && this.variables.has(layer.gdObject, this.p(1)) ? jToString(this.variables.get(layer.gdObject, this.p(1))) : "");
                this.variables.set(layer.gdObject, this.p(1), jstr(prefix) + jstr(this.s(3)));
                break;
            case "CancellableDraggable::CancellableDraggable::CancelLastDragging":
            case "CancellableDraggable::CancellableDraggable::CancelLastDraggingS":
                if (this.selection.size() == 1 || this.state.dropped(layer)) {
                    final double milliseconds = this.n(2) * (((this.type.endsWith("DraggingS") ? 1000 : 1))).toDouble();
                    this.state.cancelDrag(layer, JMath.round(milliseconds), this.s(3));
                }
                break;
            case "Sticker::Sticker::Unstick":
                this.state.unstick(layer);
                break;
            case "Sticker::Sticker::Stick":
                final ArrayList bases = ArrayList();
                this.collect(this.p(2), bases);
                if (!bases.isEmpty()) {
                    GDGameLayer base = this.sourceLayer(bases);
                    if (this.instanceFilters.length > 0 && bases.size() > 1) {
                        for (GDGameLayer candidate in jiterate<GDGameLayer>(bases)) {
                            if (GDInstruction.intersects(layer, candidate)) {
                                base = candidate;
                                break;
                            }
                        }
                    }
                    this.state.stick(layer, base);
                }
                break;
            case "SetObjectVariableAsBoolean":
            case "SetBooleanObjectVariable":
                if (("Toggle".toLowerCase() == this.p(2).toLowerCase())) {
                    this.toggle(layer.gdObject, this.p(1));
                } else {
                    this.variables.set(layer.gdObject, this.p(1), Boolean.parseBoolean(this.p(2)) || ("yes" == this.p(2)));
                }
                break;
            case "ToggleObjectVariableAsBoolean":
                this.toggle(layer.gdObject, this.p(1));
                break;
            case "PushStringToObjectVariable":
                this.variables.pushString(layer.gdObject, this.p(1), this.s(2));
                break;
            case "ObjectVariableRemoveAt":
                this.variables.resize(layer.gdObject, this.p(1), JMath.toInt32(this.n(2)), 0.0, false);
                break;
            case "PushNumberToObjectVariable":
                this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true);
                break;
            default:
                final String effect = this.s(1);
                if (!layer.gdObject.hasEffect(effect)) {
                    return;
                }
                final HashMap effects = this.state.effects(layer);
                if ((this.type == "EnableEffect")) {
                    effects.put(effect, jstr(("yes" == this.p(2)) || ("oui" == this.p(2))));
                } else {
                    effects.put(jstr(effect) + "/" + jstr(this.s(2)), ((this.type == "SetEffectDoubleParameter") ? jdstr(this.n(3)) : this.s(3)));
                }
                this.applyEffectColor(layer, effect, effects);
        }
    }
    

    static int tintColor(dynamic color) {
        if (color.length == 7 && color.startsWith("#")) {
            return -16777216 | Integer.parseInt(color.substring(1), 16);
        }
        final int first = JString.indexOf(color, 59);
        final int last = JString.lastIndexOf(color, 59);
        if (first < 1 || last <= first) {
            throw JException('NumberFormatException', color);
        }
        return BasicColorUtil.getInstance().getARGB(255, Integer.parseInt(color.substring(0, first).trim()), Integer.parseInt(color.substring(jint(first + 1), last).trim()), Integer.parseInt(color.substring(jint(last + 1)).trim()));
    }
    

    void applyEffectColor(dynamic layer, String effect, HashMap effects) {
        final String color = effects.getOrDefault(jstr(effect) + "/color", "");
        if (("false" == effects.get(effect))) {
            if ((effect == effects.get("/activeColor")) && this.state.originalColors.containsKey(layer)) {
                layer.gdObject.basicColor = this.state.originalColors.remove(layer);
                layer.setBasicColor(layer.gdObject.basicColor);
                effects.remove("/activeColor");
            }
            return;
        }
        if (color.isEmpty) {
            return;
        }
        int argb = 0;
        try {
            argb = GDInstruction.tintColor(color);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            if (jIsException(jcaught, 'NumberFormatException')) {
                final dynamic invalidColor = jcaught;
            return;
            } else {
                rethrow;
            }
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor);
        }
        effects.put("/activeColor", effect);
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb);
        layer.setBasicColor(layer.gdObject.basicColor);
    }
    

    static int clamp(int offset, int min, int max, int size) {
        if (jint(max - min) < size) {
            return jint(min + jint((max - min - size)) ~/ 2);
        }
        return JMath.maxInt(min, JMath.minInt(offset, jint(max - size)));
    }
    

    @override
    double expressionProperty(covariant GDObject anyType, covariant String name) {
        if (("ClampCamera" == this.type) || ("SetCameraCenterX" == this.type) || ("SetCameraCenterY" == this.type)) {
            if (("X" == name)) {
                return (jint(anyType.X() + (this.state.cameraLeft(anyType.gdLayerName) as int) - (this.state.projectedOrigin(anyType.gdLayerName, true) as int))).toDouble();
            }
            if (("Y" == name)) {
                return (jint(anyType.Y() + (this.state.cameraTop(anyType.gdLayerName) as int) - (this.state.projectedOrigin(anyType.gdLayerName, false) as int))).toDouble();
            }
        }
        return super.expressionProperty(anyType, name);
    }
    

    dynamic pickedViewLayer() {
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.context)) {
            if (layer != null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return this.selection.get(0);
    }
    

    void clampCamera() {
        final String name = this.s(5);
        final int width = this.util.SceneWindowWidth();
        final int height = this.util.SceneWindowHeight();
        final double zoom = this.state.cameraZoom(name);
        final int visibleWidth = JMath.maxInt(1, jint(JMath.round((width).toDouble() / zoom)));
        final int visibleHeight = JMath.maxInt(1, jint(JMath.round((height).toDouble() / zoom)));
        final int dx = jint((width - visibleWidth)) ~/ 2;
        final int dy = jint((height - visibleHeight)) ~/ 2;
        final int left = jint(JMath.toInt32(this.n(1)) - dx);
        final int top = jint(JMath.toInt32(this.n(2)) - dy);
        final int right = jint(JMath.toInt32(this.n(3)) - dx);
        final int bottom = jint(JMath.toInt32(this.n(4)) - dy);
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight);
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight));
    }
    

    bool moveCamera(bool horizontal) {
        final String name = this.s(3);
        final int left = this.state.cameraLeft(name);
        final int top = this.state.cameraTop(name);
        final int halfSize = ((horizontal ? this.util.SceneWindowWidth() : this.util.SceneWindowHeight())) ~/ 2;
        final int center = jint(((horizontal ? left : top)) + halfSize);
        final double operand = this.n(2);
        int next = 0;
        switch (this.p(1)) {
            case "+":
                next = JMath.toInt32(((center).toDouble() + operand));
                break;
            case "-":
                next = JMath.toInt32(((center).toDouble() - operand));
                break;
            case "*":
                next = JMath.toInt32(((center).toDouble() * operand));
                break;
            case "/":
                if (operand == 0.0) {
                    return false;
                }
                next = JMath.toInt32(((center).toDouble() / operand));
                break;
            case "=":
            case "":
                next = JMath.toInt32(operand);
                break;
            default:
                throw JException('IllegalArgumentException', "Camera operator " + jstr(this.p(1)));
        }
        if (this.roomView) {
            this.state.centerWorldView(name, (horizontal ? jint(next - halfSize) : left), (horizontal ? top : jint(next - halfSize)));
        } else {
            this.setCameraOrigin(name, (horizontal ? jint(next - halfSize) : left), (horizontal ? top : jint(next - halfSize)));
        }
        return true;
    }
    

    void setCameraOrigin(String name, int nextX, int nextY) {
        if (this.state.hasPhysics() || this.state.platforms.hasBodies()) {
            this.state.centerWorldView(name, nextX, nextY);
            return;
        }
        final int deltaX = jint(this.state.cameraLeft(name) - nextX);
        final int deltaY = jint(this.state.cameraTop(name) - nextY);
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        final dynamic manager = this.state.layerManager;
        if (manager != null) {
            for (int i = 0; i < manager.getSize(); i++) {
                if ((manager.getLayerAt(i) is GDGameLayer)) {
                    final GDGameLayer layer = jJavaCast<GDGameLayer>(manager.getLayerAt(i));
                    if ((name == layer.gdObject.gdLayerName)) {
                        layer.setPosition(jint(layer.getXP() + deltaX), jint(layer.getYP() + deltaY), layer.getZP());
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
            }
        }
        this.state.cameraX.put(name, nextX);
        this.state.cameraY.put(name, nextY);
    }
    

    static double hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far) {
        double enter = 0.0;
        double exit = 1.0;
        if (dx == 0.0) {
            if (x < left || x > right) {
                return Double.NaN;
            }
        } else {
            enter = JMath.maxDouble(enter, (((dx > 0.0 ? left : right)) - x) / dx);
            exit = JMath.minDouble(exit, (((dx > 0.0 ? right : left)) - x) / dx);
        }
        if (dy == 0.0) {
            if (y < top || y > bottom) {
                return Double.NaN;
            }
        } else {
            enter = JMath.maxDouble(enter, (((dy > 0.0 ? top : bottom)) - y) / dy);
            exit = JMath.minDouble(exit, (((dy > 0.0 ? bottom : top)) - y) / dy);
        }
        return (enter > exit ? Double.NaN : (far ? exit : enter));
    }
    

    static double boxHit(GDInstructionState state, double distance, double left, double top, double right, double bottom, double z, double depth) {
        final double dx = state.rayDX * distance;
        final double dy = state.rayDY * distance;
        double entry = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false);
        double exit = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true);
        final double dz = state.rayDZ * distance;
        if (dz == 0.0) {
            if (state.rayZ < z || state.rayZ > z + depth) {
                return Double.NaN;
            }
        } else {
            entry = JMath.maxDouble(entry, (((dz > 0.0 ? z : z + depth)) - state.rayZ) / dz);
            exit = JMath.minDouble(exit, (((dz > 0.0 ? z + depth : z)) - state.rayZ) / dz);
        }
        return (entry <= exit ? entry * distance : Double.NaN);
    }
    

    bool castViewRay(dynamic picked) {
        if (!this.state.hasViewRay) {
            throw JException('IllegalStateException', "Camera view ray unavailable");
        }
        final double range = this.n(2);
        if (!(range > 0.0)) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        int best = -1;
        double nearest = Double.POSITIVE_INFINITY;
        for (int index = 0; index < this.selection.size(); index++) {
            final GDGameLayer layer = this.selection.get(index);
            if (layer.isDestroyed()) {
                continue;
            }
            final GDObject anyType = layer.gdObject;
            if (!this.variables.has(anyType, "ProjectionDepth")) {
                continue;
            }
            final double z = JBox.doubleValue((jJavaCast<num>(this.variables.get(anyType, "ProjectionZ"))));
            final double depth = JBox.doubleValue((jJavaCast<num>(this.variables.get(anyType, "ProjectionDepth"))));
            final double hit = GDInstruction.boxHit(this.state, range, (anyType.X()).toDouble(), (anyType.Y()).toDouble(), (anyType.X2()).toDouble(), (anyType.Y2()).toDouble(), z, depth);
            if (hit < nearest) {
                nearest = hit;
                best = index;
            }
        }
        if (best < 0) {
            return false;
        }
        this.state.intersectionX = this.state.rayX + nearest * this.state.rayDX;
        this.state.intersectionY = this.state.rayY + nearest * this.state.rayDY;
        this.pick(picked, this.selection.get(best));
        return true;
    }
    

    GDInstruction withRayMask(String name, int animation, List<List<double>?> polygons) {
        final List<RayMask?> masks = List<RayMask?>.filled(jint(this.rayMasks.length + 1), null);
        JSystem.arraycopy(this.rayMasks, 0, masks, 0, this.rayMasks.length);
        masks[this.rayMasks.length] = RayMask(name, animation, polygons);
        this.rayMasks = masks;
        return this;
    }
    

    static double hitPolygon(List<double> points, double x, double y, double dx, double dy, bool far) {
        double best = Double.NaN;
        for (int i = 0; i < points.length; i = jint(i + 2)) {
            final int next = (jint((i + 2))).remainder((points.length as int));
            final double edgeX = points[next] - points[i];
            final double edgeY = points[next + 1] - points[i + 1];
            final double cross = dx * edgeY - dy * edgeX;
            if ((cross).abs() < 1e-10) {
                continue;
            }
            final double px = points[i] - x;
            final double py = points[i + 1] - y;
            final double t = (px * edgeY - py * edgeX) / cross;
            final double u = (px * dy - py * dx) / cross;
            if (u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0) {
                continue;
            }
            if (Double.isNaN(best) || ((far ? t > best : t < best))) {
                best = t;
            }
        }
        return best;
    }
    

    double spriteHit(GDObject anyType, double x, double y, double dx, double dy, bool far) {
        for (RayMask mask in jiterate<RayMask>(this.rayMasks)) {
            if (!(mask.name == anyType.name) || mask.animation != anyType.animation) {
                continue;
            }
            if (anyType.scaleX == 0.0 || anyType.scaleY == 0.0) {
                return Double.NaN;
            }
            final double originX = ((anyType.scaleX < 0.0 ? anyType.X2() : anyType.X())).toDouble();
            final double originY = ((anyType.scaleY < 0.0 ? anyType.Y2() : anyType.Y())).toDouble();
            double best = Double.NaN;
            for (List<double> polygon in jiterate<List<double>>(mask.polygons)) {
                final double t = GDInstruction.hitPolygon(polygon, (x - originX) / anyType.scaleX, (y - originY) / anyType.scaleY, dx / anyType.scaleX, dy / anyType.scaleY, far);
                if (Double.isNaN(best) || ((far ? t > best : t < best))) {
                    best = t;
                }
            }
            return best;
        }
        return GDInstruction.hit(x, y, dx, dy, (anyType.X()).toDouble(), (anyType.Y()).toDouble(), (anyType.X2()).toDouble(), (anyType.Y2()).toDouble(), far);
    }
    

    bool raycast(dynamic picked) {
        final double x = this.n(1);
        final double y = this.n(2);
        final bool polar = (this.type == "Raycast");
        final double first = this.n(3);
        final double second = this.n(4);
        final double dx = (polar ? JMath.cos(JMath.toRadians(first)) * second : first - x);
        final double dy = (polar ? JMath.sin(JMath.toRadians(first)) * second : second - y);
        final bool far = this.inverted;
        double best = ((far ? -1 : 2)).toDouble();
        int found = -1;
        for (int i = 0; i < this.selection.size(); i++) {
            final GDObject anyType = this.selection.get(i).gdObject;
            final double radians = JMath.toRadians(((polar ? anyType.Angle_Method() : 0)).toDouble());
            final double cos = JMath.cos(radians);
            final double sin = JMath.sin(radians);
            final double ox = x + this.originX * (anyType.scaleX).abs() - (anyType.CenterX()).toDouble();
            final double oy = y + this.originY * (anyType.scaleY).abs() - (anyType.CenterY()).toDouble();
            final double fraction = this.spriteHit(anyType, (anyType.CenterX()).toDouble() + ox * cos + oy * sin, (anyType.CenterY()).toDouble() + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far);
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
            final GDInstanceSelection hits = this.state.picks(this.resultNode);
            for (GDGameLayer target in jiterate<GDGameLayer>(this.selection)) {
                hits.consider(target);
            }
            hits.include(this.selection.get(found));
        }
        this.pick(picked, this.selection.get(found));
        return true;
    }
}

class RayMask {
    dynamic name;
    int animation = 0;
    late List<List<double>?> polygons;

    // Java field initializers run after the base constructor
    void initFieldsRayMask() {
        
        
        
    }
        

        RayMask(String name, int animation, List<List<double>?> polygons) {
            this.initFieldsRayMask();
            this.name = name;
            this.animation = animation;
            this.polygons = polygons;
        }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDInstructionAnon1 implements Runnable {
    final Function jf_run_1;

    JGDInstructionAnon1(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}


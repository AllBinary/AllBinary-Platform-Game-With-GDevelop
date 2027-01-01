// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.lang.reflect.Array
// import java.lang.reflect.Field
// import java.lang.reflect.Modifier
// import org.allbinary.game.configuration.persistance.GDStructure
// import java.util.HashMap
// import java.util.IdentityHashMap
// import java.util.Map
// import java.util.ArrayList
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDMarchingField
// import org.allbinary.game.layer.GDRectanglePath
// import org.allbinary.game.layer.GDStrokeSurface
// import org.allbinary.game.layer.GDWorldImage
// import javax.microedition.lcdui.Image
// import org.allbinary.game.layer.GDRenderView
// import org.allbinary.game.layer.GDChatBubble
// import org.allbinary.game.layer.GDRichText
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.game.layer.SoftJoystickInterface
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDScreenshot
// import org.allbinary.game.layout.GDPointer
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDObject
// import org.allbinary.input.motion.button.TouchScreenFactory
// import org.allbinary.input.motion.button.TouchScreenTypesFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.util.BasicArrayList
// import org.json.me.JSONArray
// import org.json.me.JSONObject

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
@global export class GDInstruction extends GDInstructionOperands {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstruction";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDInstruction.jclinitDone) return;
        const jsaved = JThrowable.take(); GDInstruction.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDInstruction.jclinitDone = true;
        GDInstruction.jclinit_NO_PICK(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_ORBIT(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_RECOLOR_IMAGES(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_RECOLOR_NAMES(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_SAVE_BINDINGS(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_TESTER_CONTROLS(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_DEFAULTS(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_HEALTH_DEFAULTS(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_CONTACT(); if (JThrowable.pending !== null) return;
        GDInstruction.jclinit_NO_MASKS(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NO_PICK: StaticArray<GDGameLayer | null> | null = null;
    static get NO_PICK(): StaticArray<GDGameLayer | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_PICK;
    }
    static set NO_PICK(value: StaticArray<GDGameLayer | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_PICK = value;
    }
    static jclinit_NO_PICK(): void {
        GDInstruction.jv_NO_PICK = new StaticArray<GDGameLayer | null>(0);
    }
    @lazy static jv_NO_ORBIT: Orbit | null = null;
    static get NO_ORBIT(): Orbit | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_ORBIT;
    }
    static set NO_ORBIT(value: Orbit | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_ORBIT = value;
    }
    static jclinit_NO_ORBIT(): void {
        GDInstruction.jv_NO_ORBIT = new Orbit().jinit_Orbit_0();
    }
    @lazy static jv_NO_RECOLOR_IMAGES: StaticArray<StaticArray<GDWorldImage | null> | null> | null = null;
    static get NO_RECOLOR_IMAGES(): StaticArray<StaticArray<GDWorldImage | null> | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_RECOLOR_IMAGES;
    }
    static set NO_RECOLOR_IMAGES(value: StaticArray<StaticArray<GDWorldImage | null> | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_RECOLOR_IMAGES = value;
    }
    static jclinit_NO_RECOLOR_IMAGES(): void {
        GDInstruction.jv_NO_RECOLOR_IMAGES = JArrays.new2<GDWorldImage | null>(0, 0);
    }
    @lazy static jv_NO_RECOLOR_NAMES: StaticArray<StaticArray<string | null> | null> | null = null;
    static get NO_RECOLOR_NAMES(): StaticArray<StaticArray<string | null> | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_RECOLOR_NAMES;
    }
    static set NO_RECOLOR_NAMES(value: StaticArray<StaticArray<string | null> | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_RECOLOR_NAMES = value;
    }
    static jclinit_NO_RECOLOR_NAMES(): void {
        GDInstruction.jv_NO_RECOLOR_NAMES = JArrays.new2<string | null>(0, 0);
    }
    @lazy static jv_NO_SAVE_BINDINGS: Definition | null = null;
    static get NO_SAVE_BINDINGS(): Definition | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_SAVE_BINDINGS;
    }
    static set NO_SAVE_BINDINGS(value: Definition | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_SAVE_BINDINGS = value;
    }
    static jclinit_NO_SAVE_BINDINGS(): void {
        GDInstruction.jv_NO_SAVE_BINDINGS = new Definition().jinit_Definition_0();
    }
    @lazy static jv_NO_TESTER_CONTROLS: StaticArray<StaticArray<string | null> | null> | null = null;
    static get NO_TESTER_CONTROLS(): StaticArray<StaticArray<string | null> | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_TESTER_CONTROLS;
    }
    static set NO_TESTER_CONTROLS(value: StaticArray<StaticArray<string | null> | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_TESTER_CONTROLS = value;
    }
    static jclinit_NO_TESTER_CONTROLS(): void {
        GDInstruction.jv_NO_TESTER_CONTROLS = JArrays.new2<string | null>(0, 0);
    }
    @lazy static jv_NO_DEFAULTS: StaticArray<string | null> | null = null;
    static get NO_DEFAULTS(): StaticArray<string | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_DEFAULTS;
    }
    static set NO_DEFAULTS(value: StaticArray<string | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_DEFAULTS = value;
    }
    static jclinit_NO_DEFAULTS(): void {
        GDInstruction.jv_NO_DEFAULTS = new StaticArray<string | null>(0);
    }
    @lazy static jv_NO_HEALTH_DEFAULTS: StaticArray<StaticArray<string | null> | null> | null = null;
    static get NO_HEALTH_DEFAULTS(): StaticArray<StaticArray<string | null> | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_HEALTH_DEFAULTS;
    }
    static set NO_HEALTH_DEFAULTS(value: StaticArray<StaticArray<string | null> | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_HEALTH_DEFAULTS = value;
    }
    static jclinit_NO_HEALTH_DEFAULTS(): void {
        GDInstruction.jv_NO_HEALTH_DEFAULTS = JArrays.new2<string | null>(0, 0);
    }
    @lazy static jv_NO_CONTACT: StaticArray<f64> | null = null;
    static get NO_CONTACT(): StaticArray<f64> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_CONTACT;
    }
    static set NO_CONTACT(value: StaticArray<f64> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_CONTACT = value;
    }
    static jclinit_NO_CONTACT(): void {
        GDInstruction.jv_NO_CONTACT = new StaticArray<f64>(0);
    }
    static readonly BOMB_CELL: i32 = 48;
    static readonly BOMB_CLEARANCE: i32 = 59;
    static readonly BOMB_DEPTH: i32 = 10;
    @lazy static jv_NO_MASKS: StaticArray<RayMask | null> | null = null;
    static get NO_MASKS(): StaticArray<RayMask | null> | null {
        GDInstruction.jclinit();
        return GDInstruction.jv_NO_MASKS;
    }
    static set NO_MASKS(value: StaticArray<RayMask | null> | null) {
        GDInstruction.jclinit();
        GDInstruction.jv_NO_MASKS = value;
    }
    static jclinit_NO_MASKS(): void {
        GDInstruction.jv_NO_MASKS = new StaticArray<RayMask | null>(0);
    }
    type: string | null = null;
    parameters: StaticArray<string | null> | null = null;
    inverted: bool = false;
    channels: StaticArray<BasicArrayList | null> | null = null;
    seenSubmissions: i32 = 0;
    creationBindings: JArrayList | null = null;
    orbitDefaults: Orbit | null = null;
    namedObjects: JHashMap | null = null;
    dungeonImages: JHashMap | null = null;
    sliceImages: JHashMap | null = null;
    recolorImages: StaticArray<StaticArray<GDWorldImage | null> | null> | null = null;
    recolorNames: StaticArray<StaticArray<string | null> | null> | null = null;
    targetCollision: i32 = 0;
    maskAnchorX: f64 = 0.0;
    maskAnchorY: f64 = 0.0;
    collisionContext: StaticArray<GDGameLayer | null> | null = null;
    createSource: StaticArray<GDGameLayer | null> | null = null;
    collisionActionOffset: i32 = 0;
    choiceBounds: StaticArray<i32> | null = null;
    choiceName: string | null = null;
    selectionBoxes: StaticArray<GDExtensionObjectList | null> | null = null;
    boxColor: i32 = 0;
    drawingStyle: bool = false;
    roomView: bool = false;
    initialMotionSetting: f64 = 0.0;
    floodTiles: StaticArray<GDExtensionObjectList | null> | null = null;
    bubble: GDChatBubble | null = null;
    bubbleText: StaticArray<GDExtensionObjectList | null> | null = null;
    bubbleInitial: StaticArray<string | null> | null = null;
    resultNode: i32 = 0;
    saveBindings: Definition | null = null;
    sceneConditionArguments: i32 = 0;
    noticeDistance: f64 = 0.0;
    noticeSeconds: f64 = 0.0;
    directoryResult: string | null = null;
    testerControls: StaticArray<StaticArray<string | null> | null> | null = null;
    testerWidth: i32 = 0;
    testerHeight: i32 = 0;
    testerSceneWidth: i32 = 0;
    testerSceneHeight: i32 = 0;
    absorptionSource: i32 = 0;
    absorptionTarget: i32 = 0;
    numberFilters: JArrayList | null = null;
    stringFilters: JArrayList | null = null;
    captionFilters: JArrayList | null = null;
    behaviorExpressions: JHashMap | null = null;
    behaviorAction: bool = false;
    behaviorDefaults: StaticArray<string | null> | null = null;
    accumulatedForce: bool = false;
    healthDefaults: StaticArray<StaticArray<string | null> | null> | null = null;
    swipeSeconds: f64 = 0.0;
    swipeDistance: f64 = 0.0;
    pointerFilter: bool = false;
    buttonFilter: string | null = null;
    buttonInverted: bool = false;
    originX: f64 = 0.0;
    originY: f64 = 0.0;
    objectSlot: i32 = 0;
    createdOrbitTarget: bool = false;
    fieldCellWidth: i32 = 0;
    fieldCellHeight: i32 = 0;
    newestStackMember: bool = false;
    platformCollisionSelection: bool = false;
    collisionSlot: i32 = 0;
    iteratedCollisionTarget: bool = false;
    pairSelection: bool = false;
    movingPair: bool = false;
    pairFrame: i64 = 0;
    previousPairX: i32 = 0;
    previousPairY: i32 = 0;
    unlinkOnDelete: bool = false;
    cameraPointer: i32 = 0;
    previousPointerX: i32 = 0;
    previousPointerY: i32 = 0;
    distanceTargets: bool = false;
    spawnTarget: StaticArray<GDExtensionObjectList | null> | null = null;
    rayMasks: StaticArray<RayMask | null> | null = null;

    jfields_GDInstruction(): void {
    
    
    
    
    this.seenSubmissions = 0;
    this.creationBindings = new JArrayList().jinit_JArrayList_0();
    this.orbitDefaults = GDInstruction.NO_ORBIT;
    this.namedObjects = new JHashMap().jinit_JHashMap_0();
    this.dungeonImages = new JHashMap().jinit_JHashMap_0();
    this.sliceImages = new JHashMap().jinit_JHashMap_0();
    this.recolorImages = GDInstruction.NO_RECOLOR_IMAGES;
    this.recolorNames = GDInstruction.NO_RECOLOR_NAMES;
    this.targetCollision = -1;
    this.maskAnchorX = 0.0;
    this.maskAnchorY = 0.0;
    this.collisionContext = GDInstruction.NO_PICK;
    this.createSource = GDInstruction.NO_PICK;
    this.collisionActionOffset = -1;
    this.choiceBounds = new StaticArray<i32>(0);
    this.choiceName = "";
    this.selectionBoxes = new StaticArray<GDExtensionObjectList | null>(0);
    this.boxColor = 0;
    this.drawingStyle = false;
    this.roomView = false;
    this.initialMotionSetting = 0.0;
    this.floodTiles = new StaticArray<GDExtensionObjectList | null>(0);
    this.bubble = GDChatBubble.NONE;
    this.bubbleText = new StaticArray<GDExtensionObjectList | null>(0);
    this.bubbleInitial = new StaticArray<string | null>(0);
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
    this.numberFilters = new JArrayList().jinit_JArrayList_0();
    this.stringFilters = new JArrayList().jinit_JArrayList_0();
    this.captionFilters = new JArrayList().jinit_JArrayList_0();
    this.behaviorExpressions = new JHashMap().jinit_JHashMap_0();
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
    this.pairFrame = (<i64>(-1));
    this.previousPairX = 0;
    this.previousPairY = 0;
    this.unlinkOnDelete = false;
    this.cameraPointer = -1;
    this.previousPointerX = 0;
    this.previousPointerY = 0;
    this.distanceTargets = false;
    this.spawnTarget = new StaticArray<GDExtensionObjectList | null>(1);
    this.rayMasks = GDInstruction.NO_MASKS;
    }
    

    jinit_GDInstruction_6(scene: GDSceneGlobals | null, game: GDGlobals | null, channels: StaticArray<BasicArrayList | null> | null, type: string | null, inverted: bool, parameters: StaticArray<string | null> | null): GDInstruction {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDInstructionOperands_2(scene, game);
        this.jfields_GDInstruction();
        this.type = type;
        if (JString.equals1("DialogueTree::KeyPressed", type) || JString.equals1("DialogueTree::KeyReleased", type) || JString.equals1("KeyFromTextPressed", type) || JString.equals1("KeyFromTextReleased", type) || JString.equals1("AnyKeyPressed", type) || JString.equals1("AnyKeyReleased", type)) { if (JThrowable.pending !== null) return this;
            GDGameInputProcessor.registerLetterInput(scene); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.inverted = inverted;
        this.channels = channels;
        this.parameters = parameters;
        return this;
    }
    

    isSubmitted(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let submissions: i32 = jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).submissions(layer); if (JThrowable.pending !== null) return false;
        let submitted: bool = submissions > this.seenSubmissions;
        this.seenSubmissions = submissions;
        return submitted;
    }
    

    withDungeonObject(name: string | null, image: string | null, binding: GDExtensionObjectList | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.dungeonImages!.put(name, image); if (JThrowable.pending !== null) return null;
        return this.withNamedObject(name, binding);
    }
    

    withRecolorFrames(names: StaticArray<StaticArray<string | null> | null> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.recolorNames = names;
        return this;
    }
    

    recolor(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.recolorImages!.length == 0) {
            if (this.recolorNames!.length == 0) {
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(jstr("Missing Recolorizer frames ") + jstr(layer!.gdObject!.name))); return; }
            } if (JThrowable.pending !== null) return;
            let images: StaticArray<StaticArray<GDWorldImage | null> | null> | null = new StaticArray<StaticArray<GDWorldImage | null> | null>(this.recolorNames!.length);
            for (let i: i32 = 0; i < this.recolorNames!.length; i++) {
                let names: StaticArray<string | null> | null = JArrays.get(this.recolorNames, i); if (JThrowable.pending !== null) return;
                if (names!.length == 0) {
                    { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(jstr("Empty Recolorizer animation ") + jstr(i))); return; }
                } if (JThrowable.pending !== null) return;
                JArrays.put(images, i, new StaticArray<GDWorldImage | null>(names!.length)); if (JThrowable.pending !== null) return;
                for (let j: i32 = 0; j < names!.length; j++) {
                    JArrays.put(JArrays.get(images, i), j, JArrays.get(this.state!.worldImage(JArrays.get(names, j)), 0)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.recolorImages = images;
        } if (JThrowable.pending !== null) return;
        let from: i32 = GDInstruction.tintColor(this.s(2)); if (JThrowable.pending !== null) return;
        let to: i32 = (JString.contains1(jsnp(this.p(3)), "RandomColor::") ? this.util!.Random_1_int(0xffffff) : GDInstruction.tintColor(this.s(3))); if (JThrowable.pending !== null) return;
        { const jo = layer; const jt = new GDRecolorizer().jinit_GDRecolorizer_3(layer!.recolorizer, this.recolorImages, new Rule().jinit_Rule_5(from, to, this.n(4), this.n(5), this.n(6))); if (JThrowable.pending !== null) return; jo!.recolorizer = jt; }; if (JThrowable.pending !== null) return;
    }
    

    withSliceSource(name: string | null, resource: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.sliceImages!.put(name, resource); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    sliceObjects(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let factory: GDExtensionObjectList | null = changetype<GDExtensionObjectList | null>(this.namedObjects!.get(this.p(2))); if (JThrowable.pending !== null) return false;
        if (factory == null) {
            return false;
        }
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let source: GDGameLayer | null = this.sourceLayer(this.selection); if (JThrowable.pending !== null) return false;
        if (source == null || !source!.isVisible()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let path: string | null = this.sliceImages!.get(source!.gdObject!.name); if (JThrowable.pending !== null) return false;
        if (path == null || JString.isEmpty0(path)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let image: Image | null = GDWorldImage.load(path); if (JThrowable.pending !== null) return false;
        let width: i32 = source!.gdObject!.width;
        let height: i32 = source!.gdObject!.height;
        let columns: i32 = JMath.max(1, JMath.toInt(this.n(3))); if (JThrowable.pending !== null) return false;
        let rows: i32 = JMath.max(1, JMath.toInt(this.n((JString.isEmpty0(jsnp(this.p(6))) ? 4 : 6)))); if (JThrowable.pending !== null) return false;
        let dx: i32 = JMath.max(1, JMath.roundf((<f32>(width)) / (<f32>(columns)))); if (JThrowable.pending !== null) return false;
        let dy: i32 = JMath.max(1, JMath.roundf((<f32>(height)) / (<f32>(rows)))); if (JThrowable.pending !== null) return false;
        let pixels: StaticArray<i32> | null = new StaticArray<i32>(image!.getWidth() * image!.getHeight()); if (JThrowable.pending !== null) return false;
        image!.getRGB(pixels, 0, image!.getWidth(), 0, 0, image!.getWidth(), image!.getHeight()); if (JThrowable.pending !== null) return false;
        let surface: StaticArray<GDWorldImage | null> | null = StaticArray.fromArray<GDWorldImage | null>([new GDWorldImage().jinit_GDWorldImage_1_Image(Image.createRGBImage(StaticArray.fromArray<i32>([(<i32><u32>0xffffffff)]), 1, 1, true))]); if (JThrowable.pending !== null) return false;
        let created: bool = false;
        for (let y: i32 = 0; y < height; y += dy) {
            let h: i32 = JMath.min(height - y, dy); if (JThrowable.pending !== null) return false;
            let scan: i32 = jidiv(<i32>((y + h / 2) * image!.getHeight()), <i32>(height)) * image!.getWidth(); if (JThrowable.pending !== null) return false;
            for (let x: i32 = 0; x < width; x += dx) {
                let w: i32 = JMath.min(width - x, dx); if (JThrowable.pending !== null) return false;
                let pixel: i32 = JArrays.get(pixels, scan + jidiv(<i32>((x + w / 2) * image!.getWidth()), <i32>(width))); if (JThrowable.pending !== null) return false;
                if ((pixel >>> 24) == 0) {
                    continue;
                }
                let part: GDGameLayer | null = factory!.create(this.state, source!.gdObject!.X() + x, source!.gdObject!.Y() + y, source!.gdObject!.gdLayerName); if (JThrowable.pending !== null) return false;
                part!.gdObject!.updateSize(w, h); if (JThrowable.pending !== null) return false;
                part!.updateSize(); if (JThrowable.pending !== null) return false;
                part!.worldImage = surface;
                { const jo = part!.gdObject; const jt = this.util!.createTint(pixel); if (JThrowable.pending !== null) return false; jo!.basicColor = jt; }; if (JThrowable.pending !== null) return false;
                part!.setBasicColor(part!.gdObject!.basicColor); if (JThrowable.pending !== null) return false;
                part!.linkedGDGameLayerList!.add(source); if (JThrowable.pending !== null) return false;
                source!.linkedGDGameLayerList!.add(part); if (JThrowable.pending !== null) return false;
                this.pick(picked, part); if (JThrowable.pending !== null) return false;
                created = true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return created;
    }
    

    withNamedObject(name: string | null, binding: GDExtensionObjectList | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.namedObjects!.put(name, binding); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withMaskAnchor(x: f64, y: f64): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.maskAnchorX = x;
        this.maskAnchorY = y;
        return this;
    }
    

    withCreateSource(context: StaticArray<GDGameLayer | null> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.createSource = context;
        return this;
    }
    

    withCollisionActionContext(context: StaticArray<GDGameLayer | null> | null, secondOffset: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.collisionContext = context;
        this.collisionActionOffset = secondOffset;
        return this;
    }
    

    withCollisionTargets(node: i32, context: StaticArray<GDGameLayer | null> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.targetCollision = node;
        this.collisionContext = context;
        return this;
    }
    

    withChoices(name: string | null, bounds: StaticArray<i32> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.choiceName = name;
        this.choiceBounds = bounds;
        return this;
    }
    

    withDrawingStyle(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.drawingStyle = true;
        return this;
    }
    

    withSelectionBox(binding: GDExtensionObjectList | null, color: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.selectionBoxes = StaticArray.fromArray<GDExtensionObjectList | null>([binding]);
        this.boxColor = color;
        return this;
    }
    

    gridCell(): bool {
        if (JThrowable.pending !== null) return false;
        let snap: bool = JString.equals1(this.type, "TileMapTools::SnapOnTile"); if (JThrowable.pending !== null) return false;
        let remove: bool = JString.equals1(this.type, "TileMapTools::RemoveTileAtObject"); if (JThrowable.pending !== null) return false;
        let cursorIndex: i32 = (snap || remove ? 1 : 3);
        this.collect(this.p(cursorIndex), this.selection); if (JThrowable.pending !== null) return false;
        let maps: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(cursorIndex + 1), maps); if (JThrowable.pending !== null) return false;
        if (maps!.isEmpty() || this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let map: GDGameLayer | null = changetype<GDGameLayer | null>(maps!.get(0)); if (JThrowable.pending !== null) return false;
        let cursor: GDGameLayer | null = this.sourceLayer(this.selection); if (JThrowable.pending !== null) return false;
        let cell: i32 = map!.grid!.at(map, cursor); if (JThrowable.pending !== null) return false;
        if (snap) {
            map!.grid!.snap(map, cursor, cell); if (JThrowable.pending !== null) return false;
        } else if (remove) {
            map!.grid!.set(map, cell, -1); if (JThrowable.pending !== null) return false;
        } else if (JString.equals1(this.type, "TileMapTools::TileIdAtObject")) { if (JThrowable.pending !== null) return false;
            return this.inverted != (cell >= 0 && this.matches(map!.grid!.id(cell), 1));
        } else { if (JThrowable.pending !== null) return false;
            map!.grid!.set(map, cell, JMath.toInt(this.adjusted_2(map!.grid!.id(cell), 1))); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    withMotionSetting(initial: f64): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.initialMotionSetting = initial;
        return this;
    }
    

    withRoomView(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.roomView = true;
        return this;
    }
    

    withFloodTiles(tiles: GDExtensionObjectList | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.floodTiles = StaticArray.fromArray<GDExtensionObjectList | null>([tiles]);
        return this;
    }
    

    withBubbleText(binding: GDExtensionObjectList | null, initial: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        let count: i32 = this.bubbleText!.length;
        let labels: StaticArray<GDExtensionObjectList | null> | null = new StaticArray<GDExtensionObjectList | null>(count + 1);
        let initialValues: StaticArray<string | null> | null = new StaticArray<string | null>(count + 1);
        JSystem.arraycopy(this.bubbleText, 0, labels, 0, count); if (JThrowable.pending !== null) return null;
        JSystem.arraycopy(this.bubbleInitial, 0, initialValues, 0, count); if (JThrowable.pending !== null) return null;
        JArrays.put(labels, count, binding); if (JThrowable.pending !== null) return null;
        JArrays.put(initialValues, count, initial); if (JThrowable.pending !== null) return null;
        this.bubbleText = labels;
        this.bubbleInitial = initialValues;
        return this;
    }
    

    withBubbleColor(background: string | null, tag: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        { const jt = new GDChatBubble().jinit_GDChatBubble_2(background, tag); if (JThrowable.pending !== null) return null; this.bubble = jt; }; if (JThrowable.pending !== null) return null;
        return this;
    }
    

    bubbleString(index: i32): string | null {
        if (JThrowable.pending !== null) return null;
        if (index >= this.bubbleText!.length) {
            return "";
        }
        let label: GDExtensionObjectList | null = JArrays.get(this.bubbleText, index); if (JThrowable.pending !== null) return null;
        if (label!.instances!.size() == 0) { if (JThrowable.pending !== null) return null;
            let layer: GDGameLayer | null = label!.create(this.state, 0, 0, this.s(5)); if (JThrowable.pending !== null) return null;
            layer!.setText_1_String(JArrays.get(this.bubbleInitial, index)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let layer: GDGameLayer | null = changetype<GDGameLayer | null>(label!.instances!.get(0)); if (JThrowable.pending !== null) return null;
        if (index == 0) {
            layer!.chatBubble = this.bubble;
        } else {
            this.bubble!.nameLayer(layer); if (JThrowable.pending !== null) return null;
            layer!.gdObject!.setX_1_double(-layer!.gdObject!.width - 32); if (JThrowable.pending !== null) return null;
            layer!.updatePosition(); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return layer!.Text();
    }
    

    withSatellite(binding: GDExtensionObjectList | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.creationBindings!.add1(binding); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withOrbit(quantity: f64, speed: f64, radiusX: f64, radiusY: f64, spin: f64, offset: f64, depth: f64, fillGap: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        let defaults: Orbit | null = new Orbit().jinit_Orbit_0(); if (JThrowable.pending !== null) return null;
        defaults!.quantity = quantity;
        defaults!.speed = speed;
        defaults!.radiusX = radiusX;
        defaults!.radiusY = radiusY;
        defaults!.spin = spin;
        defaults!.angle = offset;
        defaults!.depth = JMath.toInt(depth);
        defaults!.fillGap = fillGap;
        this.orbitDefaults = defaults;
        return this;
    }
    

    orbit(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.state!.orbits!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.state!.orbits!.put(layer, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let behaviors: JHashMap | null = this.state!.orbits!.get(layer); if (JThrowable.pending !== null) return;
        let name: string | null = this.p(1); if (JThrowable.pending !== null) return;
        if (!behaviors!.containsKey(name)) { if (JThrowable.pending !== null) return;
            let defaults: Orbit | null = this.orbitDefaults;
            let initial: Orbit | null = new Orbit().jinit_Orbit_0(); if (JThrowable.pending !== null) return;
            initial!.quantity = defaults!.quantity;
            initial!.speed = defaults!.speed;
            initial!.radiusX = defaults!.radiusX;
            initial!.radiusY = defaults!.radiusY;
            initial!.spin = defaults!.spin;
            initial!.angle = defaults!.angle;
            initial!.depth = defaults!.depth;
            initial!.fillGap = defaults!.fillGap;
            behaviors!.put(name, initial); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let orbit: Orbit | null = changetype<Orbit | null>(behaviors!.get(name)); if (JThrowable.pending !== null) return;
        { const jsel = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return; switch (jsel) {
            case "SetRadiusX":
                { const jo = orbit; const jt = this.adjusted_2(orbit!.radiusX, 2); if (JThrowable.pending !== null) return; jo!.radiusX = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SetRadiusY":
                { const jo = orbit; const jt = this.adjusted_2(orbit!.radiusY, 2); if (JThrowable.pending !== null) return; jo!.radiusY = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SetQuantity":
                { const jo = orbit; const jt = this.adjusted_2(orbit!.quantity, 2); if (JThrowable.pending !== null) return; jo!.quantity = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SetOrbitAngularSpeed":
                { const jo = orbit; const jt = this.adjusted_2(orbit!.speed, 2); if (JThrowable.pending !== null) return; jo!.speed = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SetSpiningSpeed":
                { const jo = orbit; const jt = this.adjusted_2(orbit!.spin, 2); if (JThrowable.pending !== null) return; jo!.spin = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "AnimateOrbitingObjects":
                if (!this.creationBindings!.isEmpty()) { if (JThrowable.pending !== null) return;
                    orbit!.animate(this.state, layer, this.creationBindings!.get(0), this.util!.TimeDelta()); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(this.type)); return; }
        } } if (JThrowable.pending !== null) return;
    }
    

    withJoystick(binding: GDExtensionObjectList | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.creationBindings!.add1(binding); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withPoint(x: i32, y: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }
    

    withInstanceFilters(outputNode: i32, inputs: StaticArray<i32> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        if (outputNode >= 0) {
            this.resultNode = outputNode;
        }
        if (this.instanceFilters!.length == 0) {
            this.instanceFilters = inputs;
        } else if (inputs!.length > 0) {
            let combined: StaticArray<i32> | null = new StaticArray<i32>(this.instanceFilters!.length + inputs!.length);
            JSystem.arraycopy(this.instanceFilters, 0, combined, 0, this.instanceFilters!.length); if (JThrowable.pending !== null) return null;
            JSystem.arraycopy(inputs, 0, combined, this.instanceFilters!.length, inputs!.length); if (JThrowable.pending !== null) return null;
            this.instanceFilters = combined;
        } if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withPositionFilter(target: string | null, horizontal: bool, op: string | null, threshold: string | null, inverted: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.addPositionFilter(target, horizontal, op, threshold, inverted); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    parameterCount(): i32 {
        return this.parameters!.length;
    }
    

    p(index: i32): string | null {
        if (JThrowable.pending !== null) return null;
        let value: string | null = (index < this.parameters!.length ? JArrays.get(this.parameters, index) : ""); if (JThrowable.pending !== null) return null;
        if (JString.isEmpty0(value) && index < this.behaviorDefaults!.length) { if (JThrowable.pending !== null) return null;
            return JArrays.get(this.behaviorDefaults, index);
        } if (JThrowable.pending !== null) return null;
        return value;
    }
    

    n(index: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return this.number(this.p(index));
    }
    

    s(index: i32): string | null {
        if (JThrowable.pending !== null) return null;
        let expression: string | null = this.p(index); if (JThrowable.pending !== null) return null;
        if ((JString.startsWith1(expression, "ObjectVarToJSON(") || JString.startsWith1(expression, "this.gdUtil.ObjectVarToJSON(")) && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return null;
            let comma: i32 = JString.indexOf1(expression, (<u16>0x2C)); if (JThrowable.pending !== null) return null;
            if (comma > 0) {
                let source: string | null = this.structurePath(JString.substring2(expression, JString.indexOf1(expression, (<u16>0x28)) + 1, comma)); if (JThrowable.pending !== null) return null;
                let path: string | null = this.structurePath(JString.substring2(expression, comma + 1, JString.length0(expression) - 1)); if (JThrowable.pending !== null) return null;
                let layers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
                this.collect(source, layers); if (JThrowable.pending !== null) return null;
                if (layers!.isEmpty()) { if (JThrowable.pending !== null) return null;
                    return "";
                } if (JThrowable.pending !== null) return null;
                let anyType: GDObject | null = jnp(this.sourceLayer(layers)).gdObject; if (JThrowable.pending !== null) return null;
                if (!this.variables!.has(anyType, path)) { if (JThrowable.pending !== null) return null;
                    return "";
                } if (JThrowable.pending !== null) return null;
                let wrapper: JSONArray | null = new JSONArray().jinit_JSONArray_0(); if (JThrowable.pending !== null) return null;
                wrapper!.put(this.storageJson(this.variables!.get(anyType, path))); if (JThrowable.pending !== null) return null;
                let encoded: string | null = JObject.jtoString(wrapper); if (JThrowable.pending !== null) return null;
                return JString.substring2(encoded, 1, JString.length0(encoded) - 1);
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if ((JString.startsWith1(expression, "GlobalVarToJSON(") || JString.startsWith1(expression, "this.gdUtil.GlobalVarToJSON(")) && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return null;
            let path: string | null = this.structurePath(JString.substring2(expression, JString.indexOf1(expression, (<u16>0x28)) + 1, JString.length0(expression) - 1)); if (JThrowable.pending !== null) return null;
            return (this.variables!.has(this.game, path) ? GDInstructionOperands.stringValue(this.storageJson(this.variables!.get(this.game, path))) : "");
        } if (JThrowable.pending !== null) return null;
        return this.text(expression);
    }
    

    executeAwaited(continuation: StaticArray<GDNode | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.state!.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    execute_0(): bool {
        if (JThrowable.pending !== null) return false;
        return this.execute_2(-1, GDInstruction.NO_PICK);
    }
    

    executeIndex(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.execute_2(index, GDInstruction.NO_PICK);
    }
    

    executePicked(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.execute_2(-1, picked);
    }
    

    executeLinkSource(picked: StaticArray<GDGameLayer | null> | null, slot: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (slot < 0 || slot >= picked!.length || JArrays.get(picked, slot) == null || jnp(JArrays.get(picked, slot)).isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return this.execute_2(-1, StaticArray.fromArray<GDGameLayer | null>([JArrays.get(picked, slot)]));
    }
    

    linkCreated(created: GDGameLayer | null, source: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (created == null || source == null || created!.isDestroyed() || source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        GDInstruction.link(created, source); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    scaleCreatedText(created: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.context = GDInstruction.NO_PICK;
        this.selection!.clear(); if (JThrowable.pending !== null) return false;
        const jiterable_1 = created;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let layer: GDGameLayer | null = jiterable_1![jindex_1];
            if (layer != null && !layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                this.selection!.add(layer); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        for (this.selected = 0; (this.selected < this.selection!.size()) && JThrowable.pending === null; this.selected++) {
            this.change(this.selection!.get(this.selected)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return !this.selection!.isEmpty();
    }
    

    executeExtension(names: StaticArray<string | null> | null, objects: StaticArray<Object | null> | null, ints: StaticArray<i32> | null, longs: StaticArray<i64> | null, floats: StaticArray<f32> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.arguments_!.clear(); if (JThrowable.pending !== null) return false;
        let first: i32 = (names!.length > 0 && JString.isEmpty0(jsnp(JArrays.get(names, 0))) ? 1 : 0); if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "BuiltinAsync::ResolveAsyncEventsFunction")) { if (JThrowable.pending !== null) return false;
            if (first == 1 && objects != null && objects!.length > 0 && (JArrays.get(objects, 0) instanceof JRunnable)) { if (JThrowable.pending !== null) return false;
                jnp((changetype<JRunnable | null>(JArrays.get(objects, 0)))).run(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        for (let i: i32 = first; i < names!.length; i++) {
            if (objects != null && i < objects!.length && JArrays.get(objects, i) != null) { if (JThrowable.pending !== null) return false;
                let argument: Object | null = JArrays.get(objects, i); if (JThrowable.pending !== null) return false;
                if (JString.equals1(this.type, "CopyArgumentToVariable2") && jnp(JObject.jclassOf(argument)).isArray()) { if (JThrowable.pending !== null) return false;
                    let length: i32 = Array.getLength(argument); if (JThrowable.pending !== null) return false;
                    let copy: Object | null = Array.newInstance(jnp(JObject.jclassOf(argument)).getComponentType(), length); if (JThrowable.pending !== null) return false;
                    JSystem.arraycopy(argument, 0, copy, 0, length); if (JThrowable.pending !== null) return false;
                    this.arguments_!.put(JArrays.get(names, i), copy); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    this.arguments_!.put(JArrays.get(names, i), argument); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (ints != null && i < ints!.length) {
                this.arguments_!.put(JArrays.get(names, i), JArrays.get(ints, i)); if (JThrowable.pending !== null) return false;
            } else if (floats != null && i < floats!.length) {
                this.arguments_!.put(JArrays.get(names, i), JArrays.get(floats, i)); if (JThrowable.pending !== null) return false;
            } else if (longs != null && i < longs!.length) {
                this.arguments_!.put(JArrays.get(names, i), JArrays.get(longs, i)); if (JThrowable.pending !== null) return false;
            } } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.execute_0();
    }
    

    storagePicked(client: Object | null, layers: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.context = layers;
        { let jrv_N146854: bool = false;do {
            { jrv_N146854 = this.storage(changetype<AbeClientInformationInterface | null>(client)); if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
        } while (false);
        { const jfin_N146857 = JThrowable.take();
            this.context = GDInstruction.NO_PICK; if (JThrowable.pending === null) JThrowable.pending = jfin_N146857;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return jrv_N146854; } if (JThrowable.pending !== null) return false; }
        return false;
    }
    

    storageExists(client: Object | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.storagePicked(client, GDInstruction.NO_PICK);
    }
    

    withSavedVariable(name: string | null, global_: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        if (this.saveBindings == GDInstruction.NO_SAVE_BINDINGS) {
            { const jt = new Definition().jinit_Definition_0(); if (JThrowable.pending !== null) return null; this.saveBindings = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        this.saveBindings!.variable(name, global_); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withSavedSprite(name: string | null, factory: GDExtensionObjectList | null, standard: bool, profiles: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        if (this.saveBindings == GDInstruction.NO_SAVE_BINDINGS) {
            { const jt = new Definition().jinit_Definition_0(); if (JThrowable.pending !== null) return null; this.saveBindings = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        this.saveBindings!.anyType(name, factory, standard, profiles); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    storage(client: AbeClientInformationInterface | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.equals1("SaveState::CreateGameSaveStateInStorage", this.type) || JString.equals1("SaveState::RestoreGameSaveStateFromStorage", this.type)) { if (JThrowable.pending !== null) return false;
            this.state!.saves!.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), JString.equals1("SaveState::CreateGameSaveStateInStorage", this.type), client); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("DeleteFichier", this.type)) { if (JThrowable.pending !== null) return false;
            this.state!.deleteStorage(this.s(0), client); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        let cache: bool = JString.equals1(this.type, "LoadFile"); if (JThrowable.pending !== null) return false;
        let record: JSONObject | null = this.state!.load(this.s(0), client, cache); if (JThrowable.pending !== null) return false;
        if (JString.equals1("GroupExists", this.type)) { if (JThrowable.pending !== null) return false;
            let current: JSONObject | null = record;
            let key: string | null = this.s(1); if (JThrowable.pending !== null) return false;
            while ((!current!.has(key)) && JThrowable.pending === null) {
                let split: i32 = JString.indexOf1(key, (<u16>0x2F)); if (JThrowable.pending !== null) return false;
                if (split < 0) {
                    return false;
                }
                let group: string | null = JString.substring2(key, 0, split); if (JThrowable.pending !== null) return false;
                if (!current!.has(group) || !((current!.get(group) instanceof JSONObject))) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                { const jt = current!.getJSONObject(group); if (JThrowable.pending !== null) return false; current = jt; }; if (JThrowable.pending !== null) return false;
                { const jt = JString.substring1(key, split + 1); if (JThrowable.pending !== null) return false; key = jt; }; if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("EcrireFichierExp", this.type)) { if (JThrowable.pending !== null) return false;
            this.state!.storeValue(this.s(0), record, this.s(1), jbox(this.n(2)), client); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("EcrireFichierTxt", this.type)) { if (JThrowable.pending !== null) return false;
            let text: string | null = this.p(2); if (JThrowable.pending !== null) return false;
            let serialized: string | null = null;
            if ((JString.startsWith1(text, "ToJSON(") || JString.startsWith1(text, "this.gdUtil.ToJSON(")) && JString.endsWith1(text, ")")) { if (JThrowable.pending !== null) return false;
                let path: string | null = this.structurePath(JString.substring2(text, JString.indexOf1(text, (<u16>0x28)) + 1, JString.length0(text) - 1)); if (JThrowable.pending !== null) return false;
                { const jt = JObject.jtoString(this.storageJson(this.variables!.get(this.owner(path), path))); if (JThrowable.pending !== null) return false; serialized = jt; }; if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
                { const jt = this.s(2); if (JThrowable.pending !== null) return false; serialized = jt; }; if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            this.state!.storeValue(this.s(0), record, this.s(1), serialized, client); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        return cache || this.readNumber(record, this.s(1));
    }
    

    storageJson(value: Object | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if (value == null) {
            return jbox(0);
        }
        if ((value instanceof JMap)) {
            let fields: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
            const jiterable_2 = (changetype<JMap | null>(value))!.entrySet(); if (JThrowable.pending !== null) return null;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let entry: Entry | null = changetype<Entry | null>(jiterator_2.next());
                fields!.put(JObject.jtoString(entry!.getKey()), this.storageJson(entry!.getValue())); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return fields;
        } if (JThrowable.pending !== null) return null;
        if (jnp(JObject.jclassOf(value)).isArray()) { if (JThrowable.pending !== null) return null;
            let items: JSONArray | null = new JSONArray().jinit_JSONArray_0(); if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; (index < Array.getLength(value)) && JThrowable.pending === null; index++) {
                items!.put(this.storageJson(Array.get(value, index))); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return items;
        } if (JThrowable.pending !== null) return null;
        if ((value instanceof GDStructure)) {
            let fields: JSONObject | null = new JSONObject().jinit_JSONObject_0(); if (JThrowable.pending !== null) return null;
            const jiterable_3 = jnp(JObject.jclassOf(value)).getDeclaredFields(); if (JThrowable.pending !== null) return null;
            const jiterator_3 = jiterable_3!.iterator()!;
            while (jiterator_3.hasNext()) {
                let field: JField | null = changetype<JField | null>(jiterator_3.next());
                let key: string | null = field!.getName(); if (JThrowable.pending !== null) return null;
                if (!Modifier.isPublic(field!.getModifiers()) || Modifier.isStatic(field!.getModifiers()) || field!.isSynthetic() || (JString.endsWith1(key, "Index") && this.variables!.has(value, JString.substring2(key, 0, JString.length0(key) - 5)))) { if (JThrowable.pending !== null) return null;
                    continue;
                } if (JThrowable.pending !== null) return null;
                if (!JString.endsWith1(key, "JSONObject") && !JString.endsWith1(key, "JSONArray")) { if (JThrowable.pending !== null) return null;
                    fields!.put(key, this.storageJson(field!.get(value))); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            const jiterable_4 = this.variables!.structureKeys(value, new StaticArray<string | null>(0)); if (JThrowable.pending !== null) return null;
            const jiterator_4 = jiterable_4!.iterator()!;
            while (jiterator_4.hasNext()) {
                let member: string | null = changetype<string | null>(jiterator_4.next());
                if (!fields!.has(member)) { if (JThrowable.pending !== null) return null;
                    fields!.put(member, this.storageJson(this.variables!.get(value, member))); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return fields;
        } if (JThrowable.pending !== null) return null;
        return value;
    }
    

    readNumber(record: JSONObject | null, path: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let current: JSONObject | null = record;
        let key: string | null = path;
        while ((!current!.has(key)) && JThrowable.pending === null) {
            let slash: i32 = JString.indexOf1(key, (<u16>0x2F)); if (JThrowable.pending !== null) return false;
            if (slash < 0) {
                return false;
            }
            let segment: string | null = JString.substring2(key, 0, slash); if (JThrowable.pending !== null) return false;
            if (!current!.has(segment) || !((current!.get(segment) instanceof JSONObject))) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            { const jt = current!.getJSONObject(segment); if (JThrowable.pending !== null) return false; current = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JString.substring1(key, slash + 1); if (JThrowable.pending !== null) return false; key = jt; }; if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if ((current!.get(key) instanceof JSONObject)) { if (JThrowable.pending !== null) return false;
            { const jt = current!.getJSONObject(key); if (JThrowable.pending !== null) return false; current = jt; }; if (JThrowable.pending !== null) return false;
            key = "value";
            if (!current!.has(key)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let value: Object | null = current!.get(key); if (JThrowable.pending !== null) return false;
        if (JString.equals1("ReadStringFromStorage", this.type) || JString.equals1("LireFichierTxt", this.type)) { if (JThrowable.pending !== null) return false;
            this.variables!.set(this.owner(this.p(3)), this.p(3), JObject.jtoString(value)); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (!((value instanceof JNumber)) && !((value instanceof String))) {
            return false;
        }
        let number: f64 = 0.0;
        do {
            { const jt = JDouble.parseDouble(JObject.jtoString(value)); if (JThrowable.pending !== null) break; number = jt; }; if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JNumberFormatException) {
            let invalid: JNumberFormatException | null = changetype<JNumberFormatException | null>(JThrowable.take());
            return false;
        } if (JThrowable.pending !== null) return false;
        if (JDouble.isNaN(number) || JDouble.isInfinite(number)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        this.variables!.set(this.scene, this.p(3), jbox(number)); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static copyValue(source: Object | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if ((source instanceof JMap)) {
            let result: JHashMap | null = new JHashMap().jinit_JHashMap_0(); if (JThrowable.pending !== null) return null;
            let values: JMap | null = changetype<JMap | null>(source);
            const jiterable_5 = values!.keySet(); if (JThrowable.pending !== null) return null;
            const jiterator_5 = jiterable_5!.iterator()!;
            while (jiterator_5.hasNext()) {
                let key: Object | null = changetype<Object | null>(jiterator_5.next());
                result!.put(JObject.jtoString(key), GDInstruction.copyValue(values!.get(key))); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return result;
        } if (JThrowable.pending !== null) return null;
        if ((source instanceof JArrayList)) {
            let copy: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
            const jiterable_6 = changetype<JArrayList | null>(source);
            const jiterator_6 = jiterable_6!.iterator()!;
            while (jiterator_6.hasNext()) {
                let child: Object | null = changetype<Object | null>(jiterator_6.next());
                copy!.add1(GDInstruction.copyValue(child)); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return copy;
        } if (JThrowable.pending !== null) return null;
        if (jnp(JObject.jclassOf(source)).isArray()) { if (JThrowable.pending !== null) return null;
            let length: i32 = Array.getLength(source); if (JThrowable.pending !== null) return null;
            let component: JClass | null = jnp(JObject.jclassOf(source)).getComponentType(); if (JThrowable.pending !== null) return null;
            let copy: Object | null = Array.newInstance(component, length); if (JThrowable.pending !== null) return null;
            if (component!.isPrimitive()) { if (JThrowable.pending !== null) return null;
                JSystem.arraycopy(source, 0, copy, 0, length); if (JThrowable.pending !== null) return null;
            } else { if (JThrowable.pending !== null) return null;
                for (let i: i32 = 0; i < length; i++) {
                    let child: Object | null = Array.get(source, i); if (JThrowable.pending !== null) return null;
                    if (child != null) {
                        Array.set(copy, i, GDInstruction.copyValue(child)); if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return copy;
        } if (JThrowable.pending !== null) return null;
        return source;
    }
    

    copyToArgument(argument: string | null, source: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let target: Object | null = this.arguments_!.get(GDInstructionOperands.unquote(argument)); if (JThrowable.pending !== null) return false;
        if (target == null) {
            return false;
        }
        let owner: Object | null = (JString.equals1(this.type, "CopyVariableToArgument") ? this.scene : this.owner(source)); if (JThrowable.pending !== null) return false;
        if (!this.variables!.has(owner, source)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let copy: Object | null = GDInstruction.copyValue(this.variables!.get(owner, source)); if (JThrowable.pending !== null) return false;
        if ((target instanceof String)) {
            let path: string | null = changetype<string | null>(target);
            this.variables!.set(this.owner(path), path, copy); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if ((target instanceof JMap) && (copy instanceof JMap)) {
            let destination: JMap | null = changetype<JMap | null>(target);
            destination!.clear(); if (JThrowable.pending !== null) return false;
            destination!.putAll(changetype<JMap | null>(copy)); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if ((target instanceof JArrayList) && (copy instanceof JArrayList)) {
            let destination: JArrayList | null = changetype<JArrayList | null>(target);
            destination!.clear(); if (JThrowable.pending !== null) return false;
            destination!.addAll(changetype<JArrayList | null>(copy)); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JObject.jclassOf(target) == JObject.jclassOf(copy) && jnp(JObject.jclassOf(target)).isArray() && Array.getLength(target) == Array.getLength(copy)) { if (JThrowable.pending !== null) return false;
            JSystem.arraycopy(copy, 0, target, 0, Array.getLength(copy)); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    adjusted_1(original: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return this.adjusted_2(original, 2);
    }
    

    adjusted_2(original: f64, operator_: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let delta: f64 = this.n(operator_ + 1); if (JThrowable.pending !== null) return 0.0;
        { const jsel = this.p(operator_); if (JThrowable.pending !== null) return 0.0; switch (jsel) {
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
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Audio operator ") + jstr(this.p(operator_)))); return 0.0; }
        } } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    adjustAudioChannel(): bool {
        if (JThrowable.pending !== null) return false;
        let index: i32 = JMath.toInt(this.n(1)); if (JThrowable.pending !== null) return false;
        let channel: Channel | null = jnp(((JString.equals1("ModPlayingOffsetSoundChannel", this.type) || JString.equals1("SetSoundChannelPitch", this.type) || JString.equals1("SetSoundChannelVolume", this.type) ? this.game!.soundChannels : this.game!.musicChannels))).get(index); if (JThrowable.pending !== null) return false;
        if (channel == null) {
            return false;
        }
        if (JString.equals1("ModPitchMusicChannel", this.type) || JString.equals1("SetSoundChannelPitch", this.type)) { if (JThrowable.pending !== null) return false;
            GDGlobals.applyPitch(channel!.player, this.adjusted_1(GDGlobals.pitch(channel))); if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false; if (JString.startsWith1(this.type, "ModPlayingOffset")) { if (JThrowable.pending !== null) return false;
            let position: f64 = this.adjusted_1((<f64>((<f64>(channel!.player!.getMediaTime())))) / 1000000.0); if (JThrowable.pending !== null) return false;
            channel!.player!.setMediaTime(JMath.toLong((JMath.max(0, position) * 1000000.0))); if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false;
            let music: Channel | null = channel;
            let volume: f64 = JMath.max(0, JMath.min(100, this.adjusted_1((<f64>(music!.volume)) + music!.volumeFraction))); if (JThrowable.pending !== null) return false;
            let rounded: i32 = (<i32>(JMath.round(volume))); if (JThrowable.pending !== null) return false;
            if (rounded != music!.volume) {
                music!.setVolume(rounded); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            music!.volume = rounded;
            music!.volumeFraction = volume - (<f64>(rounded));
        } } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    flag(current: bool): bool {
        if (JThrowable.pending !== null) return false;
        return (JString.equals1("Toggle", this.p(1)) ? !current : JBoolean.parseBoolean(this.p(1)));
    }
    

    toggle(owner: Object | null, path: string | null): void {
        if (JThrowable.pending !== null) return;
        this.variables!.set(owner, path, jbox(!JObject.jequals(true, this.variables!.get(owner, path)))); if (JThrowable.pending !== null) return;
    }
    

    matches(left: f64, op: i32): bool {
        if (JThrowable.pending !== null) return false;
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1));
    }
    

    readStructure(destination: Object | null, source: JSONObject | null): void {
        if (JThrowable.pending !== null) return;
        const jiterable_7 = source!.keysAsArray(); if (JThrowable.pending !== null) return;
        const jiterator_7 = jiterable_7!.iterator()!;
        while (jiterator_7.hasNext()) {
            let key: Object | null = changetype<Object | null>(jiterator_7.next());
            let child: string | null = JObject.jtoString(key); if (JThrowable.pending !== null) return;
            let value: Object | null = source!.get(child); if (JThrowable.pending !== null) return;
            if ((value instanceof JSONObject) && this.variables!.has(destination, child)) { if (JThrowable.pending !== null) return;
                let nested: Object | null = this.variables!.get(destination, child); if (JThrowable.pending !== null) return;
                if (!((nested instanceof String)) && !((nested instanceof JNumber)) && !((nested instanceof JBoolean))) {
                    this.readStructure(nested, changetype<JSONObject | null>(value)); if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.variables!.set(destination, child, this.jsonValue(value)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    jsonValue(item: Object | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if (item == changetype<Object | null>(JSONObject.NULL)) {
            return "";
        }
        if ((item instanceof JSONObject)) {
            let structure: JHashMap | null = new JHashMap().jinit_JHashMap_0(); if (JThrowable.pending !== null) return null;
            this.readStructure(structure, changetype<JSONObject | null>(item)); if (JThrowable.pending !== null) return null;
            return structure;
        } if (JThrowable.pending !== null) return null;
        if ((item instanceof JSONArray)) {
            let array: JSONArray | null = changetype<JSONArray | null>(item);
            let values: StaticArray<Object | null> | null = new StaticArray<Object | null>(array!.length()); if (JThrowable.pending !== null) return null;
            for (let i: i32 = 0; (i < array!.length()) && JThrowable.pending === null; i++) {
                JArrays.put(values, i, this.jsonValue(array!.get(i))); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return values;
        } if (JThrowable.pending !== null) return null;
        return item;
    }
    

    followGroup(): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let layerName: string | null = jnp(this.selection!.get(0)).gdObject!.gdLayerName; if (JThrowable.pending !== null) return false;
        let left: f64 = JDouble.POSITIVE_INFINITY;
        let top: f64 = JDouble.POSITIVE_INFINITY;
        let right: f64 = JDouble.NEGATIVE_INFINITY;
        let bottom: f64 = JDouble.NEGATIVE_INFINITY;
        const jiterable_8 = this.selection;
        const jiterator_8 = jiterable_8!.iterator()!;
        while (jiterator_8.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_8.next());
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let anyType: GDObject | null = layer!.gdObject;
            { const jt = JMath.min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft")); if (JThrowable.pending !== null) return false; left = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JMath.min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop")); if (JThrowable.pending !== null) return false; top = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JMath.max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight")); if (JThrowable.pending !== null) return false; right = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JMath.max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom")); if (JThrowable.pending !== null) return false; bottom = jt; }; if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (!JDouble.isFinite(left)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let width: f64 = right - left + 2.0 * this.n(2); if (JThrowable.pending !== null) return false;
        let height: f64 = bottom - top + 2.0 * this.n(3); if (JThrowable.pending !== null) return false;
        let wrapper: bool = JString.equals1(this.type, "FollowObjectsWithCamera::FollowObjectsWithCamera"); if (JThrowable.pending !== null) return false;
        let maximum: f64 = this.n((wrapper ? 5 : 4)); if (JThrowable.pending !== null) return false;
        let speed: f64 = this.n((wrapper ? 8 : 5)); if (JThrowable.pending !== null) return false;
        let ratio: f64 = (speed > 0.0 ? speed : 0.05);
        let screenWidth: i32 = this.util!.SceneWindowWidth(); if (JThrowable.pending !== null) return false;
        let screenHeight: i32 = this.util!.SceneWindowHeight(); if (JThrowable.pending !== null) return false;
        let targetZoom: f64 = JMath.min((maximum == 0.0 ? 1 : maximum), JMath.min((<f64>(screenWidth)) / JMath.max(1, width), (<f64>(screenHeight)) / JMath.max(1, height))); if (JThrowable.pending !== null) return false;
        this.variables!.set(this.scene, "__FollowObjects.CameraWidth", jbox(width)); if (JThrowable.pending !== null) return false;
        this.variables!.set(this.scene, "__FollowObjects.CameraHeight", jbox(height)); if (JThrowable.pending !== null) return false;
        this.variables!.set(this.scene, "__FollowObjects.CameraZoom", jbox(targetZoom)); if (JThrowable.pending !== null) return false;
        this.state!.easeView(layerName, (left + right - (<f64>(screenWidth))) / 2.0, (top + bottom - (<f64>(screenHeight))) / 2.0, targetZoom, ratio); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    copyView(): bool {
        if (JThrowable.pending !== null) return false;
        let source: string | null = this.s(1); if (JThrowable.pending !== null) return false;
        let destination: string | null = this.s(3); if (JThrowable.pending !== null) return false;
        let left: i32 = (this.copySetting(5) ? this.state!.cameraLeft(source) : this.state!.cameraLeft(destination)); if (JThrowable.pending !== null) return false;
        let top: i32 = (this.copySetting(6) ? this.state!.cameraTop(source) : this.state!.cameraTop(destination)); if (JThrowable.pending !== null) return false;
        this.state!.centerWorldView(destination, left, top); if (JThrowable.pending !== null) return false;
        if (this.copySetting(7)) { if (JThrowable.pending !== null) return false;
            this.state!.setCameraZoom(destination, this.state!.cameraZoom(source)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (this.copySetting(8)) { if (JThrowable.pending !== null) return false;
            this.state!.cameraAngles!.put(destination, this.state!.cameraAngles!.getOrDefault(source, 0.0)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    copySetting(index: i32): bool {
        if (JThrowable.pending !== null) return false;
        let flag: string | null = this.p(index); if (JThrowable.pending !== null) return false;
        return JString.isEmpty0(flag) || JString.equalsIgnoreCase1("yes", flag) || JString.equalsIgnoreCase1("true", flag) || JString.equalsIgnoreCase1("oui", flag);
    }
    

    travel(index: i32, picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        for (this.selected = 0; (this.selected < this.selection!.size()) && JThrowable.pending === null; this.selected++) {
            let actor: GDGameLayer | null = this.selection!.get(this.selected); if (JThrowable.pending !== null) return false;
            if (index >= 0 && index != this.selected) {
                continue;
            }
            if (picked!.length > 0 && actor != this.sourceLayerForTravel(picked)) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            if (this.state!.paths!.speed(actor) > 0.0 || this.state!.paths!.found(actor)) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let minimum: i32 = JMath.toInt(JMath.abs(this.n(3))); if (JThrowable.pending !== null) return false;
            let maximum: i32 = JMath.toInt(JMath.abs(this.n(4))); if (JThrowable.pending !== null) return false;
            let distance: i32 = this.util!.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum)); if (JThrowable.pending !== null) return false;
            let spread: i32 = JMath.toInt((180.0 * (1.0 - this.n(6)))); if (JThrowable.pending !== null) return false;
            let direction: f64 = JMath.toRadians(this.n(5) + (<f64>((<f64>(this.util!.RandomInRange(-spread, spread)))))); if (JThrowable.pending !== null) return false;
            this.state!.paths!.destination(actor, actor!.getXP() + (<i32>(JMath.round((<f64>(distance)) * JMath.cos(direction)))), actor!.getYP() + (<i32>(JMath.round((<f64>(distance)) * JMath.sin(direction))))); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    sourceLayerForTravel(picked: StaticArray<GDGameLayer | null> | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        const jiterable_9 = picked;
        for (let jindex_9: i32 = 0; jindex_9 < jiterable_9!.length; jindex_9++) {
            let layer: GDGameLayer | null = jiterable_9![jindex_9];
            if (layer != null && this.selection!.contains(layer)) { if (JThrowable.pending !== null) return null;
                return layer;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.selection!.get(this.selected);
    }
    

    withSceneCondition(node: GDNode | null, count: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.behaviorExpressions!.put(this.type, node); if (JThrowable.pending !== null) return null;
        this.sceneConditionArguments = count;
        return this;
    }
    

    evaluateSceneCondition(index: i32, picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let node: GDNode | null = changetype<GDNode | null>(this.behaviorExpressions!.get(this.type)); if (JThrowable.pending !== null) return false;
        if (this.sceneConditionArguments == 0) {
            node!.processExtensionParams(new StaticArray<Object | null>(1), new StaticArray<i32>(1), new StaticArray<i64>(1), new StaticArray<f32>(1)); if (JThrowable.pending !== null) return false;
            return this.inverted != JObject.jequals(true, node!.getReturnValue());
        } if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; (i < this.selection!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = this.selection!.get(i); if (JThrowable.pending !== null) return false;
            if (index >= 0 && index != i) {
                continue;
            }
            if (picked!.length > 0 && this.sourceLayer(this.selection) != layer) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            node!.processExtensionParams(StaticArray.fromArray<Object | null>(["", layer]), new StaticArray<i32>(2), new StaticArray<i64>(2), new StaticArray<f32>(2)); if (JThrowable.pending !== null) return false;
            if (JObject.jequals(true, node!.getReturnValue())) { if (JThrowable.pending !== null) return false;
                return !this.inverted;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.inverted;
    }
    

    withSettingsClient(client: AbeClientInformationInterface | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.state!.dialogs!.bind(client); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withFloatingLabel(distance: f64, seconds: f64): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.noticeDistance = distance;
        this.noticeSeconds = seconds;
        return this;
    }
    

    afterDirectoryCreation(result: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.directoryResult = result;
        return this;
    }
    

    transition(start: bool): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        const jiterable_10 = this.selection;
        const jiterator_10 = jiterable_10!.iterator()!;
        while (jiterator_10.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_10.next());
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            if (!start) {
                { const jt = layer!.transition!.length != 0 && jnp(JArrays.get(layer!.transition, 0)).ended(); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
            } else if (layer!.transition!.length == 0 || jnp(JArrays.get(layer!.transition, 0)).ended()) { if (JThrowable.pending !== null) return false;
                let color: string | null = this.s(2); if (JThrowable.pending !== null) return false;
                { const jo = layer; const jt = StaticArray.fromArray<GDFlashTransition | null>([new GDFlashTransition().jinit_GDFlashTransition_6(this.state, (JString.isEmpty0(color) ? 0 : GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (JString.isEmpty0(jsnp(this.p(6))) ? 255 : JMath.toInt(this.n(6))))]); if (JThrowable.pending !== null) return false; jo!.transition = jt; }; if (JThrowable.pending !== null) return false;
                matched = true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != matched;
    }
    

    dialogueBox(): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
        let operation: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
        let frame: i64 = this.state!.frameIndex(); if (JThrowable.pending !== null) return false;
        let matches: bool = false;
        const jiterable_11 = this.selection;
        const jiterator_11 = jiterable_11!.iterator()!;
        while (jiterator_11.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_11.next());
            let box: GDDialogueBox | null = layer!.dialogueBox;
            if (box == GDDialogueBox.EMPTY) {
                continue;
            }
            box!.input(this.state, layer); if (JThrowable.pending !== null) return false;
            switch (operation) {
                case "IsOpen":
                    { const jt = box!.isOpen(); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsTyping":
                    { const jt = box!.typing(); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsWaitingForChoice":
                    { const jt = box!.waiting(); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasFinished":
                    { const jt = box!.finished(frame); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "HasJustAdvanced":
                    { const jt = box!.advanced(frame); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasTypedCharacter":
                    { const jt = box!.typed(frame); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasChoicePicked":
                    { const jt = box!.chose(frame); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsChoicePicked":
                    { const jt = box!.chose(frame) && JString.equals1(jsnp(box!.picked(frame)), this.s(1)); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "Open":
                    box!.open(this.state); if (JThrowable.pending !== null) return false;
                    break;
                case "Close":
                    box!.close(this.state); if (JThrowable.pending !== null) return false;
                    break;
                case "Clear":
                    box!.clear(); if (JThrowable.pending !== null) return false;
                    break;
                case "SkipTyping":
                    box!.skip(); if (JThrowable.pending !== null) return false;
                    break;
                case "Advance":
                    box!.advance(this.state); if (JThrowable.pending !== null) return false;
                    break;
                case "AddLine":
                case "ShowLine":
                    box!.addLine(this.state, this.s(1), this.s(2), this.s(3), JString.equals1(operation, "ShowLine")); if (JThrowable.pending !== null) return false;
                    break;
                case "AddChoice":
                    box!.addChoice(this.s(1), this.s(2)); if (JThrowable.pending !== null) return false;
                    break;
                case "SetTypingSpeed":
                    box!.setSpeed(this.n(1)); if (JThrowable.pending !== null) return false;
                    break;
                case "SetShouldPauseGame":
                    box!.setPause(this.state, JString.equalsIgnoreCase1("yes", this.p(1)) || JBoolean.parseBoolean(this.p(1))); if (JThrowable.pending !== null) return false;
                    break;
                case "SetShouldShowPortrait":
                    box!.setPortrait(JString.equalsIgnoreCase1("yes", this.p(1)) || JBoolean.parseBoolean(this.p(1))); if (JThrowable.pending !== null) return false;
                    break;
                default:
                    return false;
            } if (JThrowable.pending !== null) return false;
            matches = true;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != matches;
    }
    

    withGamepadTester(controls: StaticArray<StaticArray<string | null> | null> | null, width: i32, height: i32, sceneWidth: i32, sceneHeight: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.testerControls = controls;
        this.testerWidth = width;
        this.testerHeight = height;
        this.testerSceneWidth = sceneWidth;
        this.testerSceneHeight = sceneHeight;
        return this;
    }
    

    weaponHud(): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
        let operation: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        const jiterable_12 = this.selection;
        const jiterator_12 = jiterable_12!.iterator()!;
        while (jiterator_12.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_12.next());
            let hud: GDWeaponHud | null = layer!.weaponHud;
            if (hud == GDWeaponHud.EMPTY) {
                continue;
            }
            switch (operation) {
                case "WasWeaponChanged":
                    { const jt = hud!.changed(this.state, layer); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "SetSlot":
                    hud!.setSlot(JMath.toInt(this.n(1)), this.s(3), JMath.toInt(this.n(5)), JMath.toInt(this.n(6)), JMath.toInt(this.n(7)), JString.equals1("yes", this.p(8)) || JBoolean.parseBoolean(this.p(8))); if (JThrowable.pending !== null) return false;
                    break;
                case "SelectSlot":
                    hud!.select(JMath.toInt(this.n(1)), this.state!.frameIndex()); if (JThrowable.pending !== null) return false;
                    break;
                case "SetAmmo":
                    hud!.ammo_3(JMath.toInt(this.n(1)), JMath.toInt(this.n(2)), JMath.toInt(this.n(3))); if (JThrowable.pending !== null) return false;
                    break;
                case "SetReloadTimeLeft":
                    hud!.reload(this.n(1), this.n(2)); if (JThrowable.pending !== null) return false;
                    break;
                case "TriggerFireFlash":
                case "TriggerEmptyFlash":
                    hud!.flash(JSystem.currentTimeMillis(), JString.equals1(operation, "TriggerEmptyFlash")); if (JThrowable.pending !== null) return false;
                    break;
                default:
                    return false;
            } if (JThrowable.pending !== null) return false;
            matched = true;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != matched;
    }
    

    upgradePicker(): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
        let operation: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
        let frame: i64 = this.state!.frameIndex(); if (JThrowable.pending !== null) return false;
        let matches: bool = false;
        const jiterable_13 = this.selection;
        const jiterator_13 = jiterable_13!.iterator()!;
        while (jiterator_13.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_13.next());
            let picker: GDUpgradePicker | null = layer!.upgradePicker;
            if (picker == GDUpgradePicker.EMPTY) {
                continue;
            }
            picker!.input(this.state, layer); if (JThrowable.pending !== null) return false;
            switch (operation) {
                case "IsOpen":
                    { const jt = picker!.isOpen(); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasCardPicked":
                    { const jt = picker!.wasPicked(frame); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsCardPicked":
                    { const jt = picker!.picked(frame, this.s(1)); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasRerolled":
                    { const jt = picker!.rerolled(frame); if (JThrowable.pending !== null) return false; matches |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "Clear":
                    picker!.clear(); if (JThrowable.pending !== null) return false;
                    break;
                case "AddCard":
                    picker!.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7)); if (JThrowable.pending !== null) return false;
                    break;
                case "SetTitle":
                    { const jo = picker; const jt = this.s(1); if (JThrowable.pending !== null) return false; jo!.title = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "SetSubtitle":
                    { const jo = picker; const jt = this.s(1); if (JThrowable.pending !== null) return false; jo!.subtitle = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "SetRerollText":
                    { const jo = picker; const jt = this.s(1); if (JThrowable.pending !== null) return false; jo!.rerollText = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "SetRerollCount":
                    { const jo = picker; const jt = JMath.max(0, JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false; jo!.rerolls = jt; }; if (JThrowable.pending !== null) return false;
                    break;
                case "Open":
                    picker!.open(this.state); if (JThrowable.pending !== null) return false;
                    break;
                case "Close":
                    picker!.close(this.state); if (JThrowable.pending !== null) return false;
                    break;
                default:
                    return false;
            } if (JThrowable.pending !== null) return false;
            matches = true;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != matches;
    }
    

    inventory(): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
        let op: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        const jiterable_14 = this.selection;
        const jiterator_14 = jiterable_14!.iterator()!;
        while (jiterator_14.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_14.next());
            let shop: GDShopDialog | null = layer!.shop;
            if (shop == GDShopDialog.EMPTY) {
                continue;
            }
            shop!.input(this.state, layer); if (JThrowable.pending !== null) return false;
            switch (op) {
                case "IsOpen":
                    { const jt = layer!.isVisible(); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsItemBought":
                    { const jt = !JString.isEmpty0(jsnp(shop!.bought())); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasItemBought":
                    { const jt = JString.equals1(jsnp(shop!.bought()), this.s(1)); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsPurchaseFailed":
                    { const jt = !JString.isEmpty0(jsnp(shop!.failure())); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasClosed":
                    { const jt = shop!.closed(this.state!.frameIndex()); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsItemLocked":
                    { const jt = shop!.known(this.s(1)) && jnp<Item | null>(shop!.item(this.s(1))).locked; if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "Open":
                    shop!.open(layer, this.state!.frameIndex()); if (JThrowable.pending !== null) return false;
                    break;
                case "Amount":
                    { const jt = this.matches(shop!.amount_0(), 1); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "SetAmount":
                    shop!.amount_1(JMath.toInt(this.adjusted_2(shop!.amount_0(), 1))); if (JThrowable.pending !== null) return false;
                    break;
                case "SetAmountInstantly":
                    shop!.amount_1(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                    break;
                case "SetMoney":
                    shop!.money_2(this.s(1), JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return false;
                    break;
                case "AddItem":
                    shop!.add(this.s(1), this.s(2), this.s(3), JMath.toInt(this.n(4)), this.s(5), this.s(6)); if (JThrowable.pending !== null) return false;
                    break;
                case "AddItemsFromVariable":
                    let source: string | null = this.p(1); if (JThrowable.pending !== null) return false;
                    let values: Object | null = this.variables!.get(this.owner(source), source); if (JThrowable.pending !== null) return false;
                    for (let i: i32 = 0; (this.variables!.has(values, JInteger.toString1(i))) && JThrowable.pending === null; i++) {
                        let row: Object | null = this.variables!.get(values, JInteger.toString1(i)); if (JThrowable.pending !== null) return false;
                        shop!.add(JObject.jtoString(this.variables!.get(row, "Id")), JObject.jtoString(this.variables!.get(row, "Title")), JObject.jtoString(this.variables!.get(row, "Description")), JMath.toInt(this.numericVariable(row, "Price")), JObject.jtoString(this.variables!.get(row, "Icon")), JObject.jtoString(this.variables!.get(row, "Category"))); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    break;
                case "SaveToVariable":
                case "LoadFromVariable":
                    let path: string | null = jstr(this.p(1)) + jstr(".ShopInventory"); if (JThrowable.pending !== null) return false;
                    if (JString.equals1("SaveToVariable", op)) { if (JThrowable.pending !== null) return false;
                        this.variables!.set(this.owner(path), path, shop!.save()); if (JThrowable.pending !== null) return false;
                    } else { if (JThrowable.pending !== null) return false; if (this.variables!.has(this.owner(path), path)) { if (JThrowable.pending !== null) return false;
                        shop!.load(JObject.jtoString(this.variables!.get(this.owner(path), path))); if (JThrowable.pending !== null) return false;
                    } } if (JThrowable.pending !== null) return false;
                    break;
                default:
                    let id: string | null = this.s(1); if (JThrowable.pending !== null) return false;
                    if (!shop!.known(id)) { if (JThrowable.pending !== null) return false;
                        continue;
                    } if (JThrowable.pending !== null) return false;
                    let item: Item | null = shop!.item(id); if (JThrowable.pending !== null) return false;
                    switch (op) {
                        case "SetItemMaxLevel":
                            { const jo = item; const jt = JMath.max(0, JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return false; jo!.max = jt; }; if (JThrowable.pending !== null) return false;
                            break;
                        case "SetItemLevel":
                            { const jo = item; const jt = JMath.max(0, JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return false; jo!.level = jt; }; if (JThrowable.pending !== null) return false;
                            break;
                        case "SetItemPriceMultiplier":
                            { const jo = item; const jt = JMath.max(0, this.n(2)); if (JThrowable.pending !== null) return false; jo!.multiplier = jt; }; if (JThrowable.pending !== null) return false;
                            break;
                        case "SetItemCurrency":
                            { const jo = item; const jt = this.s(2); if (JThrowable.pending !== null) return false; jo!.currency = jt; }; if (JThrowable.pending !== null) return false;
                            break;
                        case "SetItemCanBeEquipped":
                            { const jo = item; const jt = JString.equals1("yes", this.p(2)) || JBoolean.parseBoolean(this.p(2)); if (JThrowable.pending !== null) return false; jo!.equip = jt; }; if (JThrowable.pending !== null) return false;
                            break;
                        case "EquipItem":
                            shop!.equip(item); if (JThrowable.pending !== null) return false;
                            break;
                        case "LockItem":
                            { const jo = item; const jt = JString.equals1("yes", this.p(2)) || JBoolean.parseBoolean(this.p(2)); if (JThrowable.pending !== null) return false; jo!.locked = jt; }; if (JThrowable.pending !== null) return false;
                            { const jo = item; const jt = this.s(3); if (JThrowable.pending !== null) return false; jo!.lockReason = jt; }; if (JThrowable.pending !== null) return false;
                            break;
                        default:
                            return false;
                    } if (JThrowable.pending !== null) return false;
                    break;
            } if (JThrowable.pending !== null) return false;
            matched = true;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != matched;
    }
    

    dialog(): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "SettingsDialog::IsToggleOn")) { if (JThrowable.pending !== null) return false;
            return this.inverted != (this.state!.dialogs!.number(this.s(1)) >= 0.5);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "SettingsDialog::ChoiceValue")) { if (JThrowable.pending !== null) return false;
            return this.inverted != GDInstructionOperands.compare(JString.compareTo1(jsnp(this.state!.dialogs!.label(this.s(3))), this.s(2)), this.p(1), 0);
        } if (JThrowable.pending !== null) return false;
        this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
        let operation: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        const jiterable_15 = this.selection;
        const jiterator_15 = jiterable_15!.iterator()!;
        while (jiterator_15.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_15.next());
            let dialog: GDSettingsDialog | null = layer!.dialog;
            if (dialog == GDSettingsDialog.EMPTY) {
                continue;
            }
            dialog!.input(this.state, layer); if (JThrowable.pending !== null) return false;
            switch (operation) {
                case "AddSlider":
                    dialog!.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8)); if (JThrowable.pending !== null) return false;
                    break;
                case "AddChoice":
                    dialog!.choice(this.state, this.s(1), this.s(2), this.s(3), JMath.toInt(this.n(4)), this.s(5)); if (JThrowable.pending !== null) return false;
                    break;
                case "AddToggle":
                    dialog!.toggle(this.state, this.s(1), this.s(2), JString.equalsIgnoreCase1("yes", this.p(3)) || JBoolean.parseBoolean(this.p(3)), this.s(4)); if (JThrowable.pending !== null) return false;
                    break;
                case "SetDescription":
                    dialog!.describe(this.s(1), this.s(2)); if (JThrowable.pending !== null) return false;
                    break;
                case "Open":
                    dialog!.open(this.state, layer); if (JThrowable.pending !== null) return false;
                    break;
                case "IsOpen":
                    { const jt = layer!.isVisible(); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasClosed":
                    { const jt = dialog!.wasClosed(this.state!.frameIndex()); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "WasAnySettingChanged":
                    { const jt = dialog!.changed(this.state!.frameIndex()); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsSelectionMoved":
                    { const jt = dialog!.moved(this.state!.frameIndex()); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                case "IsButtonClicked":
                    { const jt = dialog!.clicked(this.s(1)); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                    continue;
                default:
                    return false;
            } if (JThrowable.pending !== null) return false;
            matched = true;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != matched;
    }
    

    withAbsorptionSlots(source: i32, target: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.absorptionSource = source;
        this.absorptionTarget = target;
        return this;
    }
    

    execute_2(index: i32, picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.context = picked;
        this.selection!.clear(); if (JThrowable.pending !== null) return false;
        this.selected = 0;
        if (!JString.isEmpty0(this.directoryResult) && !JObject.jequals(GDDirectories.OK, this.variables!.get(this.scene, this.directoryResult))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "Absorbus::PlaceImage") || JString.equals1(this.type, "Absorbus::RemoveWithImage") || JString.equals1(this.type, "Absorbus::Absorb") || JString.equals1(this.type, "Absorbus::AreGoingNearer")) { if (JThrowable.pending !== null) return false;
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget);
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "JointConnector::")) { if (JThrowable.pending !== null) return false;
            return GDJointConnector.execute(this, this.type, picked, index);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "DungeonGenerator::GenerateDungeonRooms") || JString.equals1(this.type, "DungeonGenerator::GenerateDungeonCave")) { if (JThrowable.pending !== null) return false;
            return GDDungeonGenerator.generate(this, JString.endsWith1(this.type, "Cave"), this.namedObjects, this.dungeonImages);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "DungeonGenerator::IsRoomEntrance")) { if (JThrowable.pending !== null) return false;
            this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
            return this.inverted != (!this.selection!.isEmpty() && this.numericVariable(jnp(this.sourceLayer(this.selection)).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0);
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "DialogueTree::")) { if (JThrowable.pending !== null) return false;
            return this.inverted != this.state!.dialogue!.execute(this, JString.substring1(this.type, JString.length0("DialogueTree::")), this.state!.frameIndex());
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "BoidsMovement::BoidsMovement::")) { if (JThrowable.pending !== null) return false;
            let operation: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
            if (JString.equals1("MoveToObject", operation)) { if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), this.selection); if (JThrowable.pending !== null) return false;
                if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                let target: GDGameLayer | null = this.selection!.get(0); if (JThrowable.pending !== null) return false;
                this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
                let weight: f64 = this.n(3); if (JThrowable.pending !== null) return false;
                const jiterable_20 = this.selection;
                const jiterator_20 = jiterable_20!.iterator()!;
                while (jiterator_20.hasNext()) {
                    let bird: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_20.next());
                    this.state!.flock!.seek_3(bird, target, weight); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (JString.equals1("MoveToPosition", operation)) { if (JThrowable.pending !== null) return false;
                let x: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                let y: f64 = this.n(3); if (JThrowable.pending !== null) return false;
                let weight: f64 = this.n(4); if (JThrowable.pending !== null) return false;
                this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_19 = this.selection;
                const jiterator_19 = jiterable_19!.iterator()!;
                while (jiterator_19.hasNext()) {
                    let bird: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_19.next());
                    this.state!.flock!.seek_4(bird, x, y, weight); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (JString.equals1("AvoidObject", operation)) { if (JThrowable.pending !== null) return false;
                let radius: f64 = this.n(3); if (JThrowable.pending !== null) return false;
                let weight: f64 = this.n(4); if (JThrowable.pending !== null) return false;
                let obstacles: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), obstacles); if (JThrowable.pending !== null) return false;
                this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_17 = this.selection;
                const jiterator_17 = jiterable_17!.iterator()!;
                while (jiterator_17.hasNext()) {
                    let bird: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_17.next());
                    const jiterable_18 = obstacles;
                    const jiterator_18 = jiterable_18!.iterator()!;
                    while (jiterator_18.hasNext()) {
                        let obstacle: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_18.next());
                        if (bird != obstacle) {
                            this.state!.flock!.avoid(bird, obstacle!.gdObject!.CenterX(), obstacle!.gdObject!.CenterY(), radius, weight); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (JString.startsWith1(operation, "Set")) { if (JThrowable.pending !== null) return false;
                this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
                let key: string | null = JString.substring1(operation, 3); if (JThrowable.pending !== null) return false;
                let value: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                const jiterable_16 = this.selection;
                const jiterator_16 = jiterable_16!.iterator()!;
                while (jiterator_16.hasNext()) {
                    let bird: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_16.next());
                    this.state!.flock!.set(bird, key, value); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } } } } if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "GameOverDialog::GameOverDialog::SetScore") || JString.equals1(this.type, "GameOverDialog::GameOverDialog::IsRetryClicked")) { if (JThrowable.pending !== null) return false;
            this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
            let accepted: bool = false;
            const jiterable_21 = this.selection;
            const jiterator_21 = jiterable_21!.iterator()!;
            while (jiterator_21.hasNext()) {
                let dialogLayer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_21.next());
                let gameOver: GDGameOverDialog | null = dialogLayer!.gameOverDialog;
                if (gameOver == GDGameOverDialog.EMPTY) {
                    continue;
                }
                if (JString.endsWith1(this.type, "::SetScore")) { if (JThrowable.pending !== null) return false;
                    gameOver!.setScore(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                    accepted = true;
                } else { if (JThrowable.pending !== null) return false;
                    { const jt = gameOver!.retryClicked(this.state, dialogLayer); if (JThrowable.pending !== null) return false; accepted |= jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return this.inverted != accepted;
        } if (JThrowable.pending !== null) return false;
        if (this.state!.quests!.enabled && (JString.startsWith1(this.type, "InventoryUI::") || JString.startsWith1(this.type, "Objectives::") || JString.startsWith1(this.type, "ObjectiveMarker::") || JString.startsWith1(this.type, "PauseMenu::PauseDialog::") || JString.equals1(this.type, "Inventories::SetItemCount") || JString.equals1(this.type, "Inventories::SetIsItemEquipped") || JString.equals1(this.type, "Inventories::RemoveItem"))) { if (JThrowable.pending !== null) return false;
            return this.inverted != this.state!.quests!.process(this, this.type);
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "CharacterSelector::CharacterSelector::")) { if (JThrowable.pending !== null) return false;
            this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
            let operation: string | null = JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2); if (JThrowable.pending !== null) return false;
            let matched: bool = false;
            const jiterable_22 = this.selection;
            const jiterator_22 = jiterable_22!.iterator()!;
            while (jiterator_22.hasNext()) {
                let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_22.next());
                if (layer!.characterSelector != GDCharacterSelector.EMPTY) {
                    { const jt = layer!.characterSelector!.process(this, layer, operation); if (JThrowable.pending !== null) return false; matched |= jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return this.inverted != matched;
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "WeaponHUD::WeaponHUD::")) { if (JThrowable.pending !== null) return false;
            return this.weaponHud();
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "UpgradePicker::UpgradePicker::")) { if (JThrowable.pending !== null) return false;
            return this.upgradePicker();
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "DialogueBox::DialogueBox::")) { if (JThrowable.pending !== null) return false;
            return this.dialogueBox();
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) { if (JThrowable.pending !== null) return false;
            return this.transition(true);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) { if (JThrowable.pending !== null) return false;
            return this.transition(false);
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "Shop::ShopDialog::") || JString.startsWith1(this.type, "Shop::CurrencyCounter::")) { if (JThrowable.pending !== null) return false;
            return this.inventory();
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "FloatingText::FloatingText::SetText")) { if (JThrowable.pending !== null) return false;
            this.collect(this.p(0), this.selection); if (JThrowable.pending !== null) return false;
            if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            let label: GDGameLayer | null = this.selection!.get(this.selection!.size() - 1); if (JThrowable.pending !== null) return false;
            { const jo = label; const jt = this.s(2); if (JThrowable.pending !== null) return false; jo!.floatingLabel = jt; }; if (JThrowable.pending !== null) return false;
            this.state!.tweens!.start(label, "Notice", false, (<f64>((<f64>(label!.getYP())))) - this.noticeDistance, "easeOutQuad", this.state!.sceneTime(), JMath.toLong((1000.0 * this.noticeSeconds)), true); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "SettingsDialog::") || JString.startsWith1(this.type, "PauseMenu::PauseDialog::")) { if (JThrowable.pending !== null) return false;
            return this.dialog();
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "TitleMenu::TitleMenu::")) { if (JThrowable.pending !== null) return false;
            let name: string | null = this.p(0); if (JThrowable.pending !== null) return false;
            this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
            let check: bool = JString.endsWith1(this.type, "::WasAnyButtonClicked"); if (JThrowable.pending !== null) return false;
            let clicked: bool = false;
            const jiterable_23 = this.selection;
            const jiterator_23 = jiterable_23!.iterator()!;
            while (jiterator_23.hasNext()) {
                let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_23.next());
                let menu: GDTitleMenu | null = layer!.titleMenu;
                if (menu == GDTitleMenu.EMPTY) {
                    continue;
                }
                if (check && menu!.input(this.state, layer)) { if (JThrowable.pending !== null) return false;
                    this.state!.titleClicks!.put(name, menu!.clicked()); if (JThrowable.pending !== null) return false;
                    clicked = true;
                } else { if (JThrowable.pending !== null) return false; if (JString.endsWith1(this.type, "::SetButtonEnabled")) { if (JThrowable.pending !== null) return false;
                    menu!.enable(this.s(1), JString.equalsIgnoreCase1("yes", this.p(2)) || JString.equalsIgnoreCase1("true", this.p(2))); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false; if (JString.endsWith1(this.type, "::ShowMenu") || JString.endsWith1(this.type, "::HideMenu")) { if (JThrowable.pending !== null) return false;
                    menu!.show(layer, JString.endsWith1(this.type, "::ShowMenu")); if (JThrowable.pending !== null) return false;
                } } } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (check && !clicked) {
                this.state!.titleClicks!.remove(name); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return !check || this.inverted != clicked;
        } if (JThrowable.pending !== null) return false;
        if (this.choiceBounds!.length > 0) {
            this.collect(this.choiceName, this.selection); if (JThrowable.pending !== null) return false;
            const jiterable_24 = this.selection;
            const jiterator_24 = jiterable_24!.iterator()!;
            while (jiterator_24.hasNext()) {
                let choice: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_24.next());
                if (this.state!.choiceClicked(choice, this.choiceBounds)) { if (JThrowable.pending !== null) return false;
                    return !this.inverted;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return this.inverted;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("RTSUnitSelection::IsSelected", this.type) || JString.equals1("RTSUnitSelection::IsPreSelected", this.type)) { if (JThrowable.pending !== null) return false;
            this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
            let pending: bool = JString.endsWith1(this.type, "::IsPreSelected"); if (JThrowable.pending !== null) return false;
            const jiterable_25 = picked;
            for (let jindex_25: i32 = 0; jindex_25 < jiterable_25!.length; jindex_25++) {
                let unit: GDGameLayer | null = jiterable_25![jindex_25];
                if (unit != null && this.selection!.contains(unit)) { if (JThrowable.pending !== null) return false;
                    return this.inverted != this.state!.unitSelection!.contains(unit, pending);
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            for (let i: i32 = 0; (i < this.selection!.size()) && JThrowable.pending === null; i++) {
                let candidate: GDGameLayer | null = this.selection!.get(i); if (JThrowable.pending !== null) return false;
                if (index >= 0 && i != index) {
                    continue;
                }
                if (this.inverted != this.state!.unitSelection!.contains(candidate, pending)) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "TileMapTools::TileIdAtObject")) { if (JThrowable.pending !== null) return false;
            return this.gridCell();
        } if (JThrowable.pending !== null) return false;
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked);
        } if (JThrowable.pending !== null) return false;
        let name: string | null = this.p(0); if (JThrowable.pending !== null) return false;
        switch (this.type) {
            case "ObjectSlicer::SliceObjectIntoPieces":
                return this.sliceObjects(picked);
            case "CreateByName":
                {
                    let requested: string | null = this.s(2); if (JThrowable.pending !== null) return false;
                    if (!this.namedObjects!.containsKey(requested)) { if (JThrowable.pending !== null) return false;
                        return false;
                    } if (JThrowable.pending !== null) return false;
                    let created: GDGameLayer | null = jnp(this.namedObjects!.get(requested)).create(this.state, JMath.toInt(this.n(3)), JMath.toInt(this.n(4)), this.s(5)); if (JThrowable.pending !== null) return false;
                    this.pick(picked, created); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "TileMapTools::SnapOnTile":
            case "TileMapTools::SetTileIdAtObject":
            case "TileMapTools::RemoveTileAtObject":
                return this.gridCell();
            case "RTSUnitSelection::RTSUnitSelection":
                {
                    if (this.selectionBoxes!.length == 0) {
                        return false;
                    }
                    let boxes: GDExtensionObjectList | null = JArrays.get(this.selectionBoxes, 0); if (JThrowable.pending !== null) return false;
                    if (boxes!.instances!.size() == 0) { if (JThrowable.pending !== null) return false;
                        boxes!.create(this.state, 0, 0, this.s(3)); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    let painter: GDGameLayer | null = changetype<GDGameLayer | null>(boxes!.instances!.get(0)); if (JThrowable.pending !== null) return false;
                    { const jo = painter!.gdObject; const jt = JMath.toInt(this.n(4)); if (JThrowable.pending !== null) return false; jo!.zOrder = jt; }; if (JThrowable.pending !== null) return false;
                    painter!.setPosition(painter!.getXP(), painter!.getYP(), painter!.gdObject!.zOrder); if (JThrowable.pending !== null) return false;
                    this.state!.updateDepth(painter); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    this.state!.unitSelection!.update(this.state, this.selection, painter, this.util!.MouseX_0(), this.util!.MouseY_0(), this.p(7), this.p(5), this.p(6), this.boxColor); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "RoomBasedCameraMovement::ActiveRoomChanged":
                return this.inverted != this.state!.roomCamera!.changed;
            case "RoomBasedCameraMovement::IsCameraMoving":
                return this.inverted != this.state!.roomCamera!.moving;
            case "RoomBasedCameraMovement::IsCameraZooming":
                return this.inverted != this.state!.roomCamera!.zooming;
            case "RoomBasedCameraMovement::MoveCameraToActiveRoom":
                {
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    let triggers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(2), triggers); if (JThrowable.pending !== null) return false;
                    if (triggers!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return false;
                    } if (JThrowable.pending !== null) return false;
                    this.state!.roomCamera!.follow(this.state, this.selection, jnp(triggers!.get(0)).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util!.SceneWindowWidth(), this.util!.SceneWindowHeight()); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "Noise::Create":
                this.state!.noiseFrequencies!.putIfAbsent(this.s(1), 1.0); if (JThrowable.pending !== null) return false;
                return true;
            case "Noise::SetSeed":
                this.state!.noise!.setSeed(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                return true;
            case "Noise::SetFrequency":
                this.state!.noiseFrequencies!.put(this.s(2), this.n(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "Noise::SetOctaves":
                this.state!.noiseOctaves!.put(this.s(2), JMath.max(1, JMath.toInt(this.n(1)))); if (JThrowable.pending !== null) return false;
                return true;
            case "Noise::SetPersistence":
                this.state!.noisePersistence!.put(this.s(2), this.n(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "Noise::SetLacunarity":
                this.state!.noiseLacunarity!.put(this.s(2), this.n(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "Checkpoints::SaveCheckpoint":
            case "Checkpoints::CheckpointExist":
            case "Checkpoints::LoadCheckpoint":
                {
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    let save: bool = JString.endsWith1(this.type, "::SaveCheckpoint"); if (JThrowable.pending !== null) return false;
                    let exists: bool = JString.endsWith1(this.type, "::CheckpointExist"); if (JThrowable.pending !== null) return false;
                    if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return exists && this.inverted;
                    } if (JThrowable.pending !== null) return false;
                    let key: string | null = this.s((save ? 4 : (exists ? 2 : 3))); if (JThrowable.pending !== null) return false;
                    let horizontal: string | null = jstr("__Checkpoints.Position.X") + jstr(key);
                    let vertical: string | null = jstr("__Checkpoints.Position.Y") + jstr(key);
                    if (save) {
                        let x: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                        let y: f64 = this.n(3); if (JThrowable.pending !== null) return false;
                        let selectedOwner: bool = false;
                        const jiterable_26 = this.context;
                        const jiterator_26 = jiterable_26!.iterator()!;
                        while (jiterator_26.hasNext()) {
                            let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_26.next());
                            if (this.selection!.contains(candidate)) { if (JThrowable.pending !== null) return false;
                                selectedOwner = true;
                                break;
                            } if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        const jiterable_27 = this.selection;
                        const jiterator_27 = jiterable_27!.iterator()!;
                        while (jiterator_27.hasNext()) {
                            let owner: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_27.next());
                            if (selectedOwner && owner != this.sourceLayer(this.selection)) { if (JThrowable.pending !== null) return false;
                                continue;
                            } if (JThrowable.pending !== null) return false;
                            this.variables!.set(owner!.gdObject, horizontal, jbox(x)); if (JThrowable.pending !== null) return false;
                            this.variables!.set(owner!.gdObject, vertical, jbox(y)); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                    let owner: GDObject | null = jnp(this.sourceLayer(this.selection)).gdObject; if (JThrowable.pending !== null) return false;
                    let present: bool = this.variables!.has(owner, horizontal) && this.variables!.has(owner, vertical); if (JThrowable.pending !== null) return false;
                    if (exists) {
                        return this.inverted != present;
                    }
                    if (!present && (JString.equalsIgnoreCase1("yes", this.p(4)) || JString.equalsIgnoreCase1("true", this.p(4)))) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                    let x: i32 = (present ? JMath.toInt(this.numericVariable(owner, horizontal)) : 0); if (JThrowable.pending !== null) return false;
                    let y: i32 = (present ? JMath.toInt(this.numericVariable(owner, vertical)) : 0); if (JThrowable.pending !== null) return false;
                    let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(2), targets); if (JThrowable.pending !== null) return false;
                    const jiterable_28 = targets;
                    const jiterator_28 = jiterable_28!.iterator()!;
                    while (jiterator_28.hasNext()) {
                        let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_28.next());
                        target!.setPosition(x, y, target!.getZP()); if (JThrowable.pending !== null) return false;
                        target!.updateGDObject(0); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject":
                {
                    let copies: GDExtensionObjectList | null = changetype<GDExtensionObjectList | null>(this.namedObjects!.get(this.p(1))); if (JThrowable.pending !== null) return false;
                    if (copies == null) {
                        return false;
                    }
                    copies!.createGrid(this.state, JMath.toInt(this.n(2)), JMath.toInt(this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), JMath.toInt(this.n(10))); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "RectangularFloodFill::RectangularFloodFill":
                {
                    if (this.floodTiles!.length == 0) {
                        return false;
                    }
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    const jiterable_29 = this.selection;
                    const jiterator_29 = jiterable_29!.iterator()!;
                    while (jiterator_29.hasNext()) {
                        let rectangle: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_29.next());
                        jnp(JArrays.get(this.floodTiles, 0)).fill(this.state, rectangle!.gdObject, this.n(3), this.n(4), this.s(5), JMath.toInt(this.n(6))); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "ChatBubble::ChatBubble::DrawChatBubble":
            case "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag":
                this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
                if (this.selection!.isEmpty() || this.bubble == GDChatBubble.NONE) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                this.bubble!.update(JMath.toInt(this.n(2)), JMath.toInt(this.n(3)), this.bubbleString(0), this.bubbleString(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "SpriteMasking::Mask":
                let masks: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), masks); if (JThrowable.pending !== null) return false;
                if (masks!.isEmpty()) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_30 = this.selection;
                const jiterator_30 = jiterable_30!.iterator()!;
                while (jiterator_30.hasNext()) {
                    let masked: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_30.next());
                    masked!.clipToSprite(masks!.get(0), this.maskAnchorX, this.maskAnchorY); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return !this.selection!.isEmpty();
            case "SpriteMasking::MaskWithShapePainter":
                let painters: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), painters); if (JThrowable.pending !== null) return false;
                if (painters!.isEmpty()) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_31 = this.selection;
                const jiterator_31 = jiterable_31!.iterator()!;
                while (jiterator_31.hasNext()) {
                    let masked: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_31.next());
                    { const jo = masked; const jt = jnp(painters!.get(0)).field; if (JThrowable.pending !== null) return false; jo!.fieldMask = jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return !this.selection!.isEmpty();
            case "CurvedMovement::CreatePathFromSvg":
                this.state!.curves!.create(this.s(1), this.s(2)); if (JThrowable.pending !== null) return false;
                return true;
            case "CurvedMovement::ScalePath":
                this.state!.curves!.scale(this.s(1), this.n(2), this.n(3)); if (JThrowable.pending !== null) return false;
                return true;
            case "SetSceneVariableAsBoolean":
                let beforeFlag: Object | null = (this.variables!.has(this.scene, name) ? this.variables!.get(this.scene, name) : null); if (JThrowable.pending !== null) return false;
                let sceneFlag: bool = this.flag(((beforeFlag instanceof JNumber) ? (changetype<JNumber | null>(beforeFlag))!.doubleValue() != (<f64>(0)) : JObject.jequals(true, beforeFlag))); if (JThrowable.pending !== null) return false;
                if ((beforeFlag instanceof JNumber)) {
                    this.variables!.set(this.scene, name, jbox((sceneFlag ? 1 : 0))); if (JThrowable.pending !== null) return false;
                } else {
                    this.variables!.set(this.scene, name, jbox(sceneFlag)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "SceneVariableAsBoolean":
                let flagValue: Object | null = this.variables!.get(this.scene, name); if (JThrowable.pending !== null) return false;
                let actualFlag: bool = ((flagValue instanceof JNumber) ? (changetype<JNumber | null>(flagValue))!.doubleValue() != (<f64>(0)) : JObject.jequals(true, flagValue)); if (JThrowable.pending !== null) return false;
                return this.inverted != (actualFlag == JBoolean.parseBoolean(this.p(1)));
            case "ToggleSceneVariableAsBoolean":
                this.toggle(this.scene, name); if (JThrowable.pending !== null) return false;
                return true;
            case "ToggleGlobalVariableAsBoolean":
                this.toggle(this.game, name); if (JThrowable.pending !== null) return false;
                return true;
            case "PushNumber":
            case "SceneVariablePushNumber":
                this.variables!.resize((JString.equals1(this.type, "PushNumber") ? this.owner(name) : this.scene), name, 0, this.n(1), true); if (JThrowable.pending !== null) return false;
                return true;
            case "GlobalVariablePushString":
            case "PushString":
                this.variables!.pushString((JString.equals1(this.type, "GlobalVariablePushString") ? this.game : this.owner(name)), name, this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "ArrayTools::AppendAll":
                this.variables!.appendAll(this.scene, this.p(1), this.p(2)); if (JThrowable.pending !== null) return false;
                return true;
            case "ArrayTools::ObjectShuffle":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_32 = this.selection;
                const jiterator_32 = jiterable_32!.iterator()!;
                while (jiterator_32.hasNext()) {
                    let targetLayer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_32.next());
                    this.variables!.reorder(targetLayer!.gdObject, this.p(2), true); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "ArrayTools::Shuffle":
            case "ArrayTools::Sort":
                this.variables!.reorder(this.scene, this.p(1), JString.equals1(this.type, "ArrayTools::Shuffle")); if (JThrowable.pending !== null) return false;
                return true;
            case "VariableClearChildren":
            case "ClearVariableChildren":
                let owner: Object | null = this.owner(name); if (JThrowable.pending !== null) return false;
                let children: Object | null = this.variables!.get(owner, name); if (JThrowable.pending !== null) return false;
                if ((children != null /* Java instanceof an array type */)) {
                    this.variables!.set(owner, name, JArrays.new2<string | null>(0, 0)); if (JThrowable.pending !== null) return false;
                } else if (children != null && jnp(JObject.jclassOf(children)).isArray()) { if (JThrowable.pending !== null) return false;
                    this.variables!.set(owner, name, Array.newInstance(jnp(JObject.jclassOf(children)).getComponentType(), 0)); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false; if ((children instanceof JHashMap)) {
                    (changetype<JHashMap | null>(children))!.clear(); if (JThrowable.pending !== null) return false;
                } } if (JThrowable.pending !== null) return false;
                return true;
            case "SceneVariableRemoveAt":
            case "GlobalVariableRemoveAt":
                this.variables!.removeAt((JString.equals1(this.type, "GlobalVariableRemoveAt") ? this.game : this.scene), name, JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                return true;
            case "SceneVariableChildCount":
                return this.inverted != this.matches(this.variables!.count(this.scene, name), 1);
            case "RemoveVariableAt":
                this.variables!.resize(this.owner(name), name, JMath.toInt(this.n(1)), 0, false); if (JThrowable.pending !== null) return false;
                return true;
            case "VariableRemoveChild":
                this.variables!.removeChild(this.owner(name), name, this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "VariableChildExists2":
                return this.inverted != this.variables!.has(this.owner(name), jstr(jstr(name) + jstr(".")) + jstr(this.s(1)));
            case "VariableChildCount":
                return this.inverted != this.matches(this.variables!.count(this.owner(name), name), 1);
            case "CompareArgumentAsNumber":
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1);
            case "CopyVariableToArgument":
            case "CopyVariableToArgument2":
                return this.copyToArgument(name, this.structurePath(this.p(1)));
            case "CopyArgumentToVariable2":
                let key: string | null = GDInstructionOperands.unquote(name); if (JThrowable.pending !== null) return false;
                if (!this.arguments_!.containsKey(key)) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                let destination: string | null = this.structurePath(this.p(1)); if (JThrowable.pending !== null) return false;
                this.variables!.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments_!.get(key))); if (JThrowable.pending !== null) return false;
                return true;
            case "SendAsyncRequest":
                this.state!.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), new StaticArray<GDNode | null>(0)); if (JThrowable.pending !== null) return false;
                return true;
            case "UnloadFile":
                this.state!.unloadStorage(this.s(0)); if (JThrowable.pending !== null) return false;
                return true;
            case "SpatialSound::SetSoundPosition":
                this.game!.positionSound(JMath.toInt(this.n(1)), this.n(2), this.n(3), this.n(4)); if (JThrowable.pending !== null) return false;
                return true;
            case "SpatialSound::SetListenerPosition":
                this.game!.moveListener(this.n(0), this.n(1), this.n(2)); if (JThrowable.pending !== null) return false;
                return true;
            case "GlobalVariableAsBoolean":
                let globalFlag: Object | null = this.variables!.get(this.game, name); if (JThrowable.pending !== null) return false;
                let activeFlag: bool = ((globalFlag instanceof JNumber) ? (changetype<JNumber | null>(globalFlag))!.doubleValue() != (<f64>(0)) : JObject.jequals(true, globalFlag)); if (JThrowable.pending !== null) return false;
                return this.inverted != (activeFlag == JBoolean.parseBoolean(this.p(1)));
            case "SetGlobalVariableAsBoolean":
                this.variables!.set(this.game, name, jbox(JBoolean.parseBoolean(this.p(1)))); if (JThrowable.pending !== null) return false;
                return true;
            case "GlobalVolume":
                return this.inverted != this.matches(this.game!.masterVolume(), 1);
            case "Toolbar::SelectedTool":
                return this.inverted != GDInstructionOperands.compare(JString.compareTo1(this.state!.selectedTool, this.s(2)), this.p(1), 0);
            case "Toolbar::SetTool":
                { const jo = this.state; const jt = this.s(2); if (JThrowable.pending !== null) return false; jo!.selectedTool = jt; }; if (JThrowable.pending !== null) return false;
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_33 = this.selection;
                const jiterator_33 = jiterable_33!.iterator()!;
                while (jiterator_33.hasNext()) {
                    let button: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_33.next());
                    this.state!.setSwitch(button, JString.equals1(this.state!.selectedTool, this.variables!.get(button!.gdObject, "BuildingName"))); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "Toolbar::UpdateToolSelection":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_34 = this.selection;
                const jiterator_34 = jiterable_34!.iterator()!;
                while (jiterator_34.hasNext()) {
                    let button: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_34.next());
                    if (this.state!.justSwitched(button, true)) { if (JThrowable.pending !== null) return false;
                        const jiterable_35 = this.selection;
                        const jiterator_35 = jiterable_35!.iterator()!;
                        while (jiterator_35.hasNext()) {
                            let otherButton: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_35.next());
                            if (otherButton != button) {
                                this.state!.setSwitch(otherButton, false); if (JThrowable.pending !== null) return false;
                            } if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        break;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                this.state!.selectedTool = "None";
                const jiterable_36 = this.selection;
                const jiterator_36 = jiterable_36!.iterator()!;
                while (jiterator_36.hasNext()) {
                    let button: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_36.next());
                    if (this.state!.checked(button)) { if (JThrowable.pending !== null) return false;
                        { const jo = this.state; const jt = JString.valueOf1(this.variables!.get(button!.gdObject, "BuildingName")); if (JThrowable.pending !== null) return false; jo!.selectedTool = jt; }; if (JThrowable.pending !== null) return false;
                        break;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "SetGlobalVolume":
            case "ModGlobalVolume":
                this.game!.setMasterVolume(this.adjusted_2(this.game!.masterVolume(), 1)); if (JThrowable.pending !== null) return false;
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
                let playback: Channel | null = jnp(((JString.equals1("SoundChannelPlayingOffset", this.type) ? this.game!.soundChannels : this.game!.musicChannels))).get(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                return this.inverted != this.matches((playback == null ? 0 : (<f64>((<f64>(playback!.player!.getMediaTime())))) / 1000000.0), 2);
            case "SoundChannelPitch":
                return this.inverted != this.matches(GDGlobals.pitch(this.game!.soundChannels!.get(JMath.toInt(this.n(1)))), 2);
            case "StopSoundChannel":
                this.game!.stopSoundChannel(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                return true;
            case "StopMusicChannel":
                this.game!.stopMusicChannel(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                return true;
            case "UnloadAllAudio":
                this.game!.unloadAllAudio(this.channels); if (JThrowable.pending !== null) return false;
                return true;
            case "MusicPlaying":
                return this.inverted != this.game!.musicPlaying(JMath.toInt(this.n(1)));
            case "MusicPaused":
                return this.inverted != this.game!.musicPaused(JMath.toInt(this.n(1)));
            case "SoundChannelVolume":
                {
                    let channel: Channel | null = this.game!.soundChannels!.get(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                    return this.inverted != this.matches((channel == null ? 0 : (<f64>(channel!.volume)) + channel!.volumeFraction), 2);
                } if (JThrowable.pending !== null) return false;
            case "MusicChannelVolume":
            case "MusicCanalVolume":
                let music: Channel | null = this.game!.musicChannels!.get(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return false;
                return this.inverted != this.matches((music == null ? 0 : (<f64>(music!.volume)) + music!.volumeFraction), 2);
            case "FileSystem::MakeDirectory":
            case "FileSystem.MakeDirectory":
                {
                    let created: bool = jnp<GDDirectories | null>(GDDirectories.getInstance()).makeDirectory(this.s(0)); if (JThrowable.pending !== null) return false;
                    if (!JString.isEmpty0(jsnp(this.p(1)))) { if (JThrowable.pending !== null) return false;
                        this.variables!.set(this.scene, this.p(1), (created ? GDDirectories.OK : GDDirectories.ERROR)); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return created;
                } if (JThrowable.pending !== null) return false;
            case "Screenshot::TakeScreenshot":
                jnp<GDScreenshot | null>(GDScreenshot.getInstance()).save(this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "ShowLayer":
            case "HideLayer":
                this.state!.setLayerVisible(this.s(1), JString.equals1(this.type, "ShowLayer")); if (JThrowable.pending !== null) return false;
                return true;
            case "LayerVisible":
                return this.inverted != this.state!.layerVisible(this.s(1));
            case "SetWindowTitle":
                jnp<ABToGBUtil | null>(ABToGBUtil.getInstance()).abCanvas!.setTitle(this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "SetAdaptGameResolutionAtRuntime":
                this.util!.setAdaptResolution(JString.equals1("yes", this.p(1)) || JString.equals1("oui", this.p(1)) || JBoolean.parseBoolean(this.p(1)), (this.parameters!.length >= 4 ? JMath.toInt(this.n(2)) : 0), (this.parameters!.length >= 4 ? JMath.toInt(this.n(3)) : 0)); if (JThrowable.pending !== null) return false;
                return true;
            case "SetGameResolutionResizeMode":
                this.util!.setResizeMode(this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "HideCursor":
            case "CacheSouris":
                jnp<GDPointer | null>(GDPointer.getInstance()).setVisible(false); if (JThrowable.pending !== null) return false;
                return true;
            case "ShowCursor":
            case "MontreSouris":
                jnp<GDPointer | null>(GDPointer.getInstance()).setVisible(true); if (JThrowable.pending !== null) return false;
                return true;
            case "IsMouseInsideCanvas":
                return this.inverted != this.util!.mouseInsideCanvas();
            case "CameraBorderLeft":
                return this.inverted != this.matches(this.state!.cameraLeft(this.s(1)), 3);
            case "CameraBorderTop":
                return this.inverted != this.matches(this.state!.cameraTop(this.s(1)), 3);
            case "CameraBorderRight":
                return this.inverted != this.matches(this.state!.cameraLeft(this.s(1)) + this.util!.SceneWindowWidth(), 3);
            case "CameraBorderBottom":
                return this.inverted != this.matches(this.state!.cameraTop(this.s(1)) + this.util!.SceneWindowHeight(), 3);
            case "CameraAngle":
                return this.inverted != this.matches(this.state!.cameraAngles!.getOrDefault(this.s(3), 0.0), 1);
            case "SetCameraAngle":
            case "RotateCamera":
                let angleLayer: string | null = this.s(3); if (JThrowable.pending !== null) return false;
                let previousAngle: f64 = this.state!.cameraAngles!.getOrDefault(angleLayer, 0.0); if (JThrowable.pending !== null) return false;
                let angleValue: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                { const jsel = this.p(1); if (JThrowable.pending !== null) return false; switch (jsel) {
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
                        { const jt = previousAngle / angleValue; if (JThrowable.pending !== null) return false; angleValue = jt; }; if (JThrowable.pending !== null) return false;
                        break;
                    case "=":
                    case "":
                        break;
                    default:
                        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Camera rotation operator ") + jstr(this.p(1)))); return false; }
                } } if (JThrowable.pending !== null) return false;
                this.state!.cameraAngles!.put(angleLayer, angleValue); if (JThrowable.pending !== null) return false;
                return true;
            case "SetGameResolutionSize":
                this.util!.setResolution(JMath.toInt(this.n(1)), JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return false;
                return true;
            case "FollowObjectsWithCamera::FollowObjectsWithCamera":
            case "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
                return this.followGroup();
            case "CopyCameraSettings::CopyCameraSettings":
                return this.copyView();
            case "TravelToRandomPositions::TravelToRandomPositions":
                return this.travel(index, picked);
            case "Tween::TweenSceneVariableNumber3":
                this.state!.tweens!.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state!.sceneTime(), JMath.round(1000.0 * this.n(5))); if (JThrowable.pending !== null) return false;
                return true;
            case "Tween::TweenCameraPosition":
                this.state!.tweens!.startCamera(this.state, this.s(1), this.s(4), this.n(2) - (<f64>((<f64>(this.util!.SceneWindowWidth())))) / 2.0, this.n(3) - (<f64>((<f64>(this.util!.SceneWindowHeight())))) / 2.0, this.s(6), JMath.round(this.n(5))); if (JThrowable.pending !== null) return false;
                return true;
            case "ZoomCamera":
                this.state!.setCameraZoom(this.s(2), this.n(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "SetCameraCenterX":
                return this.moveCamera(true);
            case "SetCameraCenterY":
                return this.moveCamera(false);
            case "ClampCamera":
                this.clampCamera(); if (JThrowable.pending !== null) return false;
                return true;
            case "DragCameraWithPointer::DragCameraWithPointer":
                this.dragCamera(); if (JThrowable.pending !== null) return false;
                return true;
            case "PauseMusicChannel":
            case "ResumeMusicChannel":
            case "RePlaySoundCanal":
            case "PauseSoundCanal":
            case "FadeMusicVolume":
            case "FadeSoundVolume":
                let channel: i32 = JMath.toInt(this.n(1)); if (JThrowable.pending !== null) return false;
                if (channel >= 0) {
                    this.state!.channel_5(this.game, channel, this.type, JMath.toInt(this.n(2)), this.n(3)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "MouseX":
            case "CursorX":
                return this.inverted != this.matches(this.util!.MouseX_0() + this.state!.cameraX!.getOrDefault(this.s(3), 0), 1);
            case "MouseY":
            case "SourisY":
                return this.inverted != this.matches(this.util!.MouseY_0() + this.state!.cameraY!.getOrDefault(this.s(3), 0), 1);
            case "SoundPaused":
                return this.inverted != this.game!.soundPaused(JMath.toInt(this.n(1)));
            case "SoundStopped":
                return this.inverted != this.game!.soundStopped(JMath.toInt(this.n(1)));
            case "SoundPlaying":
                let soundIndex: i32 = JMath.toInt(this.n(1)); if (JThrowable.pending !== null) return false;
                return this.inverted != (!this.game!.soundPaused(soundIndex) && !this.game!.soundStopped(soundIndex));
            case "VarScene":
                if (JString.contains1(name, "[")) { if (JThrowable.pending !== null) return false;
                    let reference: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                    let left: f64 = (this.variables!.has(this.scene, reference) ? jnp((changetype<JNumber | null>(this.variables!.get(this.scene, reference)))).doubleValue() : 0); if (JThrowable.pending !== null) return false;
                    return this.inverted != this.matches(left, 1);
                } if (JThrowable.pending !== null) return false;
            case "NumberVariable":
                return this.inverted != this.matches(this.number(name), 1);
            case "StringVariable":
                let stringField: string | null = (JString.contains1(name, "].") ? this.structurePath(name) : name); if (JThrowable.pending !== null) return false;
                let stringOwner: Object | null = this.owner(stringField); if (JThrowable.pending !== null) return false;
                let currentText: string | null = (this.variables!.has(stringOwner, stringField) ? JObject.jtoString(this.variables!.get(stringOwner, stringField)) : ""); if (JThrowable.pending !== null) return false;
                return this.inverted != GDInstructionOperands.compare(JString.compareTo1(currentText, this.s(2)), this.p(1), 0);
            case "SetStringVariable":
                this.variables!.set(this.owner(name), (JString.contains1(name, "].") ? this.structurePath(name) : name), this.s(2)); if (JThrowable.pending !== null) return false;
                return true;
            case "JSONToVariableStructure2":
            case "JSONToGlobalVariableStructure":
                let serialized: string | null = this.s(0); if (JThrowable.pending !== null) return false;
                if (JString.isEmpty0(serialized)) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                let parsed: JSONObject | null = new JSONObject().jinit_JSONObject_1(serialized); if (JThrowable.pending !== null) return false;
                let destinationPath: string | null = this.p(1); if (JThrowable.pending !== null) return false;
                let destinationOwner: Object | null = (JString.equals1(this.type, "JSONToVariableStructure2") ? this.scene : this.game); if (JThrowable.pending !== null) return false;
                if (this.variables!.has(destinationOwner, destinationPath)) { if (JThrowable.pending !== null) return false;
                    this.readStructure(this.variables!.get(destinationOwner, destinationPath), parsed); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    this.variables!.set(destinationOwner, destinationPath, this.jsonValue(parsed)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "ModVarGlobalTxt":
                let globalTextPath: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                let fieldDot: i32 = JString.indexOf1(globalTextPath, (<u16>0x2E)); if (JThrowable.pending !== null) return false;
                let rootField: string | null = (fieldDot > 0 ? JString.substring2(globalTextPath, 0, fieldDot) : globalTextPath); if (JThrowable.pending !== null) return false;
                if (this.game!.implicitStructureStrings!.containsKey(globalTextPath) || !this.variables!.has(this.game, rootField)) { if (JThrowable.pending !== null) return false;
                    this.game!.implicitStructureStrings!.put(globalTextPath, this.s(2)); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
                this.variables!.set(this.game, globalTextPath, this.s(2)); if (JThrowable.pending !== null) return false;
                return true;
            case "ModVarGlobal":
                this.variables!.set(this.game, name, jbox(this.adjusted_2(this.numericVariable(this.game, name), 1))); if (JThrowable.pending !== null) return false;
                return true;
            case "ModVarSceneTxt":
                let textPath: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                let textPrefix: string | null = (JString.equals1("+", this.p(1)) && this.variables!.has(this.scene, textPath) ? JString.valueOf1(this.variables!.get(this.scene, textPath)) : ""); if (JThrowable.pending !== null) return false;
                this.variables!.set(this.scene, textPath, jbox(jstr(textPrefix) + jstr(this.s(2)))); if (JThrowable.pending !== null) return false;
                return true;
            case "ModVarScene":
                let numericPath: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                let next: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                let accumulate: bool = JString.contains1(jsnp(this.p(2)), "TimeDelta(") && (JString.equals1("+", this.p(1)) || JString.equals1("-", this.p(1))); if (JThrowable.pending !== null) return false;
                let stored: f64 = (JString.equals1("=", this.p(1)) || !this.variables!.has(this.scene, numericPath) ? 0 : jnp((changetype<JNumber | null>(this.variables!.get(this.scene, numericPath)))).doubleValue()); if (JThrowable.pending !== null) return false;
                let prior: f64 = (accumulate ? stored + this.state!.sceneFractions!.getOrDefault(numericPath, 0.0) : stored); if (JThrowable.pending !== null) return false;
                let result: f64 = 0.0;
                { const jsel = this.p(1); if (JThrowable.pending !== null) return false; switch (jsel) {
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
                        { const jt = prior / next; if (JThrowable.pending !== null) return false; result = jt; }; if (JThrowable.pending !== null) return false;
                        break;
                    default:
                        result = next;
                } } if (JThrowable.pending !== null) return false;
                this.variables!.set(this.scene, numericPath, jbox(result)); if (JThrowable.pending !== null) return false;
                if (JString.contains1(jsnp(this.p(2)), ".DraggableSliderControl::") || (JString.equals1("=", this.p(1)) && (JString.contains1(jsnp(this.p(2)), "/") || JString.contains1(jsnp(this.p(2)), "ExtendedMath::")) && result != JMath.rint(result))) { if (JThrowable.pending !== null) return false;
                    this.state!.sliderNumbers!.put(numericPath, result); if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false;
                    this.state!.sliderNumbers!.remove(numericPath); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                if (accumulate) {
                    let written: f64 = jnp((changetype<JNumber | null>(this.variables!.get(this.scene, numericPath)))).doubleValue(); if (JThrowable.pending !== null) return false;
                    this.state!.sceneFractions!.put(numericPath, result - written); if (JThrowable.pending !== null) return false;
                } else {
                    this.state!.sceneFractions!.remove(numericPath); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "SetNumberVariable":
                if (JString.contains1(name, "].") && JString.indexOf1(name, (<u16>0x5B)) > 0) { if (JThrowable.pending !== null) return false;
                    let field: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                    let root: Object | null = this.owner(field); if (JThrowable.pending !== null) return false;
                    let priorChildValue: f64 = (JString.equals1("=", this.p(1)) ? 0 : this.numericVariable(root, field)); if (JThrowable.pending !== null) return false;
                    this.variables!.set(root, field, jbox(this.adjusted_2(priorChildValue, 1))); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
                if ((JString.contains1(name, ".") && !JString.startsWith1(name, "this.") && this.variables!.has(this.owner(name), JString.substring2(name, 0, JString.indexOf1(name, (<u16>0x2E))))) || (JString.indexOf1(name, (<u16>0x5B)) > 0 && JString.endsWith1(name, "]") && this.variables!.has(this.owner(name), JString.substring2(name, 0, JString.indexOf1(name, (<u16>0x5B)))))) { if (JThrowable.pending !== null) return false;
                    let path: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                    let variableOwner: Object | null = this.owner(path); if (JThrowable.pending !== null) return false;
                    let oldValue: f64 = (JString.equals1("=", this.p(1)) ? 0 : this.numericVariable(variableOwner, path)); if (JThrowable.pending !== null) return false;
                    this.variables!.set(variableOwner, path, jbox(this.adjusted_2(oldValue, 1))); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
                if (JString.equals1("=", this.p(1)) && this.variables!.has(this.owner(name), name)) { if (JThrowable.pending !== null) return false;
                    this.variables!.set(this.owner(name), name, jbox(this.n(2))); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
                let previous: f64 = this.state!.eventNumbers!.getOrDefault(name, 0.0); if (JThrowable.pending !== null) return false;
                let operand: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                { const jsel = this.p(1); if (JThrowable.pending !== null) return false; switch (jsel) {
                    case "+":
                        this.state!.eventNumbers!.put(name, previous + operand); if (JThrowable.pending !== null) return false;
                        break;
                    case "-":
                        this.state!.eventNumbers!.put(name, previous - operand); if (JThrowable.pending !== null) return false;
                        break;
                    case "*":
                        this.state!.eventNumbers!.put(name, previous * operand); if (JThrowable.pending !== null) return false;
                        break;
                    case "/":
                        this.state!.eventNumbers!.put(name, previous / operand); if (JThrowable.pending !== null) return false;
                        break;
                    default:
                        this.state!.eventNumbers!.put(name, operand); if (JThrowable.pending !== null) return false;
                } } if (JThrowable.pending !== null) return false;
                return true;
            case "PinchGesture::IsPinching":
                return this.inverted != this.state!.pinching();
            case "TouchX":
            case "TouchY":
                let horizontal: bool = JString.equals1(this.type, "TouchX"); if (JThrowable.pending !== null) return false;
                return this.inverted != this.matches(this.state!.touchCoordinate(JMath.toInt(this.n(1)), horizontal) + ((horizontal ? this.state!.cameraLeft(this.s(4)) : this.state!.cameraTop(this.s(4)))), 2);
            case "HasTouchEnded":
                return this.inverted != this.state!.ended(JMath.toInt(this.n(1)));
            case "SystemInfo::HasTouchScreen":
                let touchScreenFactory: TouchScreenFactory | null = TouchScreenFactory.getInstance(); if (JThrowable.pending !== null) return false;
                return this.inverted != (touchScreenFactory!.isTouch() && (!jnp<GDConfig | null>(GDConfig.getInstance()).isFingerControls() || touchScreenFactory!.getTouchScreenType() != jnp<TouchScreenTypesFactory | null>(TouchScreenTypesFactory.getInstance()).NOTOUCH));
            case "SystemInfo::IsPreview":
                return this.inverted;
            case "AnyKeyReleased":
                return this.inverted != this.state!.anyKeyReleased();
            case "VoiceRecognition::StartListening":
                this.state!.voiceRecognition!.listen(this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "VoiceRecognition::OnSuccess":
                return this.inverted != this.state!.voiceRecognition!.success();
            case "VoiceRecognition::OnError":
                return this.inverted != this.state!.voiceRecognition!.failed();
            case "Gamepads::C_Any_Button_pressed":
                return this.inverted != this.state!.buttonHeld(JMath.toInt(this.n(1)), "");
            case "Gamepads::C_Button_released":
                return this.inverted != this.state!.buttonReleased(JMath.toInt(this.n(1)), this.s(2));
            case "SpriteMultitouchJoystick::StickForce":
            case "SpriteMultitouchJoystick::StickAngle":
                return this.inverted != GDInstructionOperands.compare(this.state!.touchStick(JMath.toInt(this.n(3)), this.s(4), JString.endsWith1(this.type, "StickAngle")), this.p(1), this.n(2));
            case "Gamepads::StickForce":
                return this.inverted != GDInstructionOperands.compare(this.state!.stick_3(JMath.toInt(this.n(3)), this.s(4), false), this.p(1), this.n(2));
            case "Gamepads::IsButtonJustPressed":
                return this.inverted != this.state!.gamepadJustPressed(JMath.toInt(this.n(1)), this.s(2));
            case "Gamepads::C_any_button_released":
                return this.inverted != this.state!.anyGamepadButtonReleased(JMath.toInt(this.n(1)));
            case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
                return this.inverted != this.state!.touchBeganOnSide(JString.equalsIgnoreCase1("Left", this.s(2)), this.util!.SceneWindowWidth());
            case "Player::IsSteppingOnFloor":
                {
                    let end: i32 = this.parameters!.length - 1;
                    let animationIndex: i32 = JInteger.parseInt1(this.p(end)); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    const jiterable_37 = this.selection;
                    const jiterator_37 = jiterable_37!.iterator()!;
                    while (jiterator_37.hasNext()) {
                        let player: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_37.next());
                        if (!this.state!.platforms!.grounded(player) || !JString.equals1(jsnp(this.p(animationIndex)), player!.gdObject!.getAnimationFromIndex(player!.gdObject!.animation))) { if (JThrowable.pending !== null) return false;
                            continue;
                        } if (JThrowable.pending !== null) return false;
                        let frame: i32 = jnp<IndexedAnimation | null>(player!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return false;
                        for (let i: i32 = animationIndex + 1; i < end; i++) {
                            if (frame == JInteger.parseInt1(this.p(i))) { if (JThrowable.pending !== null) return false;
                                return !this.inverted;
                            } if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return this.inverted;
                } if (JThrowable.pending !== null) return false;
            case "MousePointerLock::RequestPointerLock":
                this.state!.relativePointer!.request(this.util!.MouseX_0(), this.util!.MouseY_0()); if (JThrowable.pending !== null) return false;
                return true;
            case "MousePointerLock::ExitPointerLock":
                this.state!.relativePointer!.exit(); if (JThrowable.pending !== null) return false;
                return true;
            case "MousePointerLock::isPointerActuallyLocked":
                return this.inverted;
            case "MousePointerLock::isPointerLockUnavailable":
                return !this.inverted;
            case "MousePointerLock::isPointerLocked":
            case "MousePointerLock::isEmulatingPointerLock":
                return this.inverted != this.state!.relativePointer!.active();
            case "MousePointerLock::IsMoving":
                this.state!.relativePointer!.hover(this.util!.MouseX_0(), this.util!.MouseY_0()); if (JThrowable.pending !== null) return false;
                return this.inverted != (this.state!.relativePointer!.dx != 0.0 || this.state!.relativePointer!.dy != 0.0);
            case "MousePointerLock::MovementX":
            case "MousePointerLock::MovementY":
                this.state!.relativePointer!.hover(this.util!.MouseX_0(), this.util!.MouseY_0()); if (JThrowable.pending !== null) return false;
                return this.inverted != this.matches((JString.endsWith1(this.type, "MovementX") ? this.state!.relativePointer!.dx : this.state!.relativePointer!.dy), 1);
            case "MousePointerLock::TouchSpeedFactor":
                return this.inverted != this.matches(this.state!.relativePointer!.touchSpeed, 1);
            case "MousePointerLock::SetMovementX":
                { const jo = this.state!.relativePointer; const jt = this.adjusted_2(this.state!.relativePointer!.dx, 1); if (JThrowable.pending !== null) return false; jo!.dx = jt; }; if (JThrowable.pending !== null) return false;
                return true;
            case "MousePointerLock::SetMovementY":
                { const jo = this.state!.relativePointer; const jt = this.adjusted_2(this.state!.relativePointer!.dy, 1); if (JThrowable.pending !== null) return false; jo!.dy = jt; }; if (JThrowable.pending !== null) return false;
                return true;
            case "MousePointerLock::SetTouchSpeedFactor":
                { const jo = this.state!.relativePointer; const jt = this.adjusted_2(this.state!.relativePointer!.touchSpeed, 1); if (JThrowable.pending !== null) return false; jo!.touchSpeed = jt; }; if (JThrowable.pending !== null) return false;
                return true;
            case "CursorMovement::CursorIsMoving":
                return this.inverted != this.state!.cursorMoving(this.util!.MouseX_0(), this.util!.MouseY_0());
            case "CursorMovement::CursorStayStill":
                return this.inverted != this.state!.cursorStill(this.util!.MouseX_0(), this.util!.MouseY_0(), this.n(1));
            case "Gamepads::C_Controller_X_is_connected":
                return this.inverted != !JString.isEmpty0(jsnp(this.state!.gamepadType(JMath.toInt(this.n(1)))));
            case "Gamepads::C_Controller_type":
                {
                    let controllerPlayer: f64 = this.n(1); if (JThrowable.pending !== null) return false;
                    let controllerType: string | null = this.s(2); if (JThrowable.pending !== null) return false;
                    if (controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != (<f64>(JMath.toInt(controllerPlayer))) || JString.isEmpty0(controllerType)) { if (JThrowable.pending !== null) return false;
                        return this.inverted;
                    } if (JThrowable.pending !== null) return false;
                    let controllerName: string | null = this.state!.gamepadType(JMath.toInt(controllerPlayer)); if (JThrowable.pending !== null) return false;
                    let length: i32 = JString.length0(controllerType); if (JThrowable.pending !== null) return false;
                    for (let offset: i32 = 0; (offset <= JString.length0(controllerName) - length) && JThrowable.pending === null; offset++) {
                        if (JString.regionMatches5(controllerName, true, offset, controllerType, 0, length)) { if (JThrowable.pending !== null) return false;
                            return !this.inverted;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return this.inverted;
                } if (JThrowable.pending !== null) return false;
            case "Gamepads::C_Axis_pushed":
            case "SpriteMultitouchJoystick::IsDirectionPushed4Way":
                return this.inverted != this.state!.held(this.s(3));
            case "Gamepads::C_Button_pressed":
                if (this.state!.gamepadCount() > 0) { if (JThrowable.pending !== null) return false;
                    return this.inverted != this.state!.buttonHeld(JMath.toInt(this.n(1)), this.s(2));
                } if (JThrowable.pending !== null) return false;
                return this.inverted != this.state!.held(this.s(2));
            case "SpriteMultitouchJoystick::IsButtonPressed":
                return this.inverted != this.state!.held(this.s(2));
            case "BackButton::onBackButtonPressed":
                return this.inverted != this.state!.justPressed("Escape");
            case "KeyFromTextPressed":
            case "KeyPressed":
                return this.inverted != this.state!.held(this.s(1));
            case "DeviceVibration::StartVibration":
                this.state!.vibration!.start(JMath.toInt(this.n(0))); if (JThrowable.pending !== null) return false;
                return true;
            case "DeviceVibration::StartVibrationPattern":
                this.state!.vibration!.startPattern(this.s(0)); if (JThrowable.pending !== null) return false;
                return true;
            case "SaveState::SetVariableSaveConfiguration":
                this.state!.saves!.configure(this.p(1), JString.equalsIgnoreCase1("yes", this.p(2)) || JBoolean.parseBoolean(this.p(2)), this.s(3)); if (JThrowable.pending !== null) return false;
                return true;
            case "SaveState::SaveJustSucceeded":
            case "SaveState::SaveJustFailed":
            case "SaveState::LoadJustSucceeded":
            case "SaveState::LoadJustFailed":
                return this.inverted != this.state!.saves!.completed(JString.startsWith1(this.type, "SaveState::Save"), JString.endsWith1(this.type, "Succeeded"), this.state!.frameIndex());
            case "SaveState::TimeSinceLastSave":
            case "SaveState::TimeSinceLastLoad":
                return this.inverted != this.matches(this.state!.saves!.elapsed(JString.endsWith1(this.type, "Save"), this.state!.sceneTime()), 1);
            case "DeviceSensors::ActivateOrientationListener":
                this.state!.listenForOrientation(true); if (JThrowable.pending !== null) return false;
                return true;
            case "DeviceSensors::DeactivateOrientationListener":
                this.state!.listenForOrientation(false); if (JThrowable.pending !== null) return false;
                return true;
            case "DeviceSensors::OrientationSensorActive":
                return this.inverted != this.state!.orientationActive();
            case "DeviceVibration::StopVibration":
                this.state!.vibration!.stop(); if (JThrowable.pending !== null) return false;
                return true;
            case "ResetTimer":
                this.state!.resetTimer(this.s(1)); if (JThrowable.pending !== null) return false;
                return true;
            case "NoCollisionPoint":
            case "AnyCollisionPoint":
                {
                    let requireHit: bool = JString.equals1(this.type, "AnyCollisionPoint"); if (JThrowable.pending !== null) return false;
                    let pointX: f64 = this.n(1); if (JThrowable.pending !== null) return false;
                    let pointY: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                    this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
                    const jiterable_38 = this.selection;
                    const jiterator_38 = jiterable_38!.iterator()!;
                    while (jiterator_38.hasNext()) {
                        let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_38.next());
                        if (!candidate!.isDestroyed() && this.state!.platforms!.contains(candidate, (<i32>(JMath.round(pointX + this.originX * JMath.abs(candidate!.gdObject!.scaleX)))), (<i32>(JMath.round(pointY + this.originY * JMath.abs(candidate!.gdObject!.scaleY)))))) { if (JThrowable.pending !== null) return false;
                            return this.inverted != requireHit;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return this.inverted == requireHit;
                } if (JThrowable.pending !== null) return false;
            case "NoCursorOnVisibleObject":
            case "NoCursorOnObject":
            case "CursorOnAny":
                let matchRequired: bool = JString.equals1(this.type, "CursorOnAny"); if (JThrowable.pending !== null) return false;
                let visibleOnly: bool = JString.equals1(this.type, "NoCursorOnVisibleObject"); if (JThrowable.pending !== null) return false;
                this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_39 = this.selection;
                const jiterator_39 = jiterable_39!.iterator()!;
                while (jiterator_39.hasNext()) {
                    let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_39.next());
                    if (visibleOnly && !candidate!.isVisible()) { if (JThrowable.pending !== null) return false;
                        continue;
                    } if (JThrowable.pending !== null) return false;
                    if (!candidate!.isDestroyed() && this.state!.overPointer(candidate, this.util!.MouseX_0(), this.util!.MouseY_0())) { if (JThrowable.pending !== null) return false;
                        return this.inverted != matchRequired;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return this.inverted == matchRequired;
            case "NoJoystickPressed":
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed":
                this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
                let joystickPressed: bool = false;
                const jiterable_40 = this.selection;
                const jiterator_40 = jiterable_40!.iterator()!;
                while (jiterator_40.hasNext()) {
                    let joystick: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_40.next());
                    if (this.state!.pressing(joystick)) { if (JThrowable.pending !== null) return false;
                        joystickPressed = true;
                        break;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return this.inverted != ((JString.equals1("NoJoystickPressed", this.type) ? !joystickPressed : joystickPressed));
            case "MouseButtonFromTextPressed":
            case "SourisBouton":
            case "MouseButtonPressed":
                return this.inverted != this.state!.pointerDown_1(this.s(1));
            case "SwipeGesture::EnableSwipeDetection":
                { const jo = this.state!.swipe; const jt = JBoolean.parseBoolean(this.p(1)); if (JThrowable.pending !== null) return false; jo!.enabled = jt; }; if (JThrowable.pending !== null) return false;
                if (!this.state!.swipe!.enabled) {
                    this.state!.swipe!.active = false;
                }
                return true;
            case "SwipeGesture::SetLayer":
                { const jo = this.state!.swipe; const jt = this.s(2); if (JThrowable.pending !== null) return false; jo!.layer = jt; }; if (JThrowable.pending !== null) return false;
                return true;
            case "SwipeGesture::DrawSwipe":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                if (this.state!.swipe!.active) {
                    const jiterable_41 = this.selection;
                    const jiterator_41 = jiterable_41!.iterator()!;
                    while (jiterator_41.hasNext()) {
                        let painter: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_41.next());
                        if ((painter!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                            let swipe: Swipe | null = this.state!.swipe;
                            (changetype<GDPrimitiveDrawing | null>(painter!.primitiveDrawing))!.draw(false, swipe!.x - painter!.getXP(), swipe!.y - painter!.getYP(), swipe!.lastX - painter!.getXP(), swipe!.lastY - painter!.getYP(), JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "SwipeGesture::IsSwipeInProgress":
                return this.inverted != this.state!.swipe!.active;
            case "SwipeGesture::HasSwipeJustEnded":
                return this.inverted != (this.state!.frameIndex() == this.state!.swipe!.endFrame);
            case "SwipeGesture::SwipeDirection_4way":
                return this.inverted != this.state!.swipe!.direction(this.s(1));
            case "SwipeGesture::Distance":
            case "SwipeGesture::Duration":
                return this.inverted != this.matches(this.state!.swipe!.value(this.type, this.state!.sceneTime()), 1);
            case "AnyKeyPressed":
                return this.inverted != this.state!.anyKeyPressed();
            case "NbObjet":
                return this.inverted != this.matches(this.countInstances(name, this.instanceFilters!.length > 0), 1);
            case "KeyReleased":
                return this.inverted != this.state!.justReleased(this.s(1));
            case "MouseButtonReleased":
                return this.inverted != this.state!.pointerReleased(this.s(1));
            case "Physics2::GravityY":
                jnp(this.state!.physics()).changeGravityY(this); if (JThrowable.pending !== null) return false;
                return true;
            case "Physics2::PrismaticJointLimitsEnabled":
            case "Physics2::PrismaticJointMotorEnabled":
            case "Physics2::RevoluteJointLimitsEnabled":
            case "Physics2::RevoluteJointMotorEnabled":
            case "Physics2::WheelJointMotorEnabled":
                return this.inverted != (jnp(this.state!.physics()).jointValue(JString.substring1(this.type, JString.length0("Physics2::")), JMath.toInt(this.n(2))) != 0.0);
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
                jnp(this.state!.physics()).adjustJoint(this.type, this); if (JThrowable.pending !== null) return false;
                return true;
            case "Physics2::Gravity":
                jnp(this.state!.physics()).gravity_2(this.n(2), this.n(3)); if (JThrowable.pending !== null) return false;
                return true;
            case "Physics2::TimeScale":
                jnp(this.state!.physics()).timeScale_1(this.n(2)); if (JThrowable.pending !== null) return false;
                return true;
            case "Physics2::JointReactionForce":
                return this.inverted != this.matches(jnp(this.state!.physics()).reactionForce(JMath.toInt(this.n(2))), 3);
            case "Physics2::MouseJointTarget":
                jnp(this.state!.physics()).target(JMath.toInt(this.n(2)), this.n(3), this.n(4)); if (JThrowable.pending !== null) return false;
                return true;
            case "Physics2::Remove joint":
                jnp(this.state!.physics()).remove(JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return false;
                return true;
            case "HasAnyTouchOrMouseStarted":
            case "HasAnyTouchStarted":
                return this.inverted != this.state!.touchStarted;
            case "KeyFromTextJustPressed":
                return this.inverted != this.state!.justPressed(this.s(1));
            case "SetBooleanVariable":
                if (JString.contains1(name, ".")) { if (JThrowable.pending !== null) return false;
                    let booleanOwner: Object | null = this.owner(name); if (JThrowable.pending !== null) return false;
                    let current: bool = this.variables!.has(booleanOwner, name) && JObject.jequals(true, this.variables!.get(booleanOwner, name)); if (JThrowable.pending !== null) return false;
                    this.variables!.set(booleanOwner, name, jbox(this.flag(current))); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
                this.state!.eventNumbers!.put(name, (this.flag(this.state!.eventNumbers!.getOrDefault(name, 0.0) != 0) ? 1.0 : 0.0)); if (JThrowable.pending !== null) return false;
                return true;
            case "BooleanVariable":
                if (JString.contains1(name, ".")) { if (JThrowable.pending !== null) return false;
                    let booleanOwner: Object | null = this.owner(name); if (JThrowable.pending !== null) return false;
                    let current: bool = this.variables!.has(booleanOwner, name) && JObject.jequals(true, this.variables!.get(booleanOwner, name)); if (JThrowable.pending !== null) return false;
                    return this.inverted != (current == JBoolean.parseBoolean(this.p(1)));
                } if (JThrowable.pending !== null) return false;
                return this.inverted != ((this.state!.eventNumbers!.getOrDefault(name, 0.0) != 0) == JBoolean.parseBoolean(this.p(1)));
            case "VarGlobalTxt":
                {
                    let variable: string | null = this.structurePath(name); if (JThrowable.pending !== null) return false;
                    let value: string | null = (this.variables!.has(this.game, variable) ? JString.valueOf1(this.variables!.get(this.game, variable)) : this.game!.implicitStructureStrings!.getOrDefault(variable, "")); if (JThrowable.pending !== null) return false;
                    return this.inverted != GDInstructionOperands.compare(JString.compareTo1(value, this.s(2)), this.p(1), 0);
                } if (JThrowable.pending !== null) return false;
            case "BuiltinCommonInstructions::CompareStrings":
                if (JString.endsWith1(name, ".ObjectName()") && this.state!.hasPointerInput()) { if (JThrowable.pending !== null) return false;
                    this.collect(JString.substring2(name, 0, JString.length0(name) - JString.length0(".ObjectName()")), this.selection); if (JThrowable.pending !== null) return false;
                    const jiterable_42 = this.selection;
                    const jiterator_42 = jiterable_42!.iterator()!;
                    while (jiterator_42.hasNext()) {
                        let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_42.next());
                        if ((this.state!.pressing(candidate) || this.state!.clicked(candidate)) && GDInstructionOperands.compare(candidate!.gdObject!.name!.compareTo(this.s(2)), this.p(1), 0)) { if (JThrowable.pending !== null) return false;
                            return !this.inverted;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return this.inverted;
                } if (JThrowable.pending !== null) return false;
                return this.inverted != GDInstructionOperands.compare(JString.compareTo1(jsnp(this.s(0)), this.s(2)), this.p(1), 0);
            case "TimerPaused":
                return this.inverted != this.state!.timerPaused(this.s(1));
            case "PauseTimer":
                this.state!.pauseTimer(this.s(1), true); if (JThrowable.pending !== null) return false;
                return true;
            case "UnPauseTimer":
                this.state!.pauseTimer(this.s(1), false); if (JThrowable.pending !== null) return false;
                return true;
            case "RepeatEveryXSeconds::Repeat":
                return this.inverted != this.state!.repeatEvery(this.s(1), this.n(2));
            case "Timer":
                return this.inverted != (this.state!.timerSeconds(this.s(2)) >= this.n(1));
            case "KeyFromTextReleased":
                return this.inverted != this.state!.justReleased(this.s(1));
            case "CompareTimer":
                return this.inverted != this.matches(this.state!.timerSeconds(this.s(1)), 2);
            case "Inventories::HasItem":
                let item: string | null = this.s(2); if (JThrowable.pending !== null) return false;
                let itemCount: string | null = jstr(jstr(jstr(jstr("Inventories.") + jstr(this.s(1))) + jstr(".")) + jstr(item)) + jstr(".Count"); if (JThrowable.pending !== null) return false;
                return this.inverted != (!JString.isEmpty0(item) && this.variables!.has(this.scene, itemCount) && jnp((changetype<JNumber | null>(this.variables!.get(this.scene, itemCount)))).doubleValue() > (<f64>(0)));
            case "Inventories::AddItem":
            case "Inventories::RemoveItem":
                return jnp(this.behaviorExpressions!.get(this.type)).processExtensionParams(StaticArray.fromArray<Object | null>(["", this.s(1), this.s(2)]), new StaticArray<i32>(3), new StaticArray<i64>(3), new StaticArray<f32>(3));
            case "Sticker::IsStuck":
            case "Sticker::Sticker::IsStuck":
                {
                    let first: i32 = (JString.equals1(this.type, "Sticker::IsStuck") ? 1 : 0); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(first), this.selection); if (JThrowable.pending !== null) return false;
                    let parents: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(first + 2), parents); if (JThrowable.pending !== null) return false;
                    if (this.resultNode >= 0) {
                        let matches: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
                        matches!.reset(); if (JThrowable.pending !== null) return false;
                        let found: bool = false;
                        const jiterable_43 = this.selection;
                        const jiterator_43 = jiterable_43!.iterator()!;
                        while (jiterator_43.hasNext()) {
                            let child: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_43.next());
                            matches!.consider(child); if (JThrowable.pending !== null) return false;
                            let attached: bool = false;
                            const jiterable_44 = parents;
                            const jiterator_44 = jiterable_44!.iterator()!;
                            while (jiterator_44.hasNext()) {
                                let parent: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_44.next());
                                if (this.state!.attached(child, parent)) { if (JThrowable.pending !== null) return false;
                                    attached = true;
                                    break;
                                } if (JThrowable.pending !== null) return false;
                            } if (JThrowable.pending !== null) return false;
                            if (attached != this.inverted) {
                                matches!.include(child); if (JThrowable.pending !== null) return false;
                                found = true;
                            } if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        return found;
                    } if (JThrowable.pending !== null) return false;
                    const jiterable_45 = this.selection;
                    const jiterator_45 = jiterable_45!.iterator()!;
                    while (jiterator_45.hasNext()) {
                        let child: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_45.next());
                        const jiterable_46 = parents;
                        const jiterator_46 = jiterable_46!.iterator()!;
                        while (jiterator_46.hasNext()) {
                            let parent: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_46.next());
                            if (this.state!.attached(child, parent)) { if (JThrowable.pending !== null) return false;
                                return !this.inverted;
                            } if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return this.inverted;
                } if (JThrowable.pending !== null) return false;
            case "Distance":
                if (this.distanceTargets) {
                    return this.selectDistanceTargets();
                } if (JThrowable.pending !== null) return false;
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked);
                } if (JThrowable.pending !== null) return false;
                this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
                let destinationsForDistance: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(1), destinationsForDistance); if (JThrowable.pending !== null) return false;
                let distanceLimit: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                const jiterable_47 = this.selection;
                const jiterator_47 = jiterable_47!.iterator()!;
                while (jiterator_47.hasNext()) {
                    let from: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_47.next());
                    if (from!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                        continue;
                    } if (JThrowable.pending !== null) return false;
                    const jiterable_48 = destinationsForDistance;
                    const jiterator_48 = jiterable_48!.iterator()!;
                    while (jiterator_48.hasNext()) {
                        let to: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_48.next());
                        if (from == to || to!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            continue;
                        } if (JThrowable.pending !== null) return false;
                        let dx: f64 = (<f64>(to!.gdObject!.CenterX() - from!.gdObject!.CenterX())); if (JThrowable.pending !== null) return false;
                        let dy: f64 = (<f64>(to!.gdObject!.CenterY() - from!.gdObject!.CenterY())); if (JThrowable.pending !== null) return false;
                        if (this.inverted != (JMath.sqrt(dx * dx + dy * dy) < distanceLimit)) { if (JThrowable.pending !== null) return false;
                            this.pick(picked, from); if (JThrowable.pending !== null) return false;
                            return true;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return false;
            case "LinkTools::LinkPathFinding::MoveTo":
            case "LinkTools::LinkPathFinding::ForgetPath":
            case "LinkTools::LinkPathFinding::HasReachedNode":
            case "LinkTools::LinkPathFinding::HasReachedDestination":
            case "LinkTools::LinkPathFinding::IsMoving":
                return this.inverted != GDLinkedGrid.pathAction(this, JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2));
            case "LinkTools::CanReach":
                return this.canReach(picked);
            case "LinkTools::CanReachWithMaxWeight":
            case "LinkTools::CanReachWithMaxLength":
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, JString.equals1(this.type, "LinkTools::CanReachWithMaxWeight"));
            case "Isometry::SnapObjectToIsometricVirtualGrid":
                return GDLinkedGrid.snap(this);
            case "LinkTools::LinkIsometricRectangularNeighbors":
                return GDLinkedGrid.linkIsometric(this);
            case "MinesweeperFunctions::CalculateGridNeighbors":
                return this.calculateGridNeighbors();
            case "LinkTools::LinkHexagonalNeighbors":
                return this.linkHexagonalNeighbors(picked);
            case "LinkedObjects::PickObjectsLinkedTo":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                let sources: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), sources); if (JThrowable.pending !== null) return false;
                if (!sources!.isEmpty() && picked!.length > 0) { if (JThrowable.pending !== null) return false;
                    let source: GDGameLayer | null = this.sourceLayer(sources); if (JThrowable.pending !== null) return false;
                    sources!.clear(); if (JThrowable.pending !== null) return false;
                    sources!.add1(source); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                let linked: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
                linked!.reset(); if (JThrowable.pending !== null) return false;
                let foundLink: bool = false;
                const jiterable_49 = this.selection;
                const jiterator_49 = jiterable_49!.iterator()!;
                while (jiterator_49.hasNext()) {
                    let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_49.next());
                    linked!.consider(candidate); if (JThrowable.pending !== null) return false;
                    const jiterable_50 = sources;
                    const jiterator_50 = jiterable_50!.iterator()!;
                    while (jiterator_50.hasNext()) {
                        let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_50.next());
                        if (candidate!.linkedGDGameLayerList!.contains(source) || source!.linkedGDGameLayerList!.contains(candidate)) { if (JThrowable.pending !== null) return false;
                            linked!.include(candidate); if (JThrowable.pending !== null) return false;
                            if (!foundLink) {
                                this.pick(picked, candidate); if (JThrowable.pending !== null) return false;
                            } if (JThrowable.pending !== null) return false;
                            foundLink = true;
                            break;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return this.inverted != foundLink;
            case "LinkedObjects::RemoveLinkBetween":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                let linkedPartners: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), linkedPartners); if (JThrowable.pending !== null) return false;
                const jiterable_51 = this.selection;
                const jiterator_51 = jiterable_51!.iterator()!;
                while (jiterator_51.hasNext()) {
                    let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_51.next());
                    const jiterable_52 = linkedPartners;
                    const jiterator_52 = jiterable_52!.iterator()!;
                    while (jiterator_52.hasNext()) {
                        let partner: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_52.next());
                        source!.linkedGDGameLayerList!.remove(partner); if (JThrowable.pending !== null) return false;
                        partner!.linkedGDGameLayerList!.remove(source); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "LinkedObjects::RemoveAllLinksOf":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                const jiterable_53 = picked;
                for (let jindex_53: i32 = 0; jindex_53 < jiterable_53!.length; jindex_53++) {
                    let selectedOwner: GDGameLayer | null = jiterable_53![jindex_53];
                    if (selectedOwner != null && this.selection!.contains(selectedOwner)) { if (JThrowable.pending !== null) return false;
                        this.selection!.clear(); if (JThrowable.pending !== null) return false;
                        this.selection!.add(selectedOwner); if (JThrowable.pending !== null) return false;
                        break;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                const jiterable_54 = this.selection;
                const jiterator_54 = jiterable_54!.iterator()!;
                while (jiterator_54.hasNext()) {
                    let linkedOwner: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_54.next());
                    GDInstruction.unlinkAll(linkedOwner); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "RectangleMovement::MoveToNearestCorner":
            case "RectangleMovement::MoveAlongBorderOfObject":
                return this.followRectangleBorder(picked);
            case "LinkedObjects::LinkObjects":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                if (this.createdOrbitTarget && this.selection!.size() > 1) { if (JThrowable.pending !== null) return false;
                    jnp(this.selection!.subList(0, this.selection!.size() - 1)).clear(); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                let partners: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), partners); if (JThrowable.pending !== null) return false;
                if (this.instanceFilters!.length > 0 && picked!.length == 1) {
                    GDInstruction.restrictLinkSource(this.selection, JArrays.get(picked, 0)); if (JThrowable.pending !== null) return false;
                    GDInstruction.restrictLinkSource(partners, JArrays.get(picked, 0)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                if (this.nearestNode >= 0 && this.state!.nearestByNode!.containsKey(this.nearestNode)) { if (JThrowable.pending !== null) return false;
                    let nearest_: GDGameLayer | null = this.state!.nearestByNode!.get(this.nearestNode); if (JThrowable.pending !== null) return false;
                    if (this.selection!.contains(nearest_)) { if (JThrowable.pending !== null) return false;
                        this.selection!.clear(); if (JThrowable.pending !== null) return false;
                        this.selection!.add(nearest_); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    if (partners!.contains(nearest_)) { if (JThrowable.pending !== null) return false;
                        partners!.clear(); if (JThrowable.pending !== null) return false;
                        partners!.add1(nearest_); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                const jiterable_55 = this.selection;
                const jiterator_55 = jiterable_55!.iterator()!;
                while (jiterator_55.hasNext()) {
                    let first: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_55.next());
                    const jiterable_56 = partners;
                    const jiterator_56 = jiterable_56!.iterator()!;
                    while (jiterator_56.hasNext()) {
                        let second: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_56.next());
                        GDInstruction.link(first, second); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "CharacterMovement::ChooseAnimationDirection":
                return this.objects(this.p(1), index, picked);
            case "PickRandomInstance":
            case "AjoutHasard":
                return this.objects((JString.isEmpty0(jsnp(this.p(1))) ? name : this.p(1)), index, picked);
            case "ObjectStack::Contains":
            case "ObjectStack::ContainsAt":
            case "ObjectStack::HasOnTop":
            case "ObjectStack::ContainsBetween":
                return this.objects(this.p(3), index, picked);
            case "SnapToGrid::SnapObjectToVirtualGrid":
                return this.objects(this.p(1), index, picked);
            case "AjoutObjConcern":
            case "PickAllInstances":
                this.collect((JString.isEmpty0(jsnp(this.p(1))) ? name : this.p(1)), this.selection); if (JThrowable.pending !== null) return false;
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
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return false;
                    } if (JThrowable.pending !== null) return false;
                    let sprites: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(2), sprites); if (JThrowable.pending !== null) return false;
                    if (sprites!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return false;
                    } if (JThrowable.pending !== null) return false;
                    let target: GDGameLayer | null = (this.createdOrbitTarget ? sprites!.get(sprites!.size() - 1) : this.sourceLayer(sprites)); if (JThrowable.pending !== null) return false;
                    return this.state!.renderStroke(this.sourceLayer(this.selection), target);
                } if (JThrowable.pending !== null) return false;
            case "AllBinaryProject::Show":
                {
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                    let canvas: GDGameLayer | null = this.pickedViewLayer(); if (JThrowable.pending !== null) return false;
                    if (canvas!.renderView == GDRenderView.EMPTY) {
                        { const jo = canvas; const jt = new GDRenderView().jinit_GDRenderView_0(); if (JThrowable.pending !== null) return false; jo!.renderView = jt; }; if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    canvas!.renderView!.showProject(this.s(2), JMath.toInt(this.n(3)), JMath.toInt(this.n(4))); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "RenderToSprite::RenderScene":
                {
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                    let target: GDGameLayer | null = this.pickedViewLayer(); if (JThrowable.pending !== null) return false;
                    if (target!.renderView == GDRenderView.EMPTY) {
                        { const jo = target; const jt = new GDRenderView().jinit_GDRenderView_0(); if (JThrowable.pending !== null) return false; jo!.renderView = jt; }; if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    target!.renderView!.capture(this.state!.layerManager, this.state!.cameraLeft(""), this.state!.cameraTop(""), this.util!.SceneWindowWidth(), this.util!.SceneWindowHeight(), this.p(2)); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "FixCamera":
                {
                    this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                    if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                    let focus: GDObject | null = jnp(this.pickedViewLayer()).gdObject; if (JThrowable.pending !== null) return false;
                    let camera: string | null = this.s(6); if (JThrowable.pending !== null) return false;
                    let width: i32 = this.util!.SceneWindowWidth(); if (JThrowable.pending !== null) return false;
                    let height: i32 = this.util!.SceneWindowHeight(); if (JThrowable.pending !== null) return false;
                    let left: i32 = JMath.max(JMath.toInt(this.n(2)), JMath.min(JMath.toInt(this.n(4)) - width, focus!.X() + (focus!.width - width) / 2)); if (JThrowable.pending !== null) return false;
                    let top: i32 = JMath.max(JMath.toInt(this.n(3)), JMath.min(JMath.toInt(this.n(5)) - height, focus!.Y() + (focus!.height - height) / 2)); if (JThrowable.pending !== null) return false;
                    this.state!.centerWorldView(camera, left, top); if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            case "CentreCamera":
            case "CenterCameraOnObject":
                this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
                if (!this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                    let focus: GDObject | null = jnp(this.selection!.get(0)).gdObject; if (JThrowable.pending !== null) return false;
                    let camera: string | null = this.s(3); if (JThrowable.pending !== null) return false;
                    let left: i32 = focus!.X() + focus!.width / 2 - this.util!.SceneWindowWidth() / 2; if (JThrowable.pending !== null) return false;
                    let top: i32 = focus!.Y() + focus!.height / 2 - this.util!.SceneWindowHeight() / 2; if (JThrowable.pending !== null) return false;
                    if (this.roomView) {
                        this.state!.centerWorldView(camera, left, top); if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                    let physicsTarget: bool = this.state!.hasPhysics() && jnp(this.state!.physics()).hasAnchor(this.selection!.get(0), "Center"); if (JThrowable.pending !== null) return false;
                    if (physicsTarget && (JString.equalsIgnoreCase1("yes", this.p(2)) || JString.equalsIgnoreCase1("true", this.p(2)))) { if (JThrowable.pending !== null) return false;
                        jnp(this.state!.physics()).followCamera(camera, this.selection!.get(0)); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    if (this.state!.usesGroupCamera(camera) || this.state!.platforms!.hasBodies() || this.state!.topDown!.usesGrid(this.selection!.get(0)) || this.state!.hasPhysics()) { if (JThrowable.pending !== null) return false;
                        this.state!.centerWorldView(camera, left, top); if (JThrowable.pending !== null) return false;
                    } else { if (JThrowable.pending !== null) return false;
                        this.setCameraOrigin(camera, (<f64>((<f64>(this.state!.cameraLeft(camera))))) + left, this.state!.cameraTop(camera) + top); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "SceneJustResumed":
                return this.inverted != this.state!.resumed;
            case "WithThreeJS::Rotate3DCameraLikeHead":
                let sign: i32 = (JString.equals1("-", this.p(1)) ? -1 : 1); if (JThrowable.pending !== null) return false;
                if (JString.equals1("=", this.p(1))) { if (JThrowable.pending !== null) return false;
                    this.state!.cameraPitch = 0.0;
                    this.state!.cameraYaw = 0.0;
                } if (JThrowable.pending !== null) return false;
                if (!JString.isEmpty0(jsnp(this.p(2)))) { if (JThrowable.pending !== null) return false;
                    { const jo = this.state; const jl = jo!.cameraPitch; const jt = (<f64>(sign)) * this.n(2); if (JThrowable.pending !== null) return false; jo!.cameraPitch = jl + jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                if (!JString.isEmpty0(jsnp(this.p(3)))) { if (JThrowable.pending !== null) return false;
                    { const jo = this.state; const jl = jo!.cameraYaw; const jt = (<f64>(sign)) * this.n(3); if (JThrowable.pending !== null) return false; jo!.cameraYaw = jl + jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "ChangeTimeScale":
                let scale: f64 = this.n(1); if (JThrowable.pending !== null) return false;
                if (scale >= 0.0 && JDouble.isFinite(scale)) { if (JThrowable.pending !== null) return false;
                    this.state!.timeScale = scale;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "ChangeLayerTimeScale":
                let layerScale: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                if (layerScale >= 0.0 && JDouble.isFinite(layerScale)) { if (JThrowable.pending !== null) return false;
                    this.state!.layerTimeScale!.put(this.s(1), layerScale); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return true;
            case "TimeScale":
                return this.inverted != this.matches(this.state!.timeScale, 1);
            case "CameraCenterX":
                return this.inverted != this.matches((<f64>((<f64>(this.state!.cameraLeft(this.s(3)))))) + (<f64>((<f64>(this.util!.SceneWindowWidth())))) / 2.0, 1);
            case "CameraCenterY":
                return this.inverted != this.matches((<f64>((<f64>(this.state!.cameraTop(this.s(3)))))) + (<f64>((<f64>(this.util!.SceneWindowHeight())))) / 2.0, 1);
            case "LayerTimeScale":
                return this.inverted != this.matches(this.state!.layerTimeScale!.getOrDefault(this.s(1), 1.0), 2);
            default:
                return this.objects(name, index, picked);
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    withNumberFilter(name: string | null, operator_: string | null, value: string | null, inverted: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.numberFilters!.add1(StaticArray.fromArray<string | null>([name, operator_, value, JBoolean.toString1(inverted)])); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    matchesNumbers(anyType: GDObject | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_57 = this.numberFilters;
        const jiterator_57 = jiterable_57!.iterator()!;
        while (jiterator_57.hasNext()) {
            let filter: StaticArray<string | null> | null = changetype<StaticArray<string | null> | null>(jiterator_57.next());
            let value: f64 = this.numericVariable(anyType, JArrays.get(filter, 0)); if (JThrowable.pending !== null) return false;
            if (JBoolean.parseBoolean(JArrays.get(filter, 3)) == GDInstructionOperands.compare(value, JArrays.get(filter, 1), this.number(JArrays.get(filter, 2)))) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    withStringFilter(name: string | null, operator_: string | null, text: string | null, inverted: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.stringFilters!.add1(StaticArray.fromArray<string | null>([name, operator_, text, JBoolean.toString1(inverted)])); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    withCaptionFilter(operator_: string | null, text: string | null, inverted: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.captionFilters!.add1(StaticArray.fromArray<string | null>([operator_, text, JBoolean.toString1(inverted)])); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    matchesCaptions(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_58 = this.captionFilters;
        const jiterator_58 = jiterable_58!.iterator()!;
        while (jiterator_58.hasNext()) {
            let filter: StaticArray<string | null> | null = changetype<StaticArray<string | null> | null>(jiterator_58.next());
            let comparison: i32 = JString.compareTo1(jsnp(layer!.Text()), this.text(JArrays.get(filter, 1))); if (JThrowable.pending !== null) return false;
            if (JBoolean.parseBoolean(JArrays.get(filter, 2)) == GDInstructionOperands.compare(comparison, JArrays.get(filter, 0), 0)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    matchesStrings(anyType: GDObject | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_59 = this.stringFilters;
        const jiterator_59 = jiterable_59!.iterator()!;
        while (jiterator_59.hasNext()) {
            let filter: StaticArray<string | null> | null = changetype<StaticArray<string | null> | null>(jiterator_59.next());
            let stored: string | null = (this.variables!.has(anyType, JArrays.get(filter, 0)) ? JObject.jtoString(this.variables!.get(anyType, JArrays.get(filter, 0))) : ""); if (JThrowable.pending !== null) return false;
            if (JBoolean.parseBoolean(JArrays.get(filter, 3)) == GDInstructionOperands.compare(JString.compareTo1(stored, this.text(JArrays.get(filter, 2))), JArrays.get(filter, 1), 0)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    withAccumulatedForce(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.accumulatedForce = true;
        return this;
    }
    

    withBehaviorAction(node: GDNode | null, defaults: StaticArray<string | null> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.behaviorAction = true;
        this.behaviorExpressions!.put(this.type, node); if (JThrowable.pending !== null) return null;
        this.behaviorDefaults = defaults;
        return this;
    }
    

    withHealthDefaults(initial: string | null, maximum: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.healthDefaults = StaticArray.fromArray<StaticArray<string | null> | null>([StaticArray.fromArray<string | null>(["Health", "Number", initial]), StaticArray.fromArray<string | null>(["CurrentHealth", "Number", initial]), StaticArray.fromArray<string | null>(["MaxHealth", "Number", maximum])]);
        return this;
    }
    

    withSwipe(seconds: f64, distance: f64): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.swipeSeconds = seconds;
        this.swipeDistance = distance;
        return this;
    }
    

    withBehaviorExpression(function_: string | null, node: GDNode | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.behaviorExpressions!.put(function_, node); if (JThrowable.pending !== null) return null;
        return this;
    }
    

    behaviorValue(layer: GDGameLayer | null, function_: string | null, argument: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let name: string | null = JString.replace2(function_, "::this.gdUtil.", "::"); if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, "::JoystickAngle")) { if (JThrowable.pending !== null) return 0.0;
            return this.state!.joystick(layer, true);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, "::JoystickForce")) { if (JThrowable.pending !== null) return 0.0;
            return this.state!.joystick(layer, false);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, ".ObjectStack::Height")) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>(jnp(this.state!.stack(layer)).size()));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, ".ObjectStack::HeightOf")) { if (JThrowable.pending !== null) return 0.0;
            let elements: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return 0.0;
            this.collect(JString.trim0(argument), elements); if (JThrowable.pending !== null) return 0.0;
            if (elements!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(-1));
            } if (JThrowable.pending !== null) return 0.0;
            let stack: JArrayList | null = this.state!.stack(layer); if (JThrowable.pending !== null) return 0.0;
            if (this.selected < this.selection!.size() && elements!.contains(this.selection!.get(this.selected))) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(stack!.indexOf1(this.selection!.get(this.selected))));
            } if (JThrowable.pending !== null) return 0.0;
            return (<f64>(stack!.indexOf1(this.sourceLayer(elements))));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, ".ObjectSpawner::SpawnerCapacity")) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>(jnp(this.state!.spawner(layer)).capacity));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, ".ObjectSpawner::SpawnPeriod")) { if (JThrowable.pending !== null) return 0.0;
            return jnp(this.state!.spawner(layer)).period;
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(name, "::AimingAngle") || JString.contains1(name, ".PlayingCard::")) { if (JThrowable.pending !== null) return 0.0;
            return super.behaviorValue(layer, function_, argument);
        } if (JThrowable.pending !== null) return 0.0;
        let expression: GDNode | null = changetype<GDNode | null>(this.behaviorExpressions!.get(name)); if (JThrowable.pending !== null) return 0.0;
        if (expression == null) {
            return super.behaviorValue(layer, function_, argument);
        } if (JThrowable.pending !== null) return 0.0;
        let behavior: string | null = JString.substring2(name, JString.indexOf1(name, (<u16>0x2E)) + 1, JString.indexOf1(name, "::")); if (JThrowable.pending !== null) return 0.0;
        let arguments_: StaticArray<Object | null> | null = (JString.isEmpty0(argument) ? StaticArray.fromArray<Object | null>(["", layer, behavior]) : StaticArray.fromArray<Object | null>(["", layer, behavior, this.number(argument)])); if (JThrowable.pending !== null) return 0.0;
        expression!.processExtensionParams(arguments_, new StaticArray<i32>(arguments_!.length), new StaticArray<i64>(arguments_!.length), new StaticArray<f32>(arguments_!.length)); if (JThrowable.pending !== null) return 0.0;
        return jnp((changetype<JNumber | null>(expression!.getReturnValue()))).doubleValue();
    }
    

    withButtonFilter(type: string | null, inverted: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.buttonFilter = type;
        this.buttonInverted = inverted;
        return this;
    }
    

    buttonMatches(layer: GDGameLayer | null, type: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.state!.layerVisible(layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::IsClicked")) { if (JThrowable.pending !== null) return false;
            return this.state!.clicked(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::IsPressed")) { if (JThrowable.pending !== null) return false;
            return this.state!.pressing(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::IsPressedOutside")) { if (JThrowable.pending !== null) return false;
            return this.state!.pressedOutside(layer);
        } if (JThrowable.pending !== null) return false;
        let over: bool = this.state!.hovered(layer, this.util!.MouseX_0(), this.util!.MouseY_0()); if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::IsHovered")) { if (JThrowable.pending !== null) return false;
            return over && !this.state!.pressing(layer);
        } if (JThrowable.pending !== null) return false;
        return !over && !this.state!.pressing(layer) && !this.state!.pressedOutside(layer);
    }
    

    withPointerSelection(name: string | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.pointerSelection = name;
        return this;
    }
    

    withCollisionOrigin(x: f64, y: f64): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.originX = x;
        this.originY = y;
        return this;
    }
    

    withPointerSource(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.pointerSource = true;
        return this;
    }
    

    withPointerFilter(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.pointerFilter = true;
        return this;
    }
    

    withCreatedMarchingField(width: i32, height: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.fieldCellWidth = width;
        this.fieldCellHeight = height;
        return this.withNewestInstance();
    }
    

    withNewestStackMember(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.newestStackMember = true;
        return this;
    }
    

    withCreatedOrbitTarget(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        return this.withNewestInstance();
    }
    

    withNewestInstance(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.createdOrbitTarget = true;
        return this;
    }
    

    withPlatformCollisionSelection(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.platformCollisionSelection = true;
        return this;
    }
    

    withIteratedCollisionTarget(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.iteratedCollisionTarget = true;
        return this;
    }
    

    withCollisionSlot(slot: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.collisionSlot = slot;
        return this;
    }
    

    static tileOverlap(map: GDGameLayer | null, left: f64, top: f64, right: f64, bottom: f64): bool {
        if (JThrowable.pending !== null) return false;
        let surfaces: StaticArray<i32> | null = map!.tileSurfaces;
        for (let i: i32 = 0; i < surfaces!.length; i += 4) {
            if (right > (<f64>(map!.getXP() + JArrays.get(surfaces, i))) && bottom > (<f64>(map!.getYP() + JArrays.get(surfaces, i + 1))) && left < (<f64>(map!.getXP() + (JArrays.get(surfaces, i + 2)))) && top < (<f64>(map!.getYP() + (JArrays.get(surfaces, i + 3))))) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    static intersectsTiles(map: GDGameLayer | null, other: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let surfaces: StaticArray<i32> | null = other!.tileSurfaces;
        if (surfaces == GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other!.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other!.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other!.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other!.gdObject, "BoundingBoxBottom"));
        } if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; i < surfaces!.length; i += 4) {
            if (GDInstruction.tileOverlap(map, other!.getXP() + JArrays.get(surfaces, i), other!.getYP() + JArrays.get(surfaces, i + 1), other!.getXP() + JArrays.get(surfaces, i + 2), other!.getYP() + JArrays.get(surfaces, i + 3))) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    static orbitContact(surface: GDObject | null, moving: GDObject | null, contact: StaticArray<f64> | null): bool {
        if (JThrowable.pending !== null) return false;
        let angle: f64 = JMath.toRadians(surface!.Angle_0()); if (JThrowable.pending !== null) return false;
        let cos: f64 = JMath.cos(angle); if (JThrowable.pending !== null) return false;
        let sin: f64 = JMath.sin(angle); if (JThrowable.pending !== null) return false;
        let dx: f64 = (<f64>(moving!.CenterX() - surface!.CenterX())); if (JThrowable.pending !== null) return false;
        let dy: f64 = (<f64>(moving!.CenterY() - surface!.CenterY())); if (JThrowable.pending !== null) return false;
        let c: f64 = JMath.abs(cos); if (JThrowable.pending !== null) return false;
        let s: f64 = JMath.abs(sin); if (JThrowable.pending !== null) return false;
        if (2.0 * JMath.abs(dx) > (<f64>(moving!.width)) + c * (<f64>(surface!.width)) + s * (<f64>(surface!.height)) || 2.0 * JMath.abs(dy) > (<f64>(moving!.height)) + s * (<f64>(surface!.width)) + c * (<f64>(surface!.height))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let u: f64 = dx * cos + dy * sin;
        let v: f64 = dy * cos - dx * sin;
        let along: f64 = ((<f64>(surface!.width)) + c * (<f64>(moving!.width)) + s * (<f64>(moving!.height))) * 0.5 - JMath.abs(u); if (JThrowable.pending !== null) return false;
        let across: f64 = ((<f64>(surface!.height)) + s * (<f64>(moving!.width)) + c * (<f64>(moving!.height))) * 0.5 - JMath.abs(v); if (JThrowable.pending !== null) return false;
        if (along < 0.0 || across < 0.0) {
            return false;
        }
        if (contact!.length == 3) {
            let sign: f64 = JMath.copySign(1.0, (along < across ? u : v)); if (JThrowable.pending !== null) return false;
            JArrays.put(contact, 0, sign * ((along < across ? cos : -sin))); if (JThrowable.pending !== null) return false;
            JArrays.put(contact, 1, sign * ((along < across ? sin : cos))); if (JThrowable.pending !== null) return false;
            JArrays.put(contact, 2, JMath.min(along, across) + 1.0); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static fieldContact(field: GDMarchingField | null, body: GDGameLayer | null, displacement: StaticArray<f64> | null): bool {
        if (JThrowable.pending !== null) return false;
        let left: f64 = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft"); if (JThrowable.pending !== null) return false;
        let right: f64 = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight"); if (JThrowable.pending !== null) return false;
        let top: f64 = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop"); if (JThrowable.pending !== null) return false;
        let bottom: f64 = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom"); if (JThrowable.pending !== null) return false;
        let west: f64 = 0.0;
        let east: f64 = 0.0;
        let north: f64 = 0.0;
        let south: f64 = 0.0;
        let bounds: StaticArray<i32> | null = field!.hitboxes(); if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; i < bounds!.length; i += 4) {
            let x: i32 = JArrays.get(bounds, i); if (JThrowable.pending !== null) return false;
            let y: i32 = JArrays.get(bounds, i + 1); if (JThrowable.pending !== null) return false;
            let endX: i32 = x + JArrays.get(bounds, i + 2); if (JThrowable.pending !== null) return false;
            let endY: i32 = y + JArrays.get(bounds, i + 3); if (JThrowable.pending !== null) return false;
            if (right <= (<f64>(x)) || left >= (<f64>(endX)) || top >= (<f64>(endY)) || bottom <= (<f64>(y))) {
                continue;
            }
            if (displacement!.length == 0) {
                return true;
            }
            { const jt = JMath.max(west, right - (<f64>(x))); if (JThrowable.pending !== null) return false; west = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JMath.max(east, (<f64>(endX)) - left); if (JThrowable.pending !== null) return false; east = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JMath.max(north, bottom - (<f64>(y))); if (JThrowable.pending !== null) return false; north = jt; }; if (JThrowable.pending !== null) return false;
            { const jt = JMath.max(south, (<f64>(endY)) - top); if (JThrowable.pending !== null) return false; south = jt; }; if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (west == 0.0) {
            return false;
        }
        let dx: f64 = (west < east ? -JMath.ceil(west) : JMath.ceil(east)); if (JThrowable.pending !== null) return false;
        let dy: f64 = (north < south ? -JMath.ceil(north) : JMath.ceil(south)); if (JThrowable.pending !== null) return false;
        JArrays.put(displacement, 0, (JMath.abs(dx) < JMath.abs(dy) ? dx : 0)); if (JThrowable.pending !== null) return false;
        JArrays.put(displacement, 1, (JMath.abs(dx) < JMath.abs(dy) ? 0 : dy)); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static intersects(first: GDGameLayer | null, second: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (first == second || first!.isDestroyed() || second!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (first!.field != GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(first!.field, second, GDInstruction.NO_CONTACT);
        } if (JThrowable.pending !== null) return false;
        if (second!.field != GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(second!.field, first, GDInstruction.NO_CONTACT);
        } if (JThrowable.pending !== null) return false;
        if (first!.hasPathBox() && second!.hasPathBox()) { if (JThrowable.pending !== null) return false;
            return first!.pathContact(second);
        } if (JThrowable.pending !== null) return false;
        let a: GDObject | null = first!.gdObject;
        let b: GDObject | null = second!.gdObject;
        if (b!.orbitSurface && (<i32>(a!.Angle_0())) == 0) { if (JThrowable.pending !== null) return false;
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT);
        } if (JThrowable.pending !== null) return false;
        if (a!.orbitSurface && (<i32>(b!.Angle_0())) == 0) { if (JThrowable.pending !== null) return false;
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT);
        } if (JThrowable.pending !== null) return false;
        if ((<i32>(a!.Angle_0())) == 0 && (<i32>(b!.Angle_0())) == 0 && a!.width > 0 && a!.height > 0 && b!.width > 0 && b!.height > 0) { if (JThrowable.pending !== null) return false;
            if (JArrays.lenp(a!.collisionParts()) > 0 && JArrays.lenp(b!.collisionParts()) == 0) { if (JThrowable.pending !== null) return false;
                return a!.intersectsCenteredParts(b);
            } if (JThrowable.pending !== null) return false;
            if (JArrays.lenp(b!.collisionParts()) > 0 && JArrays.lenp(a!.collisionParts()) == 0) { if (JThrowable.pending !== null) return false;
                return b!.intersectsCenteredParts(a);
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (a!.width > 0 && b!.width > 0 && a!.height > 0 && b!.height > 0 && (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") || GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") || GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") || GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop"))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (first!.tileSurfaces != GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(first, second);
        } if (JThrowable.pending !== null) return false;
        if (second!.tileSurfaces != GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(second, first);
        } if (JThrowable.pending !== null) return false;
        if (b!.width == 0 && b!.height == 0 && a!.width > 0 && a!.height > 0) {
            return jnp(second!.getCollidableInferface()).isCollision(second, first);
        } if (JThrowable.pending !== null) return false;
        return jnp(first!.getCollidableInferface()).isCollision(first, second);
    }
    

    static restrictLinkSource(layers: JArrayList | null, source: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (layers!.contains(source)) { if (JThrowable.pending !== null) return;
            layers!.clear(); if (JThrowable.pending !== null) return;
            layers!.add1(source); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    followRectangleBorder(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        if (picked!.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, JArrays.get(picked, 0)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let centers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(3), centers); if (JThrowable.pending !== null) return false;
        let chooseCorner: bool = JString.equals1(this.type, "RectangleMovement::MoveToNearestCorner"); if (JThrowable.pending !== null) return false;
        const jiterable_60 = this.selection;
        const jiterator_60 = jiterable_60!.iterator()!;
        while (jiterator_60.hasNext()) {
            let moving: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_60.next());
            if (moving!.isDestroyed() || moving!.rectanglePath == GDRectanglePath.EMPTY) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let selectedCenter: i32 = -1;
            let distance: f64 = JDouble.POSITIVE_INFINITY;
            for (let i: i32 = 0; (i < centers!.size()) && JThrowable.pending === null; i++) {
                let center: GDGameLayer | null = changetype<GDGameLayer | null>(centers!.get(i)); if (JThrowable.pending !== null) return false;
                if (moving == center || center!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (moving!.linkedGDGameLayerList!.contains(center)) { if (JThrowable.pending !== null) return false;
                    selectedCenter = i;
                    break;
                } if (JThrowable.pending !== null) return false;
                let nextDistance: f64 = GDInstructionOperands.distanceToClosestEdge(center, moving); if (JThrowable.pending !== null) return false;
                if (nextDistance < distance) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            } if (JThrowable.pending !== null) return false;
            if (selectedCenter < 0) {
                continue;
            }
            let center: GDGameLayer | null = changetype<GDGameLayer | null>(centers!.get(selectedCenter)); if (JThrowable.pending !== null) return false;
            if (!moving!.linkedGDGameLayerList!.contains(center)) { if (JThrowable.pending !== null) return false;
                GDInstruction.link(moving, center); if (JThrowable.pending !== null) return false;
                this.variables!.set(moving!.gdObject, "__RectangleMovement.Linked", jbox(true)); if (JThrowable.pending !== null) return false;
                this.variables!.set(moving!.gdObject, "__RectangleMovement.DistanceToClosestEdge", jbox(distance)); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let path: GDRectanglePath | null = moving!.rectanglePath;
            path!.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")); if (JThrowable.pending !== null) return false;
            path!.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")); if (JThrowable.pending !== null) return false;
            path!.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")); if (JThrowable.pending !== null) return false;
            path!.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")); if (JThrowable.pending !== null) return false;
            if (chooseCorner) {
                path!.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false)); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    withUnlinkOnDelete(): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.unlinkOnDelete = true;
        return this;
    }
    

    static unlinkAll(owner: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let links: BasicArrayList | null = owner!.linkedGDGameLayerList;
        for (let n: i32 = links!.size() - 1; (n >= 0) && JThrowable.pending === null; n--) {
            let partner: GDGameLayer | null = changetype<GDGameLayer | null>(links!.get(n)); if (JThrowable.pending !== null) return;
            partner!.linkedGDGameLayerList!.remove(owner); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        links!.clear(); if (JThrowable.pending !== null) return;
    }
    

    static link(first: GDGameLayer | null, second: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (first == second || first!.isDestroyed() || second!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!first!.linkedGDGameLayerList!.contains(second)) { if (JThrowable.pending !== null) return;
            first!.linkedGDGameLayerList!.add(second); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!second!.linkedGDGameLayerList!.contains(first)) { if (JThrowable.pending !== null) return;
            second!.linkedGDGameLayerList!.add(first); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static bombCoordinate(position: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round((<f64>(position)) / (<f64>(GDInstruction.BOMB_CELL))))) * GDInstruction.BOMB_CELL;
    }
    

    canPutBomb(player: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let settings: string | null = jstr(jstr("__behavior.") + jstr(this.p(1))) + jstr("."); if (JThrowable.pending !== null) return false;
        let capacity: i32 = JMath.toInt(this.numericVariable(player!.gdObject, jstr(settings) + jstr("BombCapacity"))); if (JThrowable.pending !== null) return false;
        let id: i32 = JMath.toInt(this.numericVariable(player!.gdObject, jstr(settings) + jstr("Id"))); if (JThrowable.pending !== null) return false;
        let x: i32 = GDInstruction.bombCoordinate(player!.gdObject!.X()); if (JThrowable.pending !== null) return false;
        let y: i32 = GDInstruction.bombCoordinate(player!.gdObject!.Y()); if (JThrowable.pending !== null) return false;
        this.collectScene(this.p(2), this.state!.bombCandidates); if (JThrowable.pending !== null) return false;
        let owned: i32 = 0;
        const jiterable_61 = this.state!.bombCandidates;
        const jiterator_61 = jiterable_61!.iterator()!;
        while (jiterator_61.hasNext()) {
            let bomb: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_61.next());
            if (bomb!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            if (bomb!.gdObject!.X() == x && bomb!.gdObject!.Y() == y) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            if (this.numericVariable(bomb!.gdObject, jstr(jstr("__behavior.") + jstr(this.p(3))) + jstr(".PlayerId")) == (<f64>(id))) { if (JThrowable.pending !== null) return false;
                owned++;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return owned < capacity;
    }
    

    putBomb(player: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let factory: GDExtensionObjectList | null = changetype<GDExtensionObjectList | null>(this.namedObjects!.get(this.p(2))); if (JThrowable.pending !== null) return;
        if (factory == null || !this.canPutBomb(player)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let settings: string | null = jstr(jstr("__behavior.") + jstr(this.p(1))) + jstr("."); if (JThrowable.pending !== null) return;
        let id: i32 = JMath.toInt(this.numericVariable(player!.gdObject, jstr(settings) + jstr("Id"))); if (JThrowable.pending !== null) return;
        let range: i32 = JMath.toInt(this.numericVariable(player!.gdObject, jstr(settings) + jstr("BombRange"))); if (JThrowable.pending !== null) return;
        let x: i32 = GDInstruction.bombCoordinate(player!.gdObject!.X()); if (JThrowable.pending !== null) return;
        let y: i32 = GDInstruction.bombCoordinate(player!.gdObject!.Y()); if (JThrowable.pending !== null) return;
        let bomb: GDGameLayer | null = factory!.create(this.state, x, y, ""); if (JThrowable.pending !== null) return;
        let behavior: string | null = jstr(jstr("__behavior.") + jstr(this.p(3))) + jstr("."); if (JThrowable.pending !== null) return;
        this.variables!.set(bomb!.gdObject, jstr(behavior) + jstr("PlayerId"), jbox(id)); if (JThrowable.pending !== null) return;
        this.variables!.set(bomb!.gdObject, jstr(this.p(3)) + jstr("::PlayerId"), jbox(id)); if (JThrowable.pending !== null) return;
        this.variables!.set(bomb!.gdObject, jstr(behavior) + jstr("ExplosionRange"), jbox(range)); if (JThrowable.pending !== null) return;
        this.variables!.set(bomb!.gdObject, jstr("IsOverlaping.") + jstr(id), jbox(true)); if (JThrowable.pending !== null) return;
        this.state!.resetObjectTimer(bomb, "Detonator"); if (JThrowable.pending !== null) return;
        bomb!.gdObject!.zOrder = bomb!.gdObject!.placementDepthBase + y + GDInstruction.BOMB_DEPTH;
        bomb!.moveDXYZ(0, 0, bomb!.gdObject!.zOrder - bomb!.getZP()); if (JThrowable.pending !== null) return;
        this.state!.updateDepth(bomb); if (JThrowable.pending !== null) return;
    }
    

    bombContact(player: GDGameLayer | null, allow: bool): void {
        if (JThrowable.pending !== null) return;
        let key: string | null = jstr("IsOverlaping.") + jstr(JMath.toInt(this.numericVariable(player!.gdObject, jstr(jstr("__behavior.") + jstr(this.p(1))) + jstr(".Id")))); if (JThrowable.pending !== null) return;
        this.collectScene(this.p(2), this.state!.bombCandidates); if (JThrowable.pending !== null) return;
        const jiterable_62 = this.state!.bombCandidates;
        const jiterator_62 = jiterable_62!.iterator()!;
        while (jiterator_62.hasNext()) {
            let bomb: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_62.next());
            if (bomb!.isDestroyed()) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let touching: bool = GDInstruction.intersects(player, bomb); if (JThrowable.pending !== null) return;
            if (allow) {
                if (touching) {
                    this.variables!.set(bomb!.gdObject, key, jbox(true)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (JObject.jequals(true, this.variables!.get(bomb!.gdObject, key))) { if (JThrowable.pending !== null) return;
                let distance: f64 = JMath.hypot(player!.gdObject!.CenterX() - bomb!.gdObject!.CenterX(), player!.gdObject!.CenterY() - bomb!.gdObject!.CenterY()); if (JThrowable.pending !== null) return;
                if (distance <= (<f64>(GDInstruction.BOMB_CLEARANCE))) {
                    continue;
                }
                this.variables!.set(bomb!.gdObject, key, jbox(false)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (touching) {
                this.state!.topDown!.separate(player, bomb); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    calculateGridNeighbors(): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        let neighbors: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(2), neighbors); if (JThrowable.pending !== null) return false;
        const jiterable_63 = this.selection;
        const jiterator_63 = jiterable_63!.iterator()!;
        while (jiterator_63.hasNext()) {
            let cell: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_63.next());
            if (cell!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let tile: GDObject | null = cell!.gdObject;
            let centerX: i32 = tile!.CenterX(); if (JThrowable.pending !== null) return false;
            let centerY: i32 = tile!.CenterY(); if (JThrowable.pending !== null) return false;
            let count: i32 = 0;
            for (let row: i32 = -1; row <= 1; row++) {
                for (let column: i32 = -1; column <= 1; column++) {
                    let x: i32 = centerX + column * tile!.width;
                    let y: i32 = centerY + row * tile!.width;
                    const jiterable_64 = neighbors;
                    const jiterator_64 = jiterable_64!.iterator()!;
                    while (jiterator_64.hasNext()) {
                        let neighbor: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_64.next());
                        if (neighbor == cell || neighbor!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                            continue;
                        } if (JThrowable.pending !== null) return false;
                        if (this.linkPoint(neighbor, x + this.originX * JMath.abs(neighbor!.gdObject!.scaleX), y + this.originY * JMath.abs(neighbor!.gdObject!.scaleY))) { if (JThrowable.pending !== null) return false;
                            count++;
                            break;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            this.variables!.set(tile, GDInstructionOperands.GRID_NEIGHBORS, jbox(count)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    linkHexagonalNeighbors(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        if (picked!.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, JArrays.get(picked, 0)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let neighbors: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(2), neighbors); if (JThrowable.pending !== null) return false;
        let width: f64 = this.n(3); if (JThrowable.pending !== null) return false;
        let row: f64 = this.n(4) * 0.75; if (JThrowable.pending !== null) return false;
        const jiterable_65 = this.selection;
        const jiterator_65 = jiterable_65!.iterator()!;
        while (jiterator_65.hasNext()) {
            let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_65.next());
            if (source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            const jiterable_66 = neighbors;
            const jiterator_66 = jiterable_66!.iterator()!;
            while (jiterator_66.hasNext()) {
                let neighbor: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_66.next());
                if (neighbor == source || neighbor!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                let x: f64 = source!.gdObject!.X() + this.originX * JMath.abs(neighbor!.gdObject!.scaleX); if (JThrowable.pending !== null) return false;
                let y: f64 = source!.gdObject!.Y() + this.originY * JMath.abs(neighbor!.gdObject!.scaleY); if (JThrowable.pending !== null) return false;
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) { if (JThrowable.pending !== null) return false;
                    GDInstruction.link(source, neighbor); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    linkPoint(neighbor: GDGameLayer | null, x: f64, y: f64): bool {
        if (JThrowable.pending !== null) return false;
        return this.state!.platforms!.contains(neighbor, (<i32>(JMath.round(x))), (<i32>(JMath.round(y))));
    }
    

    canReach(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let result: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
        result!.reset(); if (JThrowable.pending !== null) return false;
        this.collectScene(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        const jiterable_67 = this.selection;
        const jiterator_67 = jiterable_67!.iterator()!;
        while (jiterator_67.hasNext()) {
            let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_67.next());
            result!.consider(candidate); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        let remaining: IdentityHashMap | null = new IdentityHashMap().jinit_IdentityHashMap_0(); if (JThrowable.pending !== null) return false;
        const jiterable_68 = this.selection;
        const jiterator_68 = jiterable_68!.iterator()!;
        while (jiterator_68.hasNext()) {
            let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_68.next());
            if (!candidate!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                remaining!.put(candidate, true); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let queue: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(2), queue); if (JThrowable.pending !== null) return false;
        let head: i32 = 0;
        let distance: i32 = 0;
        let found: bool = false;
        while ((head < queue!.size()) && JThrowable.pending === null) {
            let end: i32 = queue!.size(); if (JThrowable.pending !== null) return false;
            while (head < end) {
                let source: GDGameLayer | null = changetype<GDGameLayer | null>(queue!.get(head++)); if (JThrowable.pending !== null) return false;
                if (source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (distance == 0) {
                    this.variables!.set(source!.gdObject, "__linkTools.weightSum", jbox(0)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                let links: BasicArrayList | null = source!.linkedGDGameLayerList;
                for (let i: i32 = 0; (i < links!.size()) && JThrowable.pending === null; i++) {
                    let adjacent: GDGameLayer | null = changetype<GDGameLayer | null>(links!.get(i)); if (JThrowable.pending !== null) return false;
                    if (remaining!.remove1(adjacent) == null) { if (JThrowable.pending !== null) return false;
                        continue;
                    } if (JThrowable.pending !== null) return false;
                    result!.include(adjacent); if (JThrowable.pending !== null) return false;
                    this.variables!.set(adjacent!.gdObject, "__linkTools.weightSum", jbox(distance + 1)); if (JThrowable.pending !== null) return false;
                    queue!.add1(adjacent); if (JThrowable.pending !== null) return false;
                    if (!found) {
                        this.pick(picked, adjacent); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    found = true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            distance++;
        } if (JThrowable.pending !== null) return false;
        return this.inverted != found;
    }
    

    withCollisionPair(output: i32, moving: bool): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.resultNode = output;
        this.pairSelection = true;
        this.movingPair = moving;
        return this;
    }
    

    selectPhysicsPairs(): bool {
        if (JThrowable.pending !== null) return false;
        let matches: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
        matches!.reset(); if (JThrowable.pending !== null) return false;
        let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(2), targets); if (JThrowable.pending !== null) return false;
        let started: bool = JString.equals1(this.type, "Physics2::CollisionStarted"); if (JThrowable.pending !== null) return false;
        const jiterable_69 = this.selection;
        const jiterator_69 = jiterable_69!.iterator()!;
        while (jiterator_69.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_69.next());
            matches!.consider(layer); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (!this.inverted) {
            const jiterable_70 = targets;
            const jiterator_70 = jiterable_70!.iterator()!;
            while (jiterator_70.hasNext()) {
                let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_70.next());
                matches!.consider(target); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let found: bool = false;
        const jiterable_71 = this.selection;
        const jiterator_71 = jiterable_71!.iterator()!;
        while (jiterator_71.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_71.next());
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let hit: bool = false;
            const jiterable_72 = targets;
            const jiterator_72 = jiterable_72!.iterator()!;
            while (jiterator_72.hasNext()) {
                let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_72.next());
                if (layer != target && !target!.isDestroyed() && jnp(this.state!.physics()).touching_3_GDGameLayerGDGameLayerboolean(layer, target, started)) { if (JThrowable.pending !== null) return false;
                    hit = true;
                    if (!this.inverted) {
                        matches!.include(target); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (hit != this.inverted) {
                matches!.include(layer); if (JThrowable.pending !== null) return false;
                found = true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return found;
    }
    

    selectPair(): bool {
        if (JThrowable.pending !== null) return false;
        let matches: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
        matches!.reset(); if (JThrowable.pending !== null) return false;
        let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), targets); if (JThrowable.pending !== null) return false;
        const jiterable_73 = this.selection;
        const jiterator_73 = jiterable_73!.iterator()!;
        while (jiterator_73.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_73.next());
            matches!.consider(layer); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_74 = targets;
        const jiterator_74 = jiterable_74!.iterator()!;
        while (jiterator_74.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_74.next());
            matches!.consider(layer); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let found: bool = false;
        const jiterable_75 = this.selection;
        const jiterator_75 = jiterable_75!.iterator()!;
        while (jiterator_75.hasNext()) {
            let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_75.next());
            if (source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let blocked: bool = false;
            const jiterable_76 = targets;
            const jiterator_76 = jiterable_76!.iterator()!;
            while (jiterator_76.hasNext()) {
                let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_76.next());
                if (source == target || target!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                let a: GDObject | null = source!.gdObject;
                let b: GDObject | null = target!.gdObject;
                let x: f64 = (<f64>((<f64>(a!.X())))) - a!.boxOriginX * (<f64>(JMath.abs(a!.scaleX))); if (JThrowable.pending !== null) return false;
                let y: f64 = (<f64>((<f64>(a!.Y())))) - a!.boxOriginY * (<f64>(JMath.abs(a!.scaleY))); if (JThrowable.pending !== null) return false;
                let u: f64 = (<f64>((<f64>(b!.X())))) - b!.boxOriginX * (<f64>(JMath.abs(b!.scaleX))); if (JThrowable.pending !== null) return false;
                let v: f64 = (<f64>((<f64>(b!.Y())))) - b!.boxOriginY * (<f64>(JMath.abs(b!.scaleY))); if (JThrowable.pending !== null) return false;
                if (x + (<f64>(a!.width)) <= u || x >= u + (<f64>(b!.width)) || y + (<f64>(a!.height)) <= v || y >= v + (<f64>(b!.height))) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if (this.pairFrame == this.state!.frameIndex() && this.previousPairX == a!.X() && this.previousPairY == a!.Y()) { if (JThrowable.pending !== null) return false;
                        { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(jstr("Collision loop did not move ") + jstr(a!.name))); return false; }
                    } if (JThrowable.pending !== null) return false;
                    { const jt = this.state!.frameIndex(); if (JThrowable.pending !== null) return false; this.pairFrame = jt; }; if (JThrowable.pending !== null) return false;
                    { const jt = a!.X(); if (JThrowable.pending !== null) return false; this.previousPairX = jt; }; if (JThrowable.pending !== null) return false;
                    { const jt = a!.Y(); if (JThrowable.pending !== null) return false; this.previousPairY = jt; }; if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                matches!.include(source); if (JThrowable.pending !== null) return false;
                matches!.include(target); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            if (this.inverted && !blocked) {
                matches!.include(source); if (JThrowable.pending !== null) return false;
                found = true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return found;
    }
    

    saveActionPair(source: GDGameLayer | null, target: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        JArrays.put(this.collisionContext, 0, source); if (JThrowable.pending !== null) return;
        JArrays.put(this.collisionContext, 1, target); if (JThrowable.pending !== null) return;
        this.pick(this.collisionContext, source); if (JThrowable.pending !== null) return;
        let targetIndex: i32 = this.collisionActionOffset + this.collisionSlot;
        if (this.collisionSlot >= 0 && targetIndex < this.collisionContext!.length) {
            JArrays.put(this.collisionContext, targetIndex, target); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    filteredContact(source: GDGameLayer | null, target: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let a: GDObject | null = source!.gdObject;
        let b: GDObject | null = target!.gdObject;
        if (this.parameters!.length > 4 && (<i32>(a!.Angle_0())) == 0 && (<i32>(b!.Angle_0())) == 0) { if (JThrowable.pending !== null) return false;
            let tolerance: i32 = (JString.equals1("yes", this.p(4)) ? 1 : 0); if (JThrowable.pending !== null) return false;
            return a!.X() + a!.width >= b!.X() + tolerance && b!.X() + b!.width >= a!.X() + tolerance && a!.Y() + a!.height >= b!.Y() + tolerance && b!.Y() + b!.height >= a!.Y() + tolerance;
        } if (JThrowable.pending !== null) return false;
        return GDInstruction.intersects(source, target);
    }
    

    collisionSelection(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), targets); if (JThrowable.pending !== null) return false;
        let filter: bool = JString.equals1(this.type, "CollisionNP"); if (JThrowable.pending !== null) return false;
        let selection: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
        if (filter) {
            selection!.reset(); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        const jiterable_77 = this.selection;
        const jiterator_77 = jiterable_77!.iterator()!;
        while (jiterator_77.hasNext()) {
            let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_77.next());
            if (source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let overlap: bool = false;
            const jiterable_78 = targets;
            const jiterator_78 = jiterable_78!.iterator()!;
            while (jiterator_78.hasNext()) {
                let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_78.next());
                if (source == target || target!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                { const jt = (filter ? this.filteredContact(source, target) : GDInstruction.intersects(source, target)); if (JThrowable.pending !== null) return false; overlap = jt; }; if (JThrowable.pending !== null) return false;
                if (overlap) {
                    if (filter && !matched && !this.inverted && this.collisionActionOffset >= 0) {
                        this.saveActionPair(source, target); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    break;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (filter) {
                selection!.consider(source); if (JThrowable.pending !== null) return false;
                if (this.inverted != overlap) {
                    if (!matched) {
                        this.pick(picked, source); if (JThrowable.pending !== null) return false;
                        this.pick(this.createSource, source); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    selection!.include(source); if (JThrowable.pending !== null) return false;
                    matched = true;
                } if (JThrowable.pending !== null) return false;
            } else if (overlap != JString.equals1(this.type, "AllCollide")) { if (JThrowable.pending !== null) return false;
                return this.inverted;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return (filter ? matched : !this.inverted);
    }
    

    colliding(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let candidates: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), candidates); if (JThrowable.pending !== null) return false;
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < picked!.length) {
            let iteration: GDGameLayer | null = JArrays.get(picked, this.collisionSlot); if (JThrowable.pending !== null) return false;
            if (!candidates!.contains(iteration)) { if (JThrowable.pending !== null) return false;
                return this.inverted;
            } if (JThrowable.pending !== null) return false;
            candidates!.clear(); if (JThrowable.pending !== null) return false;
            candidates!.add1(iteration); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (this.targetCollision >= 0) {
            let hits: GDInstanceSelection | null = this.state!.picks(this.targetCollision); if (JThrowable.pending !== null) return false;
            hits!.reset(); if (JThrowable.pending !== null) return false;
            let found: bool = false;
            const jiterable_79 = candidates;
            const jiterator_79 = jiterable_79!.iterator()!;
            while (jiterator_79.hasNext()) {
                let second: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_79.next());
                hits!.consider(second); if (JThrowable.pending !== null) return false;
                if (second!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                let contact: bool = false;
                const jiterable_80 = this.selection;
                const jiterator_80 = jiterable_80!.iterator()!;
                while (jiterator_80.hasNext()) {
                    let first: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_80.next());
                    if (first != second && !first!.isDestroyed() && this.filteredContact(first, second)) { if (JThrowable.pending !== null) return false;
                        contact = true;
                        if (this.collisionActionOffset >= 0) {
                            this.saveActionPair(first, second); if (JThrowable.pending !== null) return false;
                        } else {
                            this.pick(this.collisionContext, first); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        if (this.collisionSlot >= 0 && this.collisionSlot < this.collisionContext!.length) {
                            JArrays.put(this.collisionContext, this.collisionSlot, second); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        break;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                if (contact != this.inverted) {
                    hits!.include(second); if (JThrowable.pending !== null) return false;
                    found = true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return found;
        } if (JThrowable.pending !== null) return false;
        const jiterable_81 = this.selection;
        const jiterator_81 = jiterable_81!.iterator()!;
        while (jiterator_81.hasNext()) {
            let first: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_81.next());
            if (first!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            const jiterable_82 = candidates;
            const jiterator_82 = jiterable_82!.iterator()!;
            while (jiterator_82.hasNext()) {
                let second: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_82.next());
                if (first == second || second!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (GDInstruction.intersects(first, second)) { if (JThrowable.pending !== null) return false;
                    if (this.inverted) {
                        return false;
                    }
                    if (this.collisionActionOffset >= 0) {
                        this.saveActionPair(first, second); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    this.pick(picked, first); if (JThrowable.pending !== null) return false;
                    if (this.collisionSlot >= 0 && this.collisionSlot < picked!.length) {
                        JArrays.put(picked, this.collisionSlot, second); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.inverted;
    }
    

    dragCamera(): void {
        if (JThrowable.pending !== null) return;
        if (this.state!.startedTouches() > 0 && !this.state!.hasPointer(this.cameraPointer)) { if (JThrowable.pending !== null) return;
            { const jt = this.state!.startedId(0); if (JThrowable.pending !== null) return; this.cameraPointer = jt; }; if (JThrowable.pending !== null) return;
            { const jt = this.state!.touchCoordinate(this.cameraPointer, true); if (JThrowable.pending !== null) return; this.previousPointerX = jt; }; if (JThrowable.pending !== null) return;
            { const jt = this.state!.touchCoordinate(this.cameraPointer, false); if (JThrowable.pending !== null) return; this.previousPointerY = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!this.state!.hasPointer(this.cameraPointer)) { if (JThrowable.pending !== null) return;
            this.cameraPointer = -1;
            return;
        } if (JThrowable.pending !== null) return;
        let name: string | null = this.s(2); if (JThrowable.pending !== null) return;
        let direction: string | null = this.s(3); if (JThrowable.pending !== null) return;
        let x: i32 = this.state!.touchCoordinate(this.cameraPointer, true); if (JThrowable.pending !== null) return;
        let y: i32 = this.state!.touchCoordinate(this.cameraPointer, false); if (JThrowable.pending !== null) return;
        let dx: i32 = (JString.equals1(direction, "vertical") ? 0 : this.previousPointerX - x); if (JThrowable.pending !== null) return;
        let dy: i32 = (JString.equals1(direction, "horizontal") ? 0 : this.previousPointerY - y); if (JThrowable.pending !== null) return;
        this.previousPointerX = x;
        this.previousPointerY = y;
        if (this.roomView) {
            let zoom: f64 = this.state!.cameraZoom(name); if (JThrowable.pending !== null) return;
            this.state!.centerWorldView(name, this.state!.cameraLeft(name) + (<i32>(JMath.round((<f64>(dx)) / zoom))), this.state!.cameraTop(name) + (<i32>(JMath.round((<f64>(dy)) / zoom)))); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.setCameraOrigin(name, this.state!.cameraLeft(name) + dx, this.state!.cameraTop(name) + dy); if (JThrowable.pending !== null) return;
    }
    

    withDistanceTargets(output: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.distanceTargets = true;
        this.resultNode = output;
        return this;
    }
    

    selectDistanceTargets(): bool {
        if (JThrowable.pending !== null) return false;
        let result: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
        result!.reset(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        let nearest_: GDGameLayer | null = this.state!.nearestByNode!.get(this.nearestNode); if (JThrowable.pending !== null) return false;
        let matched: bool = false;
        for (this.selected = 0; (this.selected < this.selection!.size()) && JThrowable.pending === null; this.selected++) {
            let target: GDGameLayer | null = this.selection!.get(this.selected); if (JThrowable.pending !== null) return false;
            result!.consider(target); if (JThrowable.pending !== null) return false;
            if (nearest_ == null || nearest_ == target || nearest_!.isDestroyed() || target!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let dx: f64 = (<f64>(target!.gdObject!.CenterX() - nearest_!.gdObject!.CenterX())); if (JThrowable.pending !== null) return false;
            let dy: f64 = (<f64>(target!.gdObject!.CenterY() - nearest_!.gdObject!.CenterY())); if (JThrowable.pending !== null) return false;
            if (this.inverted != (JMath.hypot(dx, dy) < this.n(2))) { if (JThrowable.pending !== null) return false;
                result!.include(target); if (JThrowable.pending !== null) return false;
                matched = true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return matched;
    }
    

    withNearestNode(node: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.nearestNode = node;
        return this;
    }
    

    withObjectSlot(slot: i32): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        this.objectSlot = slot;
        return this;
    }
    

    pick(picked: StaticArray<GDGameLayer | null> | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.objectSlot >= 0 && this.objectSlot < picked!.length) {
            JArrays.put(picked, this.objectSlot, layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    objects(name: string | null, index: i32, picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let sceneIndex: bool = index >= 0 && JString.equals1(name, this.pointerSelection) && !JString.isEmpty0(name); if (JThrowable.pending !== null) return false;
        if ((this.arguments_!.get(name) instanceof GDGameLayer)) { if (JThrowable.pending !== null) return false;
            this.selection!.add(changetype<GDGameLayer | null>(this.arguments_!.get(name))); if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false; if (sceneIndex) {
            this.collectScene(name, this.selection); if (JThrowable.pending !== null) return false;
        } else {
            this.collect(name, this.selection); if (JThrowable.pending !== null) return false;
        } } if (JThrowable.pending !== null) return false;
        if ((JString.equals1(this.type, "VarObjet") && JString.contains1(jsnp(this.p(3)), ".Variable(") && !JString.startsWith1(jsnp(this.p(3)), jstr(name) + jstr("."))) || this.platformCollisionSelection || JString.equals1(this.type, "Raycast") || JString.equals1(this.type, "RaycastToPosition") || JString.equals1(this.type, "CollisionPoint") || JString.equals1(this.type, "PickRandomInstance") || JString.equals1(this.type, "AjoutHasard") || JString.startsWith1(this.type, "ObjectStack::Contains") || JString.equals1(this.type, "ObjectStack::HasOnTop")) { if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false; if (this.objectSlot >= 0 && this.objectSlot < picked!.length) {
            let layer: GDGameLayer | null = JArrays.get(picked, this.objectSlot); if (JThrowable.pending !== null) return false;
            if (layer != null && this.instanceFilters!.length > 0 && JString.equals1(name, layer!.gdObject!.name) && !this.selection!.contains(layer)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            if (layer != null && (JString.equals1(name, layer!.gdObject!.name) || this.selection!.contains(layer))) { if (JThrowable.pending !== null) return false;
                this.selection!.clear(); if (JThrowable.pending !== null) return false;
                this.selection!.add(layer); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } else {
            const jiterable_83 = picked;
            for (let jindex_83: i32 = 0; jindex_83 < jiterable_83!.length; jindex_83++) {
                let layer: GDGameLayer | null = jiterable_83![jindex_83];
                if (layer != null && this.instanceFilters!.length > 0 && JString.equals1(name, layer!.gdObject!.name) && !this.selection!.contains(layer)) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                if (layer != null && (JString.equals1(name, layer!.gdObject!.name) || this.selection!.contains(layer))) { if (JThrowable.pending !== null) return false;
                    this.selection!.clear(); if (JThrowable.pending !== null) return false;
                    this.selection!.add(layer); if (JThrowable.pending !== null) return false;
                    break;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } } if (JThrowable.pending !== null) return false;
        if (this.createdOrbitTarget && index < 0 && this.selection!.size() > 1) { if (JThrowable.pending !== null) return false;
            jnp(this.selection!.subList(0, this.selection!.size() - 1)).clear(); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (index >= 0) {
            if (index >= this.selection!.size()) { if (JThrowable.pending !== null) return false;
                this.selection!.clear(); if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
                let layer: GDGameLayer | null = this.selection!.get(index); if (JThrowable.pending !== null) return false;
                this.selection!.clear(); if (JThrowable.pending !== null) return false;
                if (!sceneIndex || this.state!.overPointer(layer, this.util!.MouseX_0(), this.util!.MouseY_0())) { if (JThrowable.pending !== null) return false;
                    this.selection!.add(layer); if (JThrowable.pending !== null) return false;
                    if (sceneIndex) {
                        const jiterable_84 = this.instanceFilters;
                        const jiterator_84 = jiterable_84!.iterator()!;
                        while (jiterator_84.hasNext()) {
                            let node: i32 = jnp(changetype<JInteger | null>(jiterator_84.next())).intValue();
                            jnp(this.state!.picks(node)).restrict(this.selection); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (this.behaviorAction) {
            let action: GDExtensionExpression | null = changetype<GDExtensionExpression | null>(this.behaviorExpressions!.get(this.type)); if (JThrowable.pending !== null) return false;
            for (let i: i32 = 0; (i < this.selection!.size()) && JThrowable.pending === null; i++) {
                this.selected = i;
                action!.applyTo(this, this.selection!.get(i), this.healthDefaults); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (this.pairSelection) {
            return this.selectPair();
        } if (JThrowable.pending !== null) return false;
        if (this.resultNode >= 0 && (JString.equals1(this.type, "Physics2::Collision") || JString.equals1(this.type, "Physics2::CollisionStarted"))) { if (JThrowable.pending !== null) return false;
            return this.selectPhysicsPairs();
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "NoneCollide") || JString.equals1(this.type, "AllCollide") || (JString.equals1(this.type, "CollisionNP") && this.resultNode >= 0)) { if (JThrowable.pending !== null) return false;
            return this.collisionSelection(picked);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "CollisionNP")) { if (JThrowable.pending !== null) return false;
            return this.colliding(picked);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "RaycastToPosition") || JString.equals1(this.type, "Raycast")) { if (JThrowable.pending !== null) return false;
            if (this.resultNode >= 0) {
                jnp(this.state!.picks(this.resultNode)).reset(); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return this.raycast(picked);
        } if (JThrowable.pending !== null) return false;
        if (this.resultNode >= 0 || JString.equals1(this.type, "PickRandomInstance") || JString.equals1(this.type, "AjoutHasard") || JString.equals1(this.type, "EstTourne")) { if (JThrowable.pending !== null) return false;
            let matches: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
            matches!.reset(); if (JThrowable.pending !== null) return false;
            if (JString.equals1(this.type, "PickRandomInstance") || JString.equals1(this.type, "AjoutHasard")) { if (JThrowable.pending !== null) return false;
                let chosen: bool = matches!.choose(this.selection, this.state!.instanceRandom); if (JThrowable.pending !== null) return false;
                if (chosen && !this.inverted) {
                    matches!.restrict(this.selection); if (JThrowable.pending !== null) return false;
                    this.pick(picked, this.selection!.get(0)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return this.inverted != chosen;
            } if (JThrowable.pending !== null) return false;
            if (JString.equals1(this.type, "EstTourne")) { if (JThrowable.pending !== null) return false;
                let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(1), targets); if (JThrowable.pending !== null) return false;
                return matches!.facing(this.selection, targets, this.n(2), this.inverted);
            } if (JThrowable.pending !== null) return false;
            let found: bool = false;
            for (this.selected = 0; (this.selected < this.selection!.size()) && JThrowable.pending === null; this.selected++) {
                let layer: GDGameLayer | null = this.selection!.get(this.selected); if (JThrowable.pending !== null) return false;
                matches!.consider(layer); if (JThrowable.pending !== null) return false;
                if (!layer!.isDestroyed() && this.inverted != this.test(layer)) { if (JThrowable.pending !== null) return false;
                    matches!.include(layer); if (JThrowable.pending !== null) return false;
                    if (!found) {
                        if (JString.equals1("CollisionPoint", this.type)) { if (JThrowable.pending !== null) return false;
                            this.pick(picked, layer); if (JThrowable.pending !== null) return false;
                        } if (JThrowable.pending !== null) return false;
                        this.pick(this.createSource, layer); if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    found = true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return found;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "PickNearest")) { if (JThrowable.pending !== null) return false;
            this.state!.nearestByNode!.remove(this.nearestNode); if (JThrowable.pending !== null) return false;
            if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            let x: f64 = this.n(1); if (JThrowable.pending !== null) return false;
            let y: f64 = this.n(2); if (JThrowable.pending !== null) return false;
            let nearest_: GDGameLayer | null = this.selection!.get(0); if (JThrowable.pending !== null) return false;
            let best: f64 = JMath.hypot((<f64>((<f64>(nearest_!.gdObject!.CenterX())))) - x, (<f64>((<f64>(nearest_!.gdObject!.CenterY())))) - y); if (JThrowable.pending !== null) return false;
            const jiterable_85 = this.selection;
            const jiterator_85 = jiterable_85!.iterator()!;
            while (jiterator_85.hasNext()) {
                let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_85.next());
                let distance: f64 = JMath.hypot((<f64>((<f64>(candidate!.gdObject!.CenterX())))) - x, (<f64>((<f64>(candidate!.gdObject!.CenterY())))) - y); if (JThrowable.pending !== null) return false;
                if ((this.inverted ? distance > best : distance < best)) {
                    nearest_ = candidate;
                    best = distance;
                }
            } if (JThrowable.pending !== null) return false;
            this.pick(picked, nearest_); if (JThrowable.pending !== null) return false;
            if (this.nearestNode >= 0) {
                this.state!.nearestByNode!.put(this.nearestNode, nearest_); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (this.nearestNode >= 0 && this.selection!.contains(this.state!.nearestByNode!.get(this.nearestNode))) { if (JThrowable.pending !== null) return false;
            this.selection!.clear(); if (JThrowable.pending !== null) return false;
            this.selection!.add(this.state!.nearestByNode!.get(this.nearestNode)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "PickedInstancesCount")) { if (JThrowable.pending !== null) return false;
            return this.inverted != this.matches(this.pickedCount(name, this.selection), 1);
        } if (JThrowable.pending !== null) return false;
        let action: bool = (JString.startsWith1(this.type, "LevelSelector::LevelSelector::") && !JString.endsWith1(this.type, "::IsAnyLevelChosen")) || this.orbitDefaults != GDInstruction.NO_ORBIT || JString.equals1(this.type, "ObjectStack::ObjectStack::AddOnTop") || JString.equals1(this.type, "ObjectStack::ObjectStack::Remove") || JString.equals1(this.type, "ObjectStack::ObjectStack::Clear") || JString.startsWith1(this.type, "Recolorizer::") || JString.equals1(this.type, "PlayingCard::PlayingCard::SetCardId") || JString.equals1(this.type, "GamepadTester::GamepadTester::SetPlayerId") || JString.equals1(this.type, "CancellableDraggable::CancellableDraggable::CancelLastDragging") || JString.equals1(this.type, "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || JString.equals1(this.type, "Sticker::Sticker::Unstick") || JString.equals1(this.type, "ObjectStack::ObjectStack::MoveInto") || JString.equals1(this.type, "ObjectStack::ObjectStack::Shuffle") || JString.equals1(this.type, "ThreeDFlip::ThreeDFlip::Flip") || JString.equals1(this.type, "Territory::Territory::Initialize") || JString.equals1(this.type, "PathPainter::PathPainter::Abort") || JString.equals1(this.type, "PathPainter::PathPainter::Reset") || JString.equals1(this.type, "PathPainter::PathPainter::DrawPathOnField") || JString.equals1(this.type, "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (JString.startsWith1(this.type, "Turret::Turret::") && !JString.equals1(this.type, "Turret::Turret::IsMoving")) || JString.equals1(this.type, "ThreeDFlip::ThreeDFlip::FlipToSecond") || (JString.startsWith1(this.type, "Flash::Flash") && !JString.endsWith1(this.type, "::IsFlashing")) || JString.equals1(this.type, "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || JString.startsWith1(this.type, "VideoAction::") || JString.equals1(this.type, "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || JString.equals1(this.type, "ObjectSpawner::ObjectSpawner::SpawnObject") || (JString.startsWith1(this.type, "MarchingSquares::MarchingSquaresBehavior::") && !JString.endsWith1(this.type, "::ContainsPoint") && !JString.endsWith1(this.type, "::CheckFieldValue") && !JString.endsWith1(this.type, "::CheckFillOutside")) || JString.startsWith1(this.type, "PrimitiveDrawing::") || (JString.startsWith1(this.type, "Physics2::Add") && JString.contains1(this.type, "Joint")) || JString.equals1(this.type, "Physics2::SetFixedRotation") || JString.equals1(this.type, "Physics2::SetDynamic") || JString.equals1(this.type, "Physics2::ApplyImpulse") || JString.equals1(this.type, "Physics2::ApplyForceTowardPosition") || JString.equals1(this.type, "Physics2::SetStatic") || JString.equals1(this.type, "Physics2::LinearVelocityX") || JString.equals1(this.type, "Physics2::LinearVelocityY") || JString.equals1(this.type, "Physics2::LinearVelocityAngle") || JString.equals1(this.type, "Physics2::LinearDamping") || JString.equals1(this.type, "Physics2::ApplyForce") || JString.equals1(this.type, "Physics2::ApplyImpulseTowardPosition") || JString.equals1(this.type, "Physics2::ApplyPolarImpulse") || JString.equals1(this.type, "Physics2::ApplyPolarForce") || JString.equals1(this.type, "Physics2::ApplyTorque") || JString.equals1(this.type, "ModVarObjet") || JString.equals1(this.type, "OpacityCapability::OpacityBehavior::SetValue") || JString.equals1(this.type, "Player::PlayerBehavior::PutBomb") || JString.equals1(this.type, "Player::PlayerBehavior::AllowToWalkOnBomb") || JString.equals1(this.type, "Player::PlayerBehavior::SeparateFromBomb") || JString.equals1(this.type, "PauseObjectTimer") || JString.equals1(this.type, "UnPauseObjectTimer") || JString.equals1(this.type, "RemoveObjectTimer") || JString.equals1(this.type, "Delete") || JString.equals1(this.type, "ResetObjectTimer") || JString.equals1(this.type, "SetNumberObjectVariable") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectPositionTween2") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectOpacityTween2") || JString.equals1(this.type, "Tween::AddObjectOpacityTween") || JString.equals1(this.type, "Tween::AddObjectScaleTween") || JString.equals1(this.type, "Tween::AddObjectAngleTween") || JString.equals1(this.type, "Tween::AddObjectPositionTween") || JString.equals1(this.type, "Tween::AddObjectPositionXTween") || JString.equals1(this.type, "Tween::AddObjectPositionYTween") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectPositionXTween2") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectPositionYTween2") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectScaleTween2") || JString.equals1(this.type, "SetCenter") || JString.equals1(this.type, "SetCenterX") || JString.equals1(this.type, "SetCenterY") || JString.equals1(this.type, "FlippableCapability::FlippableBehavior::FlipY") || JString.equals1(this.type, "FlippableCapability::FlippableBehavior::FlipX") || JString.equals1(this.type, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || JString.equals1(this.type, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || JString.equals1(this.type, "ActivateBehavior") || JString.startsWith1(this.type, "TopDownMovementBehavior::Simulate") || JString.equals1(this.type, "AdvancedJump::HorizontalDash::SimulateDashKey") || JString.equals1(this.type, "AdvancedJump::DiveDash::SimulateDiveKey") || JString.startsWith1(this.type, "HedgehogPlatformer::HedgehogCharacter::Simulate") || JString.equals1(this.type, "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || JString.equals1(this.type, "PlatformBehavior::SimulateLeftKey") || JString.equals1(this.type, "PlatformBehavior::SimulateRightKey") || JString.equals1(this.type, "PlatformBehavior::SimulateJumpKey") || JString.equals1(this.type, "PlatformBehavior::SimulateUpKey") || JString.equals1(this.type, "PlatformBehavior::SimulateDownKey") || JString.equals1(this.type, "PlatformBehavior::SimulateLadderKey") || JString.equals1(this.type, "TextContainerCapability::TextContainerBehavior::SetValue") || JString.equals1(this.type, "TextInput::TextInputObject::SetText") || JString.equals1(this.type, "TextInput::TextInputObject::Focus") || JString.equals1(this.type, "TextObject::String") || JString.equals1(this.type, "EnableEffect") || JString.equals1(this.type, "SetEffectStringParameter") || JString.equals1(this.type, "SetEffectDoubleParameter") || JString.equals1(this.type, "SnapToGrid::SnapObjectToVirtualGrid") || JString.equals1(this.type, "SetStringObjectVariable") || JString.equals1(this.type, "SetBooleanObjectVariable") || JString.equals1(this.type, "SetObjectVariableAsBoolean") || JString.equals1(this.type, "Sticker::Sticker::Stick") || JString.equals1(this.type, "ToggleObjectVariableAsBoolean") || JString.equals1(this.type, "PushStringToObjectVariable") || JString.equals1(this.type, "PushNumberToObjectVariable") || JString.equals1(this.type, "ObjectVariableRemoveAt") || JString.equals1(this.type, "PlatformBehavior::SetCanJump") || JString.equals1(this.type, "PlatformBehavior::JumpSpeed") || JString.equals1(this.type, "PlatformBehavior::SimulateControl") || JString.equals1(this.type, "PlatformBehavior::JumpSustainTime") || JString.equals1(this.type, "PlatformBehavior::Gravity") || JString.equals1(this.type, "PlatformBehavior::MaxFallingSpeed") || JString.equals1(this.type, "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || JString.equals1(this.type, "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || JString.equals1(this.type, "SetX") || JString.equals1(this.type, "SetY") || JString.equals1(this.type, "Show") || JString.equals1(this.type, "Hide") || JString.equals1(this.type, "BehaviorRemapper::RemapForPlatformer::SetCustom") || JString.equals1(this.type, "PauseAnimation") || JString.equals1(this.type, "PlayAnimation") || JString.equals1(this.type, "AnimatableCapability::AnimatableBehavior::PauseAnimation") || JString.equals1(this.type, "AnimatableCapability::AnimatableBehavior::PlayAnimation") || JString.equals1(this.type, "BBText::SetWrappingWidth") || JString.equals1(this.type, "BBText::SetColor") || JString.equals1(this.type, "TextObject::Text::SetFontSize") || JString.equals1(this.type, "TextObject::Scale") || JString.equals1(this.type, "TextObject::WrappingWidth") || JString.equals1(this.type, "ResourceBar::ResourceBar::SetValue") || JString.equals1(this.type, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || JString.equals1(this.type, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || JString.equals1(this.type, "Tween::StopTween") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectVariableTween3") || JString.equals1(this.type, "Tween::TweenBehavior::AddObjectOpacityTween3") || (JString.startsWith1(this.type, "AbilityBar::AbilityBar::") && !JString.endsWith1(this.type, "::WasTriggered")) || JString.equals1(this.type, "ScoreCounter::ScoreCounter::SetScore") || JString.equals1(this.type, "PanelSpriteButton::PanelSpriteButton::SetLabelText") || JString.equals1(this.type, "PanelSpriteButton::PanelSpriteButton::SetOpacity") || JString.equals1(this.type, "PanelSpriteButton::PanelSpriteButton::Activate") || JString.equals1(this.type, "TopDownMovementBehavior::MaxSpeed") || JString.equals1(this.type, "TopDownMovementBehavior::Deceleration") || JString.startsWith1(this.type, "TileMap::Set") || JString.equals1(this.type, "TopDownMovementBehavior::IgnoreDefaultControls") || JString.equals1(this.type, "ChangeLayer") || JString.equals1(this.type, "ChangeScaleWidth") || JString.equals1(this.type, "ChangeScaleHeight") || JString.equals1(this.type, "SetXY") || JString.equals1(this.type, "MettreXY") || JString.equals1(this.type, "MettreX") || JString.equals1(this.type, "MettreY") || JString.equals1(this.type, "Health::Health::Hit") || JString.equals1(this.type, "Health::Health::SetHealth") || JString.equals1(this.type, "MagneticEffect::MagneticEffect::Attraction") || JString.equals1(this.type, "MagneticEffect::MagneticEffect::StopAttraction") || (JString.startsWith1(this.type, "RectangleMovement::RectangleMovement::") && !JString.contains1(this.type, "::Is")) || JString.equals1(this.type, "CurvedMovement::SpeedPathMovement::SetPath") || JString.equals1(this.type, "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || JString.equals1(this.type, "CurvedMovement::SpeedPathMovement::AccelarateAt") || JString.equals1(this.type, "AddForceVers") || JString.equals1(this.type, "AddForceTowardObject") || JString.equals1(this.type, "PutAroundPosition") || JString.equals1(this.type, "PutAroundObject") || JString.equals1(this.type, "AddForceAL") || JString.equals1(this.type, "AddForceXY") || JString.equals1(this.type, "ChangeScale") || JString.equals1(this.type, "ChangePlan") || JString.equals1(this.type, "SetZOrder") || JString.equals1(this.type, "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || JString.equals1(this.type, "SpineObject::SpineObject::SetAnimation") || JString.equals1(this.type, "ChangeAnimationSpeedScale") || JString.equals1(this.type, "PlatformBehavior::MaxSpeed") || JString.equals1(this.type, "FlipX") || JString.equals1(this.type, "AnimatableCapability::AnimatableBehavior::SetName") || JString.startsWith1(this.type, "Bounce::Bounce::BounceOff") || JString.equals1(this.type, "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || JString.equals1(this.type, "DraggablePhysics::DraggablePhysics::SetMaxForce") || JString.equals1(this.type, "DraggablePhysics::DraggablePhysics::SetMouseButton") || JString.equals1(this.type, "DraggablePhysics::DraggablePhysics::SetFrequency") || JString.equals1(this.type, "DraggablePhysics::DraggablePhysics::SetDamping") || JString.equals1(this.type, "DraggablePhysics::DraggablePhysics::ReleaseDrag") || JString.equals1(this.type, "PanelSpriteSlider::PanelSpriteSlider::SetValue") || JString.equals1(this.type, "PanelSpriteSlider::PanelSpriteSlider::Activate") || JString.equals1(this.type, "ScalableCapability::ScalableBehavior::SetX") || JString.equals1(this.type, "ScalableCapability::ScalableBehavior::SetY") || JString.equals1(this.type, "ResizableCapability::ResizableBehavior::SetWidth") || JString.equals1(this.type, "ResizableCapability::ResizableBehavior::SetHeight") || JString.equals1(this.type, "FaceForward::FaceForward::SetRotationSpeed") || JString.equals1(this.type, "Checkbox::Checkbox::SetChecked") || JString.equals1(this.type, "DraggableSliderControl::DraggableSliderControl::SetValue") || JString.equals1(this.type, "DraggableSliderControl::DraggableSliderControl::SetValueMax") || JString.equals1(this.type, "BitmapText::SetTint") || JString.equals1(this.type, "BitmapText::BitmapTextObject::SetText") || JString.equals1(this.type, "BitmapText::BitmapTextObject::SetOpacity") || JString.equals1(this.type, "ScalableCapability::ScalableBehavior::SetValue") || JString.equals1(this.type, "ChangeColor") || JString.equals1(this.type, "Opacity") || JString.equals1(this.type, "Rotate") || JString.equals1(this.type, "RotateTowardPosition") || JString.equals1(this.type, "TourneVersPos") || JString.equals1(this.type, "TourneVers") || JString.equals1(this.type, "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || JString.equals1(this.type, "RotateTowardAngle") || JString.equals1(this.type, "TiledUnitsBar::TiledUnitsBar::SetValue") || JString.equals1(this.type, "TiledSpriteObject::Width") || JString.equals1(this.type, "TiledSpriteObject::SetOpacity") || JString.equals1(this.type, "TiledSpriteObject::XOffset") || JString.equals1(this.type, "TiledSpriteObject::YOffset") || JString.equals1(this.type, "SeparateFromObjects") || JString.equals1(this.type, "AddForceTowardPosition") || JString.equals1(this.type, "PathfindingBehavior::MaxSpeed") || JString.equals1(this.type, "PathfindingBehavior::SetDestination") || JString.equals1(this.type, "NavMeshPathfinding::MoveTo") || JString.equals1(this.type, "CharacterMovement::ChooseAnimationDirection") || JString.equals1(this.type, "DrawPathfinding::DrawPathfinding::DrawPathfinding") || JString.equals1(this.type, "SetAngle") || JString.equals1(this.type, "ChangeDirection") || JString.equals1(this.type, "Arreter") || JString.equals1(this.type, "ClearForces") || JString.equals1(this.type, "ChangeSprite") || JString.equals1(this.type, "ChangeAnimation") || JString.equals1(this.type, "SetAnimationName") || JString.equals1(this.type, "AnimatableCapability::AnimatableBehavior::SetIndex"); if (JThrowable.pending !== null) return false;
        let end: i32 = this.selection!.size(); if (JThrowable.pending !== null) return false;
        for (this.selected = 0; this.selected < end; this.selected++) {
            let layer: GDGameLayer | null = this.selection!.get(this.selected); if (JThrowable.pending !== null) return false;
            if (action) {
                if (!JString.isEmpty0(this.buttonFilter) && this.buttonInverted == this.buttonMatches(layer, this.buttonFilter)) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                if (this.matchesNumbers(layer!.gdObject) && this.matchesStrings(layer!.gdObject) && this.matchesCaptions(layer)) { if (JThrowable.pending !== null) return false;
                    this.change(layer); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } else if (this.pointerFilter && !this.state!.overPointer(layer, this.util!.MouseX_0(), this.util!.MouseY_0())) { if (JThrowable.pending !== null) return false;
                continue;
            } else { if (JThrowable.pending !== null) return false; if (this.inverted != this.test(layer)) { if (JThrowable.pending !== null) return false;
                this.pick(picked, layer); if (JThrowable.pending !== null) return false;
                return true;
            } } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return action;
    }
    

    test(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.equals1("GamepadTester::GamepadTester::PlayerId", this.type)) { if (JThrowable.pending !== null) return false;
            return layer!.gamepadTester!.length > 0 && this.matches(jnp(JArrays.get(layer!.gamepadTester, 0)).player, 1);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ResizableCapability::ResizableBehavior::Width", this.type)) { if (JThrowable.pending !== null) return false;
            return this.matches((layer!.strokeSurface == GDStrokeSurface.EMPTY ? layer!.gdObject!.width : layer!.strokeSurface!.width()), 2);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ResizableCapability::ResizableBehavior::Height", this.type)) { if (JThrowable.pending !== null) return false;
            return this.matches((layer!.strokeSurface == GDStrokeSurface.EMPTY ? layer!.gdObject!.height : layer!.strokeSurface!.height()), 2);
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "PathPainter::PathPainter::")) { if (JThrowable.pending !== null) return false;
            if (!this.state!.fieldPaths!.containsKey(layer)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            let path: GDFieldPath | null = this.state!.fieldPaths!.get(layer); if (JThrowable.pending !== null) return false;
            let x: f64 = this.number("CursorX()"); if (JThrowable.pending !== null) return false;
            let y: f64 = this.number("CursorY()"); if (JThrowable.pending !== null) return false;
            if (path!.step(this.state!.frameIndex(), this.state!.pointerDown_1("Left"), x, y)) { if (JThrowable.pending !== null) return false;
                path!.display(layer, x, y); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            if (JString.endsWith1(this.type, "::HasIntersectionWithBall")) { if (JThrowable.pending !== null) return false;
                let fields: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), fields); if (JThrowable.pending !== null) return false;
                const jiterable_86 = fields;
                const jiterator_86 = jiterable_86!.iterator()!;
                while (jiterator_86.hasNext()) {
                    let field: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_86.next());
                    if (!field!.isDestroyed() && path!.intersects(field!.field, x, y)) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            return path!.condition(this.type);
        } if (JThrowable.pending !== null) return false;
        let anyType: GDObject | null = layer!.gdObject;
        if (JString.startsWith1(this.type, "PlayingCard::PlayingCard::Check")) { if (JThrowable.pending !== null) return false;
            return this.checkCard(layer, this.type, this.p(1), this.p(2));
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ObjectStack::ObjectStack::CheckHeight", this.type)) { if (JThrowable.pending !== null) return false;
            return (<f64>((<f64>(jnp(this.state!.stack(layer)).size())))) == this.n(2);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", this.type)) { if (JThrowable.pending !== null) return false;
            return layer!.field!.contains(this.n(2), this.n(3));
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", this.type)) { if (JThrowable.pending !== null) return false;
            return layer!.field!.valueAt(this.n(2), this.n(3)) > this.n(4);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", this.type)) { if (JThrowable.pending !== null) return false;
            return layer!.field!.fillOutside() == this.copySetting(2);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ToggleSwitch::ToggleSwitch::IsChecked", this.type)) { if (JThrowable.pending !== null) return false;
            return jnp<GDViewControl | null>(layer!.control()).checked();
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.justSwitched(layer, this.state!.checked(layer));
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("PanelSpriteButton::PanelSpriteButton::IsActivated", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.enabled(layer, "ButtonFSM");
        } if (JThrowable.pending !== null) return false;
        if ((JString.startsWith1(this.type, "ButtonStates::ButtonFSM::") || JString.startsWith1(this.type, "PanelSpriteButton::PanelSpriteButton::")) && (JString.endsWith1(this.type, "::IsIdle") || JString.endsWith1(this.type, "::IsClicked") || JString.endsWith1(this.type, "::IsPressed") || JString.endsWith1(this.type, "::IsPressedOutside") || JString.endsWith1(this.type, "::IsHovered"))) { if (JThrowable.pending !== null) return false;
            let buttonBehavior: string | null = (JString.startsWith1(this.type, "PanelSpriteButton::") ? "ButtonFSM" : this.p(1)); if (JThrowable.pending !== null) return false;
            return this.state!.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) { if (JThrowable.pending !== null) return false;
            return jnp(this.state!.spawner(layer)).spawned;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.checked(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.justSwitched(layer, true);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.justSwitched(layer, false);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", this.type)) { if (JThrowable.pending !== null) return false;
            return layer!.isVisible() && this.state!.hovered(layer, this.util!.MouseX_0(), this.util!.MouseY_0());
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("DraggablePhysics::DraggablePhysics::IsBeingDragged", this.type)) { if (JThrowable.pending !== null) return false;
            return jnp(this.state!.physics()).dragging(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("MultitouchJoystick::MultitouchJoystick::IsPressed", this.type) || JString.equals1("MultitouchJoystick::MultitouchButton::IsPressed", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.pressing(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("MultitouchJoystick::MultitouchButton::IsReleased", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.clicked(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ObjectStack::ObjectStack::Height", this.type)) { if (JThrowable.pending !== null) return false;
            return this.matches(jnp(this.state!.stack(layer)).size(), 2);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ObjectStack::ObjectStack::IsEmpty", this.type)) { if (JThrowable.pending !== null) return false;
            return jnp(this.state!.stack(layer)).isEmpty();
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ObjectStack::Contains", this.type) || JString.equals1("ObjectStack::ContainsAt", this.type) || JString.equals1("ObjectStack::HasOnTop", this.type) || JString.equals1("ObjectStack::ContainsBetween", this.type)) { if (JThrowable.pending !== null) return false;
            let owners: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
            this.collect(this.p(1), owners); if (JThrowable.pending !== null) return false;
            const jiterable_87 = this.context;
            const jiterator_87 = jiterable_87!.iterator()!;
            while (jiterator_87.hasNext()) {
                let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_87.next());
                if (candidate != null && owners!.contains(candidate)) { if (JThrowable.pending !== null) return false;
                    owners!.clear(); if (JThrowable.pending !== null) return false;
                    owners!.add1(candidate); if (JThrowable.pending !== null) return false;
                    break;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let interval: bool = JString.equals1(this.type, "ObjectStack::ContainsBetween"); if (JThrowable.pending !== null) return false;
            let at: bool = JString.equals1(this.type, "ObjectStack::ContainsAt"); if (JThrowable.pending !== null) return false;
            let low: i32 = (interval || at ? JMath.toInt(this.n(4)) : 0); if (JThrowable.pending !== null) return false;
            let high: i32 = (interval ? JMath.toInt(this.n(5)) : (at ? low : JInteger.MAX_VALUE)); if (JThrowable.pending !== null) return false;
            const jiterable_88 = owners;
            const jiterator_88 = jiterable_88!.iterator()!;
            while (jiterator_88.hasNext()) {
                let owner: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_88.next());
                let stack: JArrayList | null = this.state!.stack(owner); if (JThrowable.pending !== null) return false;
                let position: i32 = stack!.indexOf1(layer); if (JThrowable.pending !== null) return false;
                if (position < 0) {
                    continue;
                }
                if (JString.equals1(this.type, "ObjectStack::HasOnTop")) { if (JThrowable.pending !== null) return false;
                    if (position == stack!.size() - 1) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                } else { if (JThrowable.pending !== null) return false; if (position >= low && position <= high) {
                    return true;
                } } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ThreeDFlip::ThreeDFlip::IsFlipped", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.flipped(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("AdvancedJump::AdvancedJump::CanCoyoteJump", this.type)) { if (JThrowable.pending !== null) return false;
            return this.state!.platforms!.canCoyoteJump(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("AbilityBar::AbilityBar::WasTriggered", this.type)) { if (JThrowable.pending !== null) return false;
            return layer!.abilities!.triggered(this.s(1));
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("ScoreCounter::ScoreCounter::Score", this.type)) { if (JThrowable.pending !== null) return false;
            return this.matches(layer!.score(), 1);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "Swipe::Swipe::IsDone")) { if (JThrowable.pending !== null) return false;
            let gesture: Swipe | null = this.state!.objectSwipe;
            gesture!.enabled = true;
            return gesture!.endFrame == this.state!.frameIndex() && (<f64>(gesture!.end - gesture!.start)) <= this.swipeSeconds * 1000.0 && gesture!.measure("Length") >= this.swipeDistance;
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", this.type) && this.state!.hasViewControl(layer)) { if (JThrowable.pending !== null) return false;
            return this.state!.draggingControl(layer);
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "RectangleMovement::RectangleMovement::Is")) { if (JThrowable.pending !== null) return false;
            return layer!.rectanglePath!.matches(JString.substring1(this.type, JString.lastIndexOf1(this.type, (<u16>0x3A)) + 1));
        } if (JThrowable.pending !== null) return false;
        if (JString.startsWith1(this.type, "Flash::Flash") && JString.endsWith1(this.type, "::IsFlashing")) { if (JThrowable.pending !== null) return false;
            let kind: string | null = JString.substring2(this.type, 7, JString.lastIndexOf1(this.type, "::")); if (JThrowable.pending !== null) return false;
            return jnp(this.state!.flash(layer, this.p(1), kind, 0.1)).running();
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "CurvedMovement::SpeedPathMovement::Speed")) { if (JThrowable.pending !== null) return false;
            return this.matches(this.state!.curves!.speed(layer), 2);
        } if (JThrowable.pending !== null) return false;
        if (JString.equals1(this.type, "Player::PlayerBehavior::CanPutBomb")) { if (JThrowable.pending !== null) return false;
            return this.canPutBomb(layer);
        } if (JThrowable.pending !== null) return false;
        if (this.behaviorExpressions!.containsKey(this.type)) { if (JThrowable.pending !== null) return false;
            let node: GDNode | null = changetype<GDNode | null>(this.behaviorExpressions!.get(this.type)); if (JThrowable.pending !== null) return false;
            let args: StaticArray<Object | null> | null = new StaticArray<Object | null>(this.parameters!.length + 1);
            JArrays.put(args, 1, layer); if (JThrowable.pending !== null) return false;
            JArrays.put(args, 2, this.p(1)); if (JThrowable.pending !== null) return false;
            let others: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
            for (let p: i32 = 2; p < this.parameters!.length; p++) {
                this.collect(this.p(p), others); if (JThrowable.pending !== null) return false;
                JArrays.put(args, p + 1, (others!.isEmpty() ? this.s(p) : others!.get(0))); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            node!.processExtensionParams(args, new StaticArray<i32>(args!.length), new StaticArray<i64>(args!.length), new StaticArray<f32>(args!.length)); if (JThrowable.pending !== null) return false;
            let result: Object | null = node!.getReturnValue(); if (JThrowable.pending !== null) return false;
            if ((result instanceof String) && this.parameters!.length >= 4) {
                return GDInstructionOperands.compare(JString.compareTo1((changetype<string | null>(result)), this.s(3)), this.p(2), 0);
            } if (JThrowable.pending !== null) return false;
            if ((result instanceof JNumber) && this.parameters!.length >= 4 && (JString.equals1("=", this.p(2)) || JString.equals1("!=", this.p(2)) || JString.startsWith1(jsnp(this.p(2)), "<") || JString.startsWith1(jsnp(this.p(2)), ">"))) { if (JThrowable.pending !== null) return false;
                return this.matches((changetype<JNumber | null>(result))!.doubleValue(), 2);
            } if (JThrowable.pending !== null) return false;
            return JObject.jequals(true, result);
        } if (JThrowable.pending !== null) return false;
        switch (this.type) {
            case "Tween::Exists":
            case "Tween::HasFinished":
                return this.state!.tweens!.finished(layer, this.s(2));
            case "Tween::IsPlaying":
                return this.state!.tweens!.playing(layer, this.s(2));
            case "CompareObjectTimer":
                return this.matches(this.state!.objectSeconds(layer, this.s(1)), 2);
            case "AnimatableCapability::AnimatableBehavior::Index":
                return this.matches(anyType!.animation, 2);
            case "OpacityCapability::OpacityBehavior::Value":
                return this.matches(anyType!.opacity, 2);
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way":
                if (!((anyType instanceof SoftJoystickInterface)) || !this.state!.pointerDown_0()) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                let stick: SoftJoystickInterface | null = changetype<SoftJoystickInterface | null>(anyType);
                if (!this.state!.hasPointer(stick!.getId())) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                let stickX: f64 = (<f64>(stick!.StickForceX())); if (JThrowable.pending !== null) return false;
                let stickY: f64 = (<f64>(stick!.StickForceY())); if (JThrowable.pending !== null) return false;
                if (JMath.max(JMath.abs(stickX), JMath.abs(stickY)) < 0.1) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
                if (JString.endsWith1(this.type, "8Way")) { if (JThrowable.pending !== null) return false;
                    let vertical: string | null = (JMath.abs(stickY) > 0.4142 * JMath.abs(stickX) ? ((stickY < 0.0 ? "Down" : "Up")) : ""); if (JThrowable.pending !== null) return false;
                    let horizontal: string | null = (JMath.abs(stickX) > 0.4142 * JMath.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ""); if (JThrowable.pending !== null) return false;
                    return JString.equalsIgnoreCase1((jstr(vertical) + jstr(horizontal)), this.s(1));
                } if (JThrowable.pending !== null) return false;
                let pushed: string | null = (JMath.abs(stickX) > JMath.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up"))); if (JThrowable.pending !== null) return false;
                return JString.equalsIgnoreCase1(pushed, this.s(1));
            case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround":
                return this.state!.topDown!.movingAround(layer, this.n(2), this.n(3));
            case "TopDownMovementBehavior::IsMoving":
                return this.state!.topDown!.moving(layer) || jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled() != (<i64>0) || jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled() != (<i64>0);
            case "Distance":
                let distanceTargets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(1), distanceTargets); if (JThrowable.pending !== null) return false;
                let limit: f64 = this.n(2); if (JThrowable.pending !== null) return false;
                const jiterable_89 = distanceTargets;
                const jiterator_89 = jiterable_89!.iterator()!;
                while (jiterator_89.hasNext()) {
                    let otherLayer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_89.next());
                    if (layer != otherLayer && !otherLayer!.isDestroyed() && JMath.hypot(otherLayer!.gdObject!.CenterX() - anyType!.CenterX(), otherLayer!.gdObject!.CenterY() - anyType!.CenterY()) < limit) { if (JThrowable.pending !== null) return false;
                        return true;
                    } if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
                return false;
            case "ZOrder":
            case "Plan":
                return this.matches(anyType!.zOrder - anyType!.placementDepthBase, 1);
            case "TileMap::TilemapJsonFile":
                return JString.equals1(layer!.tiledScene!.file, this.p(1));
            case "TileMap::DisplayMode":
                return JString.equals1(layer!.tiledScene!.mode, this.s(1));
            case "TileMap::LayerIndex":
                return this.matches(layer!.tiledScene!.index, 1);
            case "Sprite":
                return this.matches(jnp<IndexedAnimation | null>(layer!.getIndexedAnimationInterface()).getFrame(), 1);
            case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround":
                return this.state!.paths!.movingAround(layer, this.n(2), this.n(3));
            case "PathfindingBehavior::Speed":
                return this.matches(this.state!.paths!.speed(layer), 2);
            case "BehaviorActivated":
                return this.state!.enabled(layer, this.p(1));
            case "CharacterMovement::IsMoving":
                return this.state!.topDown!.moving(layer) || this.state!.enabled(layer, this.p(2)) && this.state!.navigation!.distanceSquared(layer) > 9;
            case "NavMeshPathfinding::DestinationReached":
                return this.state!.navigation!.reached(layer);
            case "NavMeshPathfinding::PathFound":
                return this.state!.navigation!.found(layer);
            case "Physics2::IsSleeping":
                return jnp(this.state!.physics()).sleeping(layer);
            case "Physics2::JointFirstObject":
                return jnp(this.state!.physics()).firstJointBody(layer, JMath.toInt(this.n(2)));
            case "PathfindingBehavior::PathFound":
                return this.state!.paths!.found(layer);
            case "ScalableCapability::ScalableBehavior::X":
                return this.matches(anyType!.scaleX, 2);
            case "ScalableCapability::ScalableBehavior::Y":
                return this.matches(anyType!.scaleY, 2);
            case "ResizableCapability::ResizableBehavior::Width":
                return this.matches(anyType!.width, 2);
            case "ResizableCapability::ResizableBehavior::Height":
                return this.matches(anyType!.height, 2);
            case "ScaleWidth":
                return this.matches(anyType!.scaleX, 1);
            case "BBText::IsWrappingWidth":
                return this.matches(jnp<GDRichText | null>(layer!.textStyle()).wrap, 1);
            case "Video::ToggleRequested":
                {
                    if (!this.state!.overPointer(layer, this.util!.MouseX_0(), this.util!.MouseY_0())) { if (JThrowable.pending !== null) return false;
                        return anyType!.video!.toggleRequested(false);
                    } if (JThrowable.pending !== null) return false;
                    if (this.state!.held("Space")) { if (JThrowable.pending !== null) return false;
                        return anyType!.video!.toggleRequested(true);
                    } if (JThrowable.pending !== null) return false;
                    if (!this.state!.pointerReleased("Left")) { if (JThrowable.pending !== null) return false;
                        return anyType!.video!.toggleRequested(false);
                    } if (JThrowable.pending !== null) return false;
                    let videoControls: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                    this.collect(this.p(1), videoControls); if (JThrowable.pending !== null) return false;
                    const jiterable_90 = videoControls;
                    const jiterator_90 = jiterable_90!.iterator()!;
                    while (jiterator_90.hasNext()) {
                        let button: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_90.next());
                        if (this.state!.clicked(button)) { if (JThrowable.pending !== null) return false;
                            return anyType!.video!.toggleRequested(true);
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    this.collect(this.p(2), videoControls); if (JThrowable.pending !== null) return false;
                    const jiterable_91 = videoControls;
                    const jiterator_91 = jiterable_91!.iterator()!;
                    while (jiterator_91.hasNext()) {
                        let control: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_91.next());
                        if (this.state!.clicked(control)) { if (JThrowable.pending !== null) return false;
                            return anyType!.video!.toggleRequested(false);
                        } if (JThrowable.pending !== null) return false;
                    } if (JThrowable.pending !== null) return false;
                    return anyType!.video!.toggleRequested(this.state!.clicked(layer));
                } if (JThrowable.pending !== null) return false;
            case "Video::WasPlaying":
                return anyType!.video!.wasPlaying();
            case "Video::WasPaused":
                return !anyType!.video!.wasPlaying();
            case "Video::Play":
                return anyType!.video!.playing();
            case "Video::Pause":
                return !anyType!.video!.playing();
            case "Video::Mute":
                return anyType!.video!.muted();
            case "Video::Loop":
                return anyType!.video!.looping();
            case "Video::Volume":
                return this.matches(anyType!.video!.volume_0(), 1);
            case "Video::CurrentTime":
                return this.matches(anyType!.video!.time(), 1);
            case "Opacity":
            case "CompareOpacity":
            case "TextObject::Opacity":
                return this.matches(anyType!.opacity, 1);
            case "PosX":
                return this.matches(anyType!.X(), 1);
            case "PosY":
                return this.matches(anyType!.Y(), 1);
            case "ObjectVariableChildCount":
                return this.matches(this.variables!.count(anyType, this.structurePath(this.p(1))), 2);
            case "BooleanObjectVariable":
                let booleanPath: string | null = (JString.contains1(jsnp(this.p(1)), "[") ? this.structurePath(this.p(1)) : this.p(1)); if (JThrowable.pending !== null) return false;
                return (this.variables!.has(anyType, booleanPath) && JObject.jequals(true, this.variables!.get(anyType, booleanPath))) == JBoolean.parseBoolean(this.p(2));
            case "ObjectVariableAsBoolean":
                return JObject.jequals(true, this.variables!.get(anyType, this.p(1))) == JBoolean.parseBoolean(this.p(2));
            case "TextInput::TextInputObject::IsInputSubmitted":
                return this.isSubmitted(layer);
            case "TextInput::TextInputObject::Focused":
                return jnp<GDAnimationBehaviorBase | null>(jnp<GDTwodBehavior | null>(layer!.getDimensionalBehavior()).getAnimationBehavior()).hasFocus();
            case "CompareObjectText":
            case "TextInput::TextInputObject::Text":
                return GDInstructionOperands.compare(JString.compareTo1(jsnp(layer!.Text()), this.s(2)), this.p(1), 0);
            case "TextContainerCapability::TextContainerBehavior::Value":
                return GDInstructionOperands.compare(JString.compareTo1(jsnp(layer!.Text()), this.s(3)), this.p(2), 0);
            case "VarObjet":
                if (JString.contains1(jsnp(this.p(3)), ".Variable(") || (this.variables!.get(anyType, this.p(1)) instanceof String)) { if (JThrowable.pending !== null) return false;
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                } if (JThrowable.pending !== null) return false;
            case "NumberObjectVariable":
                let objectNumber: Object | null = this.variables!.get(anyType, this.p(1)); if (JThrowable.pending !== null) return false;
                return this.matches(((objectNumber instanceof JNumber) ? (changetype<JNumber | null>(objectNumber))!.doubleValue() : 0), 2);
            case "StringObjectVariable":
                let value: string | null = (this.variables!.has(anyType, this.p(1)) ? JObject.jtoString(this.variables!.get(anyType, this.p(1))) : ""); if (JThrowable.pending !== null) return false;
                return GDInstructionOperands.compare(JString.compareTo1(value, this.s(3)), this.p(2), 0);
            case "IsEffectEnabled":
                let effect: string | null = this.s(1); if (JThrowable.pending !== null) return false;
                return anyType!.hasEffect(effect) && !JString.equals1("false", jnp(this.state!.effects(layer)).get(effect));
            case "Checkbox::Checkbox::IsChecked":
                return jnp<GDViewControl | null>(layer!.control()).checked();
            case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
                return this.state!.enabled(layer, "PanelSpriteSlider") && this.state!.pressing(layer);
            case "LevelSelector::LevelSelector::IsAnyLevelChosen":
                return layer!.selector!.chosen > 0;
            case "TopDownMovementBehavior::XVelocity":
                return this.matches(this.state!.topDown!.velocity_2(layer, true), 2);
            case "TopDownMovementBehavior::YVelocity":
                return this.matches(this.state!.topDown!.velocity_2(layer, false), 2);
            case "Visible":
                return layer!.isVisible();
            case "Invisible":
                return !layer!.isVisible();
            case "Arret":
                return jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled() == (<i64>0) && jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled() == (<i64>0) && jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityZBasicDecimalP()).getUnscaled() == (<i64>0);
            case "Animation":
                return this.matches(anyType!.animation, 1);
            case "PlatformBehavior::CanJump":
                return this.state!.platforms!.canJump(layer);
            case "PlatformBehavior::IsJumping":
                return this.state!.platforms!.jumping(layer);
            case "Turret::Turret::IsMoving":
                return jnp(layer!.gdObject!.turret(this.p(1))).moving();
            case "PlatformBehavior::IsMoving":
                return this.state!.platforms!.moving(layer);
            case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                return this.state!.platforms!.movingEvenALittle(layer);
            case "PlatformBehavior::IsFalling":
                return this.state!.platforms!.falling(layer);
            case "PlatformBehavior::IsOnLadder":
                return this.state!.platforms!.onLadder(layer);
            case "PlatformBehavior::IsOnFloor":
                return this.state!.platforms!.grounded(layer);
            case "PanelSpriteButton::PanelSpriteButton::IsClicked":
            case "ButtonStates::ButtonFSM::IsClicked":
                return this.state!.clicked(layer);
            case "ObjectTimerPaused":
                return this.state!.objectTimerPaused(layer, this.s(1));
            case "ObjectTimer":
                return this.state!.objectTimerReached(layer, this.s(1), this.n(2));
            case "ButtonStates::ButtonFSM::IsHovered":
                return this.state!.hovered(layer, this.util!.MouseX_0(), this.util!.MouseY_0());
            case "PanelSpriteButton::PanelSpriteButton::IsPressed":
            case "ButtonStates::ButtonFSM::IsPressed":
                return this.state!.pressing(layer);
            case "FlippableCapability::FlippableBehavior::FlippedX":
                return anyType!.scaleX < (<f32>0.0);
            case "FlippableCapability::FlippableBehavior::FlippedY":
                return anyType!.scaleY < (<f32>0.0);
            case "HasNoForces":
                return this.state!.eventForces!.speed(layer) == 0.0 && layer!.isMovingX() == 0 && layer!.isMovingY() == 0;
            case "DraggableBehavior::Dragged":
                return this.state!.dragging(layer, this.p(1));
            case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
                return this.state!.dragCancelled(layer);
            case "DraggableBehavior::Dropped":
                return this.state!.dropped(layer);
            case "Physics2::IsStatic":
                return jnp(this.state!.physics()).stationary(layer);
            case "Physics2::LinearVelocityLength":
                return this.matches(JMath.hypot(jnp(this.state!.physics()).velocity_2(layer, true), jnp(this.state!.physics()).velocity_2(layer, false)), 2);
            case "Physics2::CollisionStarted":
            case "Physics2::Collision":
                let colliders: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
                this.collect(this.p(2), colliders); if (JThrowable.pending !== null) return false;
                return jnp(this.state!.physics()).touching_3_GDGameLayerArrayListboolean(layer, colliders, JString.equals1("Physics2::CollisionStarted", this.type));
            case "CollisionPoint":
                return this.state!.platforms!.contains(layer, (<i32>(JMath.round(this.n(1) + this.originX * (<f64>(JMath.abs(anyType!.scaleX)))))), (<i32>(JMath.round(this.n(2) + this.originY * (<f64>(JMath.abs(anyType!.scaleY)))))));
            case "SpineObject::SpineObject::Animation":
                return GDInstructionOperands.compare(anyType!.animationMixingDuration, this.p(1), (<f32>(this.n(2))));
            case "AnimatableCapability::AnimatableBehavior::Name":
                return GDInstructionOperands.compare(JString.compareTo1(jsnp(anyType!.getAnimationFromIndex(anyType!.animation)), this.s(3)), this.p(2), 0);
            case "AnimationName":
                return JString.equals1(jsnp(this.s(1)), anyType!.getAnimationFromIndex(anyType!.animation));
            case "SourisSurObjet":
            case "IsCursorOnObject":
                return this.state!.hovered(layer, this.util!.MouseX_0(), this.util!.MouseY_0());
            case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
                return layer!.singleFrameEnded() || layer!.hasAnimationEnded();
            case "AnimationEnded":
            case "AnimationEnded2":
                return layer!.hasAnimationEnded();
            case "AngleOfDisplacement":
            case "IsTotalForceAngleAround":
                let vx: f64 = (<f64>(jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled())); if (JThrowable.pending !== null) return false;
                let vy: f64 = (<f64>(jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled())); if (JThrowable.pending !== null) return false;
                let angle: f64 = (this.state!.eventForces!.speed(layer) > 0.0 ? this.state!.eventForces!.angle(layer) : JMath.toDegrees(JMath.atan2(vy, vx))); if (JThrowable.pending !== null) return false;
                if (JString.equals1("AngleOfDisplacement", this.type)) { if (JThrowable.pending !== null) return false;
                    return JMath.abs(this.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))) < this.n(2) / 2.0;
                } if (JThrowable.pending !== null) return false;
                return GDInstruction.around(angle, this.n(1), this.n(2));
            default:
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1);
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    static around(angle: f64, target: f64, tolerance: f64): bool {
        if (JThrowable.pending !== null) return false;
        return JMath.abs(JMath.IEEEremainder(angle - target, 360)) <= tolerance;
    }
    

    centerPosition(position: i32, size: i32, op: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let center: f64 = (<f64>(position)) + (<f64>(size)) * 0.5;
        let value: f64 = this.n(op + 1); if (JThrowable.pending !== null) return 0;
        { const jsel = this.p(op); if (JThrowable.pending !== null) return 0; switch (jsel) {
            case "+":
                return position + JMath.toInt(value);
            case "-":
                return position - JMath.toInt(value);
            case "*":
                return JMath.toInt((center * value - (<f64>(size)) * 0.5));
            case "/":
                return (value == 0.0 ? position : JMath.toInt((center / value - (<f64>(size)) * 0.5)));
            default:
                return JMath.toInt((value - (<f64>(size)) * 0.5));
        } } if (JThrowable.pending !== null) return 0;
        return 0;
    }
    

    reflect(factory: GDExtensionObjectList | null): bool {
        if (JThrowable.pending !== null) return false;
        this.collect(this.p(5), this.selection); if (JThrowable.pending !== null) return false;
        if (this.selection!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let surface: i32 = jnp(this.selection!.get(0)).getYP(); if (JThrowable.pending !== null) return false;
        this.collect(this.p(2), this.selection); if (JThrowable.pending !== null) return false;
        for (this.selected = 0; (this.selected < this.selection!.size()) && JThrowable.pending === null; this.selected++) {
            let source: GDGameLayer | null = this.selection!.get(this.selected); if (JThrowable.pending !== null) return false;
            if (source!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            if (!this.state!.reflections!.containsKey(source)) { if (JThrowable.pending !== null) return false;
                this.state!.reflections!.put(source, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let copies: JHashMap | null = this.state!.reflections!.get(source); if (JThrowable.pending !== null) return false;
            let target: string | null = this.p(1); if (JThrowable.pending !== null) return false;
            let x: i32 = source!.getXP(); if (JThrowable.pending !== null) return false;
            let y: i32 = 2 * surface - source!.getYP() - source!.gdObject!.height + JMath.toInt(this.n(3)); if (JThrowable.pending !== null) return false;
            if (!copies!.containsKey(target) || jnp(copies!.get(target)).isDestroyed()) { if (JThrowable.pending !== null) return false;
                copies!.put(target, factory!.create(this.state, x, y, this.s(7))); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            let mirror: GDGameLayer | null = changetype<GDGameLayer | null>(copies!.get(target)); if (JThrowable.pending !== null) return false;
            if (JString.equals1("yes", this.p(8)) || JString.equals1("true", this.p(8))) { if (JThrowable.pending !== null) return false;
                mirror!.setDestroyed(true); if (JThrowable.pending !== null) return false;
                copies!.remove1(target); if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            mirror!.setVisible(source!.isVisible() && (<f64>(y)) >= (<f64>((<f64>(source!.getYP())))) + this.n(9)); if (JThrowable.pending !== null) return false;
            mirror!.reflect(source, x, y, JMath.toInt(this.n(4))); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    bounce(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let obstacles: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
        this.collect(this.p(2), obstacles); if (JThrowable.pending !== null) return;
        const jiterable_92 = obstacles;
        const jiterator_92 = jiterable_92!.iterator()!;
        while (jiterator_92.hasNext()) {
            let obstacle: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_92.next());
            if (obstacle == layer || obstacle!.isDestroyed()) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (obstacle!.field != GDMarchingField.EMPTY) {
                let shift: StaticArray<f64> | null = new StaticArray<f64>(2);
                if (!GDInstruction.fieldContact(obstacle!.field, layer, shift)) { if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                let horizontal: bool = JArrays.get(shift, 0) != 0.0; if (JThrowable.pending !== null) return;
                let sign: i32 = (((horizontal ? JArrays.get(shift, 0) : JArrays.get(shift, 1))) < 0.0 ? -1 : 1); if (JThrowable.pending !== null) return;
                if (horizontal) {
                    let value: i64 = jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return;
                    jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).setint(sign * (<i32>(JMath.abs(value)))); if (JThrowable.pending !== null) return;
                } else {
                    let value: i64 = jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return;
                    jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).setint(sign * (<i32>(JMath.abs(value)))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.state!.eventForces!.reflect(layer, horizontal, sign); if (JThrowable.pending !== null) return;
                layer!.setPosition(layer!.getXP() + JMath.toInt(JArrays.get(shift, 0)), layer!.getYP() + JMath.toInt(JArrays.get(shift, 1)), layer!.getZP()); if (JThrowable.pending !== null) return;
                { const jo = layer!.gdObject; const jt = layer!.linearVelocityAngle(); if (JThrowable.pending !== null) return; jo!.forceAngle = jt; }; if (JThrowable.pending !== null) return;
                layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
            if (obstacle!.gdObject!.orbitSurface && (<i32>(layer!.gdObject!.Angle_0())) == 0 && this.state!.eventForces!.speed(layer) > 0.0 && JString.equals1(this.type, "Bounce::Bounce::BounceOff")) { if (JThrowable.pending !== null) return;
                let contact: StaticArray<f64> | null = new StaticArray<f64>(3);
                if (!GDInstruction.orbitContact(obstacle!.gdObject, layer!.gdObject, contact)) { if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                this.state!.eventForces!.reflectNormal(layer, JArrays.get(contact, 0), JArrays.get(contact, 1)); if (JThrowable.pending !== null) return;
                layer!.setPosition(layer!.getXP() + (<i32>(JMath.round(JArrays.get(contact, 0) * JArrays.get(contact, 2)))), layer!.getYP() + (<i32>(JMath.round(JArrays.get(contact, 1) * JArrays.get(contact, 2)))), layer!.getZP()); if (JThrowable.pending !== null) return;
                layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
            let dx: i32 = JMath.min(layer!.getX2(), obstacle!.getX2()) - JMath.max(layer!.getXP(), obstacle!.getXP()); if (JThrowable.pending !== null) return;
            let dy: i32 = JMath.min(layer!.getY2(), obstacle!.getY2()) - JMath.max(layer!.getYP(), obstacle!.getYP()); if (JThrowable.pending !== null) return;
            if (dx < 0 || dy < 0) {
                continue;
            }
            let horizontal: bool = JString.endsWith1(this.type, "Horizontally") || (!JString.endsWith1(this.type, "Vertically") && dx < dy); if (JThrowable.pending !== null) return;
            let x: i32 = layer!.getXP(); if (JThrowable.pending !== null) return;
            let y: i32 = layer!.getYP(); if (JThrowable.pending !== null) return;
            if (horizontal) {
                let sign: i32 = (x + layer!.getX2() < obstacle!.getXP() + obstacle!.getX2() ? -1 : 1); if (JThrowable.pending !== null) return;
                let value: i64 = jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return;
                jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityXBasicDecimalP()).setint(sign * (<i32>(JMath.abs(value)))); if (JThrowable.pending !== null) return;
                this.state!.eventForces!.reflect(layer, true, sign); if (JThrowable.pending !== null) return;
                layer!.setPosition(x + sign * (dx + 1), y, layer!.getZP()); if (JThrowable.pending !== null) return;
            } else {
                let sign: i32 = (y + layer!.getY2() < obstacle!.getYP() + obstacle!.getY2() ? -1 : 1); if (JThrowable.pending !== null) return;
                let value: i64 = jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).getUnscaled(); if (JThrowable.pending !== null) return;
                jnp(jnp<VelocityProperties | null>(layer!.getVelocityProperties()).getVelocityYBasicDecimalP()).setint(sign * (<i32>(JMath.abs(value)))); if (JThrowable.pending !== null) return;
                this.state!.eventForces!.reflect(layer, false, sign); if (JThrowable.pending !== null) return;
                layer!.setPosition(x, y + sign * (dy + 1), layer!.getZP()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            { const jo = layer!.gdObject; const jt = layer!.linearVelocityAngle(); if (JThrowable.pending !== null) return; jo!.forceAngle = jt; }; if (JThrowable.pending !== null) return;
            layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
            break;
        } if (JThrowable.pending !== null) return;
    }
    

    speedValue(current: f64, operator_: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let operand: f64 = this.n(operator_ + 1); if (JThrowable.pending !== null) return 0.0;
        { const jsel = this.p(operator_); if (JThrowable.pending !== null) return 0.0; switch (jsel) {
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
        } } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    spawn(index: i32, picked: StaticArray<GDGameLayer | null> | null, target: GDExtensionObjectList | null): bool {
        if (JThrowable.pending !== null) return false;
        JArrays.put(this.spawnTarget, 0, target); if (JThrowable.pending !== null) return false;
        return this.execute_2(index, picked);
    }
    

    static moveStackRange(destination: JArrayList | null, height: i32, source: JArrayList | null, lower: i32, upper: i32): void {
        if (JThrowable.pending !== null) return;
        let first: i32 = JMath.max(0, lower); if (JThrowable.pending !== null) return;
        let last: i32 = JMath.min(upper, source!.size() - 1); if (JThrowable.pending !== null) return;
        if (first > last) {
            return;
        }
        let position: i32 = (height < 0 ? JMath.max(0, destination!.size() + height) : JMath.min(height, destination!.size())); if (JThrowable.pending !== null) return;
        let moved: JArrayList | null = new JArrayList().jinit_JArrayList_1(source!.subList(first, last + 1)); if (JThrowable.pending !== null) return;
        jnp(source!.subList(first, last + 1)).clear(); if (JThrowable.pending !== null) return;
        destination!.addAll(JMath.min(position, destination!.size()), moved); if (JThrowable.pending !== null) return;
    }
    

    change(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (layer!.strokeSurface != GDStrokeSurface.EMPTY && JString.startsWith1(this.type, "PrimitiveDrawing::")) { if (JThrowable.pending !== null) return;
            let surface: GDStrokeSurface | null = layer!.strokeSurface;
            switch (this.type) {
                case "PrimitiveDrawing::Drawer::ClearShapes":
                    surface!.clear(); if (JThrowable.pending !== null) return;
                    return;
                case "PrimitiveDrawing::OutlineColor":
                case "PrimitiveDrawing::FillColor":
                    surface!.setColor(GDRichText.rgb(this.s(1))); if (JThrowable.pending !== null) return;
                    return;
                case "PrimitiveDrawing::LineV2":
                    {
                        let x: f64 = this.n(3); if (JThrowable.pending !== null) return;
                        let y: f64 = this.n(4); if (JThrowable.pending !== null) return;
                        let start: bool = surface!.width() == 0 && this.state!.pressNumber() > (<i64>0); if (JThrowable.pending !== null) return;
                        let priorX: f64 = (start ? x : this.n(1)); if (JThrowable.pending !== null) return;
                        let priorY: f64 = (start ? y : this.n(2)); if (JThrowable.pending !== null) return;
                        surface!.stroke(priorX - (<f64>((<f64>(layer!.getXP())))), priorY - (<f64>((<f64>(layer!.getYP())))), x - (<f64>((<f64>(layer!.getXP())))), y - (<f64>((<f64>(layer!.getYP())))), this.n(5)); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                case "PrimitiveDrawing::Circle":
                    let centerX: f64 = this.n(1) - (<f64>((<f64>(layer!.getXP())))); if (JThrowable.pending !== null) return;
                    let centerY: f64 = this.n(2) - (<f64>((<f64>(layer!.getYP())))); if (JThrowable.pending !== null) return;
                    surface!.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3)); if (JThrowable.pending !== null) return;
                    return;
                default:
                    break;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.fieldCellWidth > 0 && layer!.field == GDMarchingField.EMPTY) {
            layer!.initField(this.util!.SceneWindowWidth(), this.util!.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight); if (JThrowable.pending !== null) return;
            layer!.field!.setInterpolated(true); if (JThrowable.pending !== null) return;
            layer!.field!.setFill(255, 255, 255, 255); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (JString.startsWith1(this.type, "Flash::Flash")) { if (JThrowable.pending !== null) return;
            let kind: string | null = JString.substring2(this.type, 7, JString.lastIndexOf1(this.type, "::")); if (JThrowable.pending !== null) return;
            let flash: GDFlash | null = this.state!.flash(layer, this.p(1), kind, 0.1); if (JThrowable.pending !== null) return;
            if (JString.endsWith1(this.type, "::Stop")) { if (JThrowable.pending !== null) return;
                flash!.stop(layer, this.state); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.endsWith1(this.type, "::SetHalfPeriodTime")) { if (JThrowable.pending !== null) return;
                flash!.period_1(this.adjusted_2(flash!.period_0(), 2)); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.endsWith1(this.type, "::Flash")) { if (JThrowable.pending !== null) return;
                let opacity: bool = JString.equals1(kind, "FlashOpacity"); if (JThrowable.pending !== null) return;
                flash!.start(layer, this.state, this.n((opacity ? 3 : 2)), (JString.equals1(kind, "FlashColor") ? this.util!.createTint(GDInstruction.tintColor(this.s(3))) : layer!.gdObject!.basicColor), (opacity ? this.n(4) : 0), (JString.equals1(kind, "FlashEffect") ? this.s(3) : "")); if (JThrowable.pending !== null) return;
            } } } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        switch (this.type) {
            case "PlayingCard::PlayingCard::SetCardId":
                this.setCardId(layer, this.p(1), this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "GamepadTester::GamepadTester::SetPlayerId":
                let priorId: i32 = (layer!.gamepadTester!.length == 0 ? 1 : jnp(JArrays.get(layer!.gamepadTester, 0)).player); if (JThrowable.pending !== null) return;
                let playerId: i32 = JMath.toInt(this.adjusted_2(priorId, 1)); if (JThrowable.pending !== null) return;
                { const jo = layer; const jt = StaticArray.fromArray<GDGamepadTester | null>([new GDGamepadTester().jinit_GDGamepadTester_7(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)]); if (JThrowable.pending !== null) return; jo!.gamepadTester = jt; }; if (JThrowable.pending !== null) return;
                layer!.setTextGeometry(this.testerWidth, this.testerHeight); if (JThrowable.pending !== null) return;
                break;
            case "Player::PlayerBehavior::PutBomb":
                this.putBomb(layer); if (JThrowable.pending !== null) return;
                break;
            case "Player::PlayerBehavior::AllowToWalkOnBomb":
                this.bombContact(layer, true); if (JThrowable.pending !== null) return;
                break;
            case "Player::PlayerBehavior::SeparateFromBomb":
                this.bombContact(layer, false); if (JThrowable.pending !== null) return;
                break;
            case "ObjectStack::ObjectStack::MoveInto":
                {
                    let sources: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                    this.collect(this.p(3), sources); if (JThrowable.pending !== null) return;
                    let height: i32 = JMath.toInt(this.n(2)); if (JThrowable.pending !== null) return;
                    let lower: i32 = JMath.toInt(this.n(5)); if (JThrowable.pending !== null) return;
                    let upper: i32 = JMath.toInt(this.n(6)); if (JThrowable.pending !== null) return;
                    const jiterable_93 = sources;
                    const jiterator_93 = jiterable_93!.iterator()!;
                    while (jiterator_93.hasNext()) {
                        let source: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_93.next());
                        GDInstruction.moveStackRange(this.state!.stack(layer), height, this.state!.stack(source), lower, upper); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "ObjectStack::ObjectStack::AddOnTop":
                let additions: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                this.collect(this.p(2), additions); if (JThrowable.pending !== null) return;
                if (this.newestStackMember && additions!.size() > 1) { if (JThrowable.pending !== null) return;
                    jnp(additions!.subList(0, additions!.size() - 1)).clear(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let stack: JArrayList | null = this.state!.stack(layer); if (JThrowable.pending !== null) return;
                const jiterable_94 = additions;
                const jiterator_94 = jiterable_94!.iterator()!;
                while (jiterator_94.hasNext()) {
                    let addition: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_94.next());
                    if (!stack!.contains(addition)) { if (JThrowable.pending !== null) return;
                        stack!.add1(addition); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "ObjectStack::ObjectStack::Remove":
                let removals: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                this.collect(this.p(2), removals); if (JThrowable.pending !== null) return;
                jnp(this.state!.stack(layer)).removeAll(removals); if (JThrowable.pending !== null) return;
                break;
            case "ObjectStack::ObjectStack::Clear":
                jnp(this.state!.stack(layer)).clear(); if (JThrowable.pending !== null) return;
                break;
            case "ObjectStack::ObjectStack::Shuffle":
                {
                    let cards: JArrayList | null = this.state!.stack(layer); if (JThrowable.pending !== null) return;
                    for (let i: i32 = cards!.size() - 1; (i > 0) && JThrowable.pending === null; i--) {
                        let otherIndex: i32 = JMath.toInt((JMath.random() * (<f64>((i + 1))))); if (JThrowable.pending !== null) return;
                        let card: GDGameLayer | null = changetype<GDGameLayer | null>(cards!.get(i)); if (JThrowable.pending !== null) return;
                        cards!.set2(i, cards!.get(otherIndex)); if (JThrowable.pending !== null) return;
                        cards!.set2(otherIndex, card); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "ThreeDFlip::ThreeDFlip::Flip":
                layer!.gdObject!.scaleX = -layer!.gdObject!.scaleX;
                break;
            case "ThreeDFlip::ThreeDFlip::FlipToSecond":
                this.state!.flip(layer, JString.equals1("yes", this.p(2)) || JString.equals1("true", this.p(2))); if (JThrowable.pending !== null) return;
                break;
            case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity":
                let owner: GDObjectSpawner | null = this.state!.spawner(layer); if (JThrowable.pending !== null) return;
                { const jo = owner; const jt = JMath.toInt(this.adjusted_2(owner!.capacity, 2)); if (JThrowable.pending !== null) return; jo!.capacity = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod":
                { const jo = this.state!.spawner(layer); const jt = JMath.max(0, this.n(2)); if (JThrowable.pending !== null) return; jnp(jo).period = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "ObjectSpawner::ObjectSpawner::SpawnObject":
                jnp(this.state!.spawner(layer)).spawn(this.state, layer, JArrays.get(this.spawnTarget, 0)); if (JThrowable.pending !== null) return;
                break;
            case "FlipX":
                let legacyFlip: bool = JString.equals1("yes", this.p(1)) || JString.equals1("oui", this.p(1)) || JBoolean.parseBoolean(this.p(1)); if (JThrowable.pending !== null) return;
                { const jo = layer!.gdObject; const jt = JMath.abs(layer!.gdObject!.scaleX) * ((legacyFlip ? -1 : 1)); if (JThrowable.pending !== null) return; jo!.scaleX = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "FlippableCapability::FlippableBehavior::FlipX":
            case "FlippableCapability::FlippableBehavior::FlipY":
                let flip: bool = JString.equals1("yes", this.p(2)) || JString.equals1("oui", this.p(2)) || JBoolean.parseBoolean(this.p(2)); if (JThrowable.pending !== null) return;
                if (JString.endsWith1(this.type, "FlipY")) { if (JThrowable.pending !== null) return;
                    { const jo = layer!.gdObject; const jt = JMath.abs(layer!.gdObject!.scaleY) * ((flip ? -1 : 1)); if (JThrowable.pending !== null) return; jo!.scaleY = jt; }; if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    { const jo = layer!.gdObject; const jt = JMath.abs(layer!.gdObject!.scaleX) * ((flip ? -1 : 1)); if (JThrowable.pending !== null) return; jo!.scaleX = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::ClearField":
                layer!.field!.clear(); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth":
                layer!.field!.setCellSize(this.n(2), layer!.field!.cellHeight()); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight":
                layer!.field!.setCellSize(layer!.field!.cellWidth(), this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside":
                layer!.field!.setFillOutside(this.copySetting(2)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetThreshold":
                layer!.field!.setThreshold(this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::MergeField":
                {
                    let fields: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                    this.collect(this.p(2), fields); if (JThrowable.pending !== null) return;
                    let operation: string | null = this.s(4); if (JThrowable.pending !== null) return;
                    const jiterable_95 = fields;
                    const jiterator_95 = jiterable_95!.iterator()!;
                    while (jiterator_95.hasNext()) {
                        let field: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_95.next());
                        if (!field!.isDestroyed()) { if (JThrowable.pending !== null) return;
                            layer!.field!.merge(field!.field, operation); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "MarchingSquares::MarchingSquaresBehavior::TransformField":
                layer!.field!.transform(this.n(2), this.n(3)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
            case "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom":
                layer!.field!.flood(this.n(2), this.n(3), this.n(4), this.n(5), (JString.isEmpty0(jsnp(this.p(6))) ? 0 : this.n(6)), JString.endsWith1(this.type, "::UpsidedownFloodFrom")); if (JThrowable.pending !== null) return;
                break;
            case "Territory::Territory::Initialize":
                layer!.field!.initializeTerritory(19); if (JThrowable.pending !== null) return;
                break;
            case "PathPainter::PathPainter::DrawPathOnField":
                {
                    if (!this.state!.fieldPaths!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                        break;
                    } if (JThrowable.pending !== null) return;
                    let fields: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                    this.collect(this.p(2), fields); if (JThrowable.pending !== null) return;
                    const jiterable_96 = fields;
                    const jiterator_96 = jiterable_96!.iterator()!;
                    while (jiterator_96.hasNext()) {
                        let field: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_96.next());
                        if (!field!.isDestroyed()) { if (JThrowable.pending !== null) return;
                            jnp(this.state!.fieldPaths!.get(layer)).deposit(field!.field); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "PathPainter::PathPainter::Abort":
            case "PathPainter::PathPainter::Reset":
                {
                    if (!this.state!.fieldPaths!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                        break;
                    } if (JThrowable.pending !== null) return;
                    let path: GDFieldPath | null = this.state!.fieldPaths!.get(layer); if (JThrowable.pending !== null) return;
                    let cursorX: f64 = this.number("CursorX()"); if (JThrowable.pending !== null) return;
                    let cursorY: f64 = this.number("CursorY()"); if (JThrowable.pending !== null) return;
                    path!.reset(JString.endsWith1(this.type, "::Reset") && this.state!.pointerDown_1("Left"), cursorX, cursorY); if (JThrowable.pending !== null) return;
                    path!.display(layer, cursorX, cursorY); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
                this.state!.setSwitch(layer, !this.state!.checked(layer)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::ClampField":
                layer!.field!.clamp(this.n(2), this.n(3)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::SetGridValue":
                layer!.field!.setGridValue(JMath.toInt(this.n(2)), JMath.toInt(this.n(3)), this.n(4)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddHill":
                layer!.field!.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8)); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddLine":
                layer!.field!.stroke_7(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::AddDisk":
            case "MarchingSquares::MarchingSquaresBehavior::MaskDisk":
                let diskX: f64 = this.n(2); if (JThrowable.pending !== null) return;
                let diskY: f64 = this.n(3); if (JThrowable.pending !== null) return;
                layer!.field!.stroke_8(diskX, diskY, diskX, diskY, this.n(4), this.n(5), JString.endsWith1(this.type, "MaskDisk"), JString.endsWith1(this.type, "AddDisk") && JString.equals1("Addition", this.s(6))); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::DrawField":
                layer!.field!.draw(); if (JThrowable.pending !== null) return;
                break;
            case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
                layer!.field!.updateHitboxes(); if (JThrowable.pending !== null) return;
                break;
            case "SnapToGrid::SnapObjectToVirtualGrid":
                {
                    let cellWidth: f64 = this.n(2); if (JThrowable.pending !== null) return;
                    let cellHeight: f64 = this.n(3); if (JThrowable.pending !== null) return;
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break;
                    }
                    let offsetX: f64 = this.n(4); if (JThrowable.pending !== null) return;
                    let offsetY: f64 = this.n(5); if (JThrowable.pending !== null) return;
                    let x: i32 = (<i32>(JMath.round(cellWidth * JMath.floor(((<f64>((<f64>(layer!.gdObject!.X())))) - offsetX) / cellWidth + 0.5) + offsetX))); if (JThrowable.pending !== null) return;
                    let y: i32 = (<i32>(JMath.round(cellHeight * JMath.floor(((<f64>((<f64>(layer!.gdObject!.Y())))) - offsetY) / cellHeight + 0.5) + offsetY))); if (JThrowable.pending !== null) return;
                    layer!.setPosition(x, y, layer!.getZP()); if (JThrowable.pending !== null) return;
                    layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "PrimitiveDrawing::OutlineOpacity":
                if ((layer!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                    let outline: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing);
                    { const jo = outline; const jt = JMath.max(0, JMath.min(255, JMath.toInt(this.adjusted_2(outline!.outlineOpacity, 1)))); if (JThrowable.pending !== null) return; jo!.outlineOpacity = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "PrimitiveDrawing::OutlineSize":
                if (this.drawingStyle && (layer!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                    let outlines: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing);
                    { const jo = outlines; const jt = JMath.max(0, JMath.toInt(this.adjusted_2(outlines!.outlineSize, 1))); if (JThrowable.pending !== null) return; jo!.outlineSize = jt; }; if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                { const jt = JMath.max(0, (<i32>(JMath.round(this.adjusted_2(jnp<GDViewControl | null>(layer!.control()).thickness, 1))))); if (JThrowable.pending !== null) return; jnp<GDViewControl | null>(layer!.control()).thickness = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "PrimitiveDrawing::Rectangle":
                if (this.drawingStyle && (layer!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                    let rectangles: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing);
                    let ox: i32 = (rectangles!.absolute ? layer!.getXP() : 0); if (JThrowable.pending !== null) return;
                    let oy: i32 = (rectangles!.absolute ? layer!.getYP() : 0); if (JThrowable.pending !== null) return;
                    rectangles!.rectangle(JMath.toInt(this.n(1)) - ox, JMath.toInt(this.n(2)) - oy, JMath.toInt(this.n(3)) - ox, JMath.toInt(this.n(4)) - oy); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                this.state!.addViewControl(layer); if (JThrowable.pending !== null) return;
                let absolute: bool = (layer!.primitiveDrawing instanceof GDPrimitiveDrawing) && (changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing))!.absolute;
                let shiftX: i32 = (absolute ? layer!.getXP() : 0); if (JThrowable.pending !== null) return;
                let shiftY: i32 = (absolute ? layer!.getYP() : 0); if (JThrowable.pending !== null) return;
                jnp<GDViewControl | null>(layer!.control()).rectangle(JMath.toInt(this.n(1)) - shiftX, JMath.toInt(this.n(2)) - shiftY, JMath.toInt(this.n(3)) - shiftX, JMath.toInt(this.n(4)) - shiftY, jnp<GDViewControl | null>(layer!.control()).outline); if (JThrowable.pending !== null) return;
                break;
            case "PrimitiveDrawing::FillOpacity":
                if (layer!.field != GDMarchingField.EMPTY) {
                    layer!.field!.setFillOpacity(JMath.toInt(this.adjusted_2(layer!.field!.fillOpacity(), 1))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if ((layer!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                    let painter: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing);
                    { const jo = painter; const jt = JMath.max(0, JMath.min(255, JMath.toInt(this.adjusted_2(painter!.fillOpacity, 1)))); if (JThrowable.pending !== null) return; jo!.fillOpacity = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "PrimitiveDrawing::OutlineColor":
            case "PrimitiveDrawing::FillColor":
            case "PrimitiveDrawing::LineV2":
            case "PrimitiveDrawing::Line":
            case "PrimitiveDrawing::Circle":
                if (layer!.field != GDMarchingField.EMPTY && JString.equals1(this.type, "PrimitiveDrawing::FillColor")) { if (JThrowable.pending !== null) return;
                    layer!.field!.setFillColor(GDRichText.rgb(this.s(1))); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                if ((layer!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                    let drawing: GDPrimitiveDrawing | null = changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing);
                    if (JString.endsWith1(this.type, "Color")) { if (JThrowable.pending !== null) return;
                        let rgb: string | null = this.s(1); if (JThrowable.pending !== null) return;
                        drawing!.color(JString.endsWith1(this.type, "FillColor"), (JString.equals1(";;", rgb) ? 0 : GDRichText.rgb(rgb))); if (JThrowable.pending !== null) return;
                    } else { if (JThrowable.pending !== null) return;
                        let originX: i32 = (drawing!.absolute ? layer!.getXP() : 0); if (JThrowable.pending !== null) return;
                        let originY: i32 = (drawing!.absolute ? layer!.getYP() : 0); if (JThrowable.pending !== null) return;
                        let circle: bool = JString.endsWith1(this.type, "Circle"); if (JThrowable.pending !== null) return;
                        drawing!.draw(circle, (<i32>(JMath.round(this.n(1)))) - originX, (<i32>(JMath.round(this.n(2)))) - originY, (circle ? 0 : (<i32>(JMath.round(this.n(3)))) - originX), (circle ? 0 : (<i32>(JMath.round(this.n(4)))) - originY), (<i32>(JMath.round(this.n((circle ? 3 : 5)))))); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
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
                let jointId: i32 = 0;
                if (JString.equals1("Physics2::AddGearJoint", this.type)) { if (JThrowable.pending !== null) return;
                    { const jt = jnp(this.state!.physics()).gear(this); if (JThrowable.pending !== null) return; jointId = jt; }; if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    let partners: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                    this.collect(this.p((JString.equals1("Physics2::AddMotorJoint", this.type) ? 2 : 4)), partners); if (JThrowable.pending !== null) return;
                    if (partners!.isEmpty()) { if (JThrowable.pending !== null) return;
                        break;
                    } if (JThrowable.pending !== null) return;
                    { const jt = jnp(this.state!.physics()).connect(this.type, layer, this.sourceLayer(partners), this); if (JThrowable.pending !== null) return; jointId = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let output: string | null = this.p(this.parameters!.length - 1); if (JThrowable.pending !== null) return;
                if (jointId > 0 && !JString.isEmpty0(output)) { if (JThrowable.pending !== null) return;
                    this.variables!.set(this.scene, output, jbox(jointId)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Physics2::AddMouseJoint":
                let handle: i32 = jnp(this.state!.physics()).mouse(layer, this.n(2), this.n(3), (JString.isEmpty0(jsnp(this.p(4))) ? 500 : this.n(4)), (JString.isEmpty0(jsnp(this.p(5))) ? 10 : this.n(5)), (JString.isEmpty0(jsnp(this.p(6))) ? 1 : this.n(6))); if (JThrowable.pending !== null) return;
                if (!JString.isEmpty0(jsnp(this.p(7)))) { if (JThrowable.pending !== null) return;
                    this.variables!.set(this.scene, this.p(7), jbox(handle)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Physics2::AddRevoluteJoint":
                if (!jnp(this.state!.physics()).ready()) { if (JThrowable.pending !== null) return;
                    this.state!.afterSeconds_2_doubleRunnable(0, new GDInstruction_Anon_change_1().jinit_GDInstruction_Anon_change_1_1(this)); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                let joint: i32 = jnp(this.state!.physics()).pivot(layer, this.n(2), this.n(3), JString.equals1("yes", this.p(4)), this.n(5), this.n(6), this.n(7), JString.equals1("yes", this.p(8)), this.n(9), this.n(10)); if (JThrowable.pending !== null) return;
                if (!JString.isEmpty0(jsnp(this.p(11)))) { if (JThrowable.pending !== null) return;
                    this.variables!.set(this.scene, this.p(11), jbox(joint)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Physics2::SetFixedRotation":
                jnp(this.state!.physics()).fixedRotation(layer, JString.equals1("yes", this.p(2)) || JBoolean.parseBoolean(this.p(2))); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::SetDynamic":
                jnp(this.state!.physics()).dynamic(layer); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::SetStatic":
                jnp(this.state!.physics()).stationaryMode(layer); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::LinearVelocityX":
            case "Physics2::LinearVelocityY":
                let physics: GDPhysicsWorld | null = this.state!.physics(); if (JThrowable.pending !== null) return;
                let velocityX: bool = JString.endsWith1(this.type, "X"); if (JThrowable.pending !== null) return;
                let v: f64 = this.speedValue(physics!.velocity_2(layer, velocityX), 2); if (JThrowable.pending !== null) return;
                physics!.velocity_3(layer, (velocityX ? v : physics!.velocity_2(layer, true)), (velocityX ? physics!.velocity_2(layer, false) : v)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::LinearVelocityAngle":
                let radians: f64 = JMath.toRadians(this.n(2)); if (JThrowable.pending !== null) return;
                let velocity: f64 = this.n(3); if (JThrowable.pending !== null) return;
                jnp(this.state!.physics()).velocity_3(layer, velocity * JMath.cos(radians), velocity * JMath.sin(radians)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::LinearDamping":
                jnp(this.state!.physics()).damping_2(layer, this.speedValue(jnp(this.state!.physics()).damping_1(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::ApplyForce":
                jnp(this.state!.physics()).forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::ApplyPolarImpulse":
            case "Physics2::ApplyPolarForce":
                let forceAngleRadians: f64 = JMath.toRadians(this.n(2)); if (JThrowable.pending !== null) return;
                let magnitude: f64 = this.n(3); if (JThrowable.pending !== null) return;
                if (JString.equals1(this.type, "Physics2::ApplyPolarImpulse")) { if (JThrowable.pending !== null) return;
                    jnp(this.state!.physics()).impulseAt(layer, JMath.cos(forceAngleRadians) * magnitude, JMath.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5)); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    jnp(this.state!.physics()).forceAt(layer, JMath.cos(forceAngleRadians) * magnitude, JMath.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Physics2::ApplyTorque":
                jnp(this.state!.physics()).torque(layer, this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::ApplyImpulse":
                jnp(this.state!.physics()).impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::ApplyImpulseTowardPosition":
                jnp(this.state!.physics()).impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6)); if (JThrowable.pending !== null) return;
                break;
            case "Physics2::ApplyForceTowardPosition":
                jnp(this.state!.physics()).force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6)); if (JThrowable.pending !== null) return;
                break;
            case "ActivateBehavior":
                let enabled: bool = JString.equals1("yes", this.p(2)) || JString.equals1("oui", this.p(2)) || JBoolean.parseBoolean(this.p(2)); if (JThrowable.pending !== null) return;
                if (JString.equals1("PlatformerObject", this.p(1))) { if (JThrowable.pending !== null) return;
                    this.state!.platforms!.active(layer, enabled); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    this.state!.enableBehavior(layer, this.p(1), enabled); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "PanelSpriteButton::PanelSpriteButton::Activate":
                this.state!.enableBehavior(layer, "ButtonFSM", JString.equals1("yes", this.p(1)) || JString.equals1("oui", this.p(1)) || JBoolean.parseBoolean(this.p(1))); if (JThrowable.pending !== null) return;
                break;
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
                this.state!.enableBehavior(layer, "Joystick", JString.equals1("yes", this.p(1)) || JBoolean.parseBoolean(this.p(1))); if (JThrowable.pending !== null) return;
                break;
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
                if ((layer!.gdObject instanceof SoftJoystickInterface) && this.state!.startedTouches() > 0) { if (JThrowable.pending !== null) return;
                    let id: i32 = this.state!.startedId(0); if (JThrowable.pending !== null) return;
                    (changetype<SoftJoystickInterface | null>(layer!.gdObject))!.setId(id); if (JThrowable.pending !== null) return;
                    layer!.setPosition(this.state!.touchCoordinate(id, true) - layer!.gdObject!.width / 2, this.state!.touchCoordinate(id, false) - layer!.gdObject!.height / 2, layer!.getZP()); if (JThrowable.pending !== null) return;
                    layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                    this.state!.enableBehavior(layer, "Joystick", true); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "TileMap::SetAnimationSpeedScale":
                { const jo = layer!.tiledScene; const jt = this.adjusted_2(layer!.tiledScene!.speed, 1); if (JThrowable.pending !== null) return; jo!.speed = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "TileMap::SetDisplayMode":
                { const jo = layer!.tiledScene; const jt = this.s(1); if (JThrowable.pending !== null) return; jo!.mode = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "TileMap::SetLayerIndex":
                { const jo = layer!.tiledScene; const jt = JMath.toInt(this.adjusted_2(layer!.tiledScene!.index, 1)); if (JThrowable.pending !== null) return; jo!.index = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "TileMap::SetTilemapJsonFile":
                { const jo = layer!.tiledScene; const jt = this.p(1); if (JThrowable.pending !== null) return; jo!.file = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::IgnoreDefaultControls":
                this.state!.topDown!.ignoreDefaultControls(layer, JString.equals1("yes", this.p(2)) || JString.equalsIgnoreCase1("true", this.p(2))); if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::MaxSpeed":
            case "TopDownMovementBehavior::Deceleration":
                let speedSetting: bool = JString.endsWith1(this.type, "::MaxSpeed"); if (JThrowable.pending !== null) return;
                let motionSetting: f64 = this.state!.topDown!.setting(layer, speedSetting, this.initialMotionSetting); if (JThrowable.pending !== null) return;
                this.state!.topDown!.configure(layer, speedSetting, this.adjusted_2(motionSetting, 2)); if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::SimulateLeftKey":
                this.state!.topDown!.control(layer, "Left"); if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::SimulateRightKey":
                this.state!.topDown!.control(layer, "Right"); if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::SimulateUpKey":
                this.state!.topDown!.control(layer, "Up"); if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::SimulateDownKey":
                this.state!.topDown!.control(layer, "Down"); if (JThrowable.pending !== null) return;
                break;
            case "TopDownMovementBehavior::SimulateControl":
                this.state!.topDown!.control(layer, this.s(2)); if (JThrowable.pending !== null) return;
                break;
            case "AdvancedJump::HorizontalDash::SimulateDashKey":
                if (this.state!.enabled(layer, this.p(1))) { if (JThrowable.pending !== null) return;
                    this.state!.platforms!.dash(layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "AdvancedJump::DiveDash::SimulateDiveKey":
                if (this.state!.enabled(layer, this.p(1))) { if (JThrowable.pending !== null) return;
                    this.state!.platforms!.dive(layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey":
                this.state!.hedgehog!.control(layer, "Left"); if (JThrowable.pending !== null) return;
                break;
            case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey":
                this.state!.hedgehog!.control(layer, "Right"); if (JThrowable.pending !== null) return;
                break;
            case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey":
            case "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey":
                this.state!.hedgehog!.control(layer, "Jump"); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateLeftKey":
                this.state!.platforms!.control(layer, "Left"); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateRightKey":
                this.state!.platforms!.control(layer, "Right"); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateUpKey":
                this.state!.platforms!.control(layer, "Up"); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateDownKey":
                this.state!.platforms!.control(layer, "Down"); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateLadderKey":
                this.state!.platforms!.control(layer, "Ladder"); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateJumpKey":
                this.state!.platforms!.control(layer, "Jump"); if (JThrowable.pending !== null) return;
                break;
            case "Tween::StopTween":
                this.state!.tweens!.stop(layer, this.s(2), JString.equals1("yes", this.p(3)) || JBoolean.parseBoolean(this.p(3))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::TweenBehavior::AddObjectVariableTween3":
                this.state!.tweens!.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state!.sceneTime(), JMath.toLong((1000.0 * this.n(6))), JString.equals1("yes", this.p(7)) || JBoolean.parseBoolean(this.p(7))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::TweenBehavior::AddObjectOpacityTween3":
                this.state!.tweens!.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state!.sceneTime(), JMath.toLong((1000.0 * this.n(6))), JString.equals1("yes", this.p(7)) || JBoolean.parseBoolean(this.p(7))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::TweenBehavior::AddObjectOpacityTween2":
            case "Tween::AddObjectOpacityTween":
                this.state!.tweens!.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state!.sceneTime(), JMath.toLong((this.n(5) * (<f64>(((JString.endsWith1(this.type, "Tween2") ? 1000 : 1)))))), JString.equals1("yes", this.p(6)) || JString.equals1("oui", this.p(6)) || JBoolean.parseBoolean(this.p(6))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::TweenBehavior::AddObjectScaleTween2":
            case "Tween::AddObjectScaleTween":
                this.state!.tweens!.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state!.sceneTime(), JMath.round(this.n(6) * (<f64>(((JString.endsWith1(this.type, "Tween2") ? 1000 : 1))))), JString.equals1("yes", this.p(7)) || JString.equals1("oui", this.p(7)) || JBoolean.parseBoolean(this.p(7))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::AddObjectAngleTween":
                this.state!.tweens!.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state!.sceneTime(), JMath.toLong(this.n(5)), JString.equals1("yes", this.p(6)) || JString.equals1("oui", this.p(6))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::TweenBehavior::AddObjectPositionTween2":
            case "Tween::AddObjectPositionTween":
                this.state!.tweens!.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state!.sceneTime(), JMath.toLong((this.n(6) * (<f64>(((JString.endsWith1(this.type, "Tween2") ? 1000 : 1)))))), JString.equals1("yes", this.p(7)) || JString.equals1("oui", this.p(7))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::TweenBehavior::AddObjectPositionXTween2":
            case "Tween::TweenBehavior::AddObjectPositionYTween2":
                this.state!.tweens!.start(layer, this.s(2), JString.endsWith1(this.type, "XTween2"), this.n(3), this.s(4), this.state!.sceneTime(), JMath.toLong((this.n(5) * 1000.0)), JString.equals1("yes", this.p(6)) || JString.equals1("oui", this.p(6)) || JBoolean.parseBoolean(this.p(6))); if (JThrowable.pending !== null) return;
                break;
            case "Tween::AddObjectPositionXTween":
            case "Tween::AddObjectPositionYTween":
                this.state!.tweens!.start(layer, this.s(2), JString.endsWith1(this.type, "XTween"), this.n(3), this.s(4), this.state!.sceneTime(), JMath.toLong(this.n(5)), JString.equals1("yes", this.p(6)) || JString.equals1("oui", this.p(6))); if (JThrowable.pending !== null) return;
                break;
            case "SetCenter":
            case "SetCenterX":
            case "SetCenterY":
                let x: i32 = (JString.equals1(this.type, "SetCenterY") ? layer!.getXP() : this.centerPosition(layer!.getXP(), layer!.gdObject!.width, 1)); if (JThrowable.pending !== null) return;
                let y: i32 = (JString.equals1(this.type, "SetCenterX") ? layer!.getYP() : this.centerPosition(layer!.getYP(), layer!.gdObject!.height, (JString.equals1(this.type, "SetCenter") ? 3 : 1))); if (JThrowable.pending !== null) return;
                layer!.setPosition(x, y, layer!.getZP()); if (JThrowable.pending !== null) return;
                layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::MaxSpeed":
                this.state!.platforms!.setMaximumSpeed(layer, this.speedValue(this.state!.platforms!.maximumSpeed(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "SpineObject::SpineObject::SetAnimation":
                let duration: f32 = (<f32>(this.adjusted_2(layer!.gdObject!.animationMixingDuration, 1))); if (JThrowable.pending !== null) return;
                if (JFloat.isFinite(duration)) { if (JThrowable.pending !== null) return;
                    { const jo = layer!.gdObject; const jt = JMath.max((<f32>0.0), duration); if (JThrowable.pending !== null) return; jo!.animationMixingDuration = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "ChangeAnimationSpeedScale":
            case "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
                { const jo = layer!.gdObject; const jt = (<f32>(this.speedValue(layer!.gdObject!.timeScale, (JString.equals1("ChangeAnimationSpeedScale", this.type) ? 1 : 2)))); if (JThrowable.pending !== null) return; jo!.timeScale = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "Show":
            case "Hide":
                layer!.setVisible(JString.equals1(this.type, "Show")); if (JThrowable.pending !== null) return;
                break;
            case "PauseAnimation":
            case "AnimatableCapability::AnimatableBehavior::PauseAnimation":
                layer!.pauseAnimation(); if (JThrowable.pending !== null) return;
                break;
            case "PlayAnimation":
            case "AnimatableCapability::AnimatableBehavior::PlayAnimation":
                layer!.animationPaused = false;
                break;
            case "ChangeSprite":
                layer!.changeFrame(JMath.toInt(this.n(2))); if (JThrowable.pending !== null) return;
                break;
            case "ChangeAnimation":
            case "AnimatableCapability::AnimatableBehavior::SetIndex":
                let animationOperand: i32 = (JString.equals1("ChangeAnimation", this.type) ? 2 : 3); if (JThrowable.pending !== null) return;
                if (JString.equals1("=", this.p(animationOperand - 1)) && JString.startsWith1(jsnp(this.p(animationOperand)), "\"")) { if (JThrowable.pending !== null) return;
                    if (layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimation(this.s(animationOperand)))) { if (JThrowable.pending !== null) return;
                        layer!.resetAnimation(); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                let oldAnimation: i32 = layer!.gdObject!.animation;
                let change: i32 = JMath.toInt(this.n(animationOperand)); if (JThrowable.pending !== null) return;
                let nextAnimation: i32 = 0;
                { const jsel = this.p(animationOperand - 1); if (JThrowable.pending !== null) return; switch (jsel) {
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
                        { const jt = jidiv(<i32>(oldAnimation), <i32>(change)); if (JThrowable.pending !== null) return; nextAnimation = jt; }; if (JThrowable.pending !== null) return;
                        break;
                    default:
                        nextAnimation = change;
                } } if (JThrowable.pending !== null) return;
                if (layer!.gdObject!.setAnimationByIndex(nextAnimation)) { if (JThrowable.pending !== null) return;
                    layer!.resetAnimation(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "AnimatableCapability::AnimatableBehavior::SetName":
            case "SetAnimationName":
                let nameIndex: i32 = (JString.equals1(this.type, "SetAnimationName") ? 1 : 3); if (JThrowable.pending !== null) return;
                if (layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimation(this.s(nameIndex)))) { if (JThrowable.pending !== null) return;
                    layer!.resetAnimation(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "TextContainerCapability::TextContainerBehavior::SetValue":
                layer!.setText_1_String(this.s(3)); if (JThrowable.pending !== null) return;
                break;
            case "TextInput::TextInputObject::Focus":
                jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).focus(layer); if (JThrowable.pending !== null) return;
                break;
            case "TextInput::TextInputObject::SetText":
            case "TextObject::String":
                layer!.setText_1_String((JString.equals1("+", this.p(1)) ? jstr(layer!.Text()) + jstr(this.s(2)) : this.s(2))); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::JumpSpeed":
                this.state!.platforms!.jumpSpeed_2(layer, this.adjusted_2(this.state!.platforms!.jumpSpeed_1(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::Gravity":
                this.state!.platforms!.gravity_2(layer, this.adjusted_2(this.state!.platforms!.gravity_1(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::MaxFallingSpeed":
                this.state!.platforms!.maxFall_2(layer, this.adjusted_2(this.state!.platforms!.maxFall_1(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::JumpSustainTime":
                this.state!.platforms!.sustain_2(layer, this.adjusted_2(this.state!.platforms!.sustain_1(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight":
                this.state!.platforms!.jumpHeight(layer, this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "PlatformerTrajectory::PlatformerEvaluator::DrawJump":
                {
                    let jumpPainters: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                    this.collect(this.p(2), jumpPainters); if (JThrowable.pending !== null) return;
                    const jiterable_97 = jumpPainters;
                    const jiterator_97 = jiterable_97!.iterator()!;
                    while (jiterator_97.hasNext()) {
                        let jumpPainter: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_97.next());
                        if ((jumpPainter!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                            this.state!.platforms!.drawJump(layer, changetype<GDPrimitiveDrawing | null>(jumpPainter!.primitiveDrawing)); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "PrimitiveDrawing::Drawer::ClearShapes":
                if ((layer!.primitiveDrawing instanceof GDPrimitiveDrawing)) {
                    (changetype<GDPrimitiveDrawing | null>(layer!.primitiveDrawing))!.clearShapes(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SetCanJump":
                this.state!.platforms!.allowJump(layer); if (JThrowable.pending !== null) return;
                break;
            case "PlatformBehavior::SimulateControl":
                this.state!.platforms!.control(layer, this.s(2)); if (JThrowable.pending !== null) return;
                break;
            case "ChangeLayer":
                {
                    let destination: string | null = this.s(1); if (JThrowable.pending !== null) return;
                    let anyType: GDObject | null = layer!.gdObject;
                    if (JString.equals1(destination, anyType!.gdLayerName)) { if (JThrowable.pending !== null) return;
                        break;
                    } if (JThrowable.pending !== null) return;
                    let offset: i32 = this.state!.layerDepthOffset(destination); if (JThrowable.pending !== null) return;
                    anyType!.gdLayerName = destination;
                    if (offset > 200 || anyType!.placementDepthBase > 200) {
                        let logical: i32 = anyType!.zOrder - anyType!.placementDepthBase;
                        anyType!.placementDepthBase = offset;
                        anyType!.zOrder = logical + offset;
                        if (layer!.getZP() != anyType!.zOrder) { if (JThrowable.pending !== null) return;
                            layer!.setPosition(layer!.getXP(), layer!.getYP(), anyType!.zOrder); if (JThrowable.pending !== null) return;
                            this.state!.updateDepth(layer); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "SetXY":
            case "MettreXY":
                if (JString.equals1("+", this.p(1)) && JString.equals1("+", this.p(3))) { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.moveBy(layer, this.n(2), this.n(4), this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                let nextX: i32 = JMath.toInt((this.n(2) * (<f64>(((JString.equals1("*", this.p(1)) ? layer!.gdObject!.X() : 1)))))); if (JThrowable.pending !== null) return;
                let nextY: i32 = JMath.toInt((this.n(4) * (<f64>(((JString.equals1("*", this.p(3)) ? layer!.gdObject!.Y() : 1)))))); if (JThrowable.pending !== null) return;
                layer!.gdObject!.setX_1_int(nextX); if (JThrowable.pending !== null) return;
                layer!.gdObject!.setY_1_int(nextY); if (JThrowable.pending !== null) return;
                layer!.updatePosition(); if (JThrowable.pending !== null) return;
                break;
            case "SetX":
            case "SetY":
            case "MettreX":
            case "MettreY":
                let horizontal: bool = JString.equals1(this.type, "MettreX") || JString.equals1(this.type, "SetX"); if (JThrowable.pending !== null) return;
                let current: i32 = (horizontal ? layer!.gdObject!.X() : layer!.gdObject!.Y()); if (JThrowable.pending !== null) return;
                let operand: f64 = this.n(2); if (JThrowable.pending !== null) return;
                let result: i32 = 0;
                { const jsel = this.p(1); if (JThrowable.pending !== null) return; switch (jsel) {
                    case "=":
                    case "":
                        result = JMath.toInt(operand);
                        break;
                    case "+":
                        result = JMath.toInt(((<f64>(current)) + operand));
                        break;
                    case "-":
                        result = JMath.toInt(((<f64>(current)) - operand));
                        break;
                    case "*":
                        result = JMath.toInt(((<f64>(current)) * operand));
                        break;
                    case "/":
                        if (operand == 0.0) {
                            return;
                        }
                        { const jt = JMath.toInt(((<f64>(current)) / operand)); if (JThrowable.pending !== null) return; result = jt; }; if (JThrowable.pending !== null) return;
                        break;
                    default:
                        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(this.p(1))); return; }
                } } if (JThrowable.pending !== null) return;
                if (horizontal) {
                    layer!.gdObject!.setX_1_int(result); if (JThrowable.pending !== null) return;
                } else {
                    layer!.gdObject!.setY_1_int(result); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                layer!.updatePosition(); if (JThrowable.pending !== null) return;
                break;
            case "VideoAction::Play":
                layer!.gdObject!.video!.play(); if (JThrowable.pending !== null) return;
                break;
            case "VideoAction::Pause":
                layer!.gdObject!.video!.pause(); if (JThrowable.pending !== null) return;
                break;
            case "VideoAction::Mute":
                layer!.gdObject!.video!.mute(JString.equalsIgnoreCase1("yes", this.p(1)) || JString.equalsIgnoreCase1("true", this.p(1))); if (JThrowable.pending !== null) return;
                break;
            case "VideoAction::Loop":
                layer!.gdObject!.video!.loop(JString.equalsIgnoreCase1("yes", this.p(1)) || JString.equalsIgnoreCase1("true", this.p(1))); if (JThrowable.pending !== null) return;
                break;
            case "VideoAction::SetVolume":
                layer!.gdObject!.video!.volume_1(this.adjusted_2(layer!.gdObject!.video!.volume_0(), 1)); if (JThrowable.pending !== null) return;
                break;
            case "VideoAction::SetTime":
                layer!.gdObject!.video!.seek(this.adjusted_2(layer!.gdObject!.video!.time(), 1)); if (JThrowable.pending !== null) return;
                break;
            case "ModVarObjet":
            case "SetNumberObjectVariable":
                let field: string | null = (JString.contains1(jsnp(this.p(1)), "[") ? this.structurePath(this.p(1)) : this.p(1)); if (JThrowable.pending !== null) return;
                let number: f64 = this.n(3); if (JThrowable.pending !== null) return;
                let priorNumber: f64 = (JString.equals1("=", this.p(2)) || !this.variables!.has(layer!.gdObject, field) ? 0 : jnp((changetype<JNumber | null>(this.variables!.get(layer!.gdObject, field)))).doubleValue()); if (JThrowable.pending !== null) return;
                let updated: f64 = 0.0;
                { const jsel = this.p(2); if (JThrowable.pending !== null) return; switch (jsel) {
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
                        { const jt = priorNumber / number; if (JThrowable.pending !== null) return; updated = jt; }; if (JThrowable.pending !== null) return;
                        break;
                    default:
                        updated = number;
                } } if (JThrowable.pending !== null) return;
                this.variables!.set(layer!.gdObject, field, jbox(updated)); if (JThrowable.pending !== null) return;
                break;
            case "Bounce::Bounce::BounceOff":
            case "Bounce::Bounce::BounceOffHorizontally":
            case "Bounce::Bounce::BounceOffVertically":
                this.bounce(layer); if (JThrowable.pending !== null) return;
                break;
            case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue":
                jnp<GDViewControl | null>(layer!.control()).setMaximum(this.adjusted_2(jnp<GDViewControl | null>(layer!.control()).maximum(), 1)); if (JThrowable.pending !== null) return;
                break;
            case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
                if (layer!.viewControl!.isMeter()) { if (JThrowable.pending !== null) return;
                    jnp<GDViewControl | null>(layer!.control()).setValue(this.adjusted_2(jnp<GDViewControl | null>(layer!.control()).value(), 1)); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                layer!.setBarValue(this.adjusted_2(layer!.barValue(), 1)); if (JThrowable.pending !== null) return;
                break;
            case "ResourceBar::ResourceBar::SetValue":
                layer!.setBarValue(this.adjusted_2(layer!.barValue(), 1)); if (JThrowable.pending !== null) return;
                break;
            case "AbilityBar::AbilityBar::AddAbility":
                layer!.abilities!.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), JMath.toInt(this.n(6))); if (JThrowable.pending !== null) return;
                break;
            case "AbilityBar::AbilityBar::SetLocked":
                layer!.abilities!.lock(this.s(1), JString.equals1("yes", this.p(2)) || JString.equals1("oui", this.p(2)) || JBoolean.parseBoolean(this.p(2))); if (JThrowable.pending !== null) return;
                break;
            case "AbilityBar::AbilityBar::SetHighlighted":
                layer!.abilities!.highlight(this.s(1), JString.equals1("yes", this.p(2)) || JString.equals1("oui", this.p(2)) || JBoolean.parseBoolean(this.p(2))); if (JThrowable.pending !== null) return;
                break;
            case "AbilityBar::AbilityBar::ResetAllCooldowns":
                layer!.abilities!.reset(); if (JThrowable.pending !== null) return;
                break;
            case "ScoreCounter::ScoreCounter::SetScore":
                layer!.setScore(this.adjusted_2(layer!.score(), 1)); if (JThrowable.pending !== null) return;
                break;
            case "PanelSpriteButton::PanelSpriteButton::SetLabelText":
                if (layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimation(this.s(1)))) { if (JThrowable.pending !== null) return;
                    layer!.resetAnimation(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "TextObject::Text::SetFontSize":
                { const jt = this.adjusted_2(jnp<GDRichText | null>(layer!.textStyle()).fontPixels, 1); if (JThrowable.pending !== null) return; jnp<GDRichText | null>(layer!.textStyle()).fontPixels = jt; }; if (JThrowable.pending !== null) return;
                jnp<GDRichText | null>(layer!.textStyle()).refreshDimensions(); if (JThrowable.pending !== null) return;
                break;
            case "TextObject::Scale":
                { const jt = JMath.abs(this.adjusted_2(jnp<GDRichText | null>(layer!.textStyle()).fontScale, 1)); if (JThrowable.pending !== null) return; jnp<GDRichText | null>(layer!.textStyle()).fontScale = jt; }; if (JThrowable.pending !== null) return;
                jnp<GDRichText | null>(layer!.textStyle()).refreshDimensions(); if (JThrowable.pending !== null) return;
                break;
            case "TextObject::WrappingWidth":
                { const jt = this.adjusted_2(jnp<GDRichText | null>(layer!.textStyle()).naturalWrap, 1); if (JThrowable.pending !== null) return; jnp<GDRichText | null>(layer!.textStyle()).naturalWrap = jt; }; if (JThrowable.pending !== null) return;
                jnp<GDRichText | null>(layer!.textStyle()).refreshDimensions(); if (JThrowable.pending !== null) return;
                break;
            case "BBText::SetWrappingWidth":
                { const jt = JMath.max(0, JMath.toInt(this.adjusted_2(jnp<GDRichText | null>(layer!.textStyle()).wrap, 1))); if (JThrowable.pending !== null) return; jnp<GDRichText | null>(layer!.textStyle()).wrap = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "BBText::SetColor":
                { const jt = GDRichText.rgb(this.s(1)); if (JThrowable.pending !== null) return; jnp<GDRichText | null>(layer!.textStyle()).color = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX":
            case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY":
            case "OrbitingObjects::OrbitingObjectEmitter::SetQuantity":
            case "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed":
            case "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed":
            case "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects":
                this.orbit(layer); if (JThrowable.pending !== null) return;
                break;
            case "ScalableCapability::ScalableBehavior::SetY":
            case "ChangeScaleHeight":
                { const jo = layer!.gdObject; const jt = (<f32>(JMath.max(0, this.adjusted_2(layer!.gdObject!.scaleY, (JString.equals1(this.type, "ChangeScaleHeight") ? 1 : 2))))); if (JThrowable.pending !== null) return; jo!.scaleY = jt; }; if (JThrowable.pending !== null) return;
                layer!.setScalable(); if (JThrowable.pending !== null) return;
                layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                layer!.updateSize(); if (JThrowable.pending !== null) return;
                break;
            case "ScalableCapability::ScalableBehavior::SetX":
            case "ChangeScaleWidth":
                layer!.setScaleWidth((<f32>(JMath.max(0, this.adjusted_2(layer!.gdObject!.scaleX, (JString.equals1(this.type, "ChangeScaleWidth") ? 1 : 2)))))); if (JThrowable.pending !== null) return;
                break;
            case "ChangeScale":
                let scaleValue: f32 = (<f32>(this.n(2))); if (JThrowable.pending !== null) return;
                layer!.gdObject!.scaleX = scaleValue;
                layer!.gdObject!.scaleY = scaleValue;
                layer!.updateSize(); if (JThrowable.pending !== null) return;
                break;
            case "LevelSelector::LevelSelector::SetUnlockedLevelCount":
                { const jo = layer!.selector; const jt = JMath.toInt(this.adjusted_2(layer!.selector!.unlocked, 1)); if (JThrowable.pending !== null) return; jo!.unlocked = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "LevelSelector::LevelSelector::SetStarsFromArray":
                let starPath: string | null = this.structurePath(this.p(1)); if (JThrowable.pending !== null) return;
                let stars: Object | null = this.variables!.get(this.owner(starPath), starPath); if (JThrowable.pending !== null) return;
                if ((stars != null /* Java instanceof an array type */)) {
                    layer!.selector!.setStars(changetype<StaticArray<Object | null> | null>(stars)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "LevelSelector::LevelSelector::GoToPageOfLevel":
                layer!.selector!.goToLevel(JMath.toInt(this.n(1))); if (JThrowable.pending !== null) return;
                break;
            case "SetZOrder":
            case "ChangePlan":
                let operandZ: f64 = this.n(2); if (JThrowable.pending !== null) return;
                { const jo = layer!.gdObject; const jt = JMath.toInt(((JString.equals1("+", this.p(1)) ? (<f64>(layer!.gdObject!.zOrder)) + operandZ : (JString.equals1("-", this.p(1)) ? (<f64>(layer!.gdObject!.zOrder)) - operandZ : operandZ)))); if (JThrowable.pending !== null) return; jo!.zOrder = jt; }; if (JThrowable.pending !== null) return;
                if (JString.equals1("=", this.p(1))) { if (JThrowable.pending !== null) return;
                    layer!.gdObject!.zOrder += layer!.gdObject!.placementDepthBase;
                } if (JThrowable.pending !== null) return;
                if (layer!.getZP() != layer!.gdObject!.zOrder) { if (JThrowable.pending !== null) return;
                    layer!.moveDXYZ(0, 0, layer!.gdObject!.zOrder - layer!.getZP()); if (JThrowable.pending !== null) return;
                    this.state!.updateDepth(layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Health::Health::Hit":
                let hitArgs: StaticArray<Object | null> | null = StaticArray.fromArray<Object | null>([this.healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4)]); if (JThrowable.pending !== null) return;
                jnp(this.behaviorExpressions!.get(this.type)).processExtensionParams(hitArgs, new StaticArray<i32>(6), new StaticArray<i64>(6), new StaticArray<f32>(6)); if (JThrowable.pending !== null) return;
                break;
            case "Health::Health::SetHealth":
                let healthArgs: StaticArray<Object | null> | null = StaticArray.fromArray<Object | null>(["", layer, this.p(1), this.n(2)]); if (JThrowable.pending !== null) return;
                jnp(this.behaviorExpressions!.get(this.type)).processExtensionParams(healthArgs, new StaticArray<i32>(4), new StaticArray<i64>(4), new StaticArray<f32>(4)); if (JThrowable.pending !== null) return;
                break;
            case "Turret::Turret::MoveClockwise":
                jnp(layer!.gdObject!.turret(this.p(1))).moveClockwise(); if (JThrowable.pending !== null) return;
                break;
            case "Turret::Turret::MoveCounterClockwise":
                jnp(layer!.gdObject!.turret(this.p(1))).moveCounterClockwise(); if (JThrowable.pending !== null) return;
                break;
            case "Turret::Turret::MoveToward":
                jnp(layer!.gdObject!.turret(this.p(1))).moveToward(layer!.gdObject, this.n(2), this.n(3), this.n(4)); if (JThrowable.pending !== null) return;
                break;
            case "Turret::Turret::SetAimingAngleToward":
                jnp(layer!.gdObject!.turret(this.p(1))).aimToward(layer, this.n(2), this.n(3)); if (JThrowable.pending !== null) return;
                break;
            case "Turret::Turret::SetAimingAngle":
                jnp(layer!.gdObject!.turret(this.p(1))).aim(layer, this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "PutAroundObject":
                {
                    let centers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                    this.collect(this.p(1), centers); if (JThrowable.pending !== null) return;
                    if (centers!.isEmpty()) { if (JThrowable.pending !== null) return;
                        break;
                    } if (JThrowable.pending !== null) return;
                    let pivot: GDObject | null = jnp(this.sourceLayer(centers)).gdObject; if (JThrowable.pending !== null) return;
                    let radius: f64 = this.n(2); if (JThrowable.pending !== null) return;
                    let bearing: f64 = JMath.toRadians(this.n(3)); if (JThrowable.pending !== null) return;
                    layer!.setPosition((<i32>(JMath.round((<f64>((<f64>(pivot!.CenterX())))) + radius * JMath.cos(bearing)))) - layer!.gdObject!.width / 2, (<i32>(JMath.round((<f64>((<f64>(pivot!.CenterY())))) + radius * JMath.sin(bearing)))) - layer!.gdObject!.height / 2, layer!.getZP()); if (JThrowable.pending !== null) return;
                    layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "PutAroundPosition":
                {
                    let radius: f64 = this.n(3); if (JThrowable.pending !== null) return;
                    let bearing: f64 = JMath.toRadians(this.n(4)); if (JThrowable.pending !== null) return;
                    layer!.setPosition((<i32>(JMath.round(this.n(1) + radius * JMath.cos(bearing)))) - layer!.gdObject!.width / 2, (<i32>(JMath.round(this.n(2) + radius * JMath.sin(bearing)))) - layer!.gdObject!.height / 2, layer!.getZP()); if (JThrowable.pending !== null) return;
                    layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "MagneticEffect::MagneticEffect::StopAttraction":
                this.state!.attracted!.remove(layer); if (JThrowable.pending !== null) return;
                break;
            case "MagneticEffect::MagneticEffect::Attraction":
                let magnets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                this.collect(this.p(2), magnets); if (JThrowable.pending !== null) return;
                if (magnets!.isEmpty()) { if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                let magnet: GDGameLayer | null = this.sourceLayer(magnets); if (JThrowable.pending !== null) return;
                let magneticX: f64 = (<f64>(magnet!.gdObject!.CenterX() - layer!.gdObject!.CenterX())); if (JThrowable.pending !== null) return;
                let magneticY: f64 = (<f64>(magnet!.gdObject!.CenterY() - layer!.gdObject!.CenterY())); if (JThrowable.pending !== null) return;
                let separation: f64 = JMath.hypot(magneticX, magneticY); if (JThrowable.pending !== null) return;
                if (separation < this.n(3)) { if (JThrowable.pending !== null) return;
                    this.state!.attracted!.put(layer, true); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (this.state!.attracted!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                    if (separation == 0.0 || GDInstruction.intersects(layer, magnet)) { if (JThrowable.pending !== null) return;
                        this.state!.eventForces!.stop(layer); if (JThrowable.pending !== null) return;
                    } else { if (JThrowable.pending !== null) return;
                        let speed: f64 = this.n(4); if (JThrowable.pending !== null) return;
                        if (JDouble.isFinite(speed)) { if (JThrowable.pending !== null) return;
                            this.state!.eventForces!.impulse(layer, JMath.toDegrees(JMath.atan2(magneticY, magneticX)), speed, this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    if (!JString.equals1("yes", this.p(5)) && !JBoolean.parseBoolean(this.p(5)) && separation >= this.n(3)) { if (JThrowable.pending !== null) return;
                        this.state!.attracted!.remove(layer); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "RectangleMovement::RectangleMovement::ToogleClockwise":
                layer!.rectanglePath!.toggle(); if (JThrowable.pending !== null) return;
                break;
            case "RectangleMovement::RectangleMovement::TeleportToCorner":
                layer!.rectanglePath!.corner(this.s(2)); if (JThrowable.pending !== null) return;
                break;
            case "RectangleMovement::RectangleMovement::SetLeft":
            case "RectangleMovement::RectangleMovement::SetRight":
            case "RectangleMovement::RectangleMovement::SetTop":
            case "RectangleMovement::RectangleMovement::SetBottom":
            case "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration":
            case "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration":
                layer!.rectanglePath!.set(JString.substring1(this.type, JString.lastIndexOf1(this.type, (<u16>0x3A)) + 1), this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "CurvedMovement::SpeedPathMovement::SetPath":
                this.state!.curves!.assign(layer, this.s(2), JString.equals1("yes", this.p(4)) || JString.equals1("true", this.p(4))); if (JThrowable.pending !== null) return;
                break;
            case "CurvedMovement::SpeedPathMovement::SetPositionOnPath":
                this.state!.curves!.position(layer, this.n(3)); if (JThrowable.pending !== null) return;
                break;
            case "CurvedMovement::SpeedPathMovement::AccelarateAt":
                this.state!.curves!.accelerate(layer, this.n(2), this.n(3)); if (JThrowable.pending !== null) return;
                break;
            case "TourneVers":
            case "AddForceTowardObject":
            case "AddForceVers":
                let destinations: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                this.collect(this.p(1), destinations); if (JThrowable.pending !== null) return;
                if (destinations!.isEmpty()) { if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                let target: GDObject | null = jnp(destinations!.get(0)).gdObject; if (JThrowable.pending !== null) return;
                let heading: f64 = JMath.toDegrees(JMath.atan2(target!.CenterY() - layer!.gdObject!.CenterY(), target!.CenterX() - layer!.gdObject!.CenterX())); if (JThrowable.pending !== null) return;
                if (JString.equals1("TourneVers", this.type)) { if (JThrowable.pending !== null) return;
                    if (target!.CenterX() != layer!.gdObject!.CenterX() || target!.CenterY() != layer!.gdObject!.CenterY()) { if (JThrowable.pending !== null) return;
                        layer!.gdObject!.setAngle_2((<i16>(JMath.round(heading))), layer); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
                if (this.n(3) == 0.0) { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.impulse(layer, heading, this.n(2), this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(this.type, "AddForceTowardObject") && JString.equals1("1", this.p(3))) { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.add(layer, heading, this.n(2)); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    layer!.AddForceUsingPolarCoordinates_3_doubledoubledouble(heading, this.n(2), this.n(3)); if (JThrowable.pending !== null) return;
                } } if (JThrowable.pending !== null) return;
                break;
            case "AddForceAL":
                if ((this.accumulatedForce || this.createdOrbitTarget || JString.contains1(jsnp(this.p(2)), ".Value(")) && this.n(3) != 0.0) { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.add(layer, this.n(1), this.n(2)); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (this.n(3) == 0.0 && !JString.contains1(jsnp(this.p(1)), "LinearVelocityAngle(")) { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.impulse(layer, this.n(1), this.n(2), this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    layer!.AddForceUsingPolarCoordinates_3_doubledoubledouble((JString.contains1(jsnp(this.p(1)), "LinearVelocityAngle(") ? layer!.linearVelocityAngle() : this.n(1)), this.n(2), this.n(3)); if (JThrowable.pending !== null) return;
                } } if (JThrowable.pending !== null) return;
                break;
            case "AddForceXY":
                let forceX: f64 = this.n(1); if (JThrowable.pending !== null) return;
                let forceY: f64 = this.n(2); if (JThrowable.pending !== null) return;
                if (JString.equals1("1", this.p(3))) { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.setVelocity(layer, forceX, forceY); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    this.state!.eventForces!.impulseXY_5(layer, forceX, forceY, this.util!.globalsGameTickTimeDelayHelper!.timeDelta, this.state!.frameIndex()); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Delete":
                if (this.unlinkOnDelete) {
                    GDInstruction.unlinkAll(layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.state!.forgetStroke(layer); if (JThrowable.pending !== null) return;
                this.state!.flock!.remove(layer); if (JThrowable.pending !== null) return;
                layer!.setDestroyed(true); if (JThrowable.pending !== null) return;
                break;
            case "PauseObjectTimer":
            case "UnPauseObjectTimer":
                this.state!.pauseObjectTimer(layer, this.s(1), JString.equals1("PauseObjectTimer", this.type)); if (JThrowable.pending !== null) return;
                break;
            case "RemoveObjectTimer":
                this.state!.removeObjectTimer(layer, this.s(1)); if (JThrowable.pending !== null) return;
                break;
            case "ResetObjectTimer":
                this.state!.resetObjectTimer(layer, this.s(1)); if (JThrowable.pending !== null) return;
                break;
            case "DrawPathfinding::DrawPathfinding::DrawPathfinding":
                layer!.pathOverlay = this.state!.paths;
                break;
            case "PathfindingBehavior::MaxSpeed":
                this.state!.paths!.setSpeedLimit(layer, this.adjusted_2(this.state!.paths!.limit(layer), 2)); if (JThrowable.pending !== null) return;
                break;
            case "CharacterMovement::ChooseAnimationDirection":
                let walking: bool = this.state!.topDown!.moving(layer); if (JThrowable.pending !== null) return;
                let navigating: bool = this.state!.enabled(layer, this.p(2)) && this.state!.navigation!.distanceSquared(layer) > 9; if (JThrowable.pending !== null) return;
                this.state!.enableBehavior(layer, this.p(4), walking); if (JThrowable.pending !== null) return;
                this.state!.enableBehavior(layer, this.p(5), navigating); if (JThrowable.pending !== null) return;
                if (!walking && !navigating && layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimation("Idle"))) { if (JThrowable.pending !== null) return;
                    layer!.resetAnimation(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "NavMeshPathfinding::MoveTo":
                if (this.state!.enabled(layer, this.p(1))) { if (JThrowable.pending !== null) return;
                    this.state!.navigation!.destination(layer, (<i32>(JMath.round(this.n(2)))), (<i32>(JMath.round(this.n(3))))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "PathfindingBehavior::SetDestination":
                this.state!.paths!.destination(layer, JMath.toInt(this.n(3)), JMath.toInt(this.n(4))); if (JThrowable.pending !== null) return;
                break;
            case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
                if (!this.creationBindings!.isEmpty()) { if (JThrowable.pending !== null) return;
                    this.state!.activateJoystick(layer, this.creationBindings!.get(0)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "RotateTowardAngle":
                let fromAngle: f64 = (<f64>(layer!.gdObject!.Angle_0())); if (JThrowable.pending !== null) return;
                let angleDistance: f64 = JMath.IEEEremainder(this.n(1) - fromAngle, 360); if (JThrowable.pending !== null) return;
                let turnLimit: f64 = (this.n(2) == 0.0 ? 180 : JMath.abs(this.n(2)) * this.util!.TimeDelta()); if (JThrowable.pending !== null) return;
                layer!.gdObject!.setAngle_2((<i16>(JMath.round(fromAngle + JMath.max(-turnLimit, JMath.min(turnLimit, angleDistance))))), layer); if (JThrowable.pending !== null) return;
                break;
            case "TiledUnitsBar::TiledUnitsBar::SetValue":
                layer!.setUnits(this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "TiledSpriteObject::XOffset":
                { const jo = layer; const jt = this.adjusted_2(layer!.textureOffsetX, 1); if (JThrowable.pending !== null) return; jo!.textureOffsetX = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "TiledSpriteObject::YOffset":
                { const jo = layer; const jt = this.adjusted_2(layer!.textureOffsetY, 1); if (JThrowable.pending !== null) return; jo!.textureOffsetY = jt; }; if (JThrowable.pending !== null) return;
                break;
            case "SeparateFromObjects":
                let barriers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                this.collect(this.p(1), barriers); if (JThrowable.pending !== null) return;
                const jiterable_98 = barriers;
                const jiterator_98 = jiterable_98!.iterator()!;
                while (jiterator_98.hasNext()) {
                    let barrier: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_98.next());
                    if (barrier != layer && !barrier!.isDestroyed()) { if (JThrowable.pending !== null) return;
                        if (this.state!.navigation!.containsObstacle(barrier)) { if (JThrowable.pending !== null) return;
                            this.state!.topDown!.useNavigationCollision(layer); if (JThrowable.pending !== null) return;
                        } else { if (JThrowable.pending !== null) return;
                            this.state!.topDown!.separate(layer, barrier); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "AddForceTowardPosition":
                let aimX: f64 = this.n(1) - (<f64>((<f64>(layer!.gdObject!.CenterX())))); if (JThrowable.pending !== null) return;
                let aimY: f64 = this.n(2) - (<f64>((<f64>(layer!.gdObject!.CenterY())))); if (JThrowable.pending !== null) return;
                if (aimX != 0.0 || aimY != 0.0) {
                    let targetHeading: f64 = JMath.toDegrees(JMath.atan2(aimY, aimX)); if (JThrowable.pending !== null) return;
                    if (JString.equals1("1", this.p(4))) { if (JThrowable.pending !== null) return;
                        this.state!.eventForces!.add(layer, targetHeading, this.n(3)); if (JThrowable.pending !== null) return;
                    } else { if (JThrowable.pending !== null) return;
                        this.state!.eventForces!.impulse(layer, targetHeading, this.n(3), this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "TourneVersPos":
            case "RotateTowardPosition":
                let dx: f64 = this.n(1) - (<f64>((<f64>(layer!.gdObject!.X())))) - (<f64>(layer!.gdObject!.width)) * 0.5; if (JThrowable.pending !== null) return;
                let dy: f64 = this.n(2) - (<f64>((<f64>(layer!.gdObject!.Y())))) - (<f64>(layer!.gdObject!.height)) * 0.5; if (JThrowable.pending !== null) return;
                if (dx != 0.0 || dy != 0.0) {
                    let destination: f64 = JMath.toDegrees(JMath.atan2(dy, dx)); if (JThrowable.pending !== null) return;
                    let speed: f64 = JMath.abs(this.n(3)); if (JThrowable.pending !== null) return;
                    let limit: f64 = (speed == 0.0 ? 180 : speed * this.util!.TimeDelta()); if (JThrowable.pending !== null) return;
                    let rotation: f64 = JMath.IEEEremainder(destination - layer!.gdObject!.Angle_0(), 360); if (JThrowable.pending !== null) return;
                    let angle: f64 = (<f64>((<f64>(layer!.gdObject!.Angle_0())))) + JMath.max(-limit, JMath.min(limit, rotation)); if (JThrowable.pending !== null) return;
                    layer!.gdObject!.setAngle_2((<i16>(JMath.round(angle))), layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked":
                let setting: string | null = (this.parameters!.length > 2 && !JString.isEmpty0(jsnp(this.p(2))) ? this.p(2) : this.p(1)); if (JThrowable.pending !== null) return;
                this.state!.setSwitch(layer, JString.equalsIgnoreCase1("yes", setting) || JBoolean.parseBoolean(setting)); if (JThrowable.pending !== null) return;
                break;
            case "DraggablePhysics::DraggablePhysics::SetMouseButton":
                jnp(this.state!.physics()).dragButton(layer, this.s(3)); if (JThrowable.pending !== null) return;
                break;
            case "DraggablePhysics::DraggablePhysics::ReleaseDrag":
                jnp(this.state!.physics()).release(layer); if (JThrowable.pending !== null) return;
                break;
            case "DraggablePhysics::DraggablePhysics::SetMaxForce":
            case "DraggablePhysics::DraggablePhysics::SetFrequency":
            case "DraggablePhysics::DraggablePhysics::SetDamping":
                jnp(this.state!.physics()).dragSetting(layer, JString.substring1(this.type, JString.lastIndexOf1(this.type, "::") + 2), this.n(3)); if (JThrowable.pending !== null) return;
                break;
            case "FaceForward::FaceForward::SetRotationSpeed":
                this.variables!.set(layer!.gdObject, jstr(jstr("__behavior.") + jstr(this.p(1))) + jstr(".RotationSpeed"), jbox(this.n(2))); if (JThrowable.pending !== null) return;
                break;
            case "PanelSpriteSlider::PanelSpriteSlider::SetValue":
                this.state!.panelControls!.set(layer, this.n(2)); if (JThrowable.pending !== null) return;
                break;
            case "PanelSpriteSlider::PanelSpriteSlider::Activate":
                this.state!.enableBehavior(layer, "PanelSpriteSlider", JString.equals1("yes", this.p(1)) || JString.equals1("oui", this.p(1)) || JBoolean.parseBoolean(this.p(1))); if (JThrowable.pending !== null) return;
                break;
            case "Checkbox::Checkbox::SetChecked":
                jnp<GDViewControl | null>(layer!.control()).setChecked(this.copySetting(2)); if (JThrowable.pending !== null) return;
                break;
            case "DraggableSliderControl::DraggableSliderControl::SetValue":
                let inputValue: f64 = JMath.min(this.n(2), this.state!.sliderMaximum!.getOrDefault(layer, JDouble.MAX_VALUE)); if (JThrowable.pending !== null) return;
                this.state!.sliderValues!.put(layer, inputValue); if (JThrowable.pending !== null) return;
                if (this.state!.hasViewControl(layer)) { if (JThrowable.pending !== null) return;
                    jnp<GDViewControl | null>(layer!.control()).setValue(inputValue); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "DraggableSliderControl::DraggableSliderControl::SetValueMax":
                {
                    let maximum: f64 = this.n(2); if (JThrowable.pending !== null) return;
                    this.state!.sliderMaximum!.put(layer, maximum); if (JThrowable.pending !== null) return;
                    this.state!.sliderValues!.put(layer, JMath.min(maximum, this.state!.sliderValues!.getOrDefault(layer, 0.0))); if (JThrowable.pending !== null) return;
                    if (this.state!.hasViewControl(layer)) { if (JThrowable.pending !== null) return;
                        jnp<GDViewControl | null>(layer!.control()).setMaximum(maximum); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            case "BitmapText::SetTint":
                layer!.bitmapText!.setTint(GDInstruction.tintColor(this.s(1))); if (JThrowable.pending !== null) return;
                break;
            case "BitmapText::BitmapTextObject::SetText":
                layer!.bitmapText!.setText(jstr(((JString.equals1("+", this.p(1)) ? layer!.bitmapText!.text() : ""))) + jstr(this.s(2))); if (JThrowable.pending !== null) return;
                break;
            case "BehaviorRemapper::RemapForPlatformer::SetCustom":
                this.state!.platforms!.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6)); if (JThrowable.pending !== null) return;
                break;
            case "Recolorizer::SpriteRecolorizer::Recolorize":
            case "Recolorizer::PanelSpriteRecolorizer::Recolorize":
            case "Recolorizer::TiledSpriteRecolorizer::Recolorize":
                this.recolor(layer); if (JThrowable.pending !== null) return;
                break;
            case "Recolorizer::SpriteRecolorizer::ResetColor":
            case "Recolorizer::PanelSpriteRecolorizer::ResetColor":
            case "Recolorizer::TiledSpriteRecolorizer::ResetColor":
                layer!.recolorizer = GDRecolorizer.EMPTY;
                break;
            case "ChangeColor":
                let tint: i32 = (JString.contains1(jsnp(this.p(1)), "RandomColor::") ? ((<i32><u32>0xff000000) | this.util!.Random_1_int(0xffffff)) : GDInstruction.tintColor(this.s(1))); if (JThrowable.pending !== null) return;
                { const jo = layer!.gdObject; const jt = this.util!.createTint(tint); if (JThrowable.pending !== null) return; jo!.basicColor = jt; }; if (JThrowable.pending !== null) return;
                layer!.setBasicColor(layer!.gdObject!.basicColor); if (JThrowable.pending !== null) return;
                break;
            case "ResizableCapability::ResizableBehavior::SetWidth":
            case "ResizableCapability::ResizableBehavior::SetHeight":
                let changeWidth: bool = JString.endsWith1(this.type, "::SetWidth"); if (JThrowable.pending !== null) return;
                let dimension: i32 = JMath.max(0, (<i32>(JMath.round(this.adjusted_2((changeWidth ? layer!.gdObject!.width : layer!.gdObject!.height), 2))))); if (JThrowable.pending !== null) return;
                layer!.gdObject!.updateSize((changeWidth ? dimension : layer!.gdObject!.width), (changeWidth ? layer!.gdObject!.height : dimension)); if (JThrowable.pending !== null) return;
                layer!.updateSize(); if (JThrowable.pending !== null) return;
                break;
            case "TiledSpriteObject::Width":
                layer!.gdObject!.updateSize(JMath.max(0, (<i32>(JMath.round(this.adjusted_2(layer!.gdObject!.width, 1))))), layer!.gdObject!.height); if (JThrowable.pending !== null) return;
                layer!.updateSize(); if (JThrowable.pending !== null) return;
                break;
            case "OpacityCapability::OpacityBehavior::SetValue":
            case "TiledSpriteObject::SetOpacity":
            case "PanelSpriteButton::PanelSpriteButton::SetOpacity":
            case "BitmapText::BitmapTextObject::SetOpacity":
            case "Opacity":
                let operatorIndex: i32 = (JString.equals1(this.type, "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1); if (JThrowable.pending !== null) return;
                let value: f64 = this.n(operatorIndex + 1); if (JThrowable.pending !== null) return;
                let opacity: f64 = 0.0;
                { const jsel = this.p(operatorIndex); if (JThrowable.pending !== null) return; switch (jsel) {
                    case "+":
                        opacity = layer!.gdObject!.opacity + value;
                        break;
                    case "-":
                        opacity = layer!.gdObject!.opacity - value;
                        break;
                    case "*":
                        opacity = layer!.gdObject!.opacity * value;
                        break;
                    case "/":
                        { const jt = (value == 0.0 ? layer!.gdObject!.opacity : layer!.gdObject!.opacity / value); if (JThrowable.pending !== null) return; opacity = jt; }; if (JThrowable.pending !== null) return;
                        break;
                    default:
                        opacity = value;
                } } if (JThrowable.pending !== null) return;
                { const jo = layer!.gdObject; const jt = (<f32>(JMath.max(0, JMath.min(255, opacity)))); if (JThrowable.pending !== null) return; jo!.opacity = jt; }; if (JThrowable.pending !== null) return;
                layer!.updateGDObject(this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                break;
            case "ScalableCapability::ScalableBehavior::SetValue":
                let scale: f32 = (<f32>(this.adjusted_2(layer!.gdObject!.scaleX, 2))); if (JThrowable.pending !== null) return;
                layer!.gdObject!.scaleX = scale;
                layer!.gdObject!.scaleY = scale;
                layer!.setScalable(); if (JThrowable.pending !== null) return;
                layer!.updateGDObject(this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                break;
            case "Rotate":
                this.state!.eventForces!.rotate(layer, this.n(1) * this.util!.TimeDelta()); if (JThrowable.pending !== null) return;
                break;
            case "ChangeDirection":
            case "SetAngle":
                let delta: f64 = this.n(2); if (JThrowable.pending !== null) return;
                let previous: i16 = layer!.gdObject!.Angle_0(); if (JThrowable.pending !== null) return;
                layer!.gdObject!.setAngle_2((<i16>JMath.toInt(((JString.equals1("+", this.p(1)) ? (<f64>(previous)) + delta : (JString.equals1("-", this.p(1)) ? (<f64>(previous)) - delta : delta))))), layer); if (JThrowable.pending !== null) return;
                break;
            case "Arreter":
            case "ClearForces":
                this.state!.eventForces!.stop(layer); if (JThrowable.pending !== null) return;
                break;
            case "SetStringObjectVariable":
                let prefix: string | null = (JString.equals1("+", this.p(2)) && this.variables!.has(layer!.gdObject, this.p(1)) ? JObject.jtoString(this.variables!.get(layer!.gdObject, this.p(1))) : ""); if (JThrowable.pending !== null) return;
                this.variables!.set(layer!.gdObject, this.p(1), jbox(jstr(prefix) + jstr(this.s(3)))); if (JThrowable.pending !== null) return;
                break;
            case "CancellableDraggable::CancellableDraggable::CancelLastDragging":
            case "CancellableDraggable::CancellableDraggable::CancelLastDraggingS":
                if (this.selection!.size() == 1 || this.state!.dropped(layer)) { if (JThrowable.pending !== null) return;
                    let milliseconds: f64 = this.n(2) * (<f64>(((JString.endsWith1(this.type, "DraggingS") ? 1000 : 1)))); if (JThrowable.pending !== null) return;
                    this.state!.cancelDrag(layer, JMath.round(milliseconds), this.s(3)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "Sticker::Sticker::Unstick":
                this.state!.unstick(layer); if (JThrowable.pending !== null) return;
                break;
            case "Sticker::Sticker::Stick":
                let bases: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
                this.collect(this.p(2), bases); if (JThrowable.pending !== null) return;
                if (!bases!.isEmpty()) { if (JThrowable.pending !== null) return;
                    let base: GDGameLayer | null = this.sourceLayer(bases); if (JThrowable.pending !== null) return;
                    if (this.instanceFilters!.length > 0 && bases!.size() > 1) { if (JThrowable.pending !== null) return;
                        const jiterable_99 = bases;
                        const jiterator_99 = jiterable_99!.iterator()!;
                        while (jiterator_99.hasNext()) {
                            let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_99.next());
                            if (GDInstruction.intersects(layer, candidate)) { if (JThrowable.pending !== null) return;
                                base = candidate;
                                break;
                            } if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    this.state!.stick_2(layer, base); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "SetObjectVariableAsBoolean":
            case "SetBooleanObjectVariable":
                if (JString.equalsIgnoreCase1("Toggle", this.p(2))) { if (JThrowable.pending !== null) return;
                    this.toggle(layer!.gdObject, this.p(1)); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    this.variables!.set(layer!.gdObject, this.p(1), jbox(JBoolean.parseBoolean(this.p(2)) || JString.equals1("yes", this.p(2)))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                break;
            case "ToggleObjectVariableAsBoolean":
                this.toggle(layer!.gdObject, this.p(1)); if (JThrowable.pending !== null) return;
                break;
            case "PushStringToObjectVariable":
                this.variables!.pushString(layer!.gdObject, this.p(1), this.s(2)); if (JThrowable.pending !== null) return;
                break;
            case "ObjectVariableRemoveAt":
                this.variables!.resize(layer!.gdObject, this.p(1), JMath.toInt(this.n(2)), 0, false); if (JThrowable.pending !== null) return;
                break;
            case "PushNumberToObjectVariable":
                this.variables!.resize(layer!.gdObject, this.p(1), 0, this.n(2), true); if (JThrowable.pending !== null) return;
                break;
            default:
                let effect: string | null = this.s(1); if (JThrowable.pending !== null) return;
                if (!layer!.gdObject!.hasEffect(effect)) { if (JThrowable.pending !== null) return;
                    return;
                } if (JThrowable.pending !== null) return;
                let effects: JHashMap | null = this.state!.effects(layer); if (JThrowable.pending !== null) return;
                if (JString.equals1(this.type, "EnableEffect")) { if (JThrowable.pending !== null) return;
                    effects!.put(effect, JBoolean.toString1(JString.equals1("yes", this.p(2)) || JString.equals1("oui", this.p(2)))); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    effects!.put(jstr(jstr(effect) + jstr("/")) + jstr(this.s(2)), (JString.equals1(this.type, "SetEffectDoubleParameter") ? JDouble.toString1(this.n(3)) : this.s(3))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.applyEffectColor(layer, effect, effects); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static tintColor(color: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (JString.length0(color) == 7 && JString.startsWith1(color, "#")) { if (JThrowable.pending !== null) return 0;
            return (<i32><u32>0xff000000) | JInteger.parseInt2(JString.substring1(color, 1), 16);
        } if (JThrowable.pending !== null) return 0;
        let first: i32 = JString.indexOf1(color, (<u16>0x3B)); if (JThrowable.pending !== null) return 0;
        let last: i32 = JString.lastIndexOf1(color, (<u16>0x3B)); if (JThrowable.pending !== null) return 0;
        if (first < 1 || last <= first) {
            { JThrowable.raise(new JNumberFormatException().jinit_JNumberFormatException_1(color)); return 0; }
        } if (JThrowable.pending !== null) return 0;
        return jnp<BasicColorUtil | null>(BasicColorUtil.getInstance()).getARGB(255, JInteger.parseInt1(JString.trim0(jsnp(JString.substring2(color, 0, first)))), JInteger.parseInt1(JString.trim0(jsnp(JString.substring2(color, first + 1, last)))), JInteger.parseInt1(JString.trim0(jsnp(JString.substring1(color, last + 1)))));
    }
    

    applyEffectColor(layer: GDGameLayer | null, effect: string | null, effects: JHashMap | null): void {
        if (JThrowable.pending !== null) return;
        let color: string | null = effects!.getOrDefault(jstr(effect) + jstr("/color"), ""); if (JThrowable.pending !== null) return;
        if (JString.equals1("false", effects!.get(effect))) { if (JThrowable.pending !== null) return;
            if (JString.equals1(effect, effects!.get("/activeColor")) && this.state!.originalColors!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                { const jo = layer!.gdObject; const jt = this.state!.originalColors!.remove(layer); if (JThrowable.pending !== null) return; jo!.basicColor = jt; }; if (JThrowable.pending !== null) return;
                layer!.setBasicColor(layer!.gdObject!.basicColor); if (JThrowable.pending !== null) return;
                effects!.remove1("/activeColor"); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(color)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let argb: i32 = 0;
        do {
            { const jt = GDInstruction.tintColor(color); if (JThrowable.pending !== null) break; argb = jt; }; if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JNumberFormatException) {
            let invalidColor: JNumberFormatException | null = changetype<JNumberFormatException | null>(JThrowable.take());
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.state!.originalColors!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.state!.originalColors!.put(layer, layer!.gdObject!.basicColor); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        effects!.put("/activeColor", effect); if (JThrowable.pending !== null) return;
        { const jo = layer!.gdObject; const jt = jnp<SmallBasicColorCacheFactory | null>(SmallBasicColorCacheFactory.getInstance()).getAndOrCreate(argb); if (JThrowable.pending !== null) return; jo!.basicColor = jt; }; if (JThrowable.pending !== null) return;
        layer!.setBasicColor(layer!.gdObject!.basicColor); if (JThrowable.pending !== null) return;
    }
    

    static clamp(offset: i32, min_: i32, max_: i32, size: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        if (max_ - min_ < size) {
            return min_ + (max_ - min_ - size) / 2;
        } if (JThrowable.pending !== null) return 0;
        return JMath.max(min_, JMath.min(offset, max_ - size));
    }
    

    expressionProperty(anyType: GDObject | null, name: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("ClampCamera", this.type) || JString.equals1("SetCameraCenterX", this.type) || JString.equals1("SetCameraCenterY", this.type)) { if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("X", name)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(anyType!.X() + this.state!.cameraLeft(anyType!.gdLayerName) - this.state!.projectedOrigin(anyType!.gdLayerName, true)));
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("Y", name)) { if (JThrowable.pending !== null) return 0.0;
                return (<f64>(anyType!.Y() + this.state!.cameraTop(anyType!.gdLayerName) - this.state!.projectedOrigin(anyType!.gdLayerName, false)));
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return super.expressionProperty(anyType, name);
    }
    

    pickedViewLayer(): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        const jiterable_100 = this.context;
        const jiterator_100 = jiterable_100!.iterator()!;
        while (jiterator_100.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_100.next());
            if (layer != null && this.selection!.contains(layer)) { if (JThrowable.pending !== null) return null;
                return layer;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.selection!.get(0);
    }
    

    clampCamera(): void {
        if (JThrowable.pending !== null) return;
        let name: string | null = this.s(5); if (JThrowable.pending !== null) return;
        let width: i32 = this.util!.SceneWindowWidth(); if (JThrowable.pending !== null) return;
        let height: i32 = this.util!.SceneWindowHeight(); if (JThrowable.pending !== null) return;
        let zoom: f64 = this.state!.cameraZoom(name); if (JThrowable.pending !== null) return;
        let visibleWidth: i32 = JMath.max(1, (<i32>(JMath.round((<f64>(width)) / zoom)))); if (JThrowable.pending !== null) return;
        let visibleHeight: i32 = JMath.max(1, (<i32>(JMath.round((<f64>(height)) / zoom)))); if (JThrowable.pending !== null) return;
        let dx: i32 = (width - visibleWidth) / 2; if (JThrowable.pending !== null) return;
        let dy: i32 = (height - visibleHeight) / 2; if (JThrowable.pending !== null) return;
        let left: i32 = JMath.toInt(this.n(1)) - dx; if (JThrowable.pending !== null) return;
        let top: i32 = JMath.toInt(this.n(2)) - dy; if (JThrowable.pending !== null) return;
        let right: i32 = JMath.toInt(this.n(3)) - dx; if (JThrowable.pending !== null) return;
        let bottom: i32 = JMath.toInt(this.n(4)) - dy; if (JThrowable.pending !== null) return;
        this.state!.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight); if (JThrowable.pending !== null) return;
        this.setCameraOrigin(name, GDInstruction.clamp(this.state!.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state!.cameraTop(name), top, bottom, visibleHeight)); if (JThrowable.pending !== null) return;
    }
    

    moveCamera(horizontal: bool): bool {
        if (JThrowable.pending !== null) return false;
        let name: string | null = this.s(3); if (JThrowable.pending !== null) return false;
        let left: i32 = this.state!.cameraLeft(name); if (JThrowable.pending !== null) return false;
        let top: i32 = this.state!.cameraTop(name); if (JThrowable.pending !== null) return false;
        let halfSize: i32 = ((horizontal ? this.util!.SceneWindowWidth() : this.util!.SceneWindowHeight())) / 2; if (JThrowable.pending !== null) return false;
        let center: i32 = ((horizontal ? left : top)) + halfSize;
        let operand: f64 = this.n(2); if (JThrowable.pending !== null) return false;
        let next: i32 = 0;
        { const jsel = this.p(1); if (JThrowable.pending !== null) return false; switch (jsel) {
            case "+":
                next = JMath.toInt(((<f64>(center)) + operand));
                break;
            case "-":
                next = JMath.toInt(((<f64>(center)) - operand));
                break;
            case "*":
                next = JMath.toInt(((<f64>(center)) * operand));
                break;
            case "/":
                if (operand == 0.0) {
                    return false;
                }
                { const jt = JMath.toInt(((<f64>(center)) / operand)); if (JThrowable.pending !== null) return false; next = jt; }; if (JThrowable.pending !== null) return false;
                break;
            case "=":
            case "":
                next = JMath.toInt(operand);
                break;
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Camera operator ") + jstr(this.p(1)))); return false; }
        } } if (JThrowable.pending !== null) return false;
        if (this.roomView) {
            this.state!.centerWorldView(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize)); if (JThrowable.pending !== null) return false;
        } else {
            this.setCameraOrigin(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    setCameraOrigin(name: string | null, nextX: i32, nextY: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.state!.hasPhysics() || this.state!.platforms!.hasBodies()) { if (JThrowable.pending !== null) return;
            this.state!.centerWorldView(name, nextX, nextY); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let deltaX: i32 = this.state!.cameraLeft(name) - nextX; if (JThrowable.pending !== null) return;
        let deltaY: i32 = this.state!.cameraTop(name) - nextY; if (JThrowable.pending !== null) return;
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        let manager: AllBinaryGameLayerManager | null = this.state!.layerManager;
        if (manager != null) {
            for (let i: i32 = 0; (i < manager!.getSize()) && JThrowable.pending === null; i++) {
                if ((manager!.getLayerAt(i) instanceof GDGameLayer)) { if (JThrowable.pending !== null) return;
                    let layer: GDGameLayer | null = changetype<GDGameLayer | null>(manager!.getLayerAt(i)); if (JThrowable.pending !== null) return;
                    if (JString.equals1(name, layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return;
                        layer!.setPosition(layer!.getXP() + deltaX, layer!.getYP() + deltaY, layer!.getZP()); if (JThrowable.pending !== null) return;
                        layer!.updateGDObject(this.util!.globalsGameTickTimeDelayHelper!.timeDelta); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.state!.cameraX!.put(name, nextX); if (JThrowable.pending !== null) return;
        this.state!.cameraY!.put(name, nextY); if (JThrowable.pending !== null) return;
    }
    

    static hit(x: f64, y: f64, dx: f64, dy: f64, left: f64, top: f64, right: f64, bottom: f64, far: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let enter: f64 = 0.0;
        let exit: f64 = 1.0;
        if (dx == 0.0) {
            if (x < left || x > right) {
                return JDouble.NaN;
            }
        } else {
            { const jt = JMath.max(enter, (((dx > 0.0 ? left : right)) - x) / dx); if (JThrowable.pending !== null) return 0.0; enter = jt; }; if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.min(exit, (((dx > 0.0 ? right : left)) - x) / dx); if (JThrowable.pending !== null) return 0.0; exit = jt; }; if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if (dy == 0.0) {
            if (y < top || y > bottom) {
                return JDouble.NaN;
            }
        } else {
            { const jt = JMath.max(enter, (((dy > 0.0 ? top : bottom)) - y) / dy); if (JThrowable.pending !== null) return 0.0; enter = jt; }; if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.min(exit, (((dy > 0.0 ? bottom : top)) - y) / dy); if (JThrowable.pending !== null) return 0.0; exit = jt; }; if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return (enter > exit ? JDouble.NaN : (far ? exit : enter));
    }
    

    static boxHit(state: GDInstructionState | null, distance: f64, left: f64, top: f64, right: f64, bottom: f64, z: f64, depth: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let dx: f64 = state!.rayDX * distance;
        let dy: f64 = state!.rayDY * distance;
        let entry: f64 = GDInstruction.hit(state!.rayX, state!.rayY, dx, dy, left, top, right, bottom, false); if (JThrowable.pending !== null) return 0.0;
        let exit: f64 = GDInstruction.hit(state!.rayX, state!.rayY, dx, dy, left, top, right, bottom, true); if (JThrowable.pending !== null) return 0.0;
        let dz: f64 = state!.rayDZ * distance;
        if (dz == 0.0) {
            if (state!.rayZ < z || state!.rayZ > z + depth) {
                return JDouble.NaN;
            }
        } else {
            { const jt = JMath.max(entry, (((dz > 0.0 ? z : z + depth)) - state!.rayZ) / dz); if (JThrowable.pending !== null) return 0.0; entry = jt; }; if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.min(exit, (((dz > 0.0 ? z + depth : z)) - state!.rayZ) / dz); if (JThrowable.pending !== null) return 0.0; exit = jt; }; if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return (entry <= exit ? entry * distance : JDouble.NaN);
    }
    

    castViewRay(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.state!.hasViewRay) {
            { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1("Camera view ray unavailable")); return false; }
        } if (JThrowable.pending !== null) return false;
        let range: f64 = this.n(2); if (JThrowable.pending !== null) return false;
        if (!(range > 0.0)) {
            return false;
        }
        this.collect(this.p(1), this.selection); if (JThrowable.pending !== null) return false;
        let best: i32 = -1;
        let nearest_: f64 = JDouble.POSITIVE_INFINITY;
        for (let index: i32 = 0; (index < this.selection!.size()) && JThrowable.pending === null; index++) {
            let layer: GDGameLayer | null = this.selection!.get(index); if (JThrowable.pending !== null) return false;
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let anyType: GDObject | null = layer!.gdObject;
            if (!this.variables!.has(anyType, "ProjectionDepth")) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let z: f64 = jnp((changetype<JNumber | null>(this.variables!.get(anyType, "ProjectionZ")))).doubleValue(); if (JThrowable.pending !== null) return false;
            let depth: f64 = jnp((changetype<JNumber | null>(this.variables!.get(anyType, "ProjectionDepth")))).doubleValue(); if (JThrowable.pending !== null) return false;
            let hit: f64 = GDInstruction.boxHit(this.state, range, anyType!.X(), anyType!.Y(), anyType!.X2(), anyType!.Y2(), z, depth); if (JThrowable.pending !== null) return false;
            if (hit < nearest_) {
                nearest_ = hit;
                best = index;
            }
        } if (JThrowable.pending !== null) return false;
        if (best < 0) {
            return false;
        }
        this.state!.intersectionX = this.state!.rayX + nearest_ * this.state!.rayDX;
        this.state!.intersectionY = this.state!.rayY + nearest_ * this.state!.rayDY;
        this.pick(picked, this.selection!.get(best)); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    withRayMask(name: string | null, animation: i32, polygons: StaticArray<StaticArray<f64> | null> | null): GDInstruction | null {
        if (JThrowable.pending !== null) return null;
        let masks: StaticArray<RayMask | null> | null = new StaticArray<RayMask | null>(this.rayMasks!.length + 1);
        JSystem.arraycopy(this.rayMasks, 0, masks, 0, this.rayMasks!.length); if (JThrowable.pending !== null) return null;
        JArrays.put(masks, this.rayMasks!.length, new RayMask().jinit_RayMask_3(name, animation, polygons)); if (JThrowable.pending !== null) return null;
        this.rayMasks = masks;
        return this;
    }
    

    static hitPolygon(points: StaticArray<f64> | null, x: f64, y: f64, dx: f64, dy: f64, far: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let best: f64 = JDouble.NaN;
        for (let i: i32 = 0; i < points!.length; i += 2) {
            let next: i32 = jirem(<i32>((i + 2)), <i32>(points!.length)); if (JThrowable.pending !== null) return 0.0;
            let edgeX: f64 = JArrays.get(points, next) - JArrays.get(points, i); if (JThrowable.pending !== null) return 0.0;
            let edgeY: f64 = JArrays.get(points, next + 1) - JArrays.get(points, i + 1); if (JThrowable.pending !== null) return 0.0;
            let cross: f64 = dx * edgeY - dy * edgeX;
            if (JMath.abs(cross) < 1e-10) { if (JThrowable.pending !== null) return 0.0;
                continue;
            } if (JThrowable.pending !== null) return 0.0;
            let px: f64 = JArrays.get(points, i) - x; if (JThrowable.pending !== null) return 0.0;
            let py: f64 = JArrays.get(points, i + 1) - y; if (JThrowable.pending !== null) return 0.0;
            let t: f64 = (px * edgeY - py * edgeX) / cross; if (JThrowable.pending !== null) return 0.0;
            let u: f64 = (px * dy - py * dx) / cross; if (JThrowable.pending !== null) return 0.0;
            if (u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0) {
                continue;
            }
            if (JDouble.isNaN(best) || ((far ? t > best : t < best))) { if (JThrowable.pending !== null) return 0.0;
                best = t;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return best;
    }
    

    spriteHit(anyType: GDObject | null, x: f64, y: f64, dx: f64, dy: f64, far: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        const jiterable_101 = this.rayMasks;
        for (let jindex_101: i32 = 0; jindex_101 < jiterable_101!.length; jindex_101++) {
            let mask: RayMask | null = jiterable_101![jindex_101];
            if (!JObject.jequals(mask!.name, anyType!.name) || mask!.animation != anyType!.animation) { if (JThrowable.pending !== null) return 0.0;
                continue;
            } if (JThrowable.pending !== null) return 0.0;
            if (anyType!.scaleX == (<f32>0.0) || anyType!.scaleY == (<f32>0.0)) {
                return JDouble.NaN;
            }
            let originX: f64 = (<f64>((anyType!.scaleX < (<f32>0.0) ? anyType!.X2() : anyType!.X()))); if (JThrowable.pending !== null) return 0.0;
            let originY: f64 = (<f64>((anyType!.scaleY < (<f32>0.0) ? anyType!.Y2() : anyType!.Y()))); if (JThrowable.pending !== null) return 0.0;
            let best: f64 = JDouble.NaN;
            const jiterable_102 = mask!.polygons;
            const jiterator_102 = jiterable_102!.iterator()!;
            while (jiterator_102.hasNext()) {
                let polygon: StaticArray<f64> | null = changetype<StaticArray<f64> | null>(jiterator_102.next());
                let t: f64 = GDInstruction.hitPolygon(polygon, (x - originX) / (<f64>(anyType!.scaleX)), (y - originY) / (<f64>(anyType!.scaleY)), dx / (<f64>(anyType!.scaleX)), dy / (<f64>(anyType!.scaleY)), far); if (JThrowable.pending !== null) return 0.0;
                if (JDouble.isNaN(best) || ((far ? t > best : t < best))) { if (JThrowable.pending !== null) return 0.0;
                    best = t;
                } if (JThrowable.pending !== null) return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
            return best;
        } if (JThrowable.pending !== null) return 0.0;
        return GDInstruction.hit(x, y, dx, dy, anyType!.X(), anyType!.Y(), anyType!.X2(), anyType!.Y2(), far);
    }
    

    raycast(picked: StaticArray<GDGameLayer | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        let x: f64 = this.n(1); if (JThrowable.pending !== null) return false;
        let y: f64 = this.n(2); if (JThrowable.pending !== null) return false;
        let polar: bool = JString.equals1(this.type, "Raycast"); if (JThrowable.pending !== null) return false;
        let first: f64 = this.n(3); if (JThrowable.pending !== null) return false;
        let second: f64 = this.n(4); if (JThrowable.pending !== null) return false;
        let dx: f64 = (polar ? JMath.cos(JMath.toRadians(first)) * second : first - x); if (JThrowable.pending !== null) return false;
        let dy: f64 = (polar ? JMath.sin(JMath.toRadians(first)) * second : second - y); if (JThrowable.pending !== null) return false;
        let far: bool = this.inverted;
        let best: f64 = (<f64>((far ? -1 : 2)));
        let found: i32 = -1;
        for (let i: i32 = 0; (i < this.selection!.size()) && JThrowable.pending === null; i++) {
            let anyType: GDObject | null = jnp(this.selection!.get(i)).gdObject; if (JThrowable.pending !== null) return false;
            let radians: f64 = JMath.toRadians((polar ? anyType!.Angle_0() : 0)); if (JThrowable.pending !== null) return false;
            let cos: f64 = JMath.cos(radians); if (JThrowable.pending !== null) return false;
            let sin: f64 = JMath.sin(radians); if (JThrowable.pending !== null) return false;
            let ox: f64 = x + this.originX * (<f64>(JMath.abs(anyType!.scaleX))) - (<f64>((<f64>(anyType!.CenterX())))); if (JThrowable.pending !== null) return false;
            let oy: f64 = y + this.originY * (<f64>(JMath.abs(anyType!.scaleY))) - (<f64>((<f64>(anyType!.CenterY())))); if (JThrowable.pending !== null) return false;
            let fraction: f64 = this.spriteHit(anyType, (<f64>((<f64>(anyType!.CenterX())))) + ox * cos + oy * sin, (<f64>((<f64>(anyType!.CenterY())))) + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far); if (JThrowable.pending !== null) return false;
            if ((far ? fraction >= best : fraction <= best)) {
                best = fraction;
                found = i;
            }
        } if (JThrowable.pending !== null) return false;
        if (found < 0) {
            return false;
        }
        this.variables!.set(this.scene, this.p(5), jbox(x + best * dx)); if (JThrowable.pending !== null) return false;
        this.variables!.set(this.scene, this.p(6), jbox(y + best * dy)); if (JThrowable.pending !== null) return false;
        if (this.resultNode >= 0) {
            let hits: GDInstanceSelection | null = this.state!.picks(this.resultNode); if (JThrowable.pending !== null) return false;
            const jiterable_103 = this.selection;
            const jiterator_103 = jiterable_103!.iterator()!;
            while (jiterator_103.hasNext()) {
                let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_103.next());
                hits!.consider(target); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            hits!.include(this.selection!.get(found)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        this.pick(picked, this.selection!.get(found)); if (JThrowable.pending !== null) return false;
        return true;
    }
}

@global export class RayMask extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.RayMask";
    }
    name: string | null = null;
    animation: i32 = 0;
    polygons: StaticArray<StaticArray<f64> | null> | null = null;

    jfields_RayMask(): void {
        
        
        
    }
        

        jinit_RayMask_3(name: string | null, animation: i32, polygons: StaticArray<StaticArray<f64> | null> | null): RayMask {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_RayMask();
            this.name = name;
            this.animation = animation;
            this.polygons = polygons;
            return this;
        }
}

@global export class GDInstruction_Anon_change_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstruction_Anon_change_1";
    }
    jouter: GDInstruction | null = null;

    jfields_GDInstruction_Anon_change_1(): void {
        
    }
        

        jinit_GDInstruction_Anon_change_1_1(jouter: GDInstruction | null): GDInstruction_Anon_change_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDInstruction_Anon_change_1();
            this.jouter = jouter;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            do {
                jnn(this.jouter).execute_0(); if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let error: JException | null = changetype<JException | null>(JThrowable.take());
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(error)); return; }
            } if (JThrowable.pending !== null) return;
        }
}


// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.logic.io.file.FileSystem
// import java.lang.reflect.Array
// import java.text.NumberFormat
// import java.util.ArrayList
// import java.util.HashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRichText
// import org.allbinary.game.layer.SoftJoystickInterface
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDUtil

// Resolve operands against the selected instance and the generated scene and game globals. 
@global export class GDInstructionOperands extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstructionOperands";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDInstructionOperands.jclinitDone) return;
        const jsaved = JThrowable.take(); GDInstructionOperands.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDInstructionOperands.jclinitDone = true;
        GDInstructionOperands.jclinit_NO_FILTERS(); if (JThrowable.pending !== null) return;
    }
    static readonly RANKS_PER_SUIT: i32 = 13;
    static readonly SUITS: i32 = 4;
    @lazy static readonly GRID_NEIGHBORS: string | null = "__Minesweeper.Neighbors";
    @lazy static jv_NO_FILTERS: StaticArray<i32> | null = null;
    static get NO_FILTERS(): StaticArray<i32> | null {
        GDInstructionOperands.jclinit();
        return GDInstructionOperands.jv_NO_FILTERS;
    }
    static set NO_FILTERS(value: StaticArray<i32> | null) {
        GDInstructionOperands.jclinit();
        GDInstructionOperands.jv_NO_FILTERS = value;
    }
    static jclinit_NO_FILTERS(): void {
        GDInstructionOperands.jv_NO_FILTERS = new StaticArray<i32>(0);
    }
    scene: GDSceneGlobals | null = null;
    game: GDGlobals | null = null;
    state: GDInstructionState | null = null;
    variables: GDInstructionVariables | null = null;
    util: GDUtil | null = null;
    arguments_: JHashMap | null = null;
    selection: JArrayList | null = null;
    other: JArrayList | null = null;
    context: StaticArray<GDGameLayer | null> | null = null;
    selected: i32 = 0;
    nearestNode: i32 = 0;
    instanceFilters: StaticArray<i32> | null = null;
    pointerSource: bool = false;
    pointerSelection: string | null = null;
    countLayers: JArrayList | null = null;
    positionFilters: JArrayList | null = null;
    pointOffsetX: i32 = 0;
    pointOffsetY: i32 = 0;

    jfields_GDInstructionOperands(): void {
    
    
    
    
    this.util = GDUtil.getInstance();
    this.arguments_ = new JHashMap().jinit_JHashMap_0();
    this.selection = new JArrayList().jinit_JArrayList_0();
    this.other = new JArrayList().jinit_JArrayList_0();
    this.context = new StaticArray<GDGameLayer | null>(0);
    this.selected = 0;
    this.nearestNode = -1;
    this.instanceFilters = GDInstructionOperands.NO_FILTERS;
    this.pointerSource = false;
    this.pointerSelection = "";
    this.countLayers = new JArrayList().jinit_JArrayList_0();
    this.positionFilters = new JArrayList().jinit_JArrayList_0();
    this.pointOffsetX = 0;
    this.pointOffsetY = 0;
    }
    

    static cardColor(id: f64): string | null {
        return (id <= (<f64>(2 * GDInstructionOperands.RANKS_PER_SUIT - 1)) ? "Red" : "Black");
    }
    

    cardId(layer: GDGameLayer | null, behavior: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let path: string | null = jstr(jstr("__behavior.") + jstr(behavior)) + jstr(".CardId");
        if (!this.variables!.has(layer!.gdObject, path)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return this.numericVariable(layer!.gdObject, path);
    }
    

    setCardId(layer: GDGameLayer | null, behavior: string | null, id: f64): void {
        if (JThrowable.pending !== null) return;
        this.variables!.set(layer!.gdObject, jstr(jstr("__behavior.") + jstr(behavior)) + jstr(".CardId"), jbox(id)); if (JThrowable.pending !== null) return;
    }
    

    static cardNumber(id: f64, member: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("Value", member)) { if (JThrowable.pending !== null) return 0.0;
            return id % (<f64>(GDInstructionOperands.RANKS_PER_SUIT));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("SuiteId", member)) { if (JThrowable.pending !== null) return 0.0;
            return JMath.floor(id / (<f64>(GDInstructionOperands.RANKS_PER_SUIT)));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("Id", member)) { if (JThrowable.pending !== null) return 0.0;
            return id;
        } if (JThrowable.pending !== null) return 0.0;
        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unknown card property ") + jstr(member))); return 0.0; }
        return 0.0;
    }
    

    checkCard(layer: GDGameLayer | null, type: string | null, behavior: string | null, expression: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let id: f64 = this.cardId(layer, behavior); if (JThrowable.pending !== null) return false;
        if (JString.endsWith1(type, "::CheckColor")) { if (JThrowable.pending !== null) return false;
            return JObject.jequals(GDInstructionOperands.cardColor(id), this.text(expression));
        } if (JThrowable.pending !== null) return false;
        return GDInstructionOperands.cardNumber(id, JString.substring1(type, JString.lastIndexOf1(type, "::Check") + 7)) == this.number(expression);
    }
    

    sourceLayer(candidates: JArrayList | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        if (this.pointerSource) {
            const jiterable_1 = candidates;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_1.next());
                if (this.state!.overPointer(candidate, this.util!.MouseX_0(), this.util!.MouseY_0())) { if (JThrowable.pending !== null) return null;
                    return candidate;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (this.nearestNode >= 0 && this.state!.nearestByNode!.containsKey(this.nearestNode)) { if (JThrowable.pending !== null) return null;
            let nearest_: GDGameLayer | null = this.state!.nearestByNode!.get(this.nearestNode); if (JThrowable.pending !== null) return null;
            if (candidates!.contains(nearest_)) { if (JThrowable.pending !== null) return null;
                return nearest_;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (this.selected < this.selection!.size() && candidates!.contains(this.selection!.get(this.selected))) { if (JThrowable.pending !== null) return null;
            return this.selection!.get(this.selected);
        } if (JThrowable.pending !== null) return null;
        const jiterable_2 = this.context;
        for (let jindex_2: i32 = 0; jindex_2 < jiterable_2!.length; jindex_2++) {
            let candidate: GDGameLayer | null = jiterable_2![jindex_2];
            if (candidate != null && candidates!.contains(candidate)) { if (JThrowable.pending !== null) return null;
                return candidate;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return candidates!.get(0);
    }
    

    addPositionFilter(target: string | null, horizontal: bool, op: string | null, threshold: string | null, inverted: bool): void {
        if (JThrowable.pending !== null) return;
        this.positionFilters!.add1(new PositionFilter().jinit_PositionFilter_5(target, horizontal, op, threshold, inverted)); if (JThrowable.pending !== null) return;
    }
    

    pickedCount(target: string | null, candidates: JArrayList | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (this.positionFilters!.isEmpty()) { if (JThrowable.pending !== null) return 0;
            return candidates!.size();
        } if (JThrowable.pending !== null) return 0;
        let count: i32 = 0;
        const jiterable_3 = candidates;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let candidate: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_3.next());
            let picked: bool = true;
            const jiterable_4 = this.positionFilters;
            const jiterator_4 = jiterable_4!.iterator()!;
            while (jiterator_4.hasNext()) {
                let filter: PositionFilter | null = changetype<PositionFilter | null>(jiterator_4.next());
                if (JObject.jequals(filter!.target, target)) { if (JThrowable.pending !== null) return 0;
                    let position: f64 = (<f64>((filter!.horizontal ? candidate!.gdObject!.X() : candidate!.gdObject!.Y()))); if (JThrowable.pending !== null) return 0;
                    if (filter!.inverted == GDInstructionOperands.compare(position, filter!.op, this.number(filter!.threshold))) { if (JThrowable.pending !== null) return 0;
                        picked = false;
                        break;
                    } if (JThrowable.pending !== null) return 0;
                } if (JThrowable.pending !== null) return 0;
            } if (JThrowable.pending !== null) return 0;
            if (picked) {
                count++;
            }
        } if (JThrowable.pending !== null) return 0;
        return count;
    }
    

    countInstances(target: string | null, picked: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        if (picked) {
            this.collect(target, this.countLayers); if (JThrowable.pending !== null) return 0;
        } else {
            this.collectScene(target, this.countLayers); if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return (picked ? this.pickedCount(target, this.countLayers) : this.countLayers!.size());
    }
    

    jinit_GDInstructionOperands_2(scene: GDSceneGlobals | null, game: GDGlobals | null): GDInstructionOperands {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDInstructionOperands();
        this.scene = scene;
        this.game = game;
        this.state = scene!.instructions;
        this.variables = this.state!.variables;
        return this;
    }
    

    collect(name: string | null, list: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.collectScene(name, list); if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(this.pointerSelection) && JString.equals1(this.pointerSelection, name)) { if (JThrowable.pending !== null) return;
            for (let n: i32 = list!.size() - 1; (n >= 0) && JThrowable.pending === null; n--) {
                if (!this.state!.overPointer(list!.get(n), this.util!.MouseX_0(), this.util!.MouseY_0())) { if (JThrowable.pending !== null) return;
                    list!.remove1(n); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_5 = this.instanceFilters;
        for (let jindex_5: i32 = 0; jindex_5 < jiterable_5!.length; jindex_5++) {
            let node: i32 = jiterable_5![jindex_5];
            jnp<GDInstanceSelection | null>(this.state!.picks(node)).restrict(list); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    copyGridFields(source: GDGameLayer | null, target: GDGameLayer | null, fields: StaticArray<StaticArray<string | null> | null> | null): bool {
        if (JThrowable.pending !== null) return false;
        if (source == null || target == null || source!.isDestroyed() || target!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_6 = fields;
        for (let jindex_6: i32 = 0; jindex_6 < jiterable_6!.length; jindex_6++) {
            let field: StaticArray<string | null> | null = jiterable_6![jindex_6];
            if (!JObject.jequals(source!.gdObject!.name, JArrays.get(field, 0))) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let path: string | null = JArrays.get(field, 1); if (JThrowable.pending !== null) return false;
            let value: Object | null = (this.variables!.has(source!.gdObject, path) ? this.variables!.get(source!.gdObject, path) : JArrays.get(field, 2)); if (JThrowable.pending !== null) return false;
            this.variables!.set(target!.gdObject, path, value); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    collectScene(name: string | null, list: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        list!.clear(); if (JThrowable.pending !== null) return;
        if (this.state!.releasedGroups!.containsKey(name)) { if (JThrowable.pending !== null) return;
            let picked: GDGameLayer | null = this.state!.releasedGroups!.get(name); if (JThrowable.pending !== null) return;
            if (!picked!.isDestroyed()) { if (JThrowable.pending !== null) return;
                list!.add1(picked); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.variables!.collect(this.scene, name, list); if (JThrowable.pending !== null) return;
        if (list!.isEmpty()) { if (JThrowable.pending !== null) return;
            this.variables!.collect(this.game, name, list); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    owner(path: string | null): Object | null {
        if (JThrowable.pending !== null) return null;
        let dot: i32 = JString.indexOf1(path, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
        let bracket: i32 = JString.indexOf1(path, (<u16>0x5B)); if (JThrowable.pending !== null) return null;
        let end: i32 = (bracket < 0 ? dot : (dot < 0 ? bracket : JMath.min(dot, bracket))); if (JThrowable.pending !== null) return null;
        let root: string | null = (end < 0 ? path : JString.substring2(path, 0, end)); if (JThrowable.pending !== null) return null;
        if (!this.variables!.has(this.scene, root) && this.variables!.has(this.game, root)) { if (JThrowable.pending !== null) return null;
            return this.game;
        } if (JThrowable.pending !== null) return null;
        return this.scene;
    }
    

    static unquote(value: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.length0(value) >= 2 && JString.startsWith1(value, "\"") && JString.endsWith1(value, "\"")) { if (JThrowable.pending !== null) return null;
            let literal: string | null = JString.substring2(value, 1, JString.length0(value) - 1); if (JThrowable.pending !== null) return null;
            if (JString.indexOf1(literal, (<u16>0x5C)) < 0) { if (JThrowable.pending !== null) return null;
                return literal;
            } if (JThrowable.pending !== null) return null;
            let text: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
            for (let i: i32 = 0; (i < JString.length0(literal)) && JThrowable.pending === null; i++) {
                let ch: u16 = JString.charAt1(literal, i); if (JThrowable.pending !== null) return null;
                if (ch == (<u16>0x5C) && i + 1 < JString.length0(literal)) { if (JThrowable.pending !== null) return null;
                    let escaped: u16 = JString.charAt1(literal, ++i); if (JThrowable.pending !== null) return null;
                    if (escaped != (<u16>0x5C) && escaped != (<u16>0x22)) {
                        text!.append1((<u16>0x5C)); if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                    text!.append1(escaped); if (JThrowable.pending !== null) return null;
                } else { if (JThrowable.pending !== null) return null;
                    text!.append1(ch); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            return JObject.jtoString(text);
        } if (JThrowable.pending !== null) return null;
        return value;
    }
    

    static compare(left: f64, op: string | null, right: f64): bool {
        if (JThrowable.pending !== null) return false;
        switch (op) {
            case "=":
            case "==":
                return left == right;
            case "!=":
            case "<>":
                return left != right;
            case "<":
                return left < right;
            case "<=":
                return left <= right;
            case ">":
                return left > right;
            case ">=":
                return left >= right;
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Comparison ") + jstr(op))); return false; }
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    expressionProperty(anyType: GDObject | null, name: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return GDInstructionOperands.property(anyType, name);
    }
    

    static halfExtent(anyType: GDObject | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let width: f64 = (<f64>((horizontal ? anyType!.width : anyType!.height)));
        let height: f64 = (<f64>((horizontal ? anyType!.height : anyType!.width)));
        let angle: i32 = (<i32>((<i32>(anyType!.Angle_0())))) % 180; if (JThrowable.pending !== null) return 0.0;
        if (angle == 0) {
            return width * 0.5;
        }
        if (JMath.abs(angle) == 90) { if (JThrowable.pending !== null) return 0.0;
            return height * 0.5;
        } if (JThrowable.pending !== null) return 0.0;
        let radians: f64 = JMath.toRadians(angle); if (JThrowable.pending !== null) return 0.0;
        return (JMath.abs(JMath.cos(radians)) * width + JMath.abs(JMath.sin(radians)) * height) * 0.5;
    }
    

    static edgeCoordinate(layer: GDGameLayer | null, side: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let horizontal: bool = JString.equals1("BoundingBoxLeft", side) || JString.equals1("BoundingBoxRight", side); if (JThrowable.pending !== null) return 0.0;
        return GDInstructionOperands.property(layer!.gdObject, side) - (<f64>(((horizontal ? layer!.spriteOriginX() : layer!.spriteOriginY()))));
    }
    

    static movingCenter(layer: GDGameLayer | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let origin: i32 = (horizontal ? layer!.spriteOriginX() : layer!.spriteOriginY()); if (JThrowable.pending !== null) return 0.0;
        if (origin == 0) {
            return GDInstructionOperands.property(layer!.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        } if (JThrowable.pending !== null) return 0.0;
        return ((horizontal ? layer!.gdObject!.X() + (<f64>(layer!.gdObject!.width)) * 0.5 : layer!.gdObject!.Y() + (<f64>(layer!.gdObject!.height)) * 0.5)) - origin;
    }
    

    static distanceToClosestEdge(center: GDGameLayer | null, moving: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let x: f64 = GDInstructionOperands.movingCenter(moving, true); if (JThrowable.pending !== null) return 0.0;
        let y: f64 = GDInstructionOperands.movingCenter(moving, false); if (JThrowable.pending !== null) return 0.0;
        let left: f64 = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"); if (JThrowable.pending !== null) return 0.0;
        let right: f64 = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"); if (JThrowable.pending !== null) return 0.0;
        let top: f64 = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"); if (JThrowable.pending !== null) return 0.0;
        let bottom: f64 = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"); if (JThrowable.pending !== null) return 0.0;
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return JMath.min(JMath.min(x - left, right - x), JMath.min(y - top, bottom - y));
        } if (JThrowable.pending !== null) return 0.0;
        return JMath.hypot(x - JMath.max(left, JMath.min(right, x)), y - JMath.max(top, JMath.min(bottom, y)));
    }
    

    rectangleObjects(name: string | null): void {
        if (JThrowable.pending !== null) return;
        if ((this.arguments_!.get(name) instanceof GDGameLayer)) { if (JThrowable.pending !== null) return;
            this.other!.clear(); if (JThrowable.pending !== null) return;
            this.other!.add1(changetype<GDGameLayer | null>(this.arguments_!.get(name))); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.collect(name, this.other); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static property(anyType: GDObject | null, name: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        switch (name) {
            case "Opacity":
                return (<f64>(anyType!.opacity));
            case "CurrentTime":
                return anyType!.video!.time();
            case "Duration":
                return anyType!.video!.duration();
            case "Volume":
                return anyType!.video!.volume_0();
            case "PlaybackSpeed":
                return 1.0;
            case "Width":
                return (<f64>(anyType!.width));
            case "Height":
                return (<f64>(anyType!.height));
            case "X":
                return (<f64>(anyType!.X()));
            case "Y":
                return (<f64>(anyType!.Y()));
            case "BoundingBoxLeft":
                return (<f64>((<f64>(anyType!.X())))) + (<f64>(anyType!.width)) * 0.5 - GDInstructionOperands.halfExtent(anyType, true);
            case "BoundingBoxTop":
                return (<f64>((<f64>(anyType!.Y())))) + (<f64>(anyType!.height)) * 0.5 - GDInstructionOperands.halfExtent(anyType, false);
            case "CenterX":
            case "BoundingBoxCenterX":
                return (<f64>((<f64>(anyType!.X())))) + (<f64>(anyType!.width)) * (0.5 - anyType!.maskAnchorX);
            case "CenterY":
            case "BoundingBoxCenterY":
                return (<f64>((<f64>(anyType!.Y())))) + (<f64>(anyType!.height)) * (0.5 - anyType!.maskAnchorY);
            case "BoundingBoxRight":
                return (<f64>((<f64>(anyType!.X())))) + (<f64>(anyType!.width)) * 0.5 + GDInstructionOperands.halfExtent(anyType, true);
            case "BoundingBoxBottom":
                return (<f64>((<f64>(anyType!.Y())))) + (<f64>(anyType!.height)) * 0.5 + GDInstructionOperands.halfExtent(anyType, false);
            case "Animation":
                return (<f64>(anyType!.animation));
            case "AnimationSpeedScale":
                return (<f64>(anyType!.timeScale));
            case "SpineObject::Animation":
            case "SpineObject::SpineObject::Animation":
                return (<f64>(anyType!.animationMixingDuration));
            case "ZOrder":
                return (<f64>(anyType!.zOrder - anyType!.placementDepthBase));
            case "Direction":
                return (<f64>(anyType!.directionOrAngle()));
            case "ScaleX":
                return (<f64>(anyType!.scaleX));
            case "ScaleY":
                return (<f64>(anyType!.scaleY));
            case "Angle":
                return (<f64>(anyType!.Angle_0()));
            default:
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Object property ") + jstr(name))); return 0.0; }
        } if (JThrowable.pending !== null) return 0.0;
        return 0.0;
    }
    

    static operator(expression: string | null, operators: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let depth: i32 = 0;
        let last: i32 = -1;
        let quoted: bool = false;
        for (let i: i32 = 0; (i < JString.length0(expression)) && JThrowable.pending === null; i++) {
            let ch: u16 = JString.charAt1(expression, i); if (JThrowable.pending !== null) return 0;
            if (quoted && ch == (<u16>0x5C)) {
                i++;
                continue;
            }
            if (ch == (<u16>0x22)) {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == (<u16>0x28) || ch == (<u16>0x5B)) {
                depth++;
            }
            if (ch == (<u16>0x29) || ch == (<u16>0x5D)) {
                depth--;
            }
            if (depth < 0) {
                { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unbalanced expression ") + jstr(expression))); return 0; }
            } if (JThrowable.pending !== null) return 0;
            if (depth == 0 && JString.indexOf1(operators, ch) >= 0) { if (JThrowable.pending !== null) return 0;
                let previous: i32 = i - 1;
                while ((previous >= 0 && JCharacter.isWhitespace(JString.charAt1(expression, previous))) && JThrowable.pending === null) {
                    previous--;
                } if (JThrowable.pending !== null) return 0;
                if (previous < 0 || JString.indexOf1("+-*/(", JString.charAt1(expression, previous)) >= 0) { if (JThrowable.pending !== null) return 0;
                    continue;
                } if (JThrowable.pending !== null) return 0;
                if (previous > 0 && JString.indexOf1("eE", JString.charAt1(expression, previous)) >= 0 && JCharacter.isDigit(JString.charAt1(expression, previous - 1)) && (ch == (<u16>0x2B) || ch == (<u16>0x2D))) { if (JThrowable.pending !== null) return 0;
                    continue;
                } if (JThrowable.pending !== null) return 0;
                last = i;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        if (depth != 0 || quoted) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unbalanced expression ") + jstr(expression))); return 0; }
        } if (JThrowable.pending !== null) return 0;
        return last;
    }
    

    static term(value: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let term: string | null = JString.trim0(value); if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(term, "this.gdUtil.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(term, JString.length0("this.gdUtil."));
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(term, "gdUtil.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(term, JString.length0("gdUtil."));
        } if (JThrowable.pending !== null) return null;
        return term;
    }
    

    static path(value: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let name: string | null = JString.trim0(value); if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(name, "this.globals.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(name, JString.length0("this.globals."));
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(name, "this.gameGlobals.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(name, JString.length0("this.gameGlobals."));
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(name, "globals.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(name, JString.length0("globals."));
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(name, "gameGlobals.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(name, JString.length0("gameGlobals."));
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(name, "this.")) { if (JThrowable.pending !== null) return null;
            return JString.substring1(name, JString.length0("this."));
        } if (JThrowable.pending !== null) return null;
        return name;
    }
    

    scope(expression: string | null): Object | null {
        if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(expression, "this.gameGlobals.") || JString.startsWith1(expression, "gameGlobals.")) { if (JThrowable.pending !== null) return null;
            return this.game;
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(expression, "this.") || JString.startsWith1(expression, "globals.")) { if (JThrowable.pending !== null) return null;
            return this.scene;
        } if (JThrowable.pending !== null) return null;
        return this.owner(expression);
    }
    

    static stringValue(value: Object | null): string | null {
        if (JThrowable.pending !== null) return null;
        if ((value instanceof JNumber)) {
            let number: JNumber | null = changetype<JNumber | null>(value);
            if (number!.doubleValue() == number!.longValue()) { if (JThrowable.pending !== null) return null;
                return JLong.toString1(number!.longValue());
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JString.valueOf1(value);
    }
    

    variableText(owner: Object | null, path: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let open: i32 = JString.indexOf1(path, (<u16>0x5B)); if (JThrowable.pending !== null) return null;
        if (open > 0 && JString.endsWith1(path, "]") && !JString.contains1(path, "][")) { if (JThrowable.pending !== null) return null;
            let base: string | null = JString.substring2(path, 0, open); if (JThrowable.pending !== null) return null;
            if (this.variables!.has(owner, base)) { if (JThrowable.pending !== null) return null;
                let array: Object | null = this.variables!.get(owner, base); if (JThrowable.pending !== null) return null;
                if (jnp(JObject.jclassOf(array)).isArray()) { if (JThrowable.pending !== null) return null;
                    let index: i32 = JMath.toInt(this.number(JString.substring2(path, open + 1, JString.length0(path) - 1))); if (JThrowable.pending !== null) return null;
                    if (index < 0 || index >= Array.getLength(array)) { if (JThrowable.pending !== null) return null;
                        return "";
                    } if (JThrowable.pending !== null) return null;
                    return GDInstructionOperands.stringValue(Array.get(array, index));
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (!this.variables!.has(owner, path)) { if (JThrowable.pending !== null) return null;
            return "";
        } if (JThrowable.pending !== null) return null;
        return GDInstructionOperands.stringValue(this.variables!.get(owner, path));
    }
    

    static channel(hue: f64, saturation: f64, lightness: f64, offset: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let k: f64 = ((<f64>(offset)) + hue / 30.0) % 12.0; if (JThrowable.pending !== null) return 0;
        let amplitude: f64 = saturation * JMath.min(lightness, 1.0 - lightness); if (JThrowable.pending !== null) return 0;
        let factor: f64 = JMath.max(-1, JMath.min(1, JMath.min(k - 3.0, 9.0 - k))); if (JThrowable.pending !== null) return 0;
        return (<i32>(JMath.round(255.0 * (lightness - amplitude * factor))));
    }
    

    rgbMean(arguments_: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let last: i32 = GDInstructionOperands.operator(arguments_, ","); if (JThrowable.pending !== null) return null;
        let first: i32 = GDInstructionOperands.operator(JString.substring2(arguments_, 0, last), ","); if (JThrowable.pending !== null) return null;
        let low: i32 = GDRichText.rgb(this.text(JString.substring2(arguments_, 0, first))); if (JThrowable.pending !== null) return null;
        let high: i32 = GDRichText.rgb(this.text(JString.substring2(arguments_, first + 1, last))); if (JThrowable.pending !== null) return null;
        let ratio: f64 = this.number(JString.substring1(arguments_, last + 1)); if (JThrowable.pending !== null) return null;
        let color: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
        for (let shift: i32 = 16; shift >= 0; shift -= 8) {
            if (shift < 16) {
                color!.append1((<u16>0x3B)); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            let a: i32 = (low >>> shift) & 255;
            let b: i32 = (high >>> shift) & 255;
            color!.append1(JMath.max(0, JMath.min(255, (<i32>(JMath.round((<f64>(a)) + ratio * (<f64>((b - a))))))))); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(color);
    }
    

    hslToRgb(arguments_: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let last: i32 = GDInstructionOperands.operator(arguments_, ","); if (JThrowable.pending !== null) return null;
        if (last <= 0) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Expected HSL components")); return null; }
        } if (JThrowable.pending !== null) return null;
        let first: i32 = GDInstructionOperands.operator(JString.substring2(arguments_, 0, last), ","); if (JThrowable.pending !== null) return null;
        if (first <= 0 || GDInstructionOperands.operator(JString.substring2(arguments_, 0, first), ",") >= 0) { if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Expected three HSL components")); return null; }
        } if (JThrowable.pending !== null) return null;
        let hue: f64 = (this.number(JString.substring2(arguments_, 0, first)) % 360.0 + 360.0) % 360.0; if (JThrowable.pending !== null) return null;
        let saturation: f64 = JMath.max(0, JMath.min(100, this.number(JString.substring2(arguments_, first + 1, last)))) / 100.0; if (JThrowable.pending !== null) return null;
        let lightness: f64 = JMath.max(0, JMath.min(100, this.number(JString.substring1(arguments_, last + 1)))) / 100.0; if (JThrowable.pending !== null) return null;
        return jstr(jstr(jstr(jstr(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + jstr(";")) + jstr(GDInstructionOperands.channel(hue, saturation, lightness, 8))) + jstr(";")) + jstr(GDInstructionOperands.channel(hue, saturation, lightness, 4));
    }
    

    cameraLayer(arguments_: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let comma: i32 = GDInstructionOperands.operator(arguments_, ","); if (JThrowable.pending !== null) return null;
        return this.text((comma < 0 ? arguments_ : JString.substring2(arguments_, 0, comma)));
    }
    

    structurePath(raw: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let path: string | null = GDInstructionOperands.path(raw); if (JThrowable.pending !== null) return null;
        let result: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
        let start: i32 = 0;
        let open: i32 = JString.indexOf1(path, (<u16>0x5B)); if (JThrowable.pending !== null) return null;
        while (open >= 0) {
            let end: i32 = JString.indexOf2(path, (<u16>0x5D), open); if (JThrowable.pending !== null) return null;
            if (end == -1) {
                return path;
            }
            let identifier: string | null = JString.substring2(path, open + 1, end); if (JThrowable.pending !== null) return null;
            let base: string | null = JString.substring2(path, 0, open); if (JThrowable.pending !== null) return null;
            let arrayOwner: Object | null = this.owner(base); if (JThrowable.pending !== null) return null;
            if (start == 0 && this.variables!.has(arrayOwner, base) && jnp(JObject.jclassOf(this.variables!.get(arrayOwner, base))).isArray()) { if (JThrowable.pending !== null) return null;
                jnp(jnp(result!.append1(base)).append((<u16>0x2E))).append(JMath.toInt(this.number(identifier))); if (JThrowable.pending !== null) return null;
            } else { if (JThrowable.pending !== null) return null; if (JString.indexOf1(identifier, (<u16>0x2E)) > 0 && !JString.startsWith1(identifier, "\"")) { if (JThrowable.pending !== null) return null;
                jnp(jnp(result!.append3(path, start, open)).append((<u16>0x2E))).append(this.text(identifier)); if (JThrowable.pending !== null) return null;
            } else { if (JThrowable.pending !== null) return null; if (this.arguments_!.containsKey(identifier)) { if (JThrowable.pending !== null) return null;
                jnp(jnp(result!.append3(path, start, open)).append((<u16>0x2E))).append(this.arguments_!.get(identifier)); if (JThrowable.pending !== null) return null;
            } else { if (JThrowable.pending !== null) return null; if (JString.startsWith1(identifier, "\"") || JString.endsWith1(identifier, ")")) { if (JThrowable.pending !== null) return null;
                jnp(jnp(result!.append3(path, start, open)).append((<u16>0x2E))).append(this.text(identifier)); if (JThrowable.pending !== null) return null;
            } else { if (JThrowable.pending !== null) return null;
                jnp(jnp(result!.append3(path, start, open)).append((<u16>0x2E))).append(identifier); if (JThrowable.pending !== null) return null;
            } } } } if (JThrowable.pending !== null) return null;
            start = end + 1;
            { const jt = JString.indexOf2(path, (<u16>0x5B), start); if (JThrowable.pending !== null) return null; open = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(result!.append1(JString.substring1(path, start)));
    }
    

    objectText(name: string | null, field: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        this.collect(name, this.other); if (JThrowable.pending !== null) return null;
        if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
            return "";
        } if (JThrowable.pending !== null) return null;
        let owner: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return null;
        return (this.variables!.has(owner, field) ? this.variableText(owner, field) : "");
    }
    

    choose(argument: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let choices: StaticArray<string | null> | null = JString.split2(jsnp(this.text(argument)), ",", -1); if (JThrowable.pending !== null) return null;
        return JArrays.get(choices, this.util!.Random_1_int(choices!.length - 1));
    }
    

    static parseChoice(raw: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let value: string | null = JString.trim0(raw); if (JThrowable.pending !== null) return 0.0;
        let index: i32 = (JString.startsWith1(value, "+") || JString.startsWith1(value, "-") ? 1 : 0); if (JThrowable.pending !== null) return 0.0;
        let start: i32 = index;
        while ((index < JString.length0(value) && JString.charAt1(value, index) >= (<u16>0x30) && JString.charAt1(value, index) <= (<u16>0x39)) && JThrowable.pending === null) {
            index++;
        } if (JThrowable.pending !== null) return 0.0;
        let digits: i32 = index - start;
        if (index < JString.length0(value) && JString.charAt1(value, index) == (<u16>0x2E)) { if (JThrowable.pending !== null) return 0.0;
            index++;
            while ((index < JString.length0(value) && JString.charAt1(value, index) >= (<u16>0x30) && JString.charAt1(value, index) <= (<u16>0x39)) && JThrowable.pending === null) {
                index++;
                digits++;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if (digits == 0) {
            return JDouble.NaN;
        }
        if (index < JString.length0(value) && (JString.charAt1(value, index) == (<u16>0x45) || JString.charAt1(value, index) == (<u16>0x65))) { if (JThrowable.pending !== null) return 0.0;
            let exp: i32 = index++;
            if (index < JString.length0(value) && (JString.charAt1(value, index) == (<u16>0x2D) || JString.charAt1(value, index) == (<u16>0x2B))) { if (JThrowable.pending !== null) return 0.0;
                index++;
            } if (JThrowable.pending !== null) return 0.0;
            let after: i32 = index;
            while ((index < JString.length0(value) && JString.charAt1(value, index) >= (<u16>0x30) && JString.charAt1(value, index) <= (<u16>0x39)) && JThrowable.pending === null) {
                index++;
            } if (JThrowable.pending !== null) return 0.0;
            if (index == after) {
                index = exp;
            }
        } if (JThrowable.pending !== null) return 0.0;
        return JDouble.parseDouble(JString.substring2(value, 0, index));
    }
    

    digits(value: i64, size: i32): string | null {
        if (JThrowable.pending !== null) return null;
        let text: string | null = JLong.toString1(value); if (JThrowable.pending !== null) return null;
        return (JString.length0(text) < size ? jstr(JString.substring2("000", 0, size - JString.length0(text))) + jstr(text) : text);
    }
    

    text(value: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let expression: string | null = GDInstructionOperands.term(value); if (JThrowable.pending !== null) return null;
        if (JString.isEmpty0(expression) || JString.equals1(expression, "EMPTY_STRING")) { if (JThrowable.pending !== null) return null;
            return "";
        } if (JThrowable.pending !== null) return null;
        let plus: i32 = GDInstructionOperands.operator(expression, "+"); if (JThrowable.pending !== null) return null;
        if (plus > 0) {
            return jstr(this.text(JString.substring2(expression, 0, plus))) + jstr(this.text(JString.substring1(expression, plus + 1)));
        } if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(expression, "\"")) { if (JThrowable.pending !== null) return null;
            return GDInstructionOperands.unquote(expression);
        } if (JThrowable.pending !== null) return null;
        if (JString.endsWith1(expression, ".ClickedButtonId()")) { if (JThrowable.pending !== null) return null;
            let objectName: string | null = GDInstructionOperands.path(JString.substring2(expression, 0, JString.indexOf1(expression, ".ClickedButtonId()"))); if (JThrowable.pending !== null) return null;
            return this.state!.titleClicks!.getOrDefault(objectName, "");
        } if (JThrowable.pending !== null) return null;
        let open: i32 = JString.indexOf1(expression, (<u16>0x28)); if (JThrowable.pending !== null) return null;
        if (open >= 0 && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return null;
            let function_: string | null = JString.substring2(expression, 0, open); if (JThrowable.pending !== null) return null;
            let arg: string | null = JString.trim0(jsnp(JString.substring2(expression, open + 1, JString.length0(expression) - 1))); if (JThrowable.pending !== null) return null;
            if (JString.startsWith1(function_, "DialogueTree::")) { if (JThrowable.pending !== null) return null;
                let operation: string | null = GDInstructionOperands.term(JString.substring1(function_, JString.length0("DialogueTree::"))); if (JThrowable.pending !== null) return null;
                if (JString.equals1("Option", operation)) { if (JThrowable.pending !== null) return null;
                    return this.state!.dialogue!.option(JMath.toInt(this.number(arg)));
                } if (JThrowable.pending !== null) return null;
                if (JString.equals1("OptionsCount", operation)) { if (JThrowable.pending !== null) return null;
                    return JInteger.toString1(this.state!.dialogue!.optionCount());
                } if (JThrowable.pending !== null) return null;
                return this.state!.dialogue!.expression(operation, GDInstructionOperands.unquote(arg));
            } if (JThrowable.pending !== null) return null;
            if (JString.endsWith1(function_, ".PickedChoice") || JString.endsWith1(function_, ".FocusedChoice") || JString.endsWith1(function_, ".Speaker") || JString.endsWith1(function_, ".Portrait")) { if (JThrowable.pending !== null) return null;
                this.collect(JString.substring2(function_, 0, JString.indexOf1(function_, (<u16>0x2E))), this.other); if (JThrowable.pending !== null) return null;
                if (!this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                    let box: GDDialogueBox | null = jnp(this.sourceLayer(this.other)).dialogueBox; if (JThrowable.pending !== null) return null;
                    if (box != GDDialogueBox.EMPTY) {
                        if (JString.endsWith1(function_, ".PickedChoice")) { if (JThrowable.pending !== null) return null;
                            return box!.picked(this.state!.frameIndex());
                        } if (JThrowable.pending !== null) return null;
                        if (JString.endsWith1(function_, ".FocusedChoice")) { if (JThrowable.pending !== null) return null;
                            return box!.focusedChoice();
                        } if (JThrowable.pending !== null) return null;
                        if (JString.endsWith1(function_, ".Speaker")) { if (JThrowable.pending !== null) return null;
                            return box!.speaker();
                        } if (JThrowable.pending !== null) return null;
                        return box!.portrait();
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            if (JString.endsWith1(function_, ".SelectedItem") || JString.endsWith1(function_, ".LockedItemChoice") || JString.endsWith1(function_, ".FocusedItem")) { if (JThrowable.pending !== null) return null;
                this.collect(JString.substring2(function_, 0, JString.indexOf1(function_, (<u16>0x2E))), this.other); if (JThrowable.pending !== null) return null;
                if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                    return "";
                } if (JThrowable.pending !== null) return null;
                let owner: GDGameLayer | null = this.sourceLayer(this.other); if (JThrowable.pending !== null) return null;
                if (owner!.characterSelector != GDCharacterSelector.EMPTY) {
                    if (JString.endsWith1(function_, ".LockedItemChoice")) { if (JThrowable.pending !== null) return null;
                        return owner!.characterSelector!.lockedChoice();
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".FocusedItem")) { if (JThrowable.pending !== null) return null;
                        return owner!.characterSelector!.focused();
                    } if (JThrowable.pending !== null) return null;
                    return owner!.characterSelector!.selected();
                } if (JThrowable.pending !== null) return null;
                return this.variableText(owner!.gdObject, "SelectedItemId");
            } if (JThrowable.pending !== null) return null;
            if (JString.endsWith1(function_, ".ItemIcon") || JString.endsWith1(function_, ".EquippedItem") || JString.endsWith1(function_, ".FailureReason")) { if (JThrowable.pending !== null) return null;
                this.collect(JString.substring2(function_, 0, JString.indexOf1(function_, (<u16>0x2E))), this.other); if (JThrowable.pending !== null) return null;
                if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                    return "";
                } if (JThrowable.pending !== null) return null;
                let shop: GDShopDialog | null = jnp(this.other!.get(0)).shop; if (JThrowable.pending !== null) return null;
                if (JString.endsWith1(function_, ".FailureReason")) { if (JThrowable.pending !== null) return null;
                    return shop!.failure();
                } if (JThrowable.pending !== null) return null;
                return (JString.endsWith1(function_, ".ItemIcon") ? shop!.image(this.text(arg)) : shop!.equipped(this.text(arg)));
            } if (JThrowable.pending !== null) return null;
            if (JString.equals1(function_, "SettingsDialog::ChoiceValue") || JString.equals1(function_, "SettingsDialog::this.gdUtil.ChoiceValue")) { if (JThrowable.pending !== null) return null;
                return this.state!.dialogs!.label(this.text(arg));
            } if (JThrowable.pending !== null) return null;
            if (JString.contains1(function_, ".Swipe::") && JString.endsWith1(function_, "Average4Direction")) { if (JThrowable.pending !== null) return null;
                return this.state!.objectSwipe!.average(false);
            } if (JThrowable.pending !== null) return null;
            if (JString.contains1(function_, ".Swipe::") && JString.endsWith1(function_, "Average8Direction")) { if (JThrowable.pending !== null) return null;
                return this.state!.objectSwipe!.average(true);
            } if (JThrowable.pending !== null) return null;
            switch (function_) {
                case "":
                    return this.text(arg);
                case "FileSystem.DesktopPath":
                case "FileSystem::DesktopPath":
                case "FileSystem::this.gdUtil.DesktopPath":
                    return jnp<GDDirectories | null>(GDDirectories.getInstance()).desktopPath();
                case "FileSystem.DocumentsPath":
                case "FileSystem::DocumentsPath":
                case "FileSystem::this.gdUtil.DocumentsPath":
                    return jnp<GDDirectories | null>(GDDirectories.getInstance()).documentsPath();
                case "FileSystem.PathDelimiter":
                case "FileSystem::PathDelimiter":
                case "FileSystem::this.gdUtil.PathDelimiter":
                    return JString.valueOf1(FileSystem.PathDelimiter());
                case "FileSystem.UserHomePath":
                case "FileSystem::UserHomePath":
                case "FileSystem::this.gdUtil.UserHomePath":
                    return FileSystem.UserHomePath();
                case "FileSystem.DirectoryName":
                case "FileSystem::DirectoryName":
                case "FileSystem::this.gdUtil.DirectoryName":
                    return FileSystem.DirectoryName(this.text(arg));
                case "FileSystem.ExtensionName":
                case "FileSystem::ExtensionName":
                case "FileSystem::this.gdUtil.ExtensionName":
                    return FileSystem.ExtensionName(this.text(arg));
                case "LastPressedKey":
                    return this.state!.lastPressedKey();
                case "Toolbar::SelectedTool":
                case "Toolbar::this.gdUtil.SelectedTool":
                    return this.state!.selectedTool;
                case "NewLine":
                    return "\n";
                case "GetArgumentAsString":
                    return GDInstructionOperands.stringValue(this.arguments_!.getOrDefault(GDInstructionOperands.unquote(arg), ""));
                case "VariableString":
                    return this.variableText(this.scope(arg), (JString.contains1(arg, "[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));
                case "GlobalVariableString":
                    let globalTextPath: string | null = (JString.contains1(arg, "][") || JString.contains1(arg, ".") ? this.structurePath(arg) : GDInstructionOperands.path(arg)); if (JThrowable.pending !== null) return null;
                    if (this.game!.implicitStructureStrings!.containsKey(globalTextPath)) { if (JThrowable.pending !== null) return null;
                        return this.game!.implicitStructureStrings!.get(globalTextPath);
                    } if (JThrowable.pending !== null) return null;
                    return this.variableText(this.game, globalTextPath);
                case "Choose::RandomString":
                case "Choose::this.gdUtil.RandomString":
                    return this.choose(arg);
                case "ArrayTools::Join":
                case "ArrayTools::this.gdUtil.Join":
                    let comma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return null;
                    let source: string | null = JString.trim0(jsnp(JString.substring2(arg, 0, comma))); if (JThrowable.pending !== null) return null;
                    let values: Object | null = this.variables!.get(this.scope(source), GDInstructionOperands.path(source)); if (JThrowable.pending !== null) return null;
                    if (!((values != null /* Java instanceof an array type */))) {
                        return "";
                    }
                    return JString.join2(this.text(JString.substring1(arg, comma + 1)), changetype<StaticArray<string | null> | null>(values));
                case "StrReplaceAll":
                case "StrReplaceOne":
                    let last: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return null;
                    let first: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, last), ","); if (JThrowable.pending !== null) return null;
                    let whole: string | null = this.text(JString.substring2(arg, 0, first)); if (JThrowable.pending !== null) return null;
                    let find: string | null = this.text(JString.substring2(arg, first + 1, last)); if (JThrowable.pending !== null) return null;
                    let replacement: string | null = this.text(JString.substring1(arg, last + 1)); if (JThrowable.pending !== null) return null;
                    if (JString.equals1(function_, "StrReplaceAll")) { if (JThrowable.pending !== null) return null;
                        return JString.replace2(whole, find, replacement);
                    } if (JThrowable.pending !== null) return null;
                    let found: i32 = JString.indexOf1(whole, find); if (JThrowable.pending !== null) return null;
                    return (found < 0 ? whole : jstr(jstr(JString.substring2(whole, 0, found)) + jstr(replacement)) + jstr(JString.substring1(whole, found + JString.length0(find))));
                case "SubStr":
                    let end: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return null;
                    let split: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, end), ","); if (JThrowable.pending !== null) return null;
                    let original: string | null = this.text(JString.substring2(arg, 0, split)); if (JThrowable.pending !== null) return null;
                    let begin: i32 = JMath.min(JString.length0(original), JMath.max(0, JMath.toInt(this.number(JString.substring2(arg, split + 1, end))))); if (JThrowable.pending !== null) return null;
                    let length: i32 = JMath.max(0, JMath.toInt(this.number(JString.substring1(arg, end + 1)))); if (JThrowable.pending !== null) return null;
                    return JString.substring2(original, begin, begin + JMath.min(length, JString.length0(original) - begin));
                case "VoiceRecognition::RetrieveStatus":
                case "VoiceRecognition::this.gdUtil.RetrieveStatus":
                    return this.state!.voiceRecognition!.status();
                case "VoiceRecognition::RetrieveError":
                case "VoiceRecognition::this.gdUtil.RetrieveError":
                    return this.state!.voiceRecognition!.error();
                case "VoiceRecognition::RetrievetResultText":
                case "VoiceRecognition::this.gdUtil.RetrievetResultText":
                    return this.state!.voiceRecognition!.result();
                case "Gamepads::this.gdUtil.GamepadType":
                    return this.state!.gamepadType(JMath.toInt(this.number(arg)));
                case "Gamepads::this.gdUtil.LastButtonString":
                    let layoutComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return null;
                    return this.state!.lastGamepadButton(JMath.toInt(this.number(JString.substring2(arg, 0, layoutComma))), this.text(JString.substring1(arg, layoutComma + 1)));
                case "CommonUtils::this.gdUtil.ToLocaleString":
                    return jnp(NumberFormat.getNumberInstance()).format(this.number(arg));
                case "TimeFormatter::ClipTime":
                case "TimeFormatter::this.gdUtil.ClipTime":
                    {
                        let seconds: i64 = JMath.max((<i64>0), JMath.round(this.number(arg))); if (JThrowable.pending !== null) return null;
                        let partial: string | null = jstr(jstr(this.digits(seconds / (<i64>60) % (<i64>60), 2)) + jstr(":")) + jstr(this.digits(seconds % (<i64>60), 2)); if (JThrowable.pending !== null) return null;
                        return (seconds < (<i64>3600) ? partial : jstr(jstr(this.digits(seconds / (<i64>3600), 2)) + jstr(":")) + jstr(partial));
                    } if (JThrowable.pending !== null) return null;
                case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000":
                    let millis: i64 = JMath.floorMod(JMath.toLong((this.number(arg) * 1000.0)), (<i64>86400000)); if (JThrowable.pending !== null) return null;
                    let clock: string | null = jstr(jstr(jstr(jstr(jstr(jstr(this.digits(millis / (<i64>3600000), 2)) + jstr(":")) + jstr(this.digits(millis / (<i64>60000) % (<i64>60), 2))) + jstr(":")) + jstr(this.digits(millis / (<i64>1000) % (<i64>60), 2))) + jstr(".")) + jstr(this.digits(millis % (<i64>1000), 3)); if (JThrowable.pending !== null) return null;
                    return (millis < (<i64>3600000) ? JString.substring1(clock, 3) : clock);
                case "PlayerAuthentication::this.gdUtil.Username":
                    return "";
                case "SwipeGesture::Layer":
                case "SwipeGesture::this.gdUtil.Layer":
                    return this.state!.swipe!.layer;
                case "LargeNumberToString":
                case "ToString":
                    return GDInstructionOperands.stringValue(jbox(this.number(arg)));
                case "PlayingCard::Color":
                case "PlayingCard::this.gdUtil.Color":
                    return GDInstructionOperands.cardColor(this.number(arg));
                case "ColorConversion::HslToRgb":
                case "ColorConversion::this.gdUtil.HslToRgb":
                    return this.hslToRgb(arg);
                case "ColorConversion::RgbMean":
                case "ColorConversion::this.gdUtil.RgbMean":
                    return this.rgbMean(arg);
                default:
                    if (JString.endsWith1(function_, ".VariableString") && this.selected < this.selection!.size()) { if (JThrowable.pending !== null) return null;
                        let anyType: GDObject | null = jnp(this.selection!.get(this.selected)).gdObject; if (JThrowable.pending !== null) return null;
                        if (JString.equals1(function_, jstr(anyType!.name) + jstr(".VariableString"))) { if (JThrowable.pending !== null) return null;
                            return this.variableText(anyType, GDInstructionOperands.path(arg));
                        } if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".AnimationName")) { if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.length0(function_) - JString.length0(".AnimationName")), this.other); if (JThrowable.pending !== null) return null;
                        if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                            return "";
                        } if (JThrowable.pending !== null) return null;
                        let anyType: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return null;
                        return anyType!.getAnimationFromIndex(anyType!.animation);
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".ObjectName")) { if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.length0(function_) - JString.length0(".ObjectName")), this.other); if (JThrowable.pending !== null) return null;
                        return (this.other!.isEmpty() ? "" : jnp(this.other!.get(0)).gdObject!.name);
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".String")) { if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.length0(function_) - JString.length0(".String")), this.other); if (JThrowable.pending !== null) return null;
                        return (this.other!.isEmpty() ? "" : jnp(this.other!.get(0)).Text());
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, "GDGameLayer.Text")) { if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.length0(function_) - JString.length0("GDGameLayer.Text")), this.other); if (JThrowable.pending !== null) return null;
                        return (this.other!.isEmpty() ? "" : jnp(this.sourceLayer(this.other)).Text());
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".VariableString")) { if (JThrowable.pending !== null) return null;
                        return this.objectText(JString.substring2(function_, 0, JString.indexOf1(function_, (<u16>0x2E))), arg);
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".Animation::Name") || JString.endsWith1(function_, ".Animation::this.gdUtil.Name")) { if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.indexOf1(function_, (<u16>0x2E))), this.other); if (JThrowable.pending !== null) return null;
                        if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                            return "";
                        } if (JThrowable.pending !== null) return null;
                        let animated: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return null;
                        return animated!.getAnimationFromIndex(animated!.animation);
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".AnimationName")) { if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.length0(function_) - JString.length0(".AnimationName")), this.other); if (JThrowable.pending !== null) return null;
                        if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                            return "";
                        } if (JThrowable.pending !== null) return null;
                        let anyType: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return null;
                        return anyType!.getAnimationFromIndex(anyType!.animation);
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".ObjectName")) { if (JThrowable.pending !== null) return null;
                        if (!JString.isEmpty0(this.state!.clickedObject)) { if (JThrowable.pending !== null) return null;
                            return this.state!.clickedObject;
                        } if (JThrowable.pending !== null) return null;
                        this.collect(JString.substring2(function_, 0, JString.length0(function_) - 11), this.other); if (JThrowable.pending !== null) return null;
                        return (this.other!.isEmpty() ? "" : jnp(this.other!.get(0)).gdObject!.name);
                    } if (JThrowable.pending !== null) return null;
                    if (JString.endsWith1(function_, ".Layer")) { if (JThrowable.pending !== null) return null;
                        let name: string | null = JString.substring2(function_, 0, JString.length0(function_) - 6); if (JThrowable.pending !== null) return null;
                        if ((this.arguments_!.get(name) instanceof GDGameLayer)) { if (JThrowable.pending !== null) return null;
                            return jnp((changetype<GDGameLayer | null>(this.arguments_!.get(name)))).gdObject!.gdLayerName;
                        } if (JThrowable.pending !== null) return null;
                        if (this.selected < this.selection!.size() && JString.equals1(name, jnp(this.selection!.get(this.selected)).gdObject!.name)) { if (JThrowable.pending !== null) return null;
                            return jnp(this.selection!.get(this.selected)).gdObject!.gdLayerName;
                        } if (JThrowable.pending !== null) return null;
                        this.collect(name, this.other); if (JThrowable.pending !== null) return null;
                        return (this.other!.isEmpty() ? "" : jnp(this.other!.get(0)).gdObject!.gdLayerName);
                    } if (JThrowable.pending !== null) return null;
                    return GDInstructionOperands.stringValue(jbox(this.number(expression)));
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        if (this.state!.eventNumbers!.containsKey(expression)) { if (JThrowable.pending !== null) return null;
            return GDInstructionOperands.stringValue(this.state!.eventNumbers!.get(expression));
        } if (JThrowable.pending !== null) return null;
        if (this.arguments_!.containsKey(expression)) { if (JThrowable.pending !== null) return null;
            return GDInstructionOperands.stringValue(this.arguments_!.get(expression));
        } if (JThrowable.pending !== null) return null;
        let name: string | null = GDInstructionOperands.path(expression); if (JThrowable.pending !== null) return null;
        let separator: i32 = JString.indexOf1(expression, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
        if (separator > 0 && !JString.startsWith1(expression, "this.") && !JString.startsWith1(expression, "globals.") && !JString.startsWith1(expression, "gameGlobals.")) { if (JThrowable.pending !== null) return null;
            this.collect(JString.substring2(expression, 0, separator), this.other); if (JThrowable.pending !== null) return null;
            if (!this.other!.isEmpty()) { if (JThrowable.pending !== null) return null;
                let data: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return null;
                let property: string | null = JString.substring1(expression, separator + 1); if (JThrowable.pending !== null) return null;
                let arrayStart: i32 = JString.indexOf1(property, (<u16>0x5B)); if (JThrowable.pending !== null) return null;
                if (arrayStart > 0 && JString.endsWith1(property, "]") && this.variables!.has(data, JString.substring2(property, 0, arrayStart))) { if (JThrowable.pending !== null) return null;
                    return this.variableText(data, property);
                } if (JThrowable.pending !== null) return null;
                if (this.variables!.has(data, property)) { if (JThrowable.pending !== null) return null;
                    return this.variableText(data, property);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let bracket: i32 = JString.indexOf1(name, (<u16>0x5B)); if (JThrowable.pending !== null) return null;
        if (bracket > 0 && JString.endsWith1(name, "]") && this.variables!.has(this.owner(name), JString.substring2(name, 0, bracket))) { if (JThrowable.pending !== null) return null;
            return this.variableText(this.owner(name), name);
        } if (JThrowable.pending !== null) return null;
        let close: i32 = JString.indexOf2(name, "].", bracket + 1); if (JThrowable.pending !== null) return null;
        if (bracket > 0 && close > bracket) {
            let index: i32 = JMath.toInt(this.number(JString.substring2(name, bracket + 1, close))); if (JThrowable.pending !== null) return null;
            let field: string | null = jstr(jstr(JString.substring2(name, 0, bracket + 1)) + jstr(index)) + jstr(JString.substring1(name, close)); if (JThrowable.pending !== null) return null;
            if (this.state!.structureStrings!.containsKey(field)) { if (JThrowable.pending !== null) return null;
                return this.state!.structureStrings!.get(field);
            } if (JThrowable.pending !== null) return null;
            let childPath: string | null = this.structurePath(field); if (JThrowable.pending !== null) return null;
            let childOwner: Object | null = this.scope(expression); if (JThrowable.pending !== null) return null;
            if (this.variables!.has(childOwner, childPath)) { if (JThrowable.pending !== null) return null;
                return this.variableText(childOwner, childPath);
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let scope: Object | null = this.scope(expression); if (JThrowable.pending !== null) return null;
        if (this.variables!.has(scope, name)) { if (JThrowable.pending !== null) return null;
            return this.variableText(scope, name);
        } if (JThrowable.pending !== null) return null;
        let field: i32 = JString.indexOf1(expression, (<u16>0x2E)); if (JThrowable.pending !== null) return null;
        if (field > 0 && JCharacter.isJavaIdentifierStart(JString.charAt1(expression, 0))) { if (JThrowable.pending !== null) return null;
            return this.objectText(JString.substring2(expression, 0, field), JString.substring1(expression, field + 1));
        } if (JThrowable.pending !== null) return null;
        return expression;
    }
    

    numericVariable(scope: Object | null, path: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (scope == changetype<Object | null>(this.scene) && this.state!.sliderNumbers!.containsKey(path)) { if (JThrowable.pending !== null) return 0.0;
            return this.state!.sliderNumbers!.get(path);
        } if (JThrowable.pending !== null) return 0.0;
        if (!this.variables!.has(scope, path)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let value: Object | null = this.variables!.get(scope, path); if (JThrowable.pending !== null) return 0.0;
        if ((value instanceof JNumber)) {
            return (changetype<JNumber | null>(value))!.doubleValue();
        } if (JThrowable.pending !== null) return 0.0;
        if ((value instanceof JBoolean)) {
            return (<f64>((JObject.jequals(true, value) ? 1 : 0)));
        } if (JThrowable.pending !== null) return 0.0;
        let literal: string | null = JString.trim0(jsnp(JObject.jtoString(value))); if (JThrowable.pending !== null) return 0.0;
        if (JString.isEmpty0(literal)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return JDouble.parseDouble(literal);
    }
    

    behaviorValue(layer: GDGameLayer | null, function_: string | null, argument: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let method: string | null = JString.replace2(function_, "::this.gdUtil.", "::"); if (JThrowable.pending !== null) return 0.0;
        if (JString.contains1(method, ".PlayingCard::")) { if (JThrowable.pending !== null) return 0.0;
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), JString.substring1(method, JString.lastIndexOf1(method, "::") + 2));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(method, "::AimingAngle")) { if (JThrowable.pending !== null) return 0.0;
            return jnp(layer!.gdObject!.turret(JString.substring2(method, JString.indexOf1(method, (<u16>0x2E)) + 1, JString.indexOf1(method, "::")))).angle();
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.endsWith1(method, ".PathPainter::IntersectionX") || JString.endsWith1(method, ".PathPainter::IntersectionY")) { if (JThrowable.pending !== null) return 0.0;
            if (this.state!.fieldPaths!.containsKey(layer)) { if (JThrowable.pending !== null) return 0.0;
                let path: GDFieldPath | null = this.state!.fieldPaths!.get(layer); if (JThrowable.pending !== null) return 0.0;
                return (JString.endsWith1(method, "IntersectionX") ? path!.hitX : path!.hitY);
            } if (JThrowable.pending !== null) return 0.0;
            let field: string | null = jstr("__behavior.PathPainter.MarchingSquare") + jstr(JString.substring1(method, JString.indexOf1(method, "::") + 2)); if (JThrowable.pending !== null) return 0.0;
            if (this.variables!.has(layer!.gdObject, field)) { if (JThrowable.pending !== null) return 0.0;
                return this.numericVariable(layer!.gdObject, field);
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unknown behavior expression ") + jstr(function_))); return 0.0; }
        return 0.0;
    }
    

    groupCenter(group: string | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let layers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return 0.0;
        this.collect(JString.trim0(group), layers); if (JThrowable.pending !== null) return 0.0;
        let min_: f64 = JDouble.POSITIVE_INFINITY;
        let max_: f64 = JDouble.NEGATIVE_INFINITY;
        const jiterable_7 = layers;
        const jiterator_7 = jiterable_7!.iterator()!;
        while (jiterator_7.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_7.next());
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return 0.0;
                continue;
            } if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.min(min_, GDInstructionOperands.property(layer!.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop"))); if (JThrowable.pending !== null) return 0.0; min_ = jt; }; if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.max(max_, GDInstructionOperands.property(layer!.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom"))); if (JThrowable.pending !== null) return 0.0; max_ = jt; }; if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return (min_ <= max_ ? (min_ + max_) * 0.5 : 0);
    }
    

    betweenPositions(coordinates: string | null, distance: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let third: i32 = GDInstructionOperands.operator(coordinates, ","); if (JThrowable.pending !== null) return 0.0;
        let second: i32 = GDInstructionOperands.operator(JString.substring2(coordinates, 0, third), ","); if (JThrowable.pending !== null) return 0.0;
        let first: i32 = GDInstructionOperands.operator(JString.substring2(coordinates, 0, second), ","); if (JThrowable.pending !== null) return 0.0;
        let x1: f64 = this.number(JString.substring2(coordinates, 0, first)); if (JThrowable.pending !== null) return 0.0;
        let y1: f64 = this.number(JString.substring2(coordinates, first + 1, second)); if (JThrowable.pending !== null) return 0.0;
        let x2: f64 = this.number(JString.substring2(coordinates, second + 1, third)); if (JThrowable.pending !== null) return 0.0;
        let y2: f64 = this.number(JString.substring1(coordinates, third + 1)); if (JThrowable.pending !== null) return 0.0;
        if (distance) {
            return JMath.hypot(x2 - x1, y2 - y1);
        } if (JThrowable.pending !== null) return 0.0;
        return JMath.toDegrees(JMath.atan2(y2 - y1, x2 - x1));
    }
    

    number(value: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let expression: string | null = GDInstructionOperands.term(value); if (JThrowable.pending !== null) return 0.0;
        if (JString.isEmpty0(expression)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1(expression, "gameTickTimeDelayHelper.startTime") || JString.equals1(expression, "this.gameTickTimeDelayHelper.startTime")) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>(this.util!.globalsGameTickTimeDelayHelper!.startTime));
        } if (JThrowable.pending !== null) return 0.0;
        do {
            { const jrv = JDouble.parseDouble(expression); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JNumberFormatException) {
            let notLiteral: JNumberFormatException | null = changetype<JNumberFormatException | null>(JThrowable.take());
        } if (JThrowable.pending !== null) return 0.0;
        let split: i32 = GDInstructionOperands.operator(expression, "+-"); if (JThrowable.pending !== null) return 0.0;
        if (split < 0) {
            { const jt = GDInstructionOperands.operator(expression, "*/"); if (JThrowable.pending !== null) return 0.0; split = jt; }; if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if (split > 0) {
            let left: f64 = this.number(JString.substring2(expression, 0, split)); if (JThrowable.pending !== null) return 0.0;
            let right: f64 = this.number(JString.substring1(expression, split + 1)); if (JThrowable.pending !== null) return 0.0;
            { const jsel = JString.charAt1(expression, split); if (JThrowable.pending !== null) return 0.0; switch (jsel) {
                case (<u16>0x2B):
                    return left + right;
                case (<u16>0x2D):
                    return left - right;
                case (<u16>0x2A):
                    return left * right;
                default:
                    return left / right;
            } } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.startsWith1(expression, "-")) { if (JThrowable.pending !== null) return 0.0;
            return -this.number(JString.substring1(expression, 1));
        } if (JThrowable.pending !== null) return 0.0;
        let open: i32 = JString.indexOf1(expression, (<u16>0x28)); if (JThrowable.pending !== null) return 0.0;
        if (open >= 0 && JString.endsWith1(expression, ")")) { if (JThrowable.pending !== null) return 0.0;
            let function_: string | null = JString.substring2(expression, 0, open); if (JThrowable.pending !== null) return 0.0;
            let arg: string | null = JString.substring2(expression, open + 1, JString.length0(expression) - 1); if (JThrowable.pending !== null) return 0.0;
            if (JString.contains1(function_, ".Swipe::")) { if (JThrowable.pending !== null) return 0.0;
                return this.state!.objectSwipe!.measure(function_);
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.startsWith1(function_, "SwipeGesture::")) { if (JThrowable.pending !== null) return 0.0;
                return this.state!.swipe!.value(function_, this.state!.sceneTime());
            } if (JThrowable.pending !== null) return 0.0;
            switch (function_) {
                case "Gamepads::GamepadCount":
                case "Gamepads::this.gdUtil.GamepadCount":
                    return (<f64>(this.state!.gamepadCount()));
                case "SpriteMultitouchJoystick::StickAngle":
                case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
                case "SpriteMultitouchJoystick::StickForce":
                case "SpriteMultitouchJoystick::this.gdUtil.StickForce":
                    {
                        let separator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        if (separator < 0) {
                            return 0.0;
                        }
                        return this.state!.touchStick(JMath.toInt(this.number(JString.substring2(arg, 0, separator))), this.text(JString.substring1(arg, separator + 1)), JString.endsWith1(function_, "StickAngle"));
                    } if (JThrowable.pending !== null) return 0.0;
                case "Gamepads::StickAngle":
                case "Gamepads::this.gdUtil.StickAngle":
                case "Gamepads::StickForce":
                case "Gamepads::this.gdUtil.StickForce":
                    {
                        let stickComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        return this.state!.stick_3(JMath.toInt(this.number(JString.substring2(arg, 0, stickComma))), this.text(JString.substring1(arg, stickComma + 1)), JString.endsWith1(function_, "StickAngle"));
                    } if (JThrowable.pending !== null) return 0.0;
                case "Gamepads::LastButtonID":
                case "Gamepads::this.gdUtil.LastButtonID":
                    return (<f64>(this.state!.lastButtonId(JMath.toInt(this.number(arg)))));
                case "Gamepads::AxisValue":
                case "Gamepads::this.gdUtil.AxisValue":
                    {
                        let lastComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        let firstComma: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, lastComma), ","); if (JThrowable.pending !== null) return 0.0;
                        return (<f64>(this.state!.axisValue(JMath.toInt(this.number(JString.substring2(arg, 0, firstComma))), this.text(JString.substring2(arg, firstComma + 1, lastComma)), this.text(JString.substring1(arg, lastComma + 1)))));
                    } if (JThrowable.pending !== null) return 0.0;
                case "SettingsDialog::NumberValue":
                case "SettingsDialog::this.gdUtil.NumberValue":
                    return this.state!.dialogs!.number(this.text(arg));
                case "StrFind":
                    {
                        let separator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        if (separator < 0) {
                            return (<f64>(-1));
                        }
                        let searched: string | null = this.text(JString.substring2(arg, 0, separator)); if (JThrowable.pending !== null) return 0.0;
                        return (<f64>(JString.indexOf1(searched, this.text(JString.substring1(arg, separator + 1)))));
                    } if (JThrowable.pending !== null) return 0.0;
                case "StrLength":
                    return (<f64>(JString.length0(jsnp(this.text(arg)))));
                case "DistanceBetweenPositions":
                    return this.betweenPositions(arg, true);
                case "DeviceSensors::OrientationAlpha":
                case "DeviceSensors::this.gdUtil.OrientationAlpha":
                    return this.state!.orientationAlpha();
                case "DeviceSensors::OrientationBeta":
                case "DeviceSensors::this.gdUtil.OrientationBeta":
                    return this.state!.orientationBeta();
                case "DeviceSensors::OrientationGamma":
                case "DeviceSensors::this.gdUtil.OrientationGamma":
                    return this.state!.orientationGamma();
                case "SaveState::TimeSinceLastSave":
                case "SaveState::this.gdUtil.TimeSinceLastSave":
                    return this.state!.saves!.elapsed(true, this.state!.sceneTime());
                case "SaveState::TimeSinceLastLoad":
                case "SaveState::this.gdUtil.TimeSinceLastLoad":
                    return this.state!.saves!.elapsed(false, this.state!.sceneTime());
                case "ToRad":
                    return JMath.toRadians(this.number(arg));
                case "ToDeg":
                    return JMath.toDegrees(this.number(arg));
                case "cos":
                    return JMath.cos(this.number(arg));
                case "sign":
                    return JMath.signum(this.number(arg));
                case "sin":
                    return JMath.sin(this.number(arg));
                case "atan2":
                    let axes: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    return JMath.atan2(this.number(JString.substring2(arg, 0, axes)), this.number(JString.substring1(arg, axes + 1)));
                case "AngleBetweenPositions":
                    return this.betweenPositions(arg, false);
                case "FindCenterOfObjects::CenterOfObjectsX":
                case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
                case "FindCenterOfObjects::CenterOfObjectsY":
                case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY":
                    {
                        this.collect(GDInstructionOperands.path(arg), this.other); if (JThrowable.pending !== null) return 0.0;
                        let horizontal: bool = JString.endsWith1(function_, "X"); if (JThrowable.pending !== null) return 0.0;
                        let min_: i32 = JInteger.MAX_VALUE;
                        let max_: i32 = JInteger.MIN_VALUE;
                        const jiterable_8 = this.other;
                        const jiterator_8 = jiterable_8!.iterator()!;
                        while (jiterator_8.hasNext()) {
                            let item: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_8.next());
                            if (!item!.isDestroyed()) { if (JThrowable.pending !== null) return 0.0;
                                { const jt = JMath.min(min_, (horizontal ? item!.getXP() : item!.getYP())); if (JThrowable.pending !== null) return 0.0; min_ = jt; }; if (JThrowable.pending !== null) return 0.0;
                                { const jt = JMath.max(max_, (horizontal ? item!.getX2() : item!.getY2())); if (JThrowable.pending !== null) return 0.0; max_ = jt; }; if (JThrowable.pending !== null) return 0.0;
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (max_ < min_) {
                            return (<f64>(((horizontal ? this.state!.cameraLeft("") + this.util!.SceneWindowWidth() / 2 : this.state!.cameraTop("") + this.util!.SceneWindowHeight() / 2))));
                        } if (JThrowable.pending !== null) return 0.0;
                        return ((<f64>(max_)) + (<f64>(min_))) / 2.0;
                    } if (JThrowable.pending !== null) return 0.0;
                case "DungeonGenerator::RoomID":
                case "DungeonGenerator::this.gdUtil.RoomID":
                case "DungeonGenerator::NeighborCount":
                case "DungeonGenerator::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands.path(arg), this.other); if (JThrowable.pending !== null) return 0.0;
                    return (this.other!.isEmpty() ? 0 : this.numericVariable(jnp(this.sourceLayer(this.other)).gdObject, (JString.endsWith1(function_, "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
                case "MinesweeperFunctions::NeighborCount":
                case "MinesweeperFunctions::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands.path(arg), this.other); if (JThrowable.pending !== null) return 0.0;
                    return (this.other!.isEmpty() ? 0 : this.numericVariable(jnp(this.sourceLayer(this.other)).gdObject, GDInstructionOperands.GRID_NEIGHBORS));
                case "Count":
                    return (<f64>(this.countInstances(GDInstructionOperands.path(arg), true)));
                case "":
                case "Variable":
                case "VariableNumber":
                    if (JString.contains1(arg, "][") || JString.contains1(arg, "].") || JString.contains1(arg, ".VariableString(") || JString.contains1(arg, "[\"")) { if (JThrowable.pending !== null) return 0.0;
                        return this.numericVariable(this.scope(arg), this.structurePath(arg));
                    } if (JThrowable.pending !== null) return 0.0;
                    return this.number(arg);
                case "GlobalVariable":
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg));
                case "GetArgumentAsNumber":
                    {
                        let argument: string | null = JString.trim0(jsnp(JObject.jtoString(this.arguments_!.getOrDefault(GDInstructionOperands.unquote(arg), 0)))); if (JThrowable.pending !== null) return 0.0;
                        return (JString.isEmpty0(argument) ? 0.0 : JDouble.parseDouble(argument));
                    } if (JThrowable.pending !== null) return 0.0;
                case "SceneWindowWidth":
                case "CameraWidth":
                    return (<f64>(this.util!.SceneWindowWidth()));
                case "ScreenHeight":
                case "SceneWindowHeight":
                case "CameraHeight":
                    return (<f64>(this.util!.SceneWindowHeight()));
                case "MouseX":
                case "CursorX":
                    let centerX: f64 = (<f64>((<f64>(this.util!.SceneWindowWidth())))) / 2.0; if (JThrowable.pending !== null) return 0.0;
                    let mouseLayerX: string | null = this.cameraLayer(arg); if (JThrowable.pending !== null) return 0.0;
                    return (<f64>((<f64>(this.state!.projectedOrigin(mouseLayerX, true))))) + centerX + ((<f64>((<f64>(this.util!.MouseX_0())))) - centerX) / this.state!.cameraZoom(mouseLayerX);
                case "MouseY":
                case "CursorY":
                    let centerY: f64 = (<f64>((<f64>(this.util!.SceneWindowHeight())))) / 2.0; if (JThrowable.pending !== null) return 0.0;
                    let mouseLayerY: string | null = this.cameraLayer(arg); if (JThrowable.pending !== null) return 0.0;
                    return (<f64>((<f64>(this.state!.projectedOrigin(mouseLayerY, false))))) + centerY + ((<f64>((<f64>(this.util!.MouseY_0())))) - centerY) / this.state!.cameraZoom(mouseLayerY);
                case "min":
                case "max":
                    let divider: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let lhs: f64 = this.number(JString.substring2(arg, 0, divider)); if (JThrowable.pending !== null) return 0.0;
                    let rhs: f64 = this.number(JString.substring1(arg, divider + 1)); if (JThrowable.pending !== null) return 0.0;
                    return (JString.equals1("min", function_) ? JMath.min(lhs, rhs) : JMath.max(lhs, rhs));
                case "lerp":
                    let weight: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let boundary: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, weight), ","); if (JThrowable.pending !== null) return 0.0;
                    let from: f64 = this.number(JString.substring2(arg, 0, boundary)); if (JThrowable.pending !== null) return 0.0;
                    return from + (this.number(JString.substring2(arg, boundary + 1, weight)) - from) * this.number(JString.substring1(arg, weight + 1));
                case "clamp":
                    let last: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let first: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, last), ","); if (JThrowable.pending !== null) return 0.0;
                    return JMath.max(this.number(JString.substring2(arg, first + 1, last)), JMath.min(this.number(JString.substring1(arg, last + 1)), this.number(JString.substring2(arg, 0, first))));
                case "PinchGesture::CurrentCenterX":
                case "PinchGesture::this.gdUtil.CurrentCenterX":
                    return this.state!.pinchCenter(true, this.text(arg));
                case "PinchGesture::CurrentCenterY":
                case "PinchGesture::this.gdUtil.CurrentCenterY":
                    return this.state!.pinchCenter(false, this.text(arg));
                case "StartedTouchOrMouseCount":
                case "StartedTouchCount":
                    return (<f64>(this.state!.startedTouches()));
                case "StartedTouchOrMouseId":
                case "StartedTouchId":
                    return (<f64>(this.state!.startedId(JMath.toInt(this.number(arg)))));
                case "TouchX":
                case "TouchY":
                    let idExpression: string | null = arg;
                    let touchSeparator: i32 = GDInstructionOperands.operator(idExpression, ","); if (JThrowable.pending !== null) return 0.0;
                    while (touchSeparator >= 0) {
                        { const jt = JString.substring2(idExpression, 0, touchSeparator); if (JThrowable.pending !== null) return 0.0; idExpression = jt; }; if (JThrowable.pending !== null) return 0.0;
                        { const jt = GDInstructionOperands.operator(idExpression, ","); if (JThrowable.pending !== null) return 0.0; touchSeparator = jt; }; if (JThrowable.pending !== null) return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                    let touchId: i32 = JMath.toInt(this.number(idExpression)); if (JThrowable.pending !== null) return 0.0;
                    return (<f64>(this.state!.touchCoordinate(touchId, JString.equals1("TouchX", function_))));
                case "ToNumber":
                    do {
                        { const jrv = JDouble.parseDouble(this.text(arg)); if (JThrowable.pending !== null) break; return jrv; }
                    } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JNumberFormatException) {
                        let invalid: JNumberFormatException | null = changetype<JNumberFormatException | null>(JThrowable.take());
                        return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                case "sqrt":
                    return JMath.sqrt(this.number(arg));
                case "mod":
                    let moduloComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let divisor: f64 = this.number(JString.substring1(arg, moduloComma + 1)); if (JThrowable.pending !== null) return 0.0;
                    return (divisor == 0.0 ? 0 : this.number(JString.substring2(arg, 0, moduloComma)) % divisor);
                case "pow":
                    let powerComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    return JMath.pow(this.number(JString.substring2(arg, 0, powerComma)), this.number(JString.substring1(arg, powerComma + 1)));
                case "floor":
                    return JMath.floor(this.number(arg));
                case "ReadPixels::this.gdUtil.ReadPixelRed":
                case "ReadPixels::this.gdUtil.ReadPixelGreen":
                case "ReadPixels::this.gdUtil.ReadPixelBlue":
                case "ReadPixels::this.gdUtil.ReadPixelAlpha":
                case "ReadPixels::ReadPixelRed":
                case "ReadPixels::ReadPixelGreen":
                case "ReadPixels::ReadPixelBlue":
                case "ReadPixels::ReadPixelAlpha":
                    let pixelComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let px: i32 = JMath.toInt(this.number(JString.substring2(arg, 0, pixelComma))); if (JThrowable.pending !== null) return 0.0;
                    let py: i32 = JMath.toInt(this.number(JString.substring1(arg, pixelComma + 1))); if (JThrowable.pending !== null) return 0.0;
                    return this.state!.channel_3(function_, px, py);
                case "roundTo":
                    let roundSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let precision: f64 = JMath.pow(10, this.number(JString.substring1(arg, roundSeparator + 1))); if (JThrowable.pending !== null) return 0.0;
                    return JMath.floor(this.number(JString.substring2(arg, 0, roundSeparator)) * precision + 0.5) / precision;
                case "round":
                    return JMath.floor(this.number(arg) + 0.5);
                case "ceil":
                    return JMath.ceil(this.number(arg));
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
                case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
                case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                    return this.groupCenter(arg, JString.endsWith1(function_, "X"));
                case "PlayingCard::Value":
                case "PlayingCard::this.gdUtil.Value":
                case "PlayingCard::SuiteId":
                case "PlayingCard::this.gdUtil.SuiteId":
                    return GDInstructionOperands.cardNumber(this.number(arg), JString.replace2(jsnp(JString.substring1(function_, JString.lastIndexOf1(function_, "::") + 2)), "this.gdUtil.", ""));
                case "PlayingCard::Count":
                case "PlayingCard::this.gdUtil.Count":
                    return (<f64>(GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS));
                case "RectangleMovement::DistanceToClosestEdge":
                case "RectangleMovement::this.gdUtil.DistanceToClosestEdge":
                    {
                        let edgeSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        if (edgeSeparator < 0) {
                            return 0.0;
                        }
                        this.rectangleObjects(JString.trim0(jsnp(JString.substring2(arg, 0, edgeSeparator)))); if (JThrowable.pending !== null) return 0.0;
                        if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                            return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        let center: GDGameLayer | null = this.sourceLayer(this.other); if (JThrowable.pending !== null) return 0.0;
                        this.rectangleObjects(JString.trim0(jsnp(JString.substring1(arg, edgeSeparator + 1)))); if (JThrowable.pending !== null) return 0.0;
                        if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                            return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other));
                    } if (JThrowable.pending !== null) return 0.0;
                case "PlayingCard::MaxValue":
                case "PlayingCard::this.gdUtil.MaxValue":
                    return (<f64>(GDInstructionOperands.RANKS_PER_SUIT - 1));
                case "CurvedMovement::PathEndX":
                case "CurvedMovement::PathEndY":
                case "CurvedMovement::this.gdUtil.PathEndX":
                case "CurvedMovement::this.gdUtil.PathEndY":
                    return this.state!.curves!.endpoint(this.text(arg), JString.endsWith1(function_, "X"));
                case "XFromAngleAndDistance":
                case "YFromAngleAndDistance":
                    {
                        let splitAt: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        if (splitAt < 0) {
                            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Expected angle and distance")); return 0.0; }
                        } if (JThrowable.pending !== null) return 0.0;
                        let radians: f64 = JMath.toRadians(this.number(JString.substring2(arg, 0, splitAt))); if (JThrowable.pending !== null) return 0.0;
                        let distance: f64 = this.number(JString.substring1(arg, splitAt + 1)); if (JThrowable.pending !== null) return 0.0;
                        return distance * ((JString.startsWith1(function_, "X") ? JMath.cos(radians) : JMath.sin(radians)));
                    } if (JThrowable.pending !== null) return 0.0;
                case "Choose::RandomNumber":
                case "Choose::this.gdUtil.RandomNumber":
                    return GDInstructionOperands.parseChoice(this.choose(arg));
                case "RandomWithStep":
                    let stepSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    let limitSeparator: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, stepSeparator), ","); if (JThrowable.pending !== null) return 0.0;
                    return this.util!.RandomWithStep_3_intintint(JMath.toInt(this.number(JString.substring2(arg, 0, limitSeparator))), JMath.toInt(this.number(JString.substring2(arg, limitSeparator + 1, stepSeparator))), JMath.toInt(this.number(JString.substring1(arg, stepSeparator + 1))));
                case "Noise::Seed":
                case "Noise::this.gdUtil.Seed":
                    return (<f64>(this.state!.noise!.seed()));
                case "Noise::Simplex2":
                case "Noise::this.gdUtil.Simplex2":
                    {
                        let noiseSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        return this.state!.noise2d("", this.number(JString.substring2(arg, 0, noiseSeparator)), this.number(JString.substring1(arg, noiseSeparator + 1)));
                    } if (JThrowable.pending !== null) return 0.0;
                case "Noise::Noise2d":
                case "Noise::this.gdUtil.Noise2d":
                    {
                        let noiseSecondComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                        let noiseFirstComma: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, noiseSecondComma), ","); if (JThrowable.pending !== null) return 0.0;
                        let generator: string | null = this.text(JString.substring2(arg, 0, noiseFirstComma)); if (JThrowable.pending !== null) return 0.0;
                        return this.state!.noise2d(generator, this.number(JString.substring2(arg, noiseFirstComma + 1, noiseSecondComma)), this.number(JString.substring1(arg, noiseSecondComma + 1)));
                    } if (JThrowable.pending !== null) return 0.0;
                case "ExtendedMath::Map":
                case "ExtendedMath::this.gdUtil.Map":
                    {
                        let numbers: StaticArray<f64> | null = new StaticArray<f64>(5);
                        let end: i32 = JString.length0(arg); if (JThrowable.pending !== null) return 0.0;
                        for (let index: i32 = 4; index >= 0; index--) {
                            let start: i32 = GDInstructionOperands.operator(JString.substring2(arg, 0, end), ","); if (JThrowable.pending !== null) return 0.0;
                            JArrays.put(numbers, index, this.number(JString.substring2(arg, start + 1, end))); if (JThrowable.pending !== null) return 0.0;
                            end = start;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JArrays.get(numbers, 2) == JArrays.get(numbers, 1)) { if (JThrowable.pending !== null) return 0.0;
                            return JArrays.get(numbers, 3);
                        } if (JThrowable.pending !== null) return 0.0;
                        return JArrays.get(numbers, 3) + (JArrays.get(numbers, 0) - JArrays.get(numbers, 1)) * (JArrays.get(numbers, 4) - JArrays.get(numbers, 3)) / (JArrays.get(numbers, 2) - JArrays.get(numbers, 1));
                    } if (JThrowable.pending !== null) return 0.0;
                case "RandomFloat":
                    return (<f64>(this.util!.RandomFloat(this.number(arg))));
                case "RandomFloatInRange":
                    let floatComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    return (<f64>(this.util!.RandomFloatInRange_2_doubledouble(this.number(JString.substring2(arg, 0, floatComma)), this.number(JString.substring1(arg, floatComma + 1)))));
                case "RandomInRange":
                    let comma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    return (<f64>(this.util!.RandomInRange(JMath.toInt(this.number(JString.substring2(arg, 0, comma))), JMath.toInt(this.number(JString.substring1(arg, comma + 1))))));
                case "Random":
                    return this.util!.Random_1_int(JMath.toInt(this.number(arg)));
                case "DialogueTree::OptionsCount":
                case "DialogueTree::this.gdUtil.OptionsCount":
                    return (<f64>(this.state!.dialogue!.optionCount()));
                case "AngleDifference":
                    let angleSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    return JMath.IEEEremainder(this.number(JString.substring2(arg, 0, angleSeparator)) - this.number(JString.substring1(arg, angleSeparator + 1)), 360.0);
                case "exp":
                    return JMath.exp(this.number(arg));
                case "abs":
                    return JMath.abs(this.number(arg));
                case "MousePointerLock::MovementX":
                case "MousePointerLock::this.gdUtil.MovementX":
                case "MousePointerLock::MovementY":
                case "MousePointerLock::this.gdUtil.MovementY":
                    this.state!.relativePointer!.hover(this.util!.MouseX_0(), this.util!.MouseY_0()); if (JThrowable.pending !== null) return 0.0;
                    return (JString.endsWith1(function_, "MovementX") ? this.state!.relativePointer!.dx : this.state!.relativePointer!.dy);
                case "MousePointerLock::TouchSpeedFactor":
                case "MousePointerLock::this.gdUtil.TouchSpeedFactor":
                    return this.state!.relativePointer!.touchSpeed;
                case "MousePointerLock::TouchX":
                case "MousePointerLock::this.gdUtil.TouchX":
                case "MousePointerLock::TouchY":
                case "MousePointerLock::this.gdUtil.TouchY":
                    return (<f64>(this.state!.touchCoordinate(JMath.toInt(this.number(arg)), JString.endsWith1(function_, "TouchX"))));
                case "WithThreeJS::this.gdUtil.CameraAngle":
                    let axis: string | null = this.text(arg); if (JThrowable.pending !== null) return 0.0;
                    if (JString.equals1("X", axis)) { if (JThrowable.pending !== null) return 0.0;
                        return -JMath.IEEEremainder(this.state!.cameraPitch, 360);
                    } if (JThrowable.pending !== null) return 0.0;
                    if (JString.equals1("Y", axis)) { if (JThrowable.pending !== null) return 0.0;
                        return JMath.IEEEremainder(this.state!.cameraYaw, 360);
                    } if (JThrowable.pending !== null) return 0.0;
                    { JThrowable.raise(new JUnsupportedOperationException().jinit_JUnsupportedOperationException_1(jstr("Camera axis ") + jstr(axis))); return 0.0; }
                case "TimerElapsedTime":
                    return this.state!.timerSeconds(this.text(arg));
                case "Raycaster3D::IntersectionX":
                case "Raycaster3D::this.gdUtil.IntersectionX":
                    return this.state!.intersectionX;
                case "Raycaster3D::IntersectionY":
                case "Raycaster3D::this.gdUtil.IntersectionY":
                    return this.state!.intersectionY;
                case "ColorConversion::Hue":
                case "ColorConversion::this.gdUtil.Hue":
                    return new Hsl().jinit_Hsl_1(GDInstruction.tintColor(this.text(arg)))!.hue * 360.0;
                case "ColorConversion::Saturation":
                case "ColorConversion::this.gdUtil.Saturation":
                    return new Hsl().jinit_Hsl_1(GDInstruction.tintColor(this.text(arg)))!.saturation * 100.0;
                case "ColorConversion::Lightness":
                case "ColorConversion::this.gdUtil.Lightness":
                    return new Hsl().jinit_Hsl_1(GDInstruction.tintColor(this.text(arg)))!.lightness * 100.0;
                case "LinkTools::CostSum":
                case "LinkTools::this.gdUtil.CostSum":
                    this.collect(JString.trim0(arg), this.other); if (JThrowable.pending !== null) return 0.0;
                    if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                        return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                    return this.numericVariable(jnp(this.sourceLayer(this.other)).gdObject, GDLinkedGrid.DISTANCE);
                case "FPS::FPS":
                case "FPS::PreciseFPS":
                    return this.state!.frameRate();
                case "TimeDelta":
                    return this.util!.TimeDelta();
                case "SoundChannelVolume":
                case "MusicChannelVolume":
                    {
                        let volumeChannel: Channel | null = jnp(((JString.equals1("SoundChannelVolume", function_) ? this.game!.soundChannels : this.game!.musicChannels))).get(JMath.toInt(this.number(arg))); if (JThrowable.pending !== null) return 0.0;
                        return (volumeChannel == null ? 0 : (<f64>(volumeChannel!.volume)) + volumeChannel!.volumeFraction);
                    } if (JThrowable.pending !== null) return 0.0;
                case "MusicChannelPlayingOffset":
                    let music: Channel | null = this.game!.musicChannels!.get(JMath.toInt(this.number(arg))); if (JThrowable.pending !== null) return 0.0;
                    return (music == null ? 0 : (<f64>((<f64>(music!.player!.getMediaTime())))) / 1000000.0);
                case "TimeFromStart":
                    return (<f64>((<f64>(this.state!.sceneTime())))) * 0.001;
                case "TimeScale":
                    return this.state!.timeScale;
                case "LayerTimeScale":
                    return this.state!.layerTimeScale!.getOrDefault(this.text(arg), 1.0);
                case "Time":
                    return (<f64>(this.util!.Time(this.text(arg))));
                case "CameraZoom":
                    return this.state!.cameraZoom(this.cameraLayer(arg));
                case "CameraX":
                case "CameraCenterX":
                    return (<f64>((<f64>(this.state!.cameraLeft(this.cameraLayer(arg)))))) + (<f64>((<f64>(this.util!.SceneWindowWidth())))) / 2.0;
                case "CameraY":
                case "CameraCenterY":
                    return (<f64>((<f64>(this.state!.cameraTop(this.cameraLayer(arg)))))) + (<f64>((<f64>(this.util!.SceneWindowHeight())))) / 2.0;
                case "CameraRotation":
                case "VueRotation":
                case "CameraAngle":
                    return this.state!.cameraAngles!.getOrDefault(this.cameraLayer(arg), 0.0);
                case "CameraBorderLeft":
                    return (<f64>(this.state!.cameraLeft(this.cameraLayer(arg))));
                case "CameraBorderTop":
                    return (<f64>(this.state!.cameraTop(this.cameraLayer(arg))));
                case "CameraBorderRight":
                    return (<f64>(this.state!.cameraLeft(this.cameraLayer(arg)) + this.util!.SceneWindowWidth()));
                case "CameraBorderBottom":
                    return (<f64>(this.state!.cameraTop(this.cameraLayer(arg)) + this.util!.SceneWindowHeight()));
                case "ArrayTools::IndexOf":
                case "ArrayTools::this.gdUtil.IndexOf":
                    let splitAt: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    if (splitAt < 0) {
                        return (<f64>(-1));
                    }
                    let sourceName: string | null = GDInstructionOperands.path(JString.trim0(jsnp(JString.substring2(arg, 0, splitAt)))); if (JThrowable.pending !== null) return 0.0;
                    let items: Object | null = this.variables!.get(this.scope(sourceName), sourceName); if (JThrowable.pending !== null) return 0.0;
                    if (!jnp(JObject.jclassOf(items)).isArray()) { if (JThrowable.pending !== null) return 0.0;
                        return (<f64>(-1));
                    } if (JThrowable.pending !== null) return 0.0;
                    let sought: f64 = this.number(JString.substring1(arg, splitAt + 1)); if (JThrowable.pending !== null) return 0.0;
                    for (let at: i32 = 0; (at < Array.getLength(items)) && JThrowable.pending === null; at++) {
                        let item: Object | null = Array.get(items, at); if (JThrowable.pending !== null) return 0.0;
                        if ((item instanceof JNumber) && (changetype<JNumber | null>(item))!.doubleValue() == sought) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(at));
                        } if (JThrowable.pending !== null) return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                    return (<f64>(-1));
                case "Inventory::Count":
                case "Inventories::ItemCount":
                case "Inventories::this.gdUtil.ItemCount":
                case "Inventories::ItemCapacity":
                case "Inventories::this.gdUtil.ItemCapacity":
                    let separator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                    if (separator < 0) {
                        return 0.0;
                    }
                    let inventoryName: string | null = this.text(JString.substring2(arg, 0, separator)); if (JThrowable.pending !== null) return 0.0;
                    let itemName: string | null = this.text(JString.substring1(arg, separator + 1)); if (JThrowable.pending !== null) return 0.0;
                    if (JString.isEmpty0(itemName)) { if (JThrowable.pending !== null) return 0.0;
                        return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                    return this.numericVariable(this.scene, jstr(jstr(jstr(jstr("Inventories.") + jstr(inventoryName)) + jstr(".")) + jstr(itemName)) + jstr(((JString.endsWith1(function_, "ItemCapacity") ? ".Capacity" : ".Count"))));
                case "SceneInstancesCount":
                    return (<f64>(this.countInstances(GDInstructionOperands.path(arg), false)));
                case "PickedInstancesCount":
                    return (<f64>(this.countInstances(GDInstructionOperands.path(arg), true)));
                case "VariableChildCount":
                    return (<f64>(this.variables!.count(this.scope(arg), (JString.contains1(arg, "][") ? this.structurePath(arg) : GDInstructionOperands.path(arg)))));
                case "GlobalVariableChildCount":
                    return (<f64>(this.variables!.count(this.game, GDInstructionOperands.path(arg))));
                default:
                    let dot: i32 = JString.indexOf1(function_, (<u16>0x2E)); if (JThrowable.pending !== null) return 0.0;
                    if (dot > 0) {
                        let name: string | null = JString.substring2(function_, 0, dot); if (JThrowable.pending !== null) return 0.0;
                        let method: string | null = JString.substring1(function_, dot + 1); if (JThrowable.pending !== null) return 0.0;
                        let layer: GDGameLayer | null = null;
                        if (this.selected < this.selection!.size() && JString.equals1(name, jnp(this.selection!.get(this.selected)).gdObject!.name)) { if (JThrowable.pending !== null) return 0.0;
                            { const jt = this.selection!.get(this.selected); if (JThrowable.pending !== null) return 0.0; layer = changetype<GDGameLayer | null>(jt); }; if (JThrowable.pending !== null) return 0.0;
                        } else { if (JThrowable.pending !== null) return 0.0;
                            this.collect(name, this.other); if (JThrowable.pending !== null) return 0.0;
                            if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                                return 0.0;
                            } if (JThrowable.pending !== null) return 0.0;
                            { const jt = this.sourceLayer(this.other); if (JThrowable.pending !== null) return 0.0; layer = jt; }; if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        let behaviorSeparator: i32 = JString.indexOf1(method, "::"); if (JThrowable.pending !== null) return 0.0;
                        if (layer!.dialogueBox != GDDialogueBox.EMPTY) {
                            if (JString.equals1(method, "LineCount")) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.dialogueBox!.lineCount()));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(method, "CurrentLineIndex")) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.dialogueBox!.lineIndex()));
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (layer!.weaponHud != GDWeaponHud.EMPTY && JString.equals1(method, "ActiveSlot")) { if (JThrowable.pending !== null) return 0.0;
                            return layer!.weaponHud!.selected();
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "FireBullet::")) { if (JThrowable.pending !== null) return 0.0;
                            let stat: string | null = GDInstructionOperands.term(JString.substring1(method, JString.length0("FireBullet::"))); if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(stat, "ReloadTimeLeft")) { if (JThrowable.pending !== null) return 0.0;
                                return JMath.max(0, this.numericVariable(layer!.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state!.readObjectTimer(layer, "__FireBullet.ReloadingTimer"));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(stat, "ShotsPerReload") || JString.equals1(stat, "ShotsBeforeNextReload") || JString.equals1(stat, "AmmoQuantity") || JString.equals1(stat, "ReloadDuration")) { if (JThrowable.pending !== null) return 0.0;
                                return this.numericVariable(layer!.gdObject, jstr("__behavior.FireBullet.") + jstr(stat));
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (layer!.upgradePicker != GDUpgradePicker.EMPTY) {
                            if (JString.equals1(method, "RerollCount") || JString.equals1(method, "this.gdUtil.RerollCount")) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.upgradePicker!.rerolls));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(method, "CardCount") || JString.equals1(method, "this.gdUtil.CardCount")) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.upgradePicker!.count()));
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "PlayingCard::")) { if (JThrowable.pending !== null) return 0.0;
                            return this.behaviorValue(layer, function_, arg);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (behaviorSeparator > 0 && JString.endsWith1(method, "Id") && JString.isEmpty0(arg)) { if (JThrowable.pending !== null) return 0.0;
                            let behavior: string | null = JString.substring2(method, 0, behaviorSeparator + 2); if (JThrowable.pending !== null) return 0.0;
                            let property: string | null = GDInstructionOperands.term(JString.substring1(method, behaviorSeparator + 2)); if (JThrowable.pending !== null) return 0.0;
                            return this.numericVariable(layer!.gdObject, jstr(behavior) + jstr(property));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "TweenBehavior::Progress") || JString.equals1(method, "TweenBehavior::this.gdUtil.Progress")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.tweens!.progress(layer, this.text(arg), this.state!.sceneTime());
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("JoystickAngle", method) || JString.equals1("JoystickForce", method) || JString.equals1("StickAngle", method)) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.joystick(layer, !JString.equals1("JoystickForce", method));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("StickForce", method) && (layer!.gdObject instanceof SoftJoystickInterface)) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.joystick(layer, false);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "PlatformerObject::MaxSpeed") || JString.equals1(method, "PlatformerObject::this.gdUtil.MaxSpeed")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.platforms!.maximumSpeed(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "PlatformerObject::")) { if (JThrowable.pending !== null) return 0.0;
                            let setting: string | null = JString.replace2(jsnp(JString.substring1(method, behaviorSeparator + 2)), "this.gdUtil.", ""); if (JThrowable.pending !== null) return 0.0;
                            switch (setting) {
                                case "Gravity":
                                    return this.state!.platforms!.gravity_1(layer);
                                case "MaxFallingSpeed":
                                    return this.state!.platforms!.maxFall_1(layer);
                                case "JumpSustainTime":
                                    return this.state!.platforms!.sustain_1(layer);
                                case "JumpSpeed":
                                    return this.state!.platforms!.jumpSpeed_1(layer);
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "PlatformerEvaluator::")) { if (JThrowable.pending !== null) return 0.0;
                            let measurement: string | null = JString.replace2(jsnp(JString.substring1(method, behaviorSeparator + 2)), "this.gdUtil.", ""); if (JThrowable.pending !== null) return 0.0;
                            let jumpSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(measurement, "JumpPeakY") || JString.equals1(measurement, "JumpPeakTime")) { if (JThrowable.pending !== null) return 0.0;
                                return this.state!.platforms!.evaluateJump(layer, measurement, 0, this.number(arg));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (jumpSeparator >= 0 && (JString.equals1(measurement, "JumpY") || JString.equals1(measurement, "JumpUpTime") || JString.equals1(measurement, "JumpDownTime"))) { if (JThrowable.pending !== null) return 0.0;
                                return this.state!.platforms!.evaluateJump(layer, measurement, this.number(JString.substring2(arg, 0, jumpSeparator)), this.number(JString.substring1(arg, jumpSeparator + 1)));
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.endsWith1(method, "::CurrentSpeed") || JString.endsWith1(method, "::this.gdUtil.CurrentSpeed")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.platforms!.horizontalSpeed(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "Physics2::") || JString.startsWith1(method, "Physics2Behavior::")) { if (JThrowable.pending !== null) return 0.0;
                            let property: string | null = JString.replace2(jsnp(JString.substring1(method, JString.indexOf1(method, "::") + 2)), "this.gdUtil.", ""); if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "TimeScale")) { if (JThrowable.pending !== null) return 0.0;
                                return jnp<GDPhysicsWorld | null>(this.state!.physics()).timeScale_0();
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.contains1(property, "Joint") && !JString.equals1(property, "JointReactionForce")) { if (JThrowable.pending !== null) return 0.0;
                                return jnp<GDPhysicsWorld | null>(this.state!.physics()).jointValue(property, JMath.toInt(this.number(arg)));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "Mass")) { if (JThrowable.pending !== null) return 0.0;
                                return jnp<GDPhysicsWorld | null>(this.state!.physics()).mass(layer);
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "MassCenterX")) { if (JThrowable.pending !== null) return 0.0;
                                return jnp<GDPhysicsWorld | null>(this.state!.physics()).massCenter(layer, true);
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "MassCenterY")) { if (JThrowable.pending !== null) return 0.0;
                                return jnp<GDPhysicsWorld | null>(this.state!.physics()).massCenter(layer, false);
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "LinearVelocityAngle")) { if (JThrowable.pending !== null) return 0.0;
                                if (!jnp<GDPhysicsWorld | null>(this.state!.physics()).ready()) { if (JThrowable.pending !== null) return 0.0;
                                    return 0.0;
                                } if (JThrowable.pending !== null) return 0.0;
                                return JMath.toDegrees(JMath.atan2(jnp<GDPhysicsWorld | null>(this.state!.physics()).velocity_2(layer, false), jnp<GDPhysicsWorld | null>(this.state!.physics()).velocity_2(layer, true)));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "LinearVelocity") || JString.equals1(property, "LinearVelocityLength")) { if (JThrowable.pending !== null) return 0.0;
                                if (!jnp<GDPhysicsWorld | null>(this.state!.physics()).ready()) { if (JThrowable.pending !== null) return 0.0;
                                    return 0.0;
                                } if (JThrowable.pending !== null) return 0.0;
                                return JMath.hypot(jnp<GDPhysicsWorld | null>(this.state!.physics()).velocity_2(layer, true), jnp<GDPhysicsWorld | null>(this.state!.physics()).velocity_2(layer, false));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1(property, "LinearVelocityX") || JString.equals1(property, "LinearVelocityY")) { if (JThrowable.pending !== null) return 0.0;
                                if (jnp<GDPhysicsWorld | null>(this.state!.physics()).ready()) { if (JThrowable.pending !== null) return 0.0;
                                    return jnp<GDPhysicsWorld | null>(this.state!.physics()).velocity_2(layer, JString.endsWith1(property, "X"));
                                } if (JThrowable.pending !== null) return 0.0;
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.endsWith1(method, "::JointReactionForce") || JString.endsWith1(method, "::this.gdUtil.JointReactionForce")) { if (JThrowable.pending !== null) return 0.0;
                            return jnp<GDPhysicsWorld | null>(this.state!.physics()).reactionForce(JMath.toInt(this.number(arg)));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "RectangleMovement::")) { if (JThrowable.pending !== null) return 0.0;
                            return layer!.rectanglePath!.value(JString.replace2(jsnp(JString.substring1(method, JString.lastIndexOf1(method, (<u16>0x3A)) + 1)), "this.gdUtil.", ""));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "SpeedPathMovement::") && JString.endsWith1(method, "MovementAngle")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.curves!.angle(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "SpeedPathMovement::") && JString.endsWith1(method, "Speed")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.curves!.speed(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("TopDownMovement::Angle", method) || JString.equals1("TopDownMovement::this.gdUtil.Angle", method)) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.topDown!.angle(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "Territory::Completion") || JString.equals1(method, "Territory::this.gdUtil.Completion")) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.field!.completion()));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.startsWith1(method, "MarchingSquaresBehavior::")) { if (JThrowable.pending !== null) return 0.0;
                            let fieldMethod: string | null = GDInstructionOperands.term(JString.substring1(method, JString.indexOf1(method, "::") + 2)); if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("CellWidth", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return layer!.field!.cellWidth();
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("CellHeight", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return layer!.field!.cellHeight();
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("ContourThreshold", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return layer!.field!.threshold();
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("DimensionX", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.field!.columns()));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("DimensionY", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.field!.rows()));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("AreaLeft", fieldMethod) || JString.equals1("AreaTop", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return 0.0;
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("AreaRight", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.field!.width()));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("AreaBottom", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(layer!.field!.height()));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("NormalX", fieldMethod) || JString.equals1("NormalY", fieldMethod) || JString.equals1("NormalZ", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                let normalSeparator: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                                return layer!.field!.normal(this.number(JString.substring2(arg, 0, normalSeparator)), this.number(JString.substring1(arg, normalSeparator + 1)), JString.charAt1(fieldMethod, 6) - (<u16>0x58));
                            } if (JThrowable.pending !== null) return 0.0;
                            if (JString.equals1("FieldValue", fieldMethod)) { if (JThrowable.pending !== null) return 0.0;
                                let pointComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                                return layer!.field!.valueAt(this.number(JString.substring2(arg, 0, pointComma)), this.number(JString.substring1(arg, pointComma + 1)));
                            } if (JThrowable.pending !== null) return 0.0;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.contains1(method, "::") && !JString.startsWith1(method, "DraggableSliderControl::") && !JString.startsWith1(method, "Physics2::this.gdUtil.LinearVelocity")) { if (JThrowable.pending !== null) return 0.0;
                            return this.behaviorValue(layer, function_, arg);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "Charges") || JString.equals1(method, "this.gdUtil.Charges")) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.abilities!.charges(this.text(arg))));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "ForceLength")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.eventForces!.speed(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "ForceX") || JString.equals1(method, "ForceY")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.eventForces!.component(layer, JString.equals1(method, "ForceX"), this.state!.frameIndex());
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "ForceAngle")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.eventForces!.angle(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "ObjectTimerElapsedTime")) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.readObjectTimer(layer, this.text(arg));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "AngleToObject")) { if (JThrowable.pending !== null) return 0.0;
                            this.collect(JString.trim0(arg), this.other); if (JThrowable.pending !== null) return 0.0;
                            if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                                return 0.0;
                            } if (JThrowable.pending !== null) return 0.0;
                            let center: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return 0.0;
                            return JMath.toDegrees(JMath.atan2(center!.CenterY() - layer!.gdObject!.CenterY(), center!.CenterX() - layer!.gdObject!.CenterX()));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "AngleToPosition")) { if (JThrowable.pending !== null) return 0.0;
                            let angleSeparatorForPoint: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                            return JMath.toDegrees(JMath.atan2(this.number(JString.substring1(arg, angleSeparatorForPoint + 1)) - (<f64>((<f64>(layer!.gdObject!.CenterY())))), this.number(JString.substring2(arg, 0, angleSeparatorForPoint)) - (<f64>((<f64>(layer!.gdObject!.CenterX()))))));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "VariableChildCount")) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(this.variables!.count(layer!.gdObject, GDInstructionOperands.path(arg))));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "Sprite")) { if (JThrowable.pending !== null) return 0.0;
                            return jnp<IndexedAnimation | null>(layer!.getIndexedAnimationInterface()).getFrame();
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "XOffset")) { if (JThrowable.pending !== null) return 0.0;
                            return layer!.textureOffsetX;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "YOffset")) { if (JThrowable.pending !== null) return 0.0;
                            return layer!.textureOffsetY;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "ClaimedReward")) { if (JThrowable.pending !== null) return 0.0;
                            return this.numericVariable(layer!.gdObject, "ClaimedAmount");
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "ActiveSlot")) { if (JThrowable.pending !== null) return 0.0;
                            return this.numericVariable(layer!.gdObject, "ActiveSlotNum");
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1(method, "Variable")) { if (JThrowable.pending !== null) return 0.0;
                            return this.numericVariable(layer!.gdObject, arg);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("Physics2::this.gdUtil.LinearVelocityX", method)) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.isMovingX()));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("Physics2::this.gdUtil.LinearVelocityY", method)) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.isMovingY()));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("DistanceToPosition", method)) { if (JThrowable.pending !== null) return 0.0;
                            let distanceComma: i32 = GDInstructionOperands.operator(arg, ","); if (JThrowable.pending !== null) return 0.0;
                            return JMath.hypot(this.number(JString.substring2(arg, 0, distanceComma)) - (<f64>((<f64>(layer!.gdObject!.CenterX())))), this.number(JString.substring1(arg, distanceComma + 1)) - (<f64>((<f64>(layer!.gdObject!.CenterY())))));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("Distance", method)) { if (JThrowable.pending !== null) return 0.0;
                            this.collect(arg, this.other); if (JThrowable.pending !== null) return 0.0;
                            if (this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                                return 0.0;
                            } if (JThrowable.pending !== null) return 0.0;
                            let target: GDObject | null = jnp(this.other!.get(0)).gdObject; if (JThrowable.pending !== null) return 0.0;
                            return JMath.hypot(target!.CenterX() - layer!.gdObject!.CenterX(), target!.CenterY() - layer!.gdObject!.CenterY());
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("ChosenLevel", method)) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.selector!.chosen));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("ItemLevel", method)) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.shop!.level(this.text(arg))));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("Money", method)) { if (JThrowable.pending !== null) return 0.0;
                            return (<f64>(layer!.shop!.money_1(this.text(arg))));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("Scale::Value", method) || JString.equals1("Scale::this.gdUtil.Value", method)) { if (JThrowable.pending !== null) return 0.0;
                            return layer!.gdObject!.scaleX;
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("Value", method) || JString.equals1("this.gdUtil.Value", method)) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.panelControls!.get(layer);
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("DraggableSliderControl::this.gdUtil.Value", method) || JString.equals1("DraggableSliderControl::Value", method)) { if (JThrowable.pending !== null) return 0.0;
                            return this.state!.sliderValues!.getOrDefault(layer, 0.0);
                        } if (JThrowable.pending !== null) return 0.0;
                        if ((JString.equals1("PointX", method) || JString.equals1("PointY", method)) && this.state!.hasPhysics() && jnp<GDPhysicsWorld | null>(this.state!.physics()).hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) { if (JThrowable.pending !== null) return 0.0;
                            return jnp<GDPhysicsWorld | null>(this.state!.physics()).anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), JString.equals1("PointX", method));
                        } if (JThrowable.pending !== null) return 0.0;
                        if (JString.equals1("PointX", method) || JString.equals1("PointY", method)) { if (JThrowable.pending !== null) return 0.0;
                            let horizontal: bool = JString.equals1("PointX", method); if (JThrowable.pending !== null) return 0.0;
                            let point: string | null = GDInstructionOperands.path(GDInstructionOperands.unquote(arg)); if (JThrowable.pending !== null) return 0.0;
                            if (this.state!.hasOffsetOrigin(layer!.gdObject, point) && !this.state!.platforms!.usesLayerBounds(layer)) { if (JThrowable.pending !== null) return 0.0;
                                return (<f64>(this.state!.spriteWorldPoint(layer!.gdObject, point, horizontal)));
                            } if (JThrowable.pending !== null) return 0.0;
                            let coordinate: i32 = this.state!.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY)); if (JThrowable.pending !== null) return 0.0;
                            let scale: f32 = (horizontal ? layer!.gdObject!.scaleX : layer!.gdObject!.scaleY);
                            let offset: i32 = JMath.roundf(JMath.abs(scale) * (<f32>(coordinate))); if (JThrowable.pending !== null) return 0.0;
                            let dimension: i32 = (horizontal ? layer!.gdObject!.width : layer!.gdObject!.height);
                            return (<f64>(((horizontal ? layer!.getXP() : layer!.getYP())) + ((scale < (<f32>0.0) ? dimension - offset : offset))));
                        } if (JThrowable.pending !== null) return 0.0;
                        return this.expressionProperty(layer!.gdObject, method);
                    } if (JThrowable.pending !== null) return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(jstr("Unsupported numeric expression ") + jstr(expression))); return 0.0; }
        } if (JThrowable.pending !== null) return 0.0;
        if (this.arguments_!.containsKey(expression)) { if (JThrowable.pending !== null) return 0.0;
            return JDouble.parseDouble(JObject.jtoString(this.arguments_!.get(expression)));
        } if (JThrowable.pending !== null) return 0.0;
        if (this.state!.eventNumbers!.containsKey(expression)) { if (JThrowable.pending !== null) return 0.0;
            return this.state!.eventNumbers!.get(expression);
        } if (JThrowable.pending !== null) return 0.0;
        let arrayStart: i32 = JString.indexOf1(expression, (<u16>0x5B)); if (JThrowable.pending !== null) return 0.0;
        let arrayEnd: i32 = JString.indexOf2(expression, "].", arrayStart + 1); if (JThrowable.pending !== null) return 0.0;
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state!.structureStrings!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
            let arrayName: string | null = GDInstructionOperands.path(JString.substring2(expression, 0, arrayStart)); if (JThrowable.pending !== null) return 0.0;
            let item: i32 = JMath.toInt(this.number(JString.substring2(expression, arrayStart + 1, arrayEnd))); if (JThrowable.pending !== null) return 0.0;
            let key: string | null = jstr(jstr(jstr(arrayName) + jstr((<u16>0x5B))) + jstr(item)) + jstr(JString.substring1(expression, arrayEnd)); if (JThrowable.pending !== null) return 0.0;
            if (this.state!.structureStrings!.containsKey(key)) { if (JThrowable.pending !== null) return 0.0;
                let valueText: string | null = this.state!.structureStrings!.get(key); if (JThrowable.pending !== null) return 0.0;
                return (JString.isEmpty0(valueText) ? 0 : JDouble.parseDouble(valueText));
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let dot: i32 = JString.indexOf1(expression, (<u16>0x2E)); if (JThrowable.pending !== null) return 0.0;
        if (dot > 0 && !JString.startsWith1(expression, "this.")) { if (JThrowable.pending !== null) return 0.0;
            this.collect(JString.substring2(expression, 0, dot), this.other); if (JThrowable.pending !== null) return 0.0;
            if (!this.other!.isEmpty()) { if (JThrowable.pending !== null) return 0.0;
                let owner: GDObject | null = jnp(this.sourceLayer(this.other)).gdObject; if (JThrowable.pending !== null) return 0.0;
                let path: string | null = JString.substring1(expression, dot + 1); if (JThrowable.pending !== null) return 0.0;
                let bracket: i32 = JString.indexOf1(path, (<u16>0x5B)); if (JThrowable.pending !== null) return 0.0;
                if (bracket > 0 && JString.endsWith1(path, "]")) { if (JThrowable.pending !== null) return 0.0;
                    let fieldName: string | null = JString.substring2(path, 0, bracket); if (JThrowable.pending !== null) return 0.0;
                    if (!this.variables!.has(owner, fieldName)) { if (JThrowable.pending !== null) return 0.0;
                        return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                    let array: Object | null = this.variables!.get(owner, fieldName); if (JThrowable.pending !== null) return 0.0;
                    let index: i32 = JMath.toInt(this.number(JString.substring2(path, bracket + 1, JString.length0(path) - 1))); if (JThrowable.pending !== null) return 0.0;
                    if (!jnp(JObject.jclassOf(array)).isArray() || index < 0 || index >= Array.getLength(array)) { if (JThrowable.pending !== null) return 0.0;
                        return 0.0;
                    } if (JThrowable.pending !== null) return 0.0;
                    return JDouble.parseDouble(JObject.jtoString(Array.get(array, index)));
                } if (JThrowable.pending !== null) return 0.0;
                return this.numericVariable(owner, path);
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let bracketStart: i32 = JString.indexOf1(expression, (<u16>0x5B)); if (JThrowable.pending !== null) return 0.0;
        if (bracketStart > 0 && JString.endsWith1(expression, "]")) { if (JThrowable.pending !== null) return 0.0;
            let container: string | null = JString.substring2(expression, 0, bracketStart); if (JThrowable.pending !== null) return 0.0;
            let parent: Object | null = this.scope(container); if (JThrowable.pending !== null) return 0.0;
            let field: string | null = GDInstructionOperands.path(container); if (JThrowable.pending !== null) return 0.0;
            if (!this.variables!.has(parent, field)) { if (JThrowable.pending !== null) return 0.0;
                return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
            let values: Object | null = this.variables!.get(parent, field); if (JThrowable.pending !== null) return 0.0;
            if (!jnp(JObject.jclassOf(values)).isArray() && JString.contains1(jsnp(JString.substring1(expression, bracketStart)), ".")) { if (JThrowable.pending !== null) return 0.0;
                return this.numericVariable(parent, this.structurePath(expression));
            } if (JThrowable.pending !== null) return 0.0;
            let nested: i32 = JString.indexOf2(expression, "][", bracketStart + 1); if (JThrowable.pending !== null) return 0.0;
            if (nested > 0 && (values != null /* Java instanceof an array type */)) {
                let row: i32 = JMath.toInt(this.number(JString.substring2(expression, bracketStart + 1, nested))); if (JThrowable.pending !== null) return 0.0;
                let col: i32 = JMath.toInt(this.number(JString.substring2(expression, nested + 2, JString.length0(expression) - 1))); if (JThrowable.pending !== null) return 0.0;
                let rows: StaticArray<StaticArray<string | null> | null> | null = changetype<StaticArray<StaticArray<string | null> | null> | null>(values);
                if (row < 0 || row >= rows!.length || col < 0 || col >= JArrays.lenp(JArrays.get(rows, row))) { if (JThrowable.pending !== null) return 0.0;
                    return 0.0;
                } if (JThrowable.pending !== null) return 0.0;
                return JDouble.parseDouble(JArrays.get(JArrays.get(rows, row), col));
            } if (JThrowable.pending !== null) return 0.0;
            let index: i32 = JMath.toInt(this.number(JString.substring2(expression, bracketStart + 1, JString.length0(expression) - 1))); if (JThrowable.pending !== null) return 0.0;
            if (!jnp(JObject.jclassOf(values)).isArray() || index < 0 || index >= Array.getLength(values)) { if (JThrowable.pending !== null) return 0.0;
                return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
            let entry: Object | null = Array.get(values, index); if (JThrowable.pending !== null) return 0.0;
            if (entry == null) {
                return 0.0;
            }
            if ((entry instanceof JNumber)) {
                return (changetype<JNumber | null>(entry))!.doubleValue();
            } if (JThrowable.pending !== null) return 0.0;
            return JDouble.parseDouble(JObject.jtoString(entry));
        } if (JThrowable.pending !== null) return 0.0;
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression));
    }
}

@global export class PositionFilter extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.PositionFilter";
    }
    target: string | null = null;
    horizontal: bool = false;
    op: string | null = null;
    threshold: string | null = null;
    inverted: bool = false;

    jfields_PositionFilter(): void {
        
        
        
        
        
    }
        

        jinit_PositionFilter_5(target: string | null, horizontal: bool, op: string | null, threshold: string | null, inverted: bool): PositionFilter {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_PositionFilter();
            this.target = target;
            this.horizontal = horizontal;
            this.op = op;
            this.threshold = threshold;
            this.inverted = inverted;
            return this;
        }
}


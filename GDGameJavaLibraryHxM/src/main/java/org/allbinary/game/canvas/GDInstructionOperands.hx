// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.logic.io.file.FileSystem;
//import java.lang.reflect.Array;
//import java.text.NumberFormat;
import jre.util.ArrayList;
import jre.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDUtil;
using StringTools;
using jre.lang.JavaStringMethods;

// Resolve operands against the selected instance and the generated scene and game globals. 
@:allow(org.allbinary.game.canvas) class GDInstructionOperands {
    private static final RANKS_PER_SUIT : Int = 13;
    private static final SUITS : Int = 4;
    public static function cardColor(id : Float) : String {
        return (id <= jre.lang.JavaNumber.promoted(2 * GDInstructionOperands.RANKS_PER_SUIT) - 1 ? "Red" : "Black");
    }

    // throws Exception
    public function cardId(layer : GDGameLayer, behavior : String) : Float {
        final path : String = "__behavior." + behavior + ".CardId";
        if (!this.variables.has(layer.gdObject, path)) {
            return 0.0;
        }
        return this.numericVariable(layer.gdObject, path);
    }

    // throws Exception
    public function setCardId(layer : GDGameLayer, behavior : String, id : Float) : Void {
        this.variables.set(layer.gdObject, "__behavior." + behavior + ".CardId", id);
    }

    public static function cardNumber(id : Float, member : String) : Float {
        if (("Value" == member)) {
            return id % GDInstructionOperands.RANKS_PER_SUIT;
        }
        if (("SuiteId" == member)) {
            return Math.ffloor(id/ jre.lang.JavaNumber.toFloat(GDInstructionOperands.RANKS_PER_SUIT));
        }
        if (("Id" == member)) {
            return id;
        }
        throw new IllegalArgumentException("Unknown card property " + member);
    }

    // throws Exception
    public function checkCard(layer : GDGameLayer, type : String, behavior : String, expression : String) : Bool {
        final id : Float = this.cardId(layer, behavior);
        if (StringTools.endsWith(type, "::CheckColor")) {
            return jre.lang.JavaObject.equals(GDInstructionOperands.cardColor(id), this.text(expression));
        }
        return jre.lang.JavaNumber.promoted(GDInstructionOperands.cardNumber(id, type.substring(type.lastIndexOf("::Check") + 7)) == this.number(expression));
    }

    public final scene : GDSceneGlobals;
    public final game : GDGlobals;
    public final state : GDInstructionState;
    public final variables : GDInstructionVariables;
    public final util : GDUtil = GDUtil.getInstance();
    public final arguments : HashMap<String, Any> = new HashMap();
    public final selection : ArrayList<GDGameLayer> = new ArrayList();
    private final other : ArrayList<GDGameLayer> = new ArrayList();
    public var context : haxe.ds.Vector<GDGameLayer> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var selected : Int = 0;
    public static final GRID_NEIGHBORS : String = "__Minesweeper.Neighbors";
    public var nearestNode : Int = -1;
    private static final NO_FILTERS : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public var instanceFilters : haxe.ds.Vector<Int> = GDInstructionOperands.NO_FILTERS;
    public var pointerSource : Bool = false;
    public var pointerSelection : String = "";
    public function sourceLayer(candidates : ArrayList<GDGameLayer>) : GDGameLayer {
        if (this.pointerSource) {
            for (jforeachN67828 in jre.lang.JavaIterable.of(candidates)) {
                var candidate : GDGameLayer = jforeachN67828;
                if (this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                    return candidate;
                }
            }
        }
        if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(this.nearestNode)) {
            final nearest : GDGameLayer = this.state.nearestByNode.get(this.nearestNode);
            if (candidates.contains(nearest)) {
                return nearest;
            }
        }
        if (this.selected < this.selection.size() && candidates.contains(this.selection.get(this.selected))) {
            return this.selection.get(this.selected);
        }
        for (jforeachN68313 in jre.lang.JavaIterable.of(this.context)) {
            var candidate : GDGameLayer = jforeachN68313;
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get(0);
    }

    private final countLayers : ArrayList<GDGameLayer> = new ArrayList();
    private final positionFilters : ArrayList<GDInstructionOperands_PositionFilter> = new ArrayList();
    public function addPositionFilter(target : String, horizontal : Bool, op : String, threshold : String, inverted : Bool) : Void {
        this.positionFilters.add(new GDInstructionOperands_PositionFilter(target, horizontal, op, threshold, inverted));
    }

    // throws Exception
    public function pickedCount(target : String, candidates : ArrayList<GDGameLayer>) : Int {
        if (this.positionFilters.isEmpty()) {
            return candidates.size();
        }
        var count : Int = 0;
        for (jforeachN69372 in jre.lang.JavaIterable.of(candidates)) {
            var candidate : GDGameLayer = jforeachN69372;
            var picked : Bool = true;
            for (jforeachN69407 in jre.lang.JavaIterable.of(this.positionFilters)) {
                var filter : GDInstructionOperands_PositionFilter = jforeachN69407;
                if (jre.lang.JavaObject.equals(filter.target, target)) {
                    final position : Float = (filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y());
                    if (jre.lang.JavaNumber.promoted(filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold)))) {
                        picked = false;
                        break;
                    }
                }
            }
            if (picked) {
                count++;
            }
        }
        return count;
    }

    // throws Exception
    public function countInstances(target : String, picked : Bool) : Int {
        if (picked) {
            this.collect(target, this.countLayers);
        } else {
            this.collectScene(target, this.countLayers);
        }
        return (picked ? this.pickedCount(target, this.countLayers) : this.countLayers.size());
    }

    public function new(scene : GDSceneGlobals, game : GDGlobals) {
        this.scene = scene;
        this.game = game;
        this.state = scene.instructions;
        this.variables = this.state.variables;
    }

    // throws Exception
    public function collect(name : String, list : ArrayList<GDGameLayer>) : Void {
        this.collectScene(name, list);
        if (!(this.pointerSelection.length == 0) && (this.pointerSelection == name)) {
            {
                var n : Int = jre.lang.JavaNumber.toInt(list.size() - 1);
                while (n >= 0) {
                if (!this.state.overPointer(list.get(n), this.util.MouseX(), this.util.MouseY())) {
                    list.remove(n);
                }
                    n--;
                }
            }
        }
        for (jforeachN70684 in jre.lang.JavaIterable.of(this.instanceFilters)) {
            var node : Int = jforeachN70684;
            this.state.picks(node).restrict(list);
        }
    }

    // throws Exception
    public function copyGridFields(source : GDGameLayer, target : GDGameLayer, fields : haxe.ds.Vector<haxe.ds.Vector<String>>) : Bool {
        if (source == null || target == null || source.isDestroyed() || target.isDestroyed()) {
            return false;
        }
        for (jforeachN70974 in jre.lang.JavaIterable.of(fields)) {
            var field : haxe.ds.Vector<String> = jforeachN70974;
            if (!jre.lang.JavaObject.equals(source.gdObject.name, field[0])) {
                continue;
            }
            final path : String = field[1];
            final value : Any = (this.variables.has(source.gdObject, path) ? this.variables.get(source.gdObject, path) : field[2]);
            this.variables.set(target.gdObject, path, value);
        }
        return true;
    }

    // throws Exception
    public function collectScene(name : String, list : ArrayList<GDGameLayer>) : Void {
        list.clear();
        if (this.state.releasedGroups.containsKey(name)) {
            final picked : GDGameLayer = this.state.releasedGroups.get(name);
            if (!picked.isDestroyed()) {
                list.add(picked);
            }
            return;
        }
        this.variables.collect(this.scene, name, list);
        if (list.isEmpty()) {
            this.variables.collect(this.game, name, list);
        }
    }

    // throws Exception
    public function owner(path : String) : Any {
        final dot : Int = path.indexOf(String.fromCharCode(".".code));
        final bracket : Int = path.indexOf(String.fromCharCode("[".code));
        final end : Int = (bracket < 0 ? dot : (dot < 0 ? bracket : jre.lang.JavaMath.imin(dot, bracket)));
        final root : String = (end < 0 ? path : path.substring(0, end));
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return this.game;
        }
        return this.scene;
    }

    public static function unquote(value : String) : String {
        if (value.length >= 2 && StringTools.startsWith(value, "\"") && StringTools.endsWith(value, "\"")) {
            final literal : String = value.substring(1, value.length - 1);
            if (literal.indexOf(String.fromCharCode("\\".code)) < 0) {
                return literal;
            }
            final text : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            {
                var i : Int = 0;
                while (i < literal.length) {
                final ch : Int = literal.charCodeAt(i);
                if (ch == "\\".code && i + 1 < literal.length) {
                    final escaped : Int = literal.charCodeAt(++i);
                    if (escaped != "\\".code && escaped != "\"".code) {
                        text.appendChar("\\".code);
                    }
                    text.appendChar(escaped);
                } else {
                    text.appendChar(ch);
                }
                    i++;
                }
            }
            return Std.string(text);
        }
        return value;
    }

    public static function compare(left : Float, op : String, right : Float) : Bool {
        switch (op) {
            case switchValue if (switchValue == "=" || switchValue == "=="):
                return left == right;
            case switchValue if (switchValue == "!=" || switchValue == "<>"):
                return left != right;
            case switchValue if (switchValue == "<"):
                return left < right;
            case switchValue if (switchValue == "<="):
                return left <= right;
            case switchValue if (switchValue == ">"):
                return left > right;
            case switchValue if (switchValue == ">="):
                return left >= right;
            default:
                throw new IllegalArgumentException("Comparison " + op);
        }
    }

    public var pointOffsetX : Int = 0;
    public var pointOffsetY : Int = 0;
    public function expressionProperty(anyType : GDObject, name : String) : Float {
        return jre.lang.JavaNumber.toFloat(GDInstructionOperands.property(anyType, name));
    }

    private static function halfExtent(anyType : GDObject, horizontal : Bool) : Float {
        final width : Float = (horizontal ? anyType.width : anyType.height);
        final height : Float = (horizontal ? anyType.height : anyType.width);
        final angle : Int = jre.lang.JavaNumber.toInt(anyType.Angle() % 180);
        if (angle == 0) {
            return width * 0.5;
        }
        if (jre.lang.JavaNumber.promoted(jre.lang.JavaMath.iabs(angle) == 90)) {
            return height * 0.5;
        }
        final radians : Float = ((angle) * Math.PI / 180);
        return (jre.lang.JavaMath.dabs(Math.cos(radians)) * width + jre.lang.JavaMath.dabs(Math.sin(radians)) * height) * 0.5;
    }

    public static function edgeCoordinate(layer : GDGameLayer, side : String) : Float {
        final horizontal : Bool = ("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side);
        return GDInstructionOperands.property(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()));
    }

    public static function movingCenter(layer : GDGameLayer, horizontal : Bool) : Float {
        final origin : Int = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());
        if (origin == 0) {
            return jre.lang.JavaNumber.toFloat(GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY")));
        }
        return ((horizontal ? layer.gdObject.X() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(layer.gdObject.width) *0.5) : layer.gdObject.Y() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(layer.gdObject.height) *0.5))) - origin;
    }

    public static function distanceToClosestEdge(center : GDGameLayer, moving : GDGameLayer) : Float {
        final x : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.movingCenter(moving, true));
        final y : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.movingCenter(moving, false));
        final left : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"));
        final right : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"));
        final top : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"));
        final bottom : Float = jre.lang.JavaNumber.toFloat(GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"));
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return jre.lang.JavaMath.dmin(jre.lang.JavaMath.dmin(x - left, right - x), jre.lang.JavaMath.dmin(y - top, bottom - y));
        }
        return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(cast (x - jre.lang.JavaMath.dmax(left, jre.lang.JavaMath.dmin(right, x))), cast (y - jre.lang.JavaMath.dmax(top, jre.lang.JavaMath.dmin(bottom, y))))
            );
    }

    // throws Exception
    private function rectangleObjects(name : String) : Void {
        if (Std.isOfType(this.arguments.get(name), GDGameLayer)) {
            this.other.clear();
            this.other.add((cast this.arguments.get(name) : GDGameLayer));
        } else {
            this.collect(name, this.other);
        }
    }

    public static function property(anyType : GDObject, name : String) : Float {
        switch (name) {
            case switchValue if (switchValue == "Opacity"):
                return jre.lang.JavaNumber.toFloat(anyType.opacity);
            case switchValue if (switchValue == "CurrentTime"):
                return jre.lang.JavaNumber.toFloat(anyType.video.time());
            case switchValue if (switchValue == "Duration"):
                return jre.lang.JavaNumber.toFloat(anyType.video.duration());
            case switchValue if (switchValue == "Volume"):
                return jre.lang.JavaNumber.toFloat(anyType.video.volume());
            case switchValue if (switchValue == "PlaybackSpeed"):
                return 1.0;
            case switchValue if (switchValue == "Width"):
                return jre.lang.JavaNumber.toFloat(anyType.width);
            case switchValue if (switchValue == "Height"):
                return jre.lang.JavaNumber.toFloat(anyType.height);
            case switchValue if (switchValue == "X"):
                return jre.lang.JavaNumber.toFloat(anyType.X());
            case switchValue if (switchValue == "Y"):
                return jre.lang.JavaNumber.toFloat(anyType.Y());
            case switchValue if (switchValue == "BoundingBoxLeft"):
                return anyType.X() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(anyType.width) *0.5) - GDInstructionOperands.halfExtent(anyType, true);
            case switchValue if (switchValue == "BoundingBoxTop"):
                return anyType.Y() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(anyType.height) *0.5) - GDInstructionOperands.halfExtent(anyType, false);
            case switchValue if (switchValue == "CenterX" || switchValue == "BoundingBoxCenterX"):
                return anyType.X() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(anyType.width) *(0.5- jre.lang.JavaNumber.toFloat(anyType.maskAnchorX)));
            case switchValue if (switchValue == "CenterY" || switchValue == "BoundingBoxCenterY"):
                return anyType.Y() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(anyType.height) *(0.5- jre.lang.JavaNumber.toFloat(anyType.maskAnchorY)));
            case switchValue if (switchValue == "BoundingBoxRight"):
                return anyType.X() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(anyType.width) *0.5) + GDInstructionOperands.halfExtent(anyType, true);
            case switchValue if (switchValue == "BoundingBoxBottom"):
                return anyType.Y() + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(anyType.height) *0.5) + GDInstructionOperands.halfExtent(anyType, false);
            case switchValue if (switchValue == "Animation"):
                return jre.lang.JavaNumber.toFloat(anyType.animation);
            case switchValue if (switchValue == "AnimationSpeedScale"):
                return jre.lang.JavaNumber.toFloat(anyType.timeScale);
            case switchValue if (switchValue == "SpineObject::Animation" || switchValue == "SpineObject::SpineObject::Animation"):
                return jre.lang.JavaNumber.toFloat(anyType.animationMixingDuration);
            case switchValue if (switchValue == "ZOrder"):
                return anyType.zOrder - anyType.placementDepthBase;
            case switchValue if (switchValue == "Direction"):
                return jre.lang.JavaNumber.toFloat(anyType.directionOrAngle());
            case switchValue if (switchValue == "ScaleX"):
                return jre.lang.JavaNumber.toFloat(anyType.scaleX);
            case switchValue if (switchValue == "ScaleY"):
                return jre.lang.JavaNumber.toFloat(anyType.scaleY);
            case switchValue if (switchValue == "Angle"):
                return jre.lang.JavaNumber.toFloat(anyType.Angle());
            default:
                throw new IllegalArgumentException("Object property " + name);
        }
    }

    public static function operator_(expression : String, operators : String) : Int {
        var depth : Int = 0;
        var last : Int = -1;
        var quoted : Bool = false;
        {
            var i : Int = 0;
            while (i < expression.length) {
                // continue skips the update below
            final ch : Int = expression.charCodeAt(i);
            if (quoted && ch == "\\".code) {
                i++;
                { i++; continue; }
            }
            if (ch == "\"".code) {
                quoted = !quoted;
            }
            if (quoted) {
                { i++; continue; }
            }
            if (ch == "(".code || ch == "[".code) {
                depth++;
            }
            if (ch == ")".code || ch == "]".code) {
                depth--;
            }
            if (depth < 0) {
                throw new IllegalArgumentException("Unbalanced expression " + expression);
            }
            if (depth == 0 && jre.lang.JavaNumber.promoted(operators.indexOf(String.fromCharCode(ch)) >= 0)) {
                var previous : Int = i - 1;
                while (previous >= 0 && StringTools.isSpace(String.fromCharCode(expression.charCodeAt(previous)), 0)) {
                    previous--;
                }
                if (previous < 0 || jre.lang.JavaNumber.promoted("+-*/(".indexOf(String.fromCharCode(expression.charCodeAt(previous))) >= 0)) {
                    { i++; continue; }
                }
                if (previous > 0 && jre.lang.JavaNumber.promoted("eE".indexOf(String.fromCharCode(expression.charCodeAt(previous))) >= 0) && (expression.charCodeAt(previous - 1) >= "0".code && expression.charCodeAt(previous - 1) <= "9".code) && (ch == "+".code || ch == "-".code)) {
                    { i++; continue; }
                }
                last = i;
            }
                i++;
            }
        }
        if (depth != 0 || quoted) {
            throw new IllegalArgumentException("Unbalanced expression " + expression);
        }
        return last;
    }

    private static function term(value : String) : String {
        final term : String = StringTools.trim(value);
        if (StringTools.startsWith(term, "this.gdUtil.")) {
            return term.substring("this.gdUtil.".length);
        }
        if (StringTools.startsWith(term, "gdUtil.")) {
            return term.substring("gdUtil.".length);
        }
        return term;
    }

    private static function path(value : String) : String {
        final name : String = StringTools.trim(value);
        if (StringTools.startsWith(name, "this.globals.")) {
            return name.substring("this.globals.".length);
        }
        if (StringTools.startsWith(name, "this.gameGlobals.")) {
            return name.substring("this.gameGlobals.".length);
        }
        if (StringTools.startsWith(name, "globals.")) {
            return name.substring("globals.".length);
        }
        if (StringTools.startsWith(name, "gameGlobals.")) {
            return name.substring("gameGlobals.".length);
        }
        if (StringTools.startsWith(name, "this.")) {
            return name.substring("this.".length);
        }
        return name;
    }

    // throws Exception
    private function scope(expression : String) : Any {
        if (StringTools.startsWith(expression, "this.gameGlobals.") || StringTools.startsWith(expression, "gameGlobals.")) {
            return this.game;
        }
        if (StringTools.startsWith(expression, "this.") || StringTools.startsWith(expression, "globals.")) {
            return this.scene;
        }
        return this.owner(expression);
    }

    public static function stringValue(value : Any) : String {
        if (jre.lang.JavaObject.isNumber(value)) {
            final number : Dynamic = (cast value : Dynamic);
            if (jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(number) == jre.lang.JavaNumber.toInt64(number))) {
                return Std.string(jre.lang.JavaNumber.toInt64(number));
            }
        }
        return Std.string(value);
    }

    // throws Exception
    private function variableText(owner : Any, path : String) : String {
        final open : Int = path.indexOf(String.fromCharCode("[".code));
        if (open > 0 && StringTools.endsWith(path, "]") && !StringTools.contains(path, "][")) {
            final base : String = path.substring(0, open);
            if (this.variables.has(owner, base)) {
                final array : Any = this.variables.get(owner, base);
                if (jre.lang.JavaClass.isArray(std.Type.getClass(array))) {
                    final index : Int = jre.lang.JavaMath.d2i(this.number(path.substring(open + 1, path.length - 1)));
                    if (index < 0 || jre.lang.JavaNumber.promoted(index >= jre.lang.reflect.JavaArray.getLength(array)
            )) {
                        return "";
                    }
                    return GDInstructionOperands.stringValue(jre.lang.reflect.JavaArray.get(array, index)
            );
                }
            }
        }
        if (!this.variables.has(owner, path)) {
            return "";
        }
        return GDInstructionOperands.stringValue(this.variables.get(owner, path));
    }

    public static function channel(hue : Float, saturation : Float, lightness : Float, offset : Int) : Int {
        final k : Float = (offset + hue / 30.0) % 12.0;
        final amplitude : Float = saturation * jre.lang.JavaMath.dmin(lightness, 1.0 - lightness);
        final factor : Float = jre.lang.JavaMath.dmax(-1, jre.lang.JavaMath.dmin(1, jre.lang.JavaMath.dmin(k - 3.0, 9.0 - k)));
        return (jre.lang.JavaMath.roundD(255.0 * (lightness - amplitude * factor))).low;
    }

    // throws Exception
    private function rgbMean(arguments : String) : String {
        final last : Int = GDInstructionOperands.operator_(arguments, ",");
        final first : Int = GDInstructionOperands.operator_(arguments.substring(0, last), ",");
        final low : Int = GDRichText.rgb(this.text(arguments.substring(0, first)));
        final high : Int = GDRichText.rgb(this.text(arguments.substring(first + 1, last)));
        final ratio : Float = this.number(arguments.substring(last + 1));
        final color : jre.lang.StringBuilder = new jre.lang.StringBuilder();
        {
            var shift : Int = 16;
            while (shift >= 0) {
            if (shift < 16) {
                color.appendChar(";".code);
            }
            final a : Int = (low >>> shift) & 255;
            final b : Int = (high >>> shift) & 255;
            color.append(jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, (jre.lang.JavaMath.roundD(a + ratio * (b - a))).low)));
                shift -= 8;
            }
        }
        return Std.string(color);
    }

    // throws Exception
    private function hslToRgb(arguments : String) : String {
        final last : Int = GDInstructionOperands.operator_(arguments, ",");
        if (last <= 0) {
            throw new IllegalArgumentException("Expected HSL components");
        }
        final first : Int = GDInstructionOperands.operator_(arguments.substring(0, last), ",");
        if (first <= 0 || jre.lang.JavaNumber.promoted(GDInstructionOperands.operator_(arguments.substring(0, first), ",") >= 0)) {
            throw new IllegalArgumentException("Expected three HSL components");
        }
        final hue : Float = (this.number(arguments.substring(0, first)) % 360.0 + 360.0) % 360.0;
        final saturation : Float = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(100, this.number(arguments.substring(first + 1, last)))) / 100.0;
        final lightness : Float = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(100, this.number(arguments.substring(last + 1)))) / 100.0;
        return GDInstructionOperands.channel(hue, saturation, lightness, 0) + ";" + GDInstructionOperands.channel(hue, saturation, lightness, 8) + ";" + GDInstructionOperands.channel(hue, saturation, lightness, 4);
    }

    // throws Exception
    private function cameraLayer(arguments : String) : String {
        final comma : Int = GDInstructionOperands.operator_(arguments, ",");
        return this.text((comma < 0 ? arguments : arguments.substring(0, comma)));
    }

    // throws Exception
    public function structurePath(raw : String) : String {
        final path : String = GDInstructionOperands.path(raw);
        final result : jre.lang.StringBuilder = new jre.lang.StringBuilder();
        var start : Int = 0;
        var open : Int = path.indexOf(String.fromCharCode("[".code));
        while (open >= 0) {
            final end : Int = path.indexOf(String.fromCharCode("]".code), open);
            if (end == -1) {
                return path;
            }
            final identifier : String = path.substring(open + 1, end);
            final base : String = path.substring(0, open);
            final arrayOwner : Any = this.owner(base);
            if (start == 0 && this.variables.has(arrayOwner, base) && jre.lang.JavaClass.isArray(std.Type.getClass(this.variables.get(arrayOwner, base)))) {
                result.append(base).appendChar(".".code).append(jre.lang.JavaMath.d2i(this.number(identifier)));
            } else if (identifier.indexOf(String.fromCharCode(".".code)) > 0 && !StringTools.startsWith(identifier, "\"")) {
                result.append(path, start, open).appendChar(".".code).append(this.text(identifier));
            } else if (this.arguments.containsKey(identifier)) {
                result.append(path, start, open).appendChar(".".code).append(this.arguments.get(identifier));
            } else if (StringTools.startsWith(identifier, "\"") || StringTools.endsWith(identifier, ")")) {
                result.append(path, start, open).appendChar(".".code).append(this.text(identifier));
            } else {
                result.append(path, start, open).appendChar(".".code).append(identifier);
            }
            start = end + 1;
            open = path.indexOf(String.fromCharCode("[".code), start);
        }
        return Std.string(result.append(path.substring(start)));
    }

    // throws Exception
    private function objectText(name : String, field : String) : String {
        this.collect(name, this.other);
        if (this.other.isEmpty()) {
            return "";
        }
        final owner : GDObject = this.sourceLayer(this.other).gdObject;
        return (this.variables.has(owner, field) ? this.variableText(owner, field) : "");
    }

    // throws Exception
    private function choose(argument : String) : String {
        final choices : haxe.ds.Vector<String> = jre.lang.JavaString.split(this.text(argument), ",", -1);
        return choices[this.util.Random_int(choices.length - 1)];
    }

    private static function parseChoice(raw : String) : Float {
        final value : String = StringTools.trim(raw);
        var index : Int = (StringTools.startsWith(value, "+") || StringTools.startsWith(value, "-") ? 1 : 0);
        final start : Int = index;
        while (index < value.length && value.charCodeAt(index) >= "0".code && value.charCodeAt(index) <= "9".code) {
            index++;
        }
        var digits : Int = index - start;
        if (index < value.length && value.charCodeAt(index) == ".".code) {
            index++;
            while (index < value.length && value.charCodeAt(index) >= "0".code && value.charCodeAt(index) <= "9".code) {
                index++;
                digits++;
            }
        }
        if (digits == 0) {
            return jre.lang.JavaNumber.toFloat(Math.NaN);
        }
        if (index < value.length && (value.charCodeAt(index) == "E".code || value.charCodeAt(index) == "e".code)) {
            final exp : Int = index++;
            if (index < value.length && (value.charCodeAt(index) == "-".code || value.charCodeAt(index) == "+".code)) {
                index++;
            }
            final after : Int = index;
            while (index < value.length && value.charCodeAt(index) >= "0".code && value.charCodeAt(index) <= "9".code) {
                index++;
            }
            if (index == after) {
                index = exp;
            }
        }
        return jre.lang.JavaNumber.toFloat(Std.parseFloat(value.substring(0, index)));
    }

    private function digits(value : haxe.Int64, size : Int) : String {
        final text : String = Std.string(value);
        return (text.length < size ? "000".substring(0, size - text.length) + text : text);
    }

    // throws Exception
    public function text(value : String) : String {
        final expression : String = GDInstructionOperands.term(value);
        if ((expression.length == 0) || (expression == "EMPTY_STRING")) {
            return "";
        }
        final plus : Int = GDInstructionOperands.operator_(expression, "+");
        if (plus > 0) {
            return this.text(expression.substring(0, plus)) + this.text(expression.substring(plus + 1));
        }
        if (StringTools.startsWith(expression, "\"")) {
            return GDInstructionOperands.unquote(expression);
        }
        if (StringTools.endsWith(expression, ".ClickedButtonId()")) {
            final objectName : String = GDInstructionOperands.path(expression.substring(0, expression.indexOf(".ClickedButtonId()")));
            return this.state.titleClicks.getOrDefault(objectName, "");
        }
        final open : Int = expression.indexOf(String.fromCharCode("(".code));
        if (open >= 0 && StringTools.endsWith(expression, ")")) {
            final function_ : String = expression.substring(0, open);
            final arg : String = StringTools.trim(expression.substring(open + 1, expression.length - 1));
            if (StringTools.startsWith(function_, "DialogueTree::")) {
                final operation : String = GDInstructionOperands.term(function_.substring("DialogueTree::".length));
                if (("Option" == operation)) {
                    return this.state.dialogue.option(jre.lang.JavaMath.d2i(this.number(arg)));
                }
                if (("OptionsCount" == operation)) {
                    return Std.string(this.state.dialogue.optionCount());
                }
                return this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg));
            }
            if (StringTools.endsWith(function_, ".PickedChoice") || StringTools.endsWith(function_, ".FocusedChoice") || StringTools.endsWith(function_, ".Speaker") || StringTools.endsWith(function_, ".Portrait")) {
                this.collect(function_.substring(0, function_.indexOf(String.fromCharCode(".".code))), this.other);
                if (!this.other.isEmpty()) {
                    final box : GDDialogueBox = this.sourceLayer(this.other).dialogueBox;
                    if (box != GDDialogueBox.EMPTY) {
                        if (StringTools.endsWith(function_, ".PickedChoice")) {
                            return box.picked(this.state.frameIndex());
                        }
                        if (StringTools.endsWith(function_, ".FocusedChoice")) {
                            return box.focusedChoice();
                        }
                        if (StringTools.endsWith(function_, ".Speaker")) {
                            return box.speaker();
                        }
                        return box.portrait();
                    }
                }
            }
            if (StringTools.endsWith(function_, ".SelectedItem") || StringTools.endsWith(function_, ".LockedItemChoice") || StringTools.endsWith(function_, ".FocusedItem")) {
                this.collect(function_.substring(0, function_.indexOf(String.fromCharCode(".".code))), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                final owner : GDGameLayer = this.sourceLayer(this.other);
                if (owner.characterSelector != GDCharacterSelector.EMPTY) {
                    if (StringTools.endsWith(function_, ".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice();
                    }
                    if (StringTools.endsWith(function_, ".FocusedItem")) {
                        return owner.characterSelector.focused();
                    }
                    return owner.characterSelector.selected();
                }
                return this.variableText(owner.gdObject, "SelectedItemId");
            }
            if (StringTools.endsWith(function_, ".ItemIcon") || StringTools.endsWith(function_, ".EquippedItem") || StringTools.endsWith(function_, ".FailureReason")) {
                this.collect(function_.substring(0, function_.indexOf(String.fromCharCode(".".code))), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                final shop : GDShopDialog = this.other.get(0).shop;
                if (StringTools.endsWith(function_, ".FailureReason")) {
                    return shop.failure();
                }
                return (StringTools.endsWith(function_, ".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)));
            }
            if ((function_ == "SettingsDialog::ChoiceValue") || (function_ == "SettingsDialog::this.gdUtil.ChoiceValue")) {
                return this.state.dialogs.label(this.text(arg));
            }
            if (StringTools.contains(function_, ".Swipe::") && StringTools.endsWith(function_, "Average4Direction")) {
                return this.state.objectSwipe.average(false);
            }
            if (StringTools.contains(function_, ".Swipe::") && StringTools.endsWith(function_, "Average8Direction")) {
                return this.state.objectSwipe.average(true);
            }
            { final jswitch_N90049 = function_; var jcase_N90049 : Int = 1000000;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "")) jcase_N90049 = 0;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "FileSystem.DesktopPath" || jswitch_N90049 == "FileSystem::DesktopPath" || jswitch_N90049 == "FileSystem::this.gdUtil.DesktopPath")) jcase_N90049 = 1;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "FileSystem.DocumentsPath" || jswitch_N90049 == "FileSystem::DocumentsPath" || jswitch_N90049 == "FileSystem::this.gdUtil.DocumentsPath")) jcase_N90049 = 2;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "FileSystem.PathDelimiter" || jswitch_N90049 == "FileSystem::PathDelimiter" || jswitch_N90049 == "FileSystem::this.gdUtil.PathDelimiter")) jcase_N90049 = 3;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "FileSystem.UserHomePath" || jswitch_N90049 == "FileSystem::UserHomePath" || jswitch_N90049 == "FileSystem::this.gdUtil.UserHomePath")) jcase_N90049 = 4;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "FileSystem.DirectoryName" || jswitch_N90049 == "FileSystem::DirectoryName" || jswitch_N90049 == "FileSystem::this.gdUtil.DirectoryName")) jcase_N90049 = 5;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "FileSystem.ExtensionName" || jswitch_N90049 == "FileSystem::ExtensionName" || jswitch_N90049 == "FileSystem::this.gdUtil.ExtensionName")) jcase_N90049 = 6;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "LastPressedKey")) jcase_N90049 = 7;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "Toolbar::SelectedTool" || jswitch_N90049 == "Toolbar::this.gdUtil.SelectedTool")) jcase_N90049 = 8;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "NewLine")) jcase_N90049 = 9;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "GetArgumentAsString")) jcase_N90049 = 10;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "VariableString")) jcase_N90049 = 11;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "GlobalVariableString")) jcase_N90049 = 12;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "Choose::RandomString" || jswitch_N90049 == "Choose::this.gdUtil.RandomString")) jcase_N90049 = 13;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "ArrayTools::Join" || jswitch_N90049 == "ArrayTools::this.gdUtil.Join")) jcase_N90049 = 14;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "StrReplaceAll" || jswitch_N90049 == "StrReplaceOne")) jcase_N90049 = 15;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "SubStr")) jcase_N90049 = 16;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "VoiceRecognition::RetrieveStatus" || jswitch_N90049 == "VoiceRecognition::this.gdUtil.RetrieveStatus")) jcase_N90049 = 17;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "VoiceRecognition::RetrieveError" || jswitch_N90049 == "VoiceRecognition::this.gdUtil.RetrieveError")) jcase_N90049 = 18;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "VoiceRecognition::RetrievetResultText" || jswitch_N90049 == "VoiceRecognition::this.gdUtil.RetrievetResultText")) jcase_N90049 = 19;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "Gamepads::this.gdUtil.GamepadType")) jcase_N90049 = 20;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "Gamepads::this.gdUtil.LastButtonString")) jcase_N90049 = 21;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "CommonUtils::this.gdUtil.ToLocaleString")) jcase_N90049 = 22;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "TimeFormatter::ClipTime" || jswitch_N90049 == "TimeFormatter::this.gdUtil.ClipTime")) jcase_N90049 = 23;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) jcase_N90049 = 24;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "PlayerAuthentication::this.gdUtil.Username")) jcase_N90049 = 25;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "SwipeGesture::Layer" || jswitch_N90049 == "SwipeGesture::this.gdUtil.Layer")) jcase_N90049 = 26;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "LargeNumberToString" || jswitch_N90049 == "ToString")) jcase_N90049 = 27;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "PlayingCard::Color" || jswitch_N90049 == "PlayingCard::this.gdUtil.Color")) jcase_N90049 = 28;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "ColorConversion::HslToRgb" || jswitch_N90049 == "ColorConversion::this.gdUtil.HslToRgb")) jcase_N90049 = 29;
                if (jcase_N90049 == 1000000 && (jswitch_N90049 == "ColorConversion::RgbMean" || jswitch_N90049 == "ColorConversion::this.gdUtil.RgbMean")) jcase_N90049 = 30;
                if (jcase_N90049 == 1000000) jcase_N90049 = 31;
                do {
                    if (jcase_N90049 <= 0) {
                    return this.text(arg);
                    }
                    if (jcase_N90049 <= 1) {
                    return GDDirectories.getInstance().desktopPath();
                    }
                    if (jcase_N90049 <= 2) {
                    return GDDirectories.getInstance().documentsPath();
                    }
                    if (jcase_N90049 <= 3) {
                    return Std.string(FileSystem.PathDelimiter());
                    }
                    if (jcase_N90049 <= 4) {
                    return FileSystem.UserHomePath();
                    }
                    if (jcase_N90049 <= 5) {
                    return FileSystem.DirectoryName(this.text(arg));
                    }
                    if (jcase_N90049 <= 6) {
                    return FileSystem.ExtensionName(this.text(arg));
                    }
                    if (jcase_N90049 <= 7) {
                    return this.state.lastPressedKey();
                    }
                    if (jcase_N90049 <= 8) {
                    return this.state.selectedTool;
                    }
                    if (jcase_N90049 <= 9) {
                    return "\n";
                    }
                    if (jcase_N90049 <= 10) {
                    return GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""));
                    }
                    if (jcase_N90049 <= 11) {
                    return this.variableText(this.scope(arg), (StringTools.contains(arg, "[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));
                    }
                    if (jcase_N90049 <= 12) {
                    final globalTextPath : String = (StringTools.contains(arg, "][") || StringTools.contains(arg, ".") ? this.structurePath(arg) : GDInstructionOperands.path(arg));
                    if (this.game.implicitStructureStrings.containsKey(globalTextPath)) {
                        return this.game.implicitStructureStrings.get(globalTextPath);
                    }
                    return this.variableText(this.game, globalTextPath);
                    }
                    if (jcase_N90049 <= 13) {
                    return this.choose(arg);
                    }
                    if (jcase_N90049 <= 14) {
                    final comma : Int = GDInstructionOperands.operator_(arg, ",");
                    final source : String = StringTools.trim(arg.substring(0, comma));
                    final values : Any = this.variables.get(this.scope(source), GDInstructionOperands.path(source));
                    if (!(jre.lang.JavaObject.isArray(values))) {
                        return "";
                    }
                    return jre.lang.JavaString.join(this.text(arg.substring(comma + 1)), (cast values : haxe.ds.Vector<String>))
            ;
                    }
                    if (jcase_N90049 <= 15) {
                    final last : Int = GDInstructionOperands.operator_(arg, ",");
                    final first : Int = GDInstructionOperands.operator_(arg.substring(0, last), ",");
                    final whole : String = this.text(arg.substring(0, first));
                    final find : String = this.text(arg.substring(first + 1, last));
                    final replacement : String = this.text(arg.substring(last + 1));
                    if ((function_ == "StrReplaceAll")) {
                        return StringTools.replace(whole, jre.lang.JavaString.text(find), jre.lang.JavaString.text(replacement));
                    }
                    final found : Int = whole.indexOf(find);
                    return (found < 0 ? whole : whole.substring(0, found) + replacement + whole.substring(found + find.length));
                    }
                    if (jcase_N90049 <= 16) {
                    final end : Int = GDInstructionOperands.operator_(arg, ",");
                    final split : Int = GDInstructionOperands.operator_(arg.substring(0, end), ",");
                    final original : String = this.text(arg.substring(0, split));
                    final begin : Int = jre.lang.JavaMath.min(original.length, jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.number(arg.substring(split + 1, end)))));
                    final length : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(this.number(arg.substring(end + 1))));
                    return original.substring(begin, begin + jre.lang.JavaMath.imin(length, original.length - begin));
                    }
                    if (jcase_N90049 <= 17) {
                    return this.state.voiceRecognition.status();
                    }
                    if (jcase_N90049 <= 18) {
                    return this.state.voiceRecognition.error();
                    }
                    if (jcase_N90049 <= 19) {
                    return this.state.voiceRecognition.result();
                    }
                    if (jcase_N90049 <= 20) {
                    return this.state.gamepadType(jre.lang.JavaMath.d2i(this.number(arg)));
                    }
                    if (jcase_N90049 <= 21) {
                    final layoutComma : Int = GDInstructionOperands.operator_(arg, ",");
                    return this.state.lastGamepadButton(jre.lang.JavaMath.d2i(this.number(arg.substring(0, layoutComma))), this.text(arg.substring(layoutComma + 1)));
                    }
                    if (jcase_N90049 <= 22) {
                    return jre.text.NumberFormat.getNumberInstance().format(this.number(arg));
                    }
                    if (jcase_N90049 <= 23) {
                    {
                        final seconds : haxe.Int64 = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), jre.lang.JavaMath.roundD(this.number(arg)));
                        final partial : String = this.digits(seconds / 60 % 60, 2) + ":" + this.digits(seconds % 60, 2);
                        return (seconds < 3600 ? partial : this.digits(seconds / 3600, 2) + ":" + partial);
                    }
                    }
                    if (jcase_N90049 <= 24) {
                    final millis : haxe.Int64 = jre.lang.JavaMath.floorModLong(jre.lang.JavaMath.d2l((this.number(arg) * 1000.0)), haxe.Int64.ofInt(86400000));
                    final clock : String = this.digits(millis / 3600000, 2) + ":" + this.digits(millis / 60000 % 60, 2) + ":" + this.digits(millis / 1000 % 60, 2) + "." + this.digits(millis % 1000, 3);
                    return (millis < 3600000 ? clock.substring(3) : clock);
                    }
                    if (jcase_N90049 <= 25) {
                    return "";
                    }
                    if (jcase_N90049 <= 26) {
                    return this.state.swipe.layer;
                    }
                    if (jcase_N90049 <= 27) {
                    return GDInstructionOperands.stringValue(this.number(arg));
                    }
                    if (jcase_N90049 <= 28) {
                    return GDInstructionOperands.cardColor(this.number(arg));
                    }
                    if (jcase_N90049 <= 29) {
                    return this.hslToRgb(arg);
                    }
                    if (jcase_N90049 <= 30) {
                    return this.rgbMean(arg);
                    }
                    if (jcase_N90049 <= 31) {
                    if (StringTools.endsWith(function_, ".VariableString") && this.selected < this.selection.size()) {
                        final anyType : GDObject = this.selection.get(this.selected).gdObject;
                        if ((function_ == jre.lang.JavaField.text(anyType.name) + ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg));
                        }
                    }
                    if (StringTools.endsWith(function_, ".AnimationName")) {
                        this.collect(function_.substring(0, function_.length - ".AnimationName".length), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        final anyType : GDObject = this.sourceLayer(this.other).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (StringTools.endsWith(function_, ".ObjectName")) {
                        this.collect(function_.substring(0, function_.length - ".ObjectName".length), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.name);
                    }
                    if (StringTools.endsWith(function_, ".String")) {
                        this.collect(function_.substring(0, function_.length - ".String".length), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).Text());
                    }
                    if (StringTools.endsWith(function_, "GDGameLayer.Text")) {
                        this.collect(function_.substring(0, function_.length - "GDGameLayer.Text".length), this.other);
                        return (this.other.isEmpty() ? "" : this.sourceLayer(this.other).Text());
                    }
                    if (StringTools.endsWith(function_, ".VariableString")) {
                        return this.objectText(function_.substring(0, function_.indexOf(String.fromCharCode(".".code))), arg);
                    }
                    if (StringTools.endsWith(function_, ".Animation::Name") || StringTools.endsWith(function_, ".Animation::this.gdUtil.Name")) {
                        this.collect(function_.substring(0, function_.indexOf(String.fromCharCode(".".code))), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        final animated : GDObject = this.sourceLayer(this.other).gdObject;
                        return animated.getAnimationFromIndex(animated.animation);
                    }
                    if (StringTools.endsWith(function_, ".AnimationName")) {
                        this.collect(function_.substring(0, function_.length - ".AnimationName".length), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        final anyType : GDObject = this.sourceLayer(this.other).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (StringTools.endsWith(function_, ".ObjectName")) {
                        if (!this.state.clickedObject.isEmpty()) {
                            return this.state.clickedObject;
                        }
                        this.collect(function_.substring(0, function_.length - 11), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.name);
                    }
                    if (StringTools.endsWith(function_, ".Layer")) {
                        final name : String = function_.substring(0, function_.length - 6);
                        if (Std.isOfType(this.arguments.get(name), GDGameLayer)) {
                            return ((cast this.arguments.get(name) : GDGameLayer)).gdObject.gdLayerName;
                        }
                        if (this.selected < this.selection.size() && (name == this.selection.get(this.selected).gdObject.name)) {
                            return this.selection.get(this.selected).gdObject.gdLayerName;
                        }
                        this.collect(name, this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.gdLayerName);
                    }
                    return GDInstructionOperands.stringValue(this.number(expression));
                    }
                } while (false);
            }
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.state.eventNumbers.get(expression));
        }
        if (this.arguments.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.arguments.get(expression));
        }
        final name : String = GDInstructionOperands.path(expression);
        final separator : Int = expression.indexOf(String.fromCharCode(".".code));
        if (separator > 0 && !StringTools.startsWith(expression, "this.") && !StringTools.startsWith(expression, "globals.") && !StringTools.startsWith(expression, "gameGlobals.")) {
            this.collect(expression.substring(0, separator), this.other);
            if (!this.other.isEmpty()) {
                final data : GDObject = this.sourceLayer(this.other).gdObject;
                final property : String = expression.substring(separator + 1);
                final arrayStart : Int = property.indexOf(String.fromCharCode("[".code));
                if (arrayStart > 0 && StringTools.endsWith(property, "]") && this.variables.has(data, property.substring(0, arrayStart))) {
                    return this.variableText(data, property);
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property);
                }
            }
        }
        final bracket : Int = name.indexOf(String.fromCharCode("[".code));
        if (bracket > 0 && StringTools.endsWith(name, "]") && this.variables.has(this.owner(name), name.substring(0, bracket))) {
            return this.variableText(this.owner(name), name);
        }
        final close : Int = name.indexOf("].", bracket + 1);
        if (bracket > 0 && close > bracket) {
            final index : Int = jre.lang.JavaMath.d2i(this.number(name.substring(bracket + 1, close)));
            final field : String = name.substring(0, bracket + 1) + index + name.substring(close);
            if (this.state.structureStrings.containsKey(field)) {
                return this.state.structureStrings.get(field);
            }
            final childPath : String = this.structurePath(field);
            final childOwner : Any = this.scope(expression);
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath);
            }
        }
        final scope : Any = this.scope(expression);
        if (this.variables.has(scope, name)) {
            return this.variableText(scope, name);
        }
        final field : Int = expression.indexOf(String.fromCharCode(".".code));
        if (field > 0 && Character.isJavaIdentifierStart(expression.charCodeAt(0))) {
            return this.objectText(expression.substring(0, field), expression.substring(field + 1));
        }
        return expression;
    }

    // throws Exception
    public function numericVariable(scope : Any, path : String) : Float {
        if (scope == this.scene && this.state.sliderNumbers.containsKey(path)) {
            return jre.lang.JavaNumber.toFloat(this.state.sliderNumbers.get(path));
        }
        if (!this.variables.has(scope, path)) {
            return 0.0;
        }
        final value : Any = this.variables.get(scope, path);
        if (jre.lang.JavaObject.isNumber(value)) {
            return jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast value : Dynamic))));
        }
        if (Std.isOfType(value, Bool)) {
            return (jre.lang.JavaObject.equals(true, value) ? 1 : 0);
        }
        final literal : String = StringTools.trim(Std.string(value));
        if ((literal.length == 0)) {
            return 0.0;
        }
        return jre.lang.JavaNumber.toFloat(Std.parseFloat(literal));
    }

    // throws Exception
    public function behaviorValue(layer : GDGameLayer, function_ : String, argument : String) : Float {
        final method : String = StringTools.replace(function_, "::this.gdUtil.", "::");
        if (StringTools.contains(method, ".PlayingCard::")) {
            return jre.lang.JavaNumber.toFloat(GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), method.substring(method.lastIndexOf("::") + 2)));
        }
        if (StringTools.endsWith(method, "::AimingAngle")) {
            return jre.lang.JavaNumber.toFloat(layer.gdObject.turret(method.substring(method.indexOf(String.fromCharCode(".".code)) + 1, method.indexOf("::"))).angle());
        }
        if (StringTools.endsWith(method, ".PathPainter::IntersectionX") || StringTools.endsWith(method, ".PathPainter::IntersectionY")) {
            if (this.state.fieldPaths.containsKey(layer)) {
                final path : GDFieldPath = this.state.fieldPaths.get(layer);
                return (StringTools.endsWith(method, "IntersectionX") ? path.hitX : path.hitY);
            }
            final field : String = "__behavior.PathPainter.MarchingSquare" + method.substring(method.indexOf("::") + 2);
            if (this.variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field);
            }
        }
        throw new IllegalArgumentException("Unknown behavior expression " + function_);
    }

    // throws Exception
    private function groupCenter(group : String, horizontal : Bool) : Float {
        final layers : ArrayList<GDGameLayer> = new ArrayList();
        this.collect(StringTools.trim(group), layers);
        var min : Float = jre.lang.JavaNumber.toFloat(Math.POSITIVE_INFINITY);
        var max : Float = jre.lang.JavaNumber.toFloat(Math.NEGATIVE_INFINITY);
        for (jforeachN101092 in jre.lang.JavaIterable.of(layers)) {
            var layer : GDGameLayer = jforeachN101092;
            if (layer.isDestroyed()) {
                continue;
            }
            min = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(min, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop"))));
            max = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(max, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom"))));
        }
        return (min <= max ? (min + max) * 0.5 : 0);
    }

    // throws Exception
    private function betweenPositions(coordinates : String, distance : Bool) : Float {
        final third : Int = GDInstructionOperands.operator_(coordinates, ",");
        final second : Int = GDInstructionOperands.operator_(coordinates.substring(0, third), ",");
        final first : Int = GDInstructionOperands.operator_(coordinates.substring(0, second), ",");
        final x1 : Float = this.number(coordinates.substring(0, first));
        final y1 : Float = this.number(coordinates.substring(first + 1, second));
        final x2 : Float = this.number(coordinates.substring(second + 1, third));
        final y2 : Float = this.number(coordinates.substring(third + 1));
        if (distance) {
            return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(x2 - x1, y2 - y1)
            );
        }
        return ((Math.atan2(jre.lang.JavaNumber.toFloat(y2 - y1), jre.lang.JavaNumber.toFloat(x2 - x1))) * 180 / Math.PI);
    }

    // throws Exception
    public function number(value : String) : Float {
        final expression : String = GDInstructionOperands.term(value);
        if ((expression.length == 0)) {
            return 0.0;
        }
        if ((expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime")) {
            return jre.lang.JavaNumber.toFloat(this.util.globalsGameTickTimeDelayHelper.startTime);
        }
        try {
            return jre.lang.JavaNumber.toFloat(Std.parseFloat(expression));
        } catch (notLiteral : NumberFormatException) {
        }
        var split : Int = GDInstructionOperands.operator_(expression, "+-");
        if (split < 0) {
            split = GDInstructionOperands.operator_(expression, "*/");
        }
        if (split > 0) {
            final left : Float = this.number(expression.substring(0, split));
            final right : Float = this.number(expression.substring(split + 1));
            switch (expression.charCodeAt(split)) {
                case switchValue if (switchValue == "+".code):
                    return left + right;
                case switchValue if (switchValue == "-".code):
                    return left - right;
                case switchValue if (switchValue == "*".code):
                    return left * right;
                default:
                    return left / right;
            }
        }
        if (StringTools.startsWith(expression, "-")) {
            return -this.number(expression.substring(1));
        }
        final open : Int = expression.indexOf(String.fromCharCode("(".code));
        if (open >= 0 && StringTools.endsWith(expression, ")")) {
            final function_ : String = expression.substring(0, open);
            final arg : String = expression.substring(open + 1, expression.length - 1);
            if (StringTools.contains(function_, ".Swipe::")) {
                return jre.lang.JavaNumber.toFloat(this.state.objectSwipe.measure(function_));
            }
            if (StringTools.startsWith(function_, "SwipeGesture::")) {
                return jre.lang.JavaNumber.toFloat(this.state.swipe.value(function_, this.state.sceneTime()));
            }
            { final jswitch_N103618 = function_; var jcase_N103618 : Int = 1000000;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Gamepads::GamepadCount" || jswitch_N103618 == "Gamepads::this.gdUtil.GamepadCount")) jcase_N103618 = 0;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SpriteMultitouchJoystick::StickAngle" || jswitch_N103618 == "SpriteMultitouchJoystick::this.gdUtil.StickAngle" || jswitch_N103618 == "SpriteMultitouchJoystick::StickForce" || jswitch_N103618 == "SpriteMultitouchJoystick::this.gdUtil.StickForce")) jcase_N103618 = 1;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Gamepads::StickAngle" || jswitch_N103618 == "Gamepads::this.gdUtil.StickAngle" || jswitch_N103618 == "Gamepads::StickForce" || jswitch_N103618 == "Gamepads::this.gdUtil.StickForce")) jcase_N103618 = 2;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Gamepads::LastButtonID" || jswitch_N103618 == "Gamepads::this.gdUtil.LastButtonID")) jcase_N103618 = 3;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Gamepads::AxisValue" || jswitch_N103618 == "Gamepads::this.gdUtil.AxisValue")) jcase_N103618 = 4;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SettingsDialog::NumberValue" || jswitch_N103618 == "SettingsDialog::this.gdUtil.NumberValue")) jcase_N103618 = 5;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "StrFind")) jcase_N103618 = 6;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "StrLength")) jcase_N103618 = 7;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "DistanceBetweenPositions")) jcase_N103618 = 8;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "DeviceSensors::OrientationAlpha" || jswitch_N103618 == "DeviceSensors::this.gdUtil.OrientationAlpha")) jcase_N103618 = 9;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "DeviceSensors::OrientationBeta" || jswitch_N103618 == "DeviceSensors::this.gdUtil.OrientationBeta")) jcase_N103618 = 10;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "DeviceSensors::OrientationGamma" || jswitch_N103618 == "DeviceSensors::this.gdUtil.OrientationGamma")) jcase_N103618 = 11;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SaveState::TimeSinceLastSave" || jswitch_N103618 == "SaveState::this.gdUtil.TimeSinceLastSave")) jcase_N103618 = 12;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SaveState::TimeSinceLastLoad" || jswitch_N103618 == "SaveState::this.gdUtil.TimeSinceLastLoad")) jcase_N103618 = 13;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ToRad")) jcase_N103618 = 14;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ToDeg")) jcase_N103618 = 15;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "cos")) jcase_N103618 = 16;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "sign")) jcase_N103618 = 17;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "sin")) jcase_N103618 = 18;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "atan2")) jcase_N103618 = 19;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "AngleBetweenPositions")) jcase_N103618 = 20;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "FindCenterOfObjects::CenterOfObjectsX" || jswitch_N103618 == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" || jswitch_N103618 == "FindCenterOfObjects::CenterOfObjectsY" || jswitch_N103618 == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) jcase_N103618 = 21;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "DungeonGenerator::RoomID" || jswitch_N103618 == "DungeonGenerator::this.gdUtil.RoomID" || jswitch_N103618 == "DungeonGenerator::NeighborCount" || jswitch_N103618 == "DungeonGenerator::this.gdUtil.NeighborCount")) jcase_N103618 = 22;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MinesweeperFunctions::NeighborCount" || jswitch_N103618 == "MinesweeperFunctions::this.gdUtil.NeighborCount")) jcase_N103618 = 23;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Count")) jcase_N103618 = 24;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "" || jswitch_N103618 == "Variable" || jswitch_N103618 == "VariableNumber")) jcase_N103618 = 25;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "GlobalVariable")) jcase_N103618 = 26;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "GetArgumentAsNumber")) jcase_N103618 = 27;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SceneWindowWidth" || jswitch_N103618 == "CameraWidth")) jcase_N103618 = 28;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ScreenHeight" || jswitch_N103618 == "SceneWindowHeight" || jswitch_N103618 == "CameraHeight")) jcase_N103618 = 29;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MouseX" || jswitch_N103618 == "CursorX")) jcase_N103618 = 30;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MouseY" || jswitch_N103618 == "CursorY")) jcase_N103618 = 31;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "min" || jswitch_N103618 == "max")) jcase_N103618 = 32;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "lerp")) jcase_N103618 = 33;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "clamp")) jcase_N103618 = 34;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "PinchGesture::CurrentCenterX" || jswitch_N103618 == "PinchGesture::this.gdUtil.CurrentCenterX")) jcase_N103618 = 35;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "PinchGesture::CurrentCenterY" || jswitch_N103618 == "PinchGesture::this.gdUtil.CurrentCenterY")) jcase_N103618 = 36;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "StartedTouchOrMouseCount" || jswitch_N103618 == "StartedTouchCount")) jcase_N103618 = 37;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "StartedTouchOrMouseId" || jswitch_N103618 == "StartedTouchId")) jcase_N103618 = 38;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "TouchX" || jswitch_N103618 == "TouchY")) jcase_N103618 = 39;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ToNumber")) jcase_N103618 = 40;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "sqrt")) jcase_N103618 = 41;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "mod")) jcase_N103618 = 42;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "pow")) jcase_N103618 = 43;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "floor")) jcase_N103618 = 44;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ReadPixels::this.gdUtil.ReadPixelRed" || jswitch_N103618 == "ReadPixels::this.gdUtil.ReadPixelGreen" || jswitch_N103618 == "ReadPixels::this.gdUtil.ReadPixelBlue" || jswitch_N103618 == "ReadPixels::this.gdUtil.ReadPixelAlpha" || jswitch_N103618 == "ReadPixels::ReadPixelRed" || jswitch_N103618 == "ReadPixels::ReadPixelGreen" || jswitch_N103618 == "ReadPixels::ReadPixelBlue" || jswitch_N103618 == "ReadPixels::ReadPixelAlpha")) jcase_N103618 = 45;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "roundTo")) jcase_N103618 = 46;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "round")) jcase_N103618 = 47;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ceil")) jcase_N103618 = 48;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" || jswitch_N103618 == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" || jswitch_N103618 == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" || jswitch_N103618 == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) jcase_N103618 = 49;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "PlayingCard::Value" || jswitch_N103618 == "PlayingCard::this.gdUtil.Value" || jswitch_N103618 == "PlayingCard::SuiteId" || jswitch_N103618 == "PlayingCard::this.gdUtil.SuiteId")) jcase_N103618 = 50;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "PlayingCard::Count" || jswitch_N103618 == "PlayingCard::this.gdUtil.Count")) jcase_N103618 = 51;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "RectangleMovement::DistanceToClosestEdge" || jswitch_N103618 == "RectangleMovement::this.gdUtil.DistanceToClosestEdge")) jcase_N103618 = 52;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "PlayingCard::MaxValue" || jswitch_N103618 == "PlayingCard::this.gdUtil.MaxValue")) jcase_N103618 = 53;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CurvedMovement::PathEndX" || jswitch_N103618 == "CurvedMovement::PathEndY" || jswitch_N103618 == "CurvedMovement::this.gdUtil.PathEndX" || jswitch_N103618 == "CurvedMovement::this.gdUtil.PathEndY")) jcase_N103618 = 54;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "XFromAngleAndDistance" || jswitch_N103618 == "YFromAngleAndDistance")) jcase_N103618 = 55;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Choose::RandomNumber" || jswitch_N103618 == "Choose::this.gdUtil.RandomNumber")) jcase_N103618 = 56;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "RandomWithStep")) jcase_N103618 = 57;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Noise::Seed" || jswitch_N103618 == "Noise::this.gdUtil.Seed")) jcase_N103618 = 58;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Noise::Simplex2" || jswitch_N103618 == "Noise::this.gdUtil.Simplex2")) jcase_N103618 = 59;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Noise::Noise2d" || jswitch_N103618 == "Noise::this.gdUtil.Noise2d")) jcase_N103618 = 60;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ExtendedMath::Map" || jswitch_N103618 == "ExtendedMath::this.gdUtil.Map")) jcase_N103618 = 61;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "RandomFloat")) jcase_N103618 = 62;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "RandomFloatInRange")) jcase_N103618 = 63;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "RandomInRange")) jcase_N103618 = 64;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Random")) jcase_N103618 = 65;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "DialogueTree::OptionsCount" || jswitch_N103618 == "DialogueTree::this.gdUtil.OptionsCount")) jcase_N103618 = 66;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "AngleDifference")) jcase_N103618 = 67;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "exp")) jcase_N103618 = 68;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "abs")) jcase_N103618 = 69;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MousePointerLock::MovementX" || jswitch_N103618 == "MousePointerLock::this.gdUtil.MovementX" || jswitch_N103618 == "MousePointerLock::MovementY" || jswitch_N103618 == "MousePointerLock::this.gdUtil.MovementY")) jcase_N103618 = 70;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MousePointerLock::TouchSpeedFactor" || jswitch_N103618 == "MousePointerLock::this.gdUtil.TouchSpeedFactor")) jcase_N103618 = 71;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MousePointerLock::TouchX" || jswitch_N103618 == "MousePointerLock::this.gdUtil.TouchX" || jswitch_N103618 == "MousePointerLock::TouchY" || jswitch_N103618 == "MousePointerLock::this.gdUtil.TouchY")) jcase_N103618 = 72;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "WithThreeJS::this.gdUtil.CameraAngle")) jcase_N103618 = 73;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "TimerElapsedTime")) jcase_N103618 = 74;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Raycaster3D::IntersectionX" || jswitch_N103618 == "Raycaster3D::this.gdUtil.IntersectionX")) jcase_N103618 = 75;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Raycaster3D::IntersectionY" || jswitch_N103618 == "Raycaster3D::this.gdUtil.IntersectionY")) jcase_N103618 = 76;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ColorConversion::Hue" || jswitch_N103618 == "ColorConversion::this.gdUtil.Hue")) jcase_N103618 = 77;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ColorConversion::Saturation" || jswitch_N103618 == "ColorConversion::this.gdUtil.Saturation")) jcase_N103618 = 78;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ColorConversion::Lightness" || jswitch_N103618 == "ColorConversion::this.gdUtil.Lightness")) jcase_N103618 = 79;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "LinkTools::CostSum" || jswitch_N103618 == "LinkTools::this.gdUtil.CostSum")) jcase_N103618 = 80;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "FPS::FPS" || jswitch_N103618 == "FPS::PreciseFPS")) jcase_N103618 = 81;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "TimeDelta")) jcase_N103618 = 82;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SoundChannelVolume" || jswitch_N103618 == "MusicChannelVolume")) jcase_N103618 = 83;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "MusicChannelPlayingOffset")) jcase_N103618 = 84;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "TimeFromStart")) jcase_N103618 = 85;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "TimeScale")) jcase_N103618 = 86;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "LayerTimeScale")) jcase_N103618 = 87;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Time")) jcase_N103618 = 88;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraZoom")) jcase_N103618 = 89;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraX" || jswitch_N103618 == "CameraCenterX")) jcase_N103618 = 90;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraY" || jswitch_N103618 == "CameraCenterY")) jcase_N103618 = 91;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraRotation" || jswitch_N103618 == "VueRotation" || jswitch_N103618 == "CameraAngle")) jcase_N103618 = 92;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraBorderLeft")) jcase_N103618 = 93;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraBorderTop")) jcase_N103618 = 94;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraBorderRight")) jcase_N103618 = 95;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "CameraBorderBottom")) jcase_N103618 = 96;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "ArrayTools::IndexOf" || jswitch_N103618 == "ArrayTools::this.gdUtil.IndexOf")) jcase_N103618 = 97;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "Inventory::Count" || jswitch_N103618 == "Inventories::ItemCount" || jswitch_N103618 == "Inventories::this.gdUtil.ItemCount" || jswitch_N103618 == "Inventories::ItemCapacity" || jswitch_N103618 == "Inventories::this.gdUtil.ItemCapacity")) jcase_N103618 = 98;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "SceneInstancesCount")) jcase_N103618 = 99;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "PickedInstancesCount")) jcase_N103618 = 100;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "VariableChildCount")) jcase_N103618 = 101;
                if (jcase_N103618 == 1000000 && (jswitch_N103618 == "GlobalVariableChildCount")) jcase_N103618 = 102;
                if (jcase_N103618 == 1000000) jcase_N103618 = 103;
                do {
                    if (jcase_N103618 <= 0) {
                    return jre.lang.JavaNumber.toFloat(this.state.gamepadCount());
                    }
                    if (jcase_N103618 <= 1) {
                    {
                        final separator : Int = GDInstructionOperands.operator_(arg, ",");
                        if (separator < 0) {
                            return 0.0;
                        }
                        return jre.lang.JavaNumber.toFloat(this.state.touchStick(jre.lang.JavaMath.d2i(this.number(arg.substring(0, separator))), this.text(arg.substring(separator + 1)), StringTools.endsWith(function_, "StickAngle")));
                    }
                    }
                    if (jcase_N103618 <= 2) {
                    {
                        final stickComma : Int = GDInstructionOperands.operator_(arg, ",");
                        return jre.lang.JavaNumber.toFloat(this.state.stick(jre.lang.JavaMath.d2i(this.number(arg.substring(0, stickComma))), this.text(arg.substring(stickComma + 1)), StringTools.endsWith(function_, "StickAngle")));
                    }
                    }
                    if (jcase_N103618 <= 3) {
                    return jre.lang.JavaNumber.toFloat(this.state.lastButtonId(jre.lang.JavaMath.d2i(this.number(arg))));
                    }
                    if (jcase_N103618 <= 4) {
                    {
                        final lastComma : Int = GDInstructionOperands.operator_(arg, ",");
                        final firstComma : Int = GDInstructionOperands.operator_(arg.substring(0, lastComma), ",");
                        return jre.lang.JavaNumber.toFloat(this.state.axisValue(jre.lang.JavaMath.d2i(this.number(arg.substring(0, firstComma))), this.text(arg.substring(firstComma + 1, lastComma)), this.text(arg.substring(lastComma + 1))));
                    }
                    }
                    if (jcase_N103618 <= 5) {
                    return jre.lang.JavaNumber.toFloat(this.state.dialogs.number(this.text(arg)));
                    }
                    if (jcase_N103618 <= 6) {
                    {
                        final separator : Int = GDInstructionOperands.operator_(arg, ",");
                        if (separator < 0) {
                            return -1;
                        }
                        final searched : String = this.text(arg.substring(0, separator));
                        return jre.lang.JavaNumber.toFloat(searched.indexOf(this.text(arg.substring(separator + 1))));
                    }
                    }
                    if (jcase_N103618 <= 7) {
                    return jre.lang.JavaString.length(this.text(arg));
                    }
                    if (jcase_N103618 <= 8) {
                    return this.betweenPositions(arg, true);
                    }
                    if (jcase_N103618 <= 9) {
                    return jre.lang.JavaNumber.toFloat(this.state.orientationAlpha());
                    }
                    if (jcase_N103618 <= 10) {
                    return jre.lang.JavaNumber.toFloat(this.state.orientationBeta());
                    }
                    if (jcase_N103618 <= 11) {
                    return jre.lang.JavaNumber.toFloat(this.state.orientationGamma());
                    }
                    if (jcase_N103618 <= 12) {
                    return jre.lang.JavaNumber.toFloat(this.state.saves.elapsed(true, this.state.sceneTime()));
                    }
                    if (jcase_N103618 <= 13) {
                    return jre.lang.JavaNumber.toFloat(this.state.saves.elapsed(false, this.state.sceneTime()));
                    }
                    if (jcase_N103618 <= 14) {
                    return ((this.number(arg)) * Math.PI / 180);
                    }
                    if (jcase_N103618 <= 15) {
                    return ((this.number(arg)) * 180 / Math.PI);
                    }
                    if (jcase_N103618 <= 16) {
                    return Math.cos(this.number(arg));
                    }
                    if (jcase_N103618 <= 17) {
                    return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.signum(this.number(arg))
            );
                    }
                    if (jcase_N103618 <= 18) {
                    return Math.sin(this.number(arg));
                    }
                    if (jcase_N103618 <= 19) {
                    final axes : Int = GDInstructionOperands.operator_(arg, ",");
                    return Math.atan2(jre.lang.JavaNumber.toFloat(this.number(arg.substring(0, axes))), jre.lang.JavaNumber.toFloat(this.number(arg.substring(axes + 1))));
                    }
                    if (jcase_N103618 <= 20) {
                    return this.betweenPositions(arg, false);
                    }
                    if (jcase_N103618 <= 21) {
                    {
                        this.collect(GDInstructionOperands.path(arg), this.other);
                        final horizontal : Bool = StringTools.endsWith(function_, "X");
                        var min : Int = Integer.MAX_VALUE;
                        var max : Int = Integer.MIN_VALUE;
                        for (jforeachN106299 in jre.lang.JavaIterable.of(this.other)) {
                            var item : GDGameLayer = jforeachN106299;
                            if (!item.isDestroyed()) {
                                min = jre.lang.JavaMath.min(min, (horizontal ? item.getXP() : item.getYP()));
                                max = jre.lang.JavaMath.max(max, (horizontal ? item.getX2() : item.getY2()));
                            }
                        }
                        if (max < min) {
                            return ((horizontal ? this.state.cameraLeft("") + jre.lang.JavaNumber.divide(this.util.SceneWindowWidth(), 2) : this.state.cameraTop("") + jre.lang.JavaNumber.divide(this.util.SceneWindowHeight(), 2)));
                        }
                        return (max + min) / 2.0;
                    }
                    }
                    if (jcase_N103618 <= 22) {
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).gdObject, (StringTools.endsWith(function_, "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
                    }
                    if (jcase_N103618 <= 23) {
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS));
                    }
                    if (jcase_N103618 <= 24) {
                    return this.countInstances(GDInstructionOperands.path(arg), true);
                    }
                    if (jcase_N103618 <= 25) {
                    if (StringTools.contains(arg, "][") || StringTools.contains(arg, "].") || StringTools.contains(arg, ".VariableString(") || StringTools.contains(arg, "[\"")) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg));
                    }
                    return this.number(arg);
                    }
                    if (jcase_N103618 <= 26) {
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg));
                    }
                    if (jcase_N103618 <= 27) {
                    {
                        final argument : String = StringTools.trim(Std.string(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)));
                        return ((argument.length == 0) ? 0.0 : Std.parseFloat(argument));
                    }
                    }
                    if (jcase_N103618 <= 28) {
                    return jre.lang.JavaNumber.toFloat(this.util.SceneWindowWidth());
                    }
                    if (jcase_N103618 <= 29) {
                    return jre.lang.JavaNumber.toFloat(this.util.SceneWindowHeight());
                    }
                    if (jcase_N103618 <= 30) {
                    final centerX : Float = jre.lang.JavaNumber.toFloat(this.util.SceneWindowWidth()) /2.0;
                    final mouseLayerX : String = this.cameraLayer(arg);
                    return this.state.projectedOrigin(mouseLayerX, true) + centerX + (jre.lang.JavaNumber.toFloat(this.util.MouseX()) -centerX)/ jre.lang.JavaNumber.toFloat(this.state.cameraZoom(mouseLayerX));
                    }
                    if (jcase_N103618 <= 31) {
                    final centerY : Float = jre.lang.JavaNumber.toFloat(this.util.SceneWindowHeight()) /2.0;
                    final mouseLayerY : String = this.cameraLayer(arg);
                    return this.state.projectedOrigin(mouseLayerY, false) + centerY + (jre.lang.JavaNumber.toFloat(this.util.MouseY()) -centerY)/ jre.lang.JavaNumber.toFloat(this.state.cameraZoom(mouseLayerY));
                    }
                    if (jcase_N103618 <= 32) {
                    final divider : Int = GDInstructionOperands.operator_(arg, ",");
                    final lhs : Float = this.number(arg.substring(0, divider));
                    final rhs : Float = this.number(arg.substring(divider + 1));
                    return (("min" == function_) ? jre.lang.JavaMath.dmin(lhs, rhs) : jre.lang.JavaMath.dmax(lhs, rhs));
                    }
                    if (jcase_N103618 <= 33) {
                    final weight : Int = GDInstructionOperands.operator_(arg, ",");
                    final boundary : Int = GDInstructionOperands.operator_(arg.substring(0, weight), ",");
                    final from : Float = this.number(arg.substring(0, boundary));
                    return from + (this.number(arg.substring(boundary + 1, weight)) - from) * this.number(arg.substring(weight + 1));
                    }
                    if (jcase_N103618 <= 34) {
                    final last : Int = GDInstructionOperands.operator_(arg, ",");
                    final first : Int = GDInstructionOperands.operator_(arg.substring(0, last), ",");
                    return jre.lang.JavaMath.dmax(this.number(arg.substring(first + 1, last)), jre.lang.JavaMath.dmin(this.number(arg.substring(last + 1)), this.number(arg.substring(0, first))));
                    }
                    if (jcase_N103618 <= 35) {
                    return jre.lang.JavaNumber.toFloat(this.state.pinchCenter(true, this.text(arg)));
                    }
                    if (jcase_N103618 <= 36) {
                    return jre.lang.JavaNumber.toFloat(this.state.pinchCenter(false, this.text(arg)));
                    }
                    if (jcase_N103618 <= 37) {
                    return jre.lang.JavaNumber.toFloat(this.state.startedTouches());
                    }
                    if (jcase_N103618 <= 38) {
                    return jre.lang.JavaNumber.toFloat(this.state.startedId(jre.lang.JavaMath.d2i(this.number(arg))));
                    }
                    if (jcase_N103618 <= 39) {
                    var idExpression : String = arg;
                    var touchSeparator : Int = GDInstructionOperands.operator_(idExpression, ",");
                    while (touchSeparator >= 0) {
                        idExpression = idExpression.substring(0, touchSeparator);
                        touchSeparator = GDInstructionOperands.operator_(idExpression, ",");
                    }
                    final touchId : Int = jre.lang.JavaMath.d2i(this.number(idExpression));
                    return jre.lang.JavaNumber.toFloat(this.state.touchCoordinate(touchId, ("TouchX" == function_)));
                    }
                    if (jcase_N103618 <= 40) {
                    try {
                        return jre.lang.JavaNumber.toFloat(Std.parseFloat(this.text(arg)));
                    } catch (invalid : NumberFormatException) {
                        return 0.0;
                    }
                    }
                    if (jcase_N103618 <= 41) {
                    return Math.sqrt(this.number(arg));
                    }
                    if (jcase_N103618 <= 42) {
                    final moduloComma : Int = GDInstructionOperands.operator_(arg, ",");
                    final divisor : Float = this.number(arg.substring(moduloComma + 1));
                    return (divisor == 0.0 ? 0 : this.number(arg.substring(0, moduloComma)) % divisor);
                    }
                    if (jcase_N103618 <= 43) {
                    final powerComma : Int = GDInstructionOperands.operator_(arg, ",");
                    return Math.pow(this.number(arg.substring(0, powerComma)), this.number(arg.substring(powerComma + 1)));
                    }
                    if (jcase_N103618 <= 44) {
                    return Math.ffloor(this.number(arg));
                    }
                    if (jcase_N103618 <= 45) {
                    final pixelComma : Int = GDInstructionOperands.operator_(arg, ",");
                    final px : Int = jre.lang.JavaMath.d2i(this.number(arg.substring(0, pixelComma)));
                    final py : Int = jre.lang.JavaMath.d2i(this.number(arg.substring(pixelComma + 1)));
                    return jre.lang.JavaNumber.toFloat(this.state.channel(function_, px, py));
                    }
                    if (jcase_N103618 <= 46) {
                    final roundSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                    final precision : Float = Math.pow(10, this.number(arg.substring(roundSeparator + 1)));
                    return Math.ffloor(this.number(arg.substring(0, roundSeparator)) * precision + 0.5) / precision;
                    }
                    if (jcase_N103618 <= 47) {
                    return Math.ffloor(this.number(arg) + 0.5);
                    }
                    if (jcase_N103618 <= 48) {
                    return Math.fceil(this.number(arg));
                    }
                    if (jcase_N103618 <= 49) {
                    return this.groupCenter(arg, StringTools.endsWith(function_, "X"));
                    }
                    if (jcase_N103618 <= 50) {
                    return jre.lang.JavaNumber.toFloat(GDInstructionOperands.cardNumber(this.number(arg), StringTools.replace(function_.substring(function_.lastIndexOf("::") + 2), "this.gdUtil.", "")));
                    }
                    if (jcase_N103618 <= 51) {
                    return jre.lang.JavaNumber.promoted(GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS);
                    }
                    if (jcase_N103618 <= 52) {
                    {
                        final edgeSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                        if (edgeSeparator < 0) {
                            return 0.0;
                        }
                        this.rectangleObjects(StringTools.trim(arg.substring(0, edgeSeparator)));
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        final center : GDGameLayer = this.sourceLayer(this.other);
                        this.rectangleObjects(StringTools.trim(arg.substring(edgeSeparator + 1)));
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        return jre.lang.JavaNumber.toFloat(GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other)));
                    }
                    }
                    if (jcase_N103618 <= 53) {
                    return GDInstructionOperands.RANKS_PER_SUIT - 1;
                    }
                    if (jcase_N103618 <= 54) {
                    return jre.lang.JavaNumber.toFloat(this.state.curves.endpoint(this.text(arg), StringTools.endsWith(function_, "X")));
                    }
                    if (jcase_N103618 <= 55) {
                    {
                        final splitAt : Int = GDInstructionOperands.operator_(arg, ",");
                        if (splitAt < 0) {
                            throw new IllegalArgumentException("Expected angle and distance");
                        }
                        final radians : Float = ((this.number(arg.substring(0, splitAt))) * Math.PI / 180);
                        final distance : Float = this.number(arg.substring(splitAt + 1));
                        return distance * ((StringTools.startsWith(function_, "X") ? Math.cos(radians) : Math.sin(radians)));
                    }
                    }
                    if (jcase_N103618 <= 56) {
                    return jre.lang.JavaNumber.toFloat(GDInstructionOperands.parseChoice(this.choose(arg)));
                    }
                    if (jcase_N103618 <= 57) {
                    final stepSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                    final limitSeparator : Int = GDInstructionOperands.operator_(arg.substring(0, stepSeparator), ",");
                    return jre.lang.JavaNumber.toFloat(this.util.RandomWithStep_int_int_int(jre.lang.JavaMath.d2i(this.number(arg.substring(0, limitSeparator))), jre.lang.JavaMath.d2i(this.number(arg.substring(limitSeparator + 1, stepSeparator))), jre.lang.JavaMath.d2i(this.number(arg.substring(stepSeparator + 1)))));
                    }
                    if (jcase_N103618 <= 58) {
                    return jre.lang.JavaNumber.toFloat(this.state.noise.seed());
                    }
                    if (jcase_N103618 <= 59) {
                    {
                        final noiseSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                        return jre.lang.JavaNumber.toFloat(this.state.noise2d("", this.number(arg.substring(0, noiseSeparator)), this.number(arg.substring(noiseSeparator + 1))));
                    }
                    }
                    if (jcase_N103618 <= 60) {
                    {
                        final noiseSecondComma : Int = GDInstructionOperands.operator_(arg, ",");
                        final noiseFirstComma : Int = GDInstructionOperands.operator_(arg.substring(0, noiseSecondComma), ",");
                        final generator : String = this.text(arg.substring(0, noiseFirstComma));
                        return jre.lang.JavaNumber.toFloat(this.state.noise2d(generator, this.number(arg.substring(noiseFirstComma + 1, noiseSecondComma)), this.number(arg.substring(noiseSecondComma + 1))));
                    }
                    }
                    if (jcase_N103618 <= 61) {
                    {
                        final numbers : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...5) 0.0]);
                        var end : Int = arg.length;
                        {
                            var index : Int = 4;
                            while (index >= 0) {
                            final start : Int = GDInstructionOperands.operator_(arg.substring(0, end), ",");
                            numbers[index] = this.number(arg.substring(start + 1, end));
                            end = start;
                                index--;
                            }
                        }
                        if (numbers[2] == numbers[1]) {
                            return numbers[3];
                        }
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1]);
                    }
                    }
                    if (jcase_N103618 <= 62) {
                    return jre.lang.JavaNumber.toFloat(this.util.RandomFloat(this.number(arg)));
                    }
                    if (jcase_N103618 <= 63) {
                    final floatComma : Int = GDInstructionOperands.operator_(arg, ",");
                    return jre.lang.JavaNumber.toFloat(this.util.RandomFloatInRange_double_double(this.number(arg.substring(0, floatComma)), this.number(arg.substring(floatComma + 1))));
                    }
                    if (jcase_N103618 <= 64) {
                    final comma : Int = GDInstructionOperands.operator_(arg, ",");
                    return jre.lang.JavaNumber.toFloat(this.util.RandomInRange(jre.lang.JavaMath.d2i(this.number(arg.substring(0, comma))), jre.lang.JavaMath.d2i(this.number(arg.substring(comma + 1)))));
                    }
                    if (jcase_N103618 <= 65) {
                    return jre.lang.JavaNumber.toFloat(this.util.Random_int(jre.lang.JavaMath.d2i(this.number(arg))));
                    }
                    if (jcase_N103618 <= 66) {
                    return jre.lang.JavaNumber.toFloat(this.state.dialogue.optionCount());
                    }
                    if (jcase_N103618 <= 67) {
                    final angleSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                    return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(this.number(arg.substring(0, angleSeparator)) - this.number(arg.substring(angleSeparator + 1)), 360.0)
            );
                    }
                    if (jcase_N103618 <= 68) {
                    return Math.exp(this.number(arg));
                    }
                    if (jcase_N103618 <= 69) {
                    return jre.lang.JavaMath.dabs(this.number(arg));
                    }
                    if (jcase_N103618 <= 70) {
                    this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                    return (StringTools.endsWith(function_, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy);
                    }
                    if (jcase_N103618 <= 71) {
                    return jre.lang.JavaNumber.toFloat(this.state.relativePointer.touchSpeed);
                    }
                    if (jcase_N103618 <= 72) {
                    return jre.lang.JavaNumber.toFloat(this.state.touchCoordinate(jre.lang.JavaMath.d2i(this.number(arg)), StringTools.endsWith(function_, "TouchX")));
                    }
                    if (jcase_N103618 <= 73) {
                    final axis : String = this.text(arg);
                    if (("X" == axis)) {
                        return -jre.lang.JavaMath.IEEEremainder(this.state.cameraPitch, 360)
            ;
                    }
                    if (("Y" == axis)) {
                        return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(this.state.cameraYaw, 360)
            );
                    }
                    throw new UnsupportedOperationException("Camera axis " + axis);
                    }
                    if (jcase_N103618 <= 74) {
                    return jre.lang.JavaNumber.toFloat(this.state.timerSeconds(this.text(arg)));
                    }
                    if (jcase_N103618 <= 75) {
                    return jre.lang.JavaNumber.toFloat(this.state.intersectionX);
                    }
                    if (jcase_N103618 <= 76) {
                    return jre.lang.JavaNumber.toFloat(this.state.intersectionY);
                    }
                    if (jcase_N103618 <= 77) {
                    return jre.lang.JavaNumber.promoted(new GDRecolorizer_Hsl(GDInstruction.tintColor(this.text(arg))).hue * 360);
                    }
                    if (jcase_N103618 <= 78) {
                    return jre.lang.JavaNumber.promoted(new GDRecolorizer_Hsl(GDInstruction.tintColor(this.text(arg))).saturation * 100);
                    }
                    if (jcase_N103618 <= 79) {
                    return jre.lang.JavaNumber.promoted(new GDRecolorizer_Hsl(GDInstruction.tintColor(this.text(arg))).lightness * 100);
                    }
                    if (jcase_N103618 <= 80) {
                    this.collect(StringTools.trim(arg), this.other);
                    if (this.other.isEmpty()) {
                        return 0.0;
                    }
                    return this.numericVariable(this.sourceLayer(this.other).gdObject, GDLinkedGrid.DISTANCE);
                    }
                    if (jcase_N103618 <= 81) {
                    return jre.lang.JavaNumber.toFloat(this.state.frameRate());
                    }
                    if (jcase_N103618 <= 82) {
                    return jre.lang.JavaNumber.toFloat(this.util.TimeDelta());
                    }
                    if (jcase_N103618 <= 83) {
                    {
                        final volumeChannel : GDGlobals_Channel = ((("SoundChannelVolume" == function_) ? this.game.soundChannels : this.game.musicChannels)).get(jre.lang.JavaMath.d2i(this.number(arg)));
                        return (volumeChannel == null ? 0 : volumeChannel.volume + volumeChannel.volumeFraction);
                    }
                    }
                    if (jcase_N103618 <= 84) {
                    final music : GDGlobals_Channel = this.game.musicChannels.get(jre.lang.JavaMath.d2i(this.number(arg)));
                    return (music == null ? 0 : jre.lang.JavaNumber.toFloat(music.player.getMediaTime()) /1000000.0);
                    }
                    if (jcase_N103618 <= 85) {
                    return jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(this.state.sceneTime()) *0.001);
                    }
                    if (jcase_N103618 <= 86) {
                    return jre.lang.JavaNumber.toFloat(this.state.timeScale);
                    }
                    if (jcase_N103618 <= 87) {
                    return jre.lang.JavaNumber.toFloat(this.state.layerTimeScale.getOrDefault(this.text(arg), 1.0));
                    }
                    if (jcase_N103618 <= 88) {
                    return jre.lang.JavaNumber.toFloat(this.util.Time(this.text(arg)));
                    }
                    if (jcase_N103618 <= 89) {
                    return jre.lang.JavaNumber.toFloat(this.state.cameraZoom(this.cameraLayer(arg)));
                    }
                    if (jcase_N103618 <= 90) {
                    return this.state.cameraLeft(this.cameraLayer(arg)) + jre.lang.JavaNumber.toFloat(this.util.SceneWindowWidth()) /2.0;
                    }
                    if (jcase_N103618 <= 91) {
                    return this.state.cameraTop(this.cameraLayer(arg)) + jre.lang.JavaNumber.toFloat(this.util.SceneWindowHeight()) /2.0;
                    }
                    if (jcase_N103618 <= 92) {
                    return jre.lang.JavaNumber.toFloat(this.state.cameraAngles.getOrDefault(this.cameraLayer(arg), 0.0));
                    }
                    if (jcase_N103618 <= 93) {
                    return jre.lang.JavaNumber.toFloat(this.state.cameraLeft(this.cameraLayer(arg)));
                    }
                    if (jcase_N103618 <= 94) {
                    return jre.lang.JavaNumber.toFloat(this.state.cameraTop(this.cameraLayer(arg)));
                    }
                    if (jcase_N103618 <= 95) {
                    return this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth();
                    }
                    if (jcase_N103618 <= 96) {
                    return this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight();
                    }
                    if (jcase_N103618 <= 97) {
                    final splitAt : Int = GDInstructionOperands.operator_(arg, ",");
                    if (splitAt < 0) {
                        return -1;
                    }
                    final sourceName : String = GDInstructionOperands.path(StringTools.trim(arg.substring(0, splitAt)));
                    final items : Any = this.variables.get(this.scope(sourceName), sourceName);
                    if (!jre.lang.JavaClass.isArray(std.Type.getClass(items))) {
                        return -1;
                    }
                    final sought : Float = this.number(arg.substring(splitAt + 1));
                    for (at in 0...Std.int(jre.lang.reflect.JavaArray.getLength(items)
            )) {
                        final item : Any = jre.lang.reflect.JavaArray.get(items, at)
            ;
                        if (jre.lang.JavaObject.isNumber(item) && jre.lang.JavaNumber.promoted(jre.lang.JavaObject.doubleValue(((cast item : Dynamic))) == sought)) {
                            return at;
                        }
                    }
                    return -1;
                    }
                    if (jcase_N103618 <= 98) {
                    final separator : Int = GDInstructionOperands.operator_(arg, ",");
                    if (separator < 0) {
                        return 0.0;
                    }
                    final inventoryName : String = this.text(arg.substring(0, separator));
                    final itemName : String = this.text(arg.substring(separator + 1));
                    if ((itemName.length == 0)) {
                        return 0.0;
                    }
                    return this.numericVariable(this.scene, "Inventories." + inventoryName + "." + itemName + ((StringTools.endsWith(function_, "ItemCapacity") ? ".Capacity" : ".Count")));
                    }
                    if (jcase_N103618 <= 99) {
                    return this.countInstances(GDInstructionOperands.path(arg), false);
                    }
                    if (jcase_N103618 <= 100) {
                    return this.countInstances(GDInstructionOperands.path(arg), true);
                    }
                    if (jcase_N103618 <= 101) {
                    return jre.lang.JavaNumber.toFloat(this.variables.count(this.scope(arg), (StringTools.contains(arg, "][") ? this.structurePath(arg) : GDInstructionOperands.path(arg))));
                    }
                    if (jcase_N103618 <= 102) {
                    return jre.lang.JavaNumber.toFloat(this.variables.count(this.game, GDInstructionOperands.path(arg)));
                    }
                    if (jcase_N103618 <= 103) {
                    final dot : Int = function_.indexOf(String.fromCharCode(".".code));
                    if (dot > 0) {
                        final name : String = function_.substring(0, dot);
                        final method : String = function_.substring(dot + 1);
                        var layer : GDGameLayer = null;
                        if (this.selected < this.selection.size() && (name == this.selection.get(this.selected).gdObject.name)) {
                            layer = this.selection.get(this.selected);
                        } else {
                            this.collect(name, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            layer = this.sourceLayer(this.other);
                        }
                        final behaviorSeparator : Int = method.indexOf("::");
                        if (layer.dialogueBox != GDDialogueBox.EMPTY) {
                            if ((method == "LineCount")) {
                                return jre.lang.JavaNumber.toFloat(layer.dialogueBox.lineCount());
                            }
                            if ((method == "CurrentLineIndex")) {
                                return jre.lang.JavaNumber.toFloat(layer.dialogueBox.lineIndex());
                            }
                        }
                        if (layer.weaponHud != GDWeaponHud.EMPTY && (method == "ActiveSlot")) {
                            return jre.lang.JavaNumber.toFloat(layer.weaponHud.selected());
                        }
                        if (StringTools.startsWith(method, "FireBullet::")) {
                            final stat : String = GDInstructionOperands.term(method.substring("FireBullet::".length));
                            if ((stat == "ReloadTimeLeft")) {
                                return jre.lang.JavaMath.dmax(0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration")- jre.lang.JavaNumber.toFloat(this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer")));
                            }
                            if ((stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload") || (stat == "AmmoQuantity") || (stat == "ReloadDuration")) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." + stat);
                            }
                        }
                        if (layer.upgradePicker != GDUpgradePicker.EMPTY) {
                            if ((method == "RerollCount") || (method == "this.gdUtil.RerollCount")) {
                                return jre.lang.JavaNumber.toFloat(layer.upgradePicker.rerolls);
                            }
                            if ((method == "CardCount") || (method == "this.gdUtil.CardCount")) {
                                return jre.lang.JavaNumber.toFloat(layer.upgradePicker.count());
                            }
                        }
                        if (StringTools.startsWith(method, "PlayingCard::")) {
                            return this.behaviorValue(layer, function_, arg);
                        }
                        if (behaviorSeparator > 0 && StringTools.endsWith(method, "Id") && (arg.length == 0)) {
                            final behavior : String = method.substring(0, behaviorSeparator + 2);
                            final property : String = GDInstructionOperands.term(method.substring(behaviorSeparator + 2));
                            return this.numericVariable(layer.gdObject, behavior + property);
                        }
                        if ((method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress")) {
                            return jre.lang.JavaNumber.toFloat(this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime()));
                        }
                        if (("JoystickAngle" == method) || ("JoystickForce" == method) || ("StickAngle" == method)) {
                            return jre.lang.JavaNumber.toFloat(this.state.joystick(layer, !("JoystickForce" == method)));
                        }
                        if (("StickForce" == method) && Std.isOfType(layer.gdObject, SoftJoystickInterface)) {
                            return jre.lang.JavaNumber.toFloat(this.state.joystick(layer, false));
                        }
                        if ((method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return jre.lang.JavaNumber.toFloat(this.state.platforms.maximumSpeed(layer));
                        }
                        if (StringTools.startsWith(method, "PlatformerObject::")) {
                            final setting : String = StringTools.replace(method.substring(behaviorSeparator + 2), "this.gdUtil.", "");
                            switch (setting) {
                                case switchValue if (switchValue == "Gravity"):
                                    return jre.lang.JavaNumber.toFloat(this.state.platforms.gravity(layer));
                                case switchValue if (switchValue == "MaxFallingSpeed"):
                                    return jre.lang.JavaNumber.toFloat(this.state.platforms.maxFall(layer));
                                case switchValue if (switchValue == "JumpSustainTime"):
                                    return jre.lang.JavaNumber.toFloat(this.state.platforms.sustain(layer));
                                case switchValue if (switchValue == "JumpSpeed"):
                                    return jre.lang.JavaNumber.toFloat(this.state.platforms.jumpSpeed(layer));
                            }
                        }
                        if (StringTools.startsWith(method, "PlatformerEvaluator::")) {
                            final measurement : String = StringTools.replace(method.substring(behaviorSeparator + 2), "this.gdUtil.", "");
                            final jumpSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                            if ((measurement == "JumpPeakY") || (measurement == "JumpPeakTime")) {
                                return jre.lang.JavaNumber.toFloat(this.state.platforms.evaluateJump(layer, measurement, 0, this.number(arg)));
                            }
                            if (jumpSeparator >= 0 && ((measurement == "JumpY") || (measurement == "JumpUpTime") || (measurement == "JumpDownTime"))) {
                                return jre.lang.JavaNumber.toFloat(this.state.platforms.evaluateJump(layer, measurement, this.number(arg.substring(0, jumpSeparator)), this.number(arg.substring(jumpSeparator + 1))));
                            }
                        }
                        if (StringTools.endsWith(method, "::CurrentSpeed") || StringTools.endsWith(method, "::this.gdUtil.CurrentSpeed")) {
                            return jre.lang.JavaNumber.toFloat(this.state.platforms.horizontalSpeed(layer));
                        }
                        if (StringTools.startsWith(method, "Physics2::") || StringTools.startsWith(method, "Physics2Behavior::")) {
                            final property : String = StringTools.replace(method.substring(method.indexOf("::") + 2), "this.gdUtil.", "");
                            if ((property == "TimeScale")) {
                                return jre.lang.JavaNumber.toFloat(this.state.physics().timeScale());
                            }
                            if (StringTools.contains(property, "Joint") && !(property == "JointReactionForce")) {
                                return jre.lang.JavaNumber.toFloat(this.state.physics().jointValue(property, jre.lang.JavaMath.d2i(this.number(arg))));
                            }
                            if ((property == "Mass")) {
                                return jre.lang.JavaNumber.toFloat(this.state.physics().mass(layer));
                            }
                            if ((property == "MassCenterX")) {
                                return jre.lang.JavaNumber.toFloat(this.state.physics().massCenter(layer, true));
                            }
                            if ((property == "MassCenterY")) {
                                return jre.lang.JavaNumber.toFloat(this.state.physics().massCenter(layer, false));
                            }
                            if ((property == "LinearVelocityAngle")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return ((Math.atan2(jre.lang.JavaNumber.toFloat(this.state.physics().velocity(layer, false)), jre.lang.JavaNumber.toFloat(this.state.physics().velocity(layer, true)))) * 180 / Math.PI);
                            }
                            if ((property == "LinearVelocity") || (property == "LinearVelocityLength")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false))
            );
                            }
                            if ((property == "LinearVelocityX") || (property == "LinearVelocityY")) {
                                if (this.state.physics().ready()) {
                                    return jre.lang.JavaNumber.toFloat(this.state.physics().velocity(layer, StringTools.endsWith(property, "X")));
                                }
                            }
                        }
                        if (StringTools.endsWith(method, "::JointReactionForce") || StringTools.endsWith(method, "::this.gdUtil.JointReactionForce")) {
                            return jre.lang.JavaNumber.toFloat(this.state.physics().reactionForce(jre.lang.JavaMath.d2i(this.number(arg))));
                        }
                        if (StringTools.startsWith(method, "RectangleMovement::")) {
                            return jre.lang.JavaNumber.toFloat(layer.rectanglePath.value(StringTools.replace(method.substring(method.lastIndexOf(String.fromCharCode(":".code)) + 1), "this.gdUtil.", "")));
                        }
                        if (StringTools.startsWith(method, "SpeedPathMovement::") && StringTools.endsWith(method, "MovementAngle")) {
                            return jre.lang.JavaNumber.toFloat(this.state.curves.angle(layer));
                        }
                        if (StringTools.startsWith(method, "SpeedPathMovement::") && StringTools.endsWith(method, "Speed")) {
                            return jre.lang.JavaNumber.toFloat(this.state.curves.speed(layer));
                        }
                        if (("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method)) {
                            return jre.lang.JavaNumber.toFloat(this.state.topDown.angle(layer));
                        }
                        if ((method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion")) {
                            return jre.lang.JavaNumber.toFloat(layer.field.completion());
                        }
                        if (StringTools.startsWith(method, "MarchingSquaresBehavior::")) {
                            final fieldMethod : String = GDInstructionOperands.term(method.substring(method.indexOf("::") + 2));
                            if (("CellWidth" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.cellWidth());
                            }
                            if (("CellHeight" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.cellHeight());
                            }
                            if (("ContourThreshold" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.threshold());
                            }
                            if (("DimensionX" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.columns());
                            }
                            if (("DimensionY" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.rows());
                            }
                            if (("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod)) {
                                return 0.0;
                            }
                            if (("AreaRight" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.width());
                            }
                            if (("AreaBottom" == fieldMethod)) {
                                return jre.lang.JavaNumber.toFloat(layer.field.height());
                            }
                            if (("NormalX" == fieldMethod) || ("NormalY" == fieldMethod) || ("NormalZ" == fieldMethod)) {
                                final normalSeparator : Int = GDInstructionOperands.operator_(arg, ",");
                                return jre.lang.JavaNumber.toFloat(layer.field.normal(this.number(arg.substring(0, normalSeparator)), this.number(arg.substring(normalSeparator + 1)), fieldMethod.charCodeAt(6) - "X".code));
                            }
                            if (("FieldValue" == fieldMethod)) {
                                final pointComma : Int = GDInstructionOperands.operator_(arg, ",");
                                return jre.lang.JavaNumber.toFloat(layer.field.valueAt(this.number(arg.substring(0, pointComma)), this.number(arg.substring(pointComma + 1))));
                            }
                        }
                        if (StringTools.contains(method, "::") && !StringTools.startsWith(method, "DraggableSliderControl::") && !StringTools.startsWith(method, "Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function_, arg);
                        }
                        if ((method == "Charges") || (method == "this.gdUtil.Charges")) {
                            return jre.lang.JavaNumber.toFloat(layer.abilities.charges(this.text(arg)));
                        }
                        if ((method == "ForceLength")) {
                            return jre.lang.JavaNumber.toFloat(this.state.eventForces.speed(layer));
                        }
                        if ((method == "ForceX") || (method == "ForceY")) {
                            return jre.lang.JavaNumber.toFloat(this.state.eventForces.component(layer, (method == "ForceX"), this.state.frameIndex()));
                        }
                        if ((method == "ForceAngle")) {
                            return jre.lang.JavaNumber.toFloat(this.state.eventForces.angle(layer));
                        }
                        if ((method == "ObjectTimerElapsedTime")) {
                            return jre.lang.JavaNumber.toFloat(this.state.readObjectTimer(layer, this.text(arg)));
                        }
                        if ((method == "AngleToObject")) {
                            this.collect(StringTools.trim(arg), this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            final center : GDObject = this.sourceLayer(this.other).gdObject;
                            return ((Math.atan2(jre.lang.JavaNumber.toFloat(center.CenterY() - layer.gdObject.CenterY()), jre.lang.JavaNumber.toFloat(center.CenterX() - layer.gdObject.CenterX()))) * 180 / Math.PI);
                        }
                        if ((method == "AngleToPosition")) {
                            final angleSeparatorForPoint : Int = GDInstructionOperands.operator_(arg, ",");
                            return ((Math.atan2(jre.lang.JavaNumber.toFloat(this.number(arg.substring(angleSeparatorForPoint + 1))- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterY())), jre.lang.JavaNumber.toFloat(this.number(arg.substring(0, angleSeparatorForPoint))- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterX())))) * 180 / Math.PI);
                        }
                        if ((method == "VariableChildCount")) {
                            return jre.lang.JavaNumber.toFloat(this.variables.count(layer.gdObject, GDInstructionOperands.path(arg)));
                        }
                        if ((method == "Sprite")) {
                            return jre.lang.JavaNumber.toFloat(layer.getIndexedAnimationInterface().getFrame());
                        }
                        if ((method == "XOffset")) {
                            return jre.lang.JavaNumber.toFloat(layer.textureOffsetX);
                        }
                        if ((method == "YOffset")) {
                            return jre.lang.JavaNumber.toFloat(layer.textureOffsetY);
                        }
                        if ((method == "ClaimedReward")) {
                            return this.numericVariable(layer.gdObject, "ClaimedAmount");
                        }
                        if ((method == "ActiveSlot")) {
                            return this.numericVariable(layer.gdObject, "ActiveSlotNum");
                        }
                        if ((method == "Variable")) {
                            return this.numericVariable(layer.gdObject, arg);
                        }
                        if (("Physics2::this.gdUtil.LinearVelocityX" == method)) {
                            return jre.lang.JavaNumber.toFloat(layer.isMovingX());
                        }
                        if (("Physics2::this.gdUtil.LinearVelocityY" == method)) {
                            return jre.lang.JavaNumber.toFloat(layer.isMovingY());
                        }
                        if (("DistanceToPosition" == method)) {
                            final distanceComma : Int = GDInstructionOperands.operator_(arg, ",");
                            return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(this.number(arg.substring(0, distanceComma))- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterX()), this.number(arg.substring(distanceComma + 1))- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterY()))
            );
                        }
                        if (("Distance" == method)) {
                            this.collect(arg, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            final target : GDObject = this.other.get(0).gdObject;
                            return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY())
            );
                        }
                        if (("ChosenLevel" == method)) {
                            return jre.lang.JavaNumber.toFloat(layer.selector.chosen);
                        }
                        if (("ItemLevel" == method)) {
                            return jre.lang.JavaNumber.toFloat(layer.shop.level(this.text(arg)));
                        }
                        if (("Money" == method)) {
                            return jre.lang.JavaNumber.toFloat(layer.shop.money(this.text(arg)));
                        }
                        if (("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method)) {
                            return jre.lang.JavaNumber.toFloat(layer.gdObject.scaleX);
                        }
                        if (("Value" == method) || ("this.gdUtil.Value" == method)) {
                            return jre.lang.JavaNumber.toFloat(this.state.panelControls.get(layer));
                        }
                        if (("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method)) {
                            return jre.lang.JavaNumber.toFloat(this.state.sliderValues.getOrDefault(layer, 0.0));
                        }
                        if ((("PointX" == method) || ("PointY" == method)) && this.state.hasPhysics() && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return jre.lang.JavaNumber.toFloat(this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), ("PointX" == method)));
                        }
                        if (("PointX" == method) || ("PointY" == method)) {
                            final horizontal : Bool = ("PointX" == method);
                            final point : String = GDInstructionOperands.path(GDInstructionOperands.unquote(arg));
                            if (this.state.hasOffsetOrigin(layer.gdObject, point) && !this.state.platforms.usesLayerBounds(layer)) {
                                return jre.lang.JavaNumber.toFloat(this.state.spriteWorldPoint(layer.gdObject, point, horizontal));
                            }
                            final coordinate : Int = this.state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY));
                            final scale : Float = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY);
                            final offset : Int = jre.lang.JavaMath.roundF(cast (jre.lang.JavaMath.dabs(scale) * coordinate));
                            final dimension : Int = (horizontal ? layer.gdObject.width : layer.gdObject.height);
                            return ((horizontal ? layer.getXP() : layer.getYP())) + ((scale < 0.0 ? dimension - offset : offset));
                        }
                        return this.expressionProperty(layer.gdObject, method);
                    }
                    }
                } while (false);
            }
            throw new IllegalArgumentException("Unsupported numeric expression " + expression);
        }
        if (this.arguments.containsKey(expression)) {
            return jre.lang.JavaNumber.toFloat(Std.parseFloat(Std.string(this.arguments.get(expression))));
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return jre.lang.JavaNumber.toFloat(this.state.eventNumbers.get(expression));
        }
        final arrayStart : Int = expression.indexOf(String.fromCharCode("[".code));
        final arrayEnd : Int = expression.indexOf("].", arrayStart + 1);
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state.structureStrings.isEmpty()) {
            final arrayName : String = GDInstructionOperands.path(expression.substring(0, arrayStart));
            final item : Int = jre.lang.JavaMath.d2i(this.number(expression.substring(arrayStart + 1, arrayEnd)));
            final key : String = arrayName + String.fromCharCode("[".code) + item + expression.substring(arrayEnd);
            if (this.state.structureStrings.containsKey(key)) {
                final valueText : String = this.state.structureStrings.get(key);
                return ((valueText.length == 0) ? 0 : Std.parseFloat(valueText));
            }
        }
        final dot : Int = expression.indexOf(String.fromCharCode(".".code));
        if (dot > 0 && !StringTools.startsWith(expression, "this.")) {
            this.collect(expression.substring(0, dot), this.other);
            if (!this.other.isEmpty()) {
                final owner : GDObject = this.sourceLayer(this.other).gdObject;
                final path : String = expression.substring(dot + 1);
                final bracket : Int = path.indexOf(String.fromCharCode("[".code));
                if (bracket > 0 && StringTools.endsWith(path, "]")) {
                    final fieldName : String = path.substring(0, bracket);
                    if (!this.variables.has(owner, fieldName)) {
                        return 0.0;
                    }
                    final array : Any = this.variables.get(owner, fieldName);
                    final index : Int = jre.lang.JavaMath.d2i(this.number(path.substring(bracket + 1, path.length - 1)));
                    if (!jre.lang.JavaClass.isArray(std.Type.getClass(array)) || index < 0 || jre.lang.JavaNumber.promoted(index >= jre.lang.reflect.JavaArray.getLength(array)
            )) {
                        return 0.0;
                    }
                    return jre.lang.JavaNumber.toFloat(Std.parseFloat(Std.string(jre.lang.reflect.JavaArray.get(array, index)
            )));
                }
                return this.numericVariable(owner, path);
            }
        }
        final bracketStart : Int = expression.indexOf(String.fromCharCode("[".code));
        if (bracketStart > 0 && StringTools.endsWith(expression, "]")) {
            final container : String = expression.substring(0, bracketStart);
            final parent : Any = this.scope(container);
            final field : String = GDInstructionOperands.path(container);
            if (!this.variables.has(parent, field)) {
                return 0.0;
            }
            final values : Any = this.variables.get(parent, field);
            if (!jre.lang.JavaClass.isArray(std.Type.getClass(values)) && StringTools.contains(expression.substring(bracketStart), ".")) {
                return this.numericVariable(parent, this.structurePath(expression));
            }
            final nested : Int = expression.indexOf("][", bracketStart + 1);
            if (nested > 0 && jre.lang.JavaObject.isArray(values)) {
                final row : Int = jre.lang.JavaMath.d2i(this.number(expression.substring(bracketStart + 1, nested)));
                final col : Int = jre.lang.JavaMath.d2i(this.number(expression.substring(nested + 2, expression.length - 1)));
                final rows : haxe.ds.Vector<haxe.ds.Vector<String>> = (cast values : haxe.ds.Vector<haxe.ds.Vector<String>>);
                if (row < 0 || row >= rows.length || col < 0 || col >= rows[row].length) {
                    return 0.0;
                }
                return jre.lang.JavaNumber.toFloat(Std.parseFloat(rows[row][col]));
            }
            final index : Int = jre.lang.JavaMath.d2i(this.number(expression.substring(bracketStart + 1, expression.length - 1)));
            if (!jre.lang.JavaClass.isArray(std.Type.getClass(values)) || index < 0 || jre.lang.JavaNumber.promoted(index >= jre.lang.reflect.JavaArray.getLength(values)
            )) {
                return 0.0;
            }
            final entry : Any = jre.lang.reflect.JavaArray.get(values, index)
            ;
            if (entry == null) {
                return 0.0;
            }
            if (jre.lang.JavaObject.isNumber(entry)) {
                return jre.lang.JavaNumber.toFloat(jre.lang.JavaObject.doubleValue(((cast entry : Dynamic))));
            }
            return jre.lang.JavaNumber.toFloat(Std.parseFloat(Std.string(entry)));
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression));
    }

}


// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/io/file/FileSystem.dart';
import 'package:allbinary/java/lang/reflect/Array.dart';
import 'package:allbinary/java/text/NumberFormat.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/SoftJoystickInterface.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionVariables.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDialogueBox.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDCharacterSelector.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDShopDialog.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDirectories.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFieldPath.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDRecolorizer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDLinkedGrid.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDWeaponHud.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDUpgradePicker.dart';

// Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands {
    static const int RANKS_PER_SUIT = 13;
    static const int SUITS = 4;
    static const String GRID_NEIGHBORS = "__Minesweeper.Neighbors";
    static final List<int> NO_FILTERS = jTagJavaArray('INT', List<int>.filled(0, 0));
    dynamic scene;
    late GDGlobals game;
    late GDInstructionState state;
    late GDInstructionVariables variables;
    late GDUtil util;
    late HashMap arguments;
    dynamic selection;
    dynamic other;
    late List<GDGameLayer?> context;
    int selected = 0;
    int nearestNode = 0;
    late List<int> instanceFilters;
    bool pointerSource = false;
    late String pointerSelection;
    late ArrayList countLayers;
    late ArrayList positionFilters;
    int pointOffsetX = 0;
    int pointOffsetY = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDInstructionOperands() {
    
    
    
    
    this.util = GDUtil.getInstance();
    this.arguments = HashMap();
    this.selection = ArrayList();
    this.other = ArrayList();
    this.context = List<GDGameLayer?>.filled(0, null);
    this.selected = 0;
    this.nearestNode = -1;
    this.instanceFilters = GDInstructionOperands.NO_FILTERS;
    this.pointerSource = false;
    this.pointerSelection = "";
    this.countLayers = ArrayList();
    this.positionFilters = ArrayList();
    this.pointOffsetX = 0;
    this.pointOffsetY = 0;
    }
    

    static String cardColor(double id) {
        return (id <= (2 * GDInstructionOperands.RANKS_PER_SUIT - 1).toDouble() ? "Red" : "Black");
    }
    

    double cardId(GDGameLayer layer, String behavior) {
        final String path = "__behavior." + jstr(behavior) + ".CardId";
        if (!this.variables.has(layer.gdObject, path)) {
            return 0.0;
        }
        return this.numericVariable(layer.gdObject, path);
    }
    

    void setCardId(dynamic layer, String behavior, double id) {
        this.variables.set(layer.gdObject, "__behavior." + jstr(behavior) + ".CardId", id);
    }
    

    static double cardNumber(double id, String member) {
        if (("Value" == member)) {
            return (id).remainder((GDInstructionOperands.RANKS_PER_SUIT).toDouble());
        }
        if (("SuiteId" == member)) {
            return JMath.floor(id / (GDInstructionOperands.RANKS_PER_SUIT).toDouble());
        }
        if (("Id" == member)) {
            return id;
        }
        throw JException('IllegalArgumentException', "Unknown card property " + jstr(member));
    }
    

    bool checkCard(GDGameLayer layer, String type, String behavior, String expression) {
        final double id = this.cardId(layer, behavior);
        if (type.endsWith("::CheckColor")) {
            return (GDInstructionOperands.cardColor(id) == this.text(expression));
        }
        return GDInstructionOperands.cardNumber(id, type.substring(jint(JString.lastIndexOf(type, "::Check") + 7))) == this.number(expression);
    }
    

    dynamic sourceLayer(ArrayList candidates) {
        if (this.pointerSource) {
            for (GDGameLayer candidate in jiterate<GDGameLayer>(candidates)) {
                if (this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                    return candidate;
                }
            }
        }
        if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(this.nearestNode)) {
            final GDGameLayer nearest = this.state.nearestByNode.get(this.nearestNode);
            if (candidates.contains(nearest)) {
                return nearest;
            }
        }
        if (this.selected < this.selection.size() && candidates.contains(this.selection.get(this.selected))) {
            return this.selection.get(this.selected);
        }
        for (GDGameLayer candidate in jiterate<GDGameLayer>(this.context)) {
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get(0);
    }
    

    void addPositionFilter(String target, bool horizontal, String op, String threshold, bool inverted) {
        this.positionFilters.add(PositionFilter(target, horizontal, op, threshold, inverted));
    }
    

    int pickedCount(String target, ArrayList candidates) {
        if (this.positionFilters.isEmpty()) {
            return candidates.size();
        }
        int count = 0;
        for (GDGameLayer candidate in jiterate<GDGameLayer>(candidates)) {
            bool picked = true;
            for (PositionFilter filter in jiterate<PositionFilter>(this.positionFilters)) {
                if ((filter.target == target)) {
                    final double position = ((filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y())).toDouble();
                    if (filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold))) {
                        picked = false;
                        break;
                    }
                }
            }
            if (picked) {
                count = jint(count + 1);
            }
        }
        return count;
    }
    

    int countInstances(String target, bool picked) {
        if (picked) {
            this.collect(target, this.countLayers);
        } else {
            this.collectScene(target, this.countLayers);
        }
        return (picked ? this.pickedCount(target, this.countLayers) : this.countLayers.size());
    }
    

    GDInstructionOperands(dynamic scene, GDGlobals game) {
        this.initFieldsGDInstructionOperands();
        this.scene = scene;
        this.game = game;
        this.state = scene.instructions;
        this.variables = this.state.variables;
    }
    

    void collect(String name, ArrayList list) {
        this.collectScene(name, list);
        if (!this.pointerSelection.isEmpty && (this.pointerSelection == name)) {
            for (int n = list.size() - 1; n >= 0; n--) {
                if (!this.state.overPointer(list.get(n), this.util.MouseX(), this.util.MouseY())) {
                    list.removeIndex(n);
                }
            }
        }
        for (int node in jiterate<int>(this.instanceFilters)) {
            this.state.picks(node).restrict(list);
        }
    }
    

    bool copyGridFields(dynamic source, dynamic target, List<List<String?>?> fields) {
        if (source == null || target == null || source.isDestroyed() || target.isDestroyed()) {
            return false;
        }
        for (List<String?> field in jiterate<List<String?>>(fields)) {
            if (!(source.gdObject.name == (field[0] as dynamic))) {
                continue;
            }
            final String path = field[1]!;
            final dynamic value = (this.variables.has(source.gdObject, path) ? this.variables.get(source.gdObject, path) : (field[2] as dynamic));
            this.variables.set(target.gdObject, path, value);
        }
        return true;
    }
    

    void collectScene(String name, ArrayList list) {
        list.clear();
        if (this.state.releasedGroups.containsKey(name)) {
            final GDGameLayer picked = this.state.releasedGroups.get(name);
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
    

    Object owner(dynamic path) {
        final int dot = JString.indexOf(path, 46);
        final int bracket = JString.indexOf(path, 91);
        final int end = (bracket < 0 ? dot : (dot < 0 ? bracket : (dot < bracket ? dot : bracket)));
        final String root = (end < 0 ? path : path.substring(0, end));
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return this.game;
        }
        return this.scene;
    }
    

    static dynamic unquote(String value) {
        if (value.length >= 2 && value.startsWith("\"") && value.endsWith("\"")) {
            final String literal = value.substring(1, value.length - 1);
            if (JString.indexOf(literal, 92) < 0) {
                return literal;
            }
            final StringBuilder text = StringBuilder();
            for (int i = 0; i < literal.length; i++) {
                final int ch = literal.codeUnitAt(i);
                if (ch == 92 && jint(i + 1) < literal.length) {
                    final int escaped = literal.codeUnitAt((i = jint(i + 1)));
                    if (escaped != 92 && escaped != 34) {
                        text.appendChar(92);
                    }
                    text.appendChar(escaped);
                } else {
                    text.appendChar(ch);
                }
            }
            return text.toString();
        }
        return value;
    }
    

    static bool compare(double left, String op, double right) {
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
                throw JException('IllegalArgumentException', "Comparison " + jstr(op));
        }
    }
    

    double expressionProperty(GDObject anyType, String name) {
        return GDInstructionOperands.property(anyType, name);
    }
    

    static double halfExtent(GDObject anyType, bool horizontal) {
        final double width = ((horizontal ? anyType.width : anyType.height)).toDouble();
        final double height = ((horizontal ? anyType.height : anyType.width)).toDouble();
        final int angle = (anyType.Angle_Method()).remainder(180);
        if (angle == 0) {
            return width * 0.5;
        }
        if ((angle).abs() == 90) {
            return height * 0.5;
        }
        final double radians = JMath.toRadians((angle).toDouble());
        return ((JMath.cos(radians)).abs() * width + (JMath.sin(radians)).abs() * height) * 0.5;
    }
    

    static double edgeCoordinate(dynamic layer, String side) {
        final bool horizontal = ("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side);
        return GDInstructionOperands.property(layer.gdObject, side) - (((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()))).toDouble();
    }
    

    static double movingCenter(dynamic layer, bool horizontal) {
        final int origin = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());
        if (origin == 0) {
            return GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        }
        return ((horizontal ? (layer.gdObject.X()).toDouble() + (layer.gdObject.width).toDouble() * 0.5 : (layer.gdObject.Y()).toDouble() + (layer.gdObject.height).toDouble() * 0.5)) - (origin).toDouble();
    }
    

    static double distanceToClosestEdge(GDGameLayer center, dynamic moving) {
        final double x = GDInstructionOperands.movingCenter(moving, true);
        final double y = GDInstructionOperands.movingCenter(moving, false);
        final double left = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft");
        final double right = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight");
        final double top = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop");
        final double bottom = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom");
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return JMath.minDouble(JMath.minDouble(x - left, right - x), JMath.minDouble(y - top, bottom - y));
        }
        return JMath.hypot(x - JMath.maxDouble(left, JMath.minDouble(right, x)), y - JMath.maxDouble(top, JMath.minDouble(bottom, y)));
    }
    

    void rectangleObjects(String name) {
        if ((this.arguments.get(name) is GDGameLayer)) {
            this.other.clear();
            this.other.add(jJavaCast<GDGameLayer>(this.arguments.get(name)));
        } else {
            this.collect(name, this.other);
        }
    }
    

    static double property(GDObject anyType, String name) {
        switch (name) {
            case "Opacity":
                return anyType.opacity;
            case "CurrentTime":
                return anyType.video.time();
            case "Duration":
                return anyType.video.duration();
            case "Volume":
                return anyType.video.volume();
            case "PlaybackSpeed":
                return 1.0;
            case "Width":
                return (anyType.width).toDouble();
            case "Height":
                return (anyType.height).toDouble();
            case "X":
                return (anyType.X()).toDouble();
            case "Y":
                return (anyType.Y()).toDouble();
            case "BoundingBoxLeft":
                return (anyType.X()).toDouble() + (anyType.width).toDouble() * 0.5 - GDInstructionOperands.halfExtent(anyType, true);
            case "BoundingBoxTop":
                return (anyType.Y()).toDouble() + (anyType.height).toDouble() * 0.5 - GDInstructionOperands.halfExtent(anyType, false);
            case "CenterX":
            case "BoundingBoxCenterX":
                return (anyType.X()).toDouble() + (anyType.width).toDouble() * (0.5 - anyType.maskAnchorX);
            case "CenterY":
            case "BoundingBoxCenterY":
                return (anyType.Y()).toDouble() + (anyType.height).toDouble() * (0.5 - anyType.maskAnchorY);
            case "BoundingBoxRight":
                return (anyType.X()).toDouble() + (anyType.width).toDouble() * 0.5 + GDInstructionOperands.halfExtent(anyType, true);
            case "BoundingBoxBottom":
                return (anyType.Y()).toDouble() + (anyType.height).toDouble() * 0.5 + GDInstructionOperands.halfExtent(anyType, false);
            case "Animation":
                return (anyType.animation).toDouble();
            case "AnimationSpeedScale":
                return anyType.timeScale;
            case "SpineObject::Animation":
            case "SpineObject::SpineObject::Animation":
                return anyType.animationMixingDuration;
            case "ZOrder":
                return (jint(anyType.zOrder - (anyType.placementDepthBase as int))).toDouble();
            case "Direction":
                return (anyType.directionOrAngle()).toDouble();
            case "ScaleX":
                return anyType.scaleX;
            case "ScaleY":
                return anyType.scaleY;
            case "Angle":
                return (anyType.Angle_Method()).toDouble();
            default:
                throw JException('IllegalArgumentException', "Object property " + jstr(name));
        }
    }
    

    static int operator(String expression, String operators) {
        int depth = 0;
        int last = -1;
        bool quoted = false;
        for (int i = 0; i < expression.length; i++) {
            final int ch = expression.codeUnitAt(i);
            if (quoted && ch == 92) {
                i = jint(i + 1);
                continue;
            }
            if (ch == 34) {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == 40 || ch == 91) {
                depth = jint(depth + 1);
            }
            if (ch == 41 || ch == 93) {
                depth = jint(depth - 1);
            }
            if (depth < 0) {
                throw JException('IllegalArgumentException', "Unbalanced expression " + jstr(expression));
            }
            if (depth == 0 && JString.indexOf(operators, ch) >= 0) {
                int previous = jint(i - 1);
                while (previous >= 0 && Character.isWhitespace(expression.codeUnitAt(previous))) {
                    previous = jint(previous - 1);
                }
                if (previous < 0 || JString.indexOf("+-*/(", expression.codeUnitAt(previous)) >= 0) {
                    continue;
                }
                if (previous > 0 && JString.indexOf("eE", expression.codeUnitAt(previous)) >= 0 && Character.isDigit(expression.codeUnitAt(jint(previous - 1))) && (ch == 43 || ch == 45)) {
                    continue;
                }
                last = i;
            }
        }
        if (depth != 0 || quoted) {
            throw JException('IllegalArgumentException', "Unbalanced expression " + jstr(expression));
        }
        return last;
    }
    

    static String term(dynamic value) {
        final String term = value.trim();
        if (term.startsWith("this.gdUtil.")) {
            return term.substring("this.gdUtil.".length);
        }
        if (term.startsWith("gdUtil.")) {
            return term.substring("gdUtil.".length);
        }
        return term;
    }
    

    static String path(dynamic value) {
        final String name = value.trim();
        if (name.startsWith("this.globals.")) {
            return name.substring("this.globals.".length);
        }
        if (name.startsWith("this.gameGlobals.")) {
            return name.substring("this.gameGlobals.".length);
        }
        if (name.startsWith("globals.")) {
            return name.substring("globals.".length);
        }
        if (name.startsWith("gameGlobals.")) {
            return name.substring("gameGlobals.".length);
        }
        if (name.startsWith("this.")) {
            return name.substring("this.".length);
        }
        return name;
    }
    

    Object scope(String expression) {
        if (expression.startsWith("this.gameGlobals.") || expression.startsWith("gameGlobals.")) {
            return this.game;
        }
        if (expression.startsWith("this.") || expression.startsWith("globals.")) {
            return this.scene;
        }
        return this.owner(expression);
    }
    

    static dynamic stringValue(dynamic value) {
        if ((value is num)) {
            final num number = value;
            if (JBox.doubleValue(number) == (JBox.longValue(number)).toDouble()) {
                return jstr(JBox.longValue(number));
            }
        }
        return jstr(value);
    }
    

    String variableText(dynamic owner, String path) {
        final int open = JString.indexOf(path, 91);
        if (open > 0 && path.endsWith("]") && !path.contains("][")) {
            final String base = path.substring(0, open);
            if (this.variables.has(owner, base)) {
                final dynamic array = this.variables.get(owner, base);
                if (jClassName(array).isArray()) {
                    final int index = JMath.toInt32(this.number(path.substring(jint(open + 1), path.length - 1)));
                    if (index < 0 || index >= Array.getLength(array)) {
                        return "";
                    }
                    return GDInstructionOperands.stringValue(Array.get(array, index));
                }
            }
        }
        if (!this.variables.has(owner, path)) {
            return "";
        }
        return GDInstructionOperands.stringValue(this.variables.get(owner, path));
    }
    

    static int channel(double hue, double saturation, double lightness, int offset) {
        final double k = (((offset).toDouble() + hue / 30.0)).remainder(12.0);
        final double amplitude = saturation * JMath.minDouble(lightness, 1.0 - lightness);
        final double factor = JMath.maxDouble((-1).toDouble(), JMath.minDouble(1.0, JMath.minDouble(k - 3.0, 9.0 - k)));
        return jint(JMath.round(255.0 * (lightness - amplitude * factor)));
    }
    

    String rgbMean(String arguments) {
        final int last = GDInstructionOperands.operator(arguments, ",");
        final int first = GDInstructionOperands.operator(arguments.substring(0, last), ",");
        final int low = GDRichText.rgb(this.text(arguments.substring(0, first)));
        final int high = GDRichText.rgb(this.text(arguments.substring(jint(first + 1), last)));
        final double ratio = this.number(arguments.substring(jint(last + 1)));
        final StringBuilder color = StringBuilder();
        for (int shift = 16; shift >= 0; shift = jint(shift - 8)) {
            if (shift < 16) {
                color.appendChar(59);
            }
            final int a = (((low) & 0xFFFFFFFF) >> shift) & 255;
            final int b = (((high) & 0xFFFFFFFF) >> shift) & 255;
            color.append(JMath.maxInt(0, JMath.minInt(255, jint(JMath.round((a).toDouble() + ratio * ((b - a)).toDouble())))));
        }
        return color.toString();
    }
    

    String hslToRgb(String arguments) {
        final int last = GDInstructionOperands.operator(arguments, ",");
        if (last <= 0) {
            throw JException('IllegalArgumentException', "Expected HSL components");
        }
        final int first = GDInstructionOperands.operator(arguments.substring(0, last), ",");
        if (first <= 0 || GDInstructionOperands.operator(arguments.substring(0, first), ",") >= 0) {
            throw JException('IllegalArgumentException', "Expected three HSL components");
        }
        final double hue = (((this.number(arguments.substring(0, first))).remainder(360.0) + 360.0)).remainder(360.0);
        final double saturation = JMath.maxDouble(0.0, JMath.minDouble(100.0, this.number(arguments.substring(jint(first + 1), last)))) / 100.0;
        final double lightness = JMath.maxDouble(0.0, JMath.minDouble(100.0, this.number(arguments.substring(jint(last + 1))))) / 100.0;
        return jstr(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + ";" + jstr(GDInstructionOperands.channel(hue, saturation, lightness, 8)) + ";" + jstr(GDInstructionOperands.channel(hue, saturation, lightness, 4));
    }
    

    String cameraLayer(String arguments) {
        final int comma = GDInstructionOperands.operator(arguments, ",");
        return this.text((comma < 0 ? arguments : arguments.substring(0, comma)));
    }
    

    String structurePath(String raw) {
        final String path = GDInstructionOperands.path(raw);
        final StringBuilder result = StringBuilder();
        int start = 0;
        int open = JString.indexOf(path, 91);
        while (open >= 0) {
            final int end = JString.indexOf(path, 93, open);
            if (end == -1) {
                return path;
            }
            final String identifier = path.substring(jint(open + 1), end);
            final String base = path.substring(0, open);
            final dynamic arrayOwner = this.owner(base);
            if (start == 0 && this.variables.has(arrayOwner, base) && jClassName(this.variables.get(arrayOwner, base)).isArray()) {
                result.append(base).appendChar(46).append(JMath.toInt32(this.number(identifier)));
            } else if (JString.indexOf(identifier, 46) > 0 && !identifier.startsWith("\"")) {
                result.append(path, start, open).appendChar(46).append(this.text(identifier));
            } else if (this.arguments.containsKey(identifier)) {
                result.append(path, start, open).appendChar(46).append(this.arguments.get(identifier));
            } else if (identifier.startsWith("\"") || identifier.endsWith(")")) {
                result.append(path, start, open).appendChar(46).append(this.text(identifier));
            } else {
                result.append(path, start, open).appendChar(46).append(identifier);
            }
            start = jint(end + 1);
            open = JString.indexOf(path, 91, start);
        }
        return result.append(path.substring(start)).toString();
    }
    

    String objectText(String name, String field) {
        this.collect(name, this.other);
        if (this.other.isEmpty()) {
            return "";
        }
        final GDObject owner = this.sourceLayer(this.other).gdObject;
        return (this.variables.has(owner, field) ? this.variableText(owner, field) : "");
    }
    

    String choose(String argument) {
        final List<String?> choices = JString.split(this.text(argument), ",", -1);
        return (choices[this.util.Random(choices.length - 1)] as dynamic);
    }
    

    static double parseChoice(String raw) {
        final String value = raw.trim();
        int index = (value.startsWith("+") || value.startsWith("-") ? 1 : 0);
        final int start = index;
        while (index < value.length && value.codeUnitAt(index) >= 48 && value.codeUnitAt(index) <= 57) {
            index = jint(index + 1);
        }
        int digits = jint(index - start);
        if (index < value.length && value.codeUnitAt(index) == 46) {
            index = jint(index + 1);
            while (index < value.length && value.codeUnitAt(index) >= 48 && value.codeUnitAt(index) <= 57) {
                index = jint(index + 1);
                digits = jint(digits + 1);
            }
        }
        if (digits == 0) {
            return Double.NaN;
        }
        if (index < value.length && (value.codeUnitAt(index) == 69 || value.codeUnitAt(index) == 101)) {
            final int exp = jold(index, index = jint(index + 1));
            if (index < value.length && (value.codeUnitAt(index) == 45 || value.codeUnitAt(index) == 43)) {
                index = jint(index + 1);
            }
            final int after = index;
            while (index < value.length && value.codeUnitAt(index) >= 48 && value.codeUnitAt(index) <= 57) {
                index = jint(index + 1);
            }
            if (index == after) {
                index = exp;
            }
        }
        return Double.parseDouble(value.substring(0, index));
    }
    

    String digits(int value, int size) {
        final String text = jstr(value);
        return (text.length < size ? "000".substring(0, jint(size - (text.length as int))) + jstr(text) : text);
    }
    

    String text(String value) {
        final String expression = GDInstructionOperands.term(value);
        if (expression.isEmpty || (expression == "EMPTY_STRING")) {
            return "";
        }
        final int plus = GDInstructionOperands.operator(expression, "+");
        if (plus > 0) {
            return jstr(this.text(expression.substring(0, plus))) + jstr(this.text(expression.substring(jint(plus + 1))));
        }
        if (expression.startsWith("\"")) {
            return GDInstructionOperands.unquote(expression);
        }
        if (expression.endsWith(".ClickedButtonId()")) {
            final String objectName = GDInstructionOperands.path(expression.substring(0, JString.indexOf(expression, ".ClickedButtonId()")));
            return this.state.titleClicks.getOrDefault(objectName, "");
        }
        final int open = JString.indexOf(expression, 40);
        if (open >= 0 && expression.endsWith(")")) {
            final String function = expression.substring(0, open);
            final String arg = expression.substring(jint(open + 1), expression.length - 1).trim();
            if (function.startsWith("DialogueTree::")) {
                final String operation = GDInstructionOperands.term(function.substring("DialogueTree::".length));
                if (("Option" == operation)) {
                    return this.state.dialogue.option(JMath.toInt32(this.number(arg)));
                }
                if (("OptionsCount" == operation)) {
                    return jstr(this.state.dialogue.optionCount());
                }
                return this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg));
            }
            if (function.endsWith(".PickedChoice") || function.endsWith(".FocusedChoice") || function.endsWith(".Speaker") || function.endsWith(".Portrait")) {
                this.collect(function.substring(0, JString.indexOf(function, 46)), this.other);
                if (!this.other.isEmpty()) {
                    final GDDialogueBox box = this.sourceLayer(this.other).dialogueBox;
                    if (!identical(box, GDDialogueBox.EMPTY)) {
                        if (function.endsWith(".PickedChoice")) {
                            return box.picked(this.state.frameIndex());
                        }
                        if (function.endsWith(".FocusedChoice")) {
                            return box.focusedChoice();
                        }
                        if (function.endsWith(".Speaker")) {
                            return box.speaker();
                        }
                        return box.portrait();
                    }
                }
            }
            if (function.endsWith(".SelectedItem") || function.endsWith(".LockedItemChoice") || function.endsWith(".FocusedItem")) {
                this.collect(function.substring(0, JString.indexOf(function, 46)), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                final GDGameLayer owner = this.sourceLayer(this.other);
                if (!identical(owner.characterSelector, GDCharacterSelector.EMPTY)) {
                    if (function.endsWith(".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice();
                    }
                    if (function.endsWith(".FocusedItem")) {
                        return owner.characterSelector.focused();
                    }
                    return owner.characterSelector.selected();
                }
                return this.variableText(owner.gdObject, "SelectedItemId");
            }
            if (function.endsWith(".ItemIcon") || function.endsWith(".EquippedItem") || function.endsWith(".FailureReason")) {
                this.collect(function.substring(0, JString.indexOf(function, 46)), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                final GDShopDialog shop = this.other.get(0).shop;
                if (function.endsWith(".FailureReason")) {
                    return shop.failure();
                }
                return (function.endsWith(".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)));
            }
            if ((function == "SettingsDialog::ChoiceValue") || (function == "SettingsDialog::this.gdUtil.ChoiceValue")) {
                return this.state.dialogs.label(this.text(arg));
            }
            if (function.contains(".Swipe::") && function.endsWith("Average4Direction")) {
                return this.state.objectSwipe.average(false);
            }
            if (function.contains(".Swipe::") && function.endsWith("Average8Direction")) {
                return this.state.objectSwipe.average(true);
            }
            switch (function) {
                case "":
                    return this.text(arg);
                case "FileSystem.DesktopPath":
                case "FileSystem::DesktopPath":
                case "FileSystem::this.gdUtil.DesktopPath":
                    return GDDirectories.getInstance().desktopPath();
                case "FileSystem.DocumentsPath":
                case "FileSystem::DocumentsPath":
                case "FileSystem::this.gdUtil.DocumentsPath":
                    return GDDirectories.getInstance().documentsPath();
                case "FileSystem.PathDelimiter":
                case "FileSystem::PathDelimiter":
                case "FileSystem::this.gdUtil.PathDelimiter":
                    return jstr(jchar(FileSystem.PathDelimiter()));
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
                    return this.state.lastPressedKey();
                case "Toolbar::SelectedTool":
                case "Toolbar::this.gdUtil.SelectedTool":
                    return this.state.selectedTool;
                case "NewLine":
                    return "\n";
                case "GetArgumentAsString":
                    return GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""));
                case "VariableString":
                    return this.variableText(this.scope(arg), (arg.contains("[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));
                case "GlobalVariableString":
                    final String globalTextPath = (arg.contains("][") || arg.contains(".") ? this.structurePath(arg) : GDInstructionOperands.path(arg));
                    if (this.game.implicitStructureStrings.containsKey(globalTextPath)) {
                        return this.game.implicitStructureStrings.get(globalTextPath);
                    }
                    return this.variableText(this.game, globalTextPath);
                case "Choose::RandomString":
                case "Choose::this.gdUtil.RandomString":
                    return this.choose(arg);
                case "ArrayTools::Join":
                case "ArrayTools::this.gdUtil.Join":
                    final int comma = GDInstructionOperands.operator(arg, ",");
                    final String source = arg.substring(0, comma).trim();
                    final dynamic values = this.variables.get(this.scope(source), GDInstructionOperands.path(source));
                    if (!((values is List<String?>))) {
                        return "";
                    }
                    return JString.join(this.text(arg.substring(jint(comma + 1))), (values as List<String?>));
                case "StrReplaceAll":
                case "StrReplaceOne":
                    final int last = GDInstructionOperands.operator(arg, ",");
                    final int first = GDInstructionOperands.operator(arg.substring(0, last), ",");
                    final String whole = this.text(arg.substring(0, first));
                    final String find = this.text(arg.substring(jint(first + 1), last));
                    final String replacement = this.text(arg.substring(jint(last + 1)));
                    if ((function == "StrReplaceAll")) {
                        return JString.replace(whole, find, replacement);
                    }
                    final int found = JString.indexOf(whole, find);
                    return (found < 0 ? whole : whole.substring(0, found) + jstr(replacement) + whole.substring(jint(found + (find.length as int))));
                case "SubStr":
                    final int end = GDInstructionOperands.operator(arg, ",");
                    final int split = GDInstructionOperands.operator(arg.substring(0, end), ",");
                    final String original = this.text(arg.substring(0, split));
                    final int begin = JMath.minInt(original.length, JMath.maxInt(0, JMath.toInt32(this.number(arg.substring(jint(split + 1), end)))));
                    final int length = JMath.maxInt(0, JMath.toInt32(this.number(arg.substring(jint(end + 1)))));
                    return original.substring(begin, jint(begin + (JMath.minInt(length, original.length - begin) as int)));
                case "VoiceRecognition::RetrieveStatus":
                case "VoiceRecognition::this.gdUtil.RetrieveStatus":
                    return this.state.voiceRecognition.status();
                case "VoiceRecognition::RetrieveError":
                case "VoiceRecognition::this.gdUtil.RetrieveError":
                    return this.state.voiceRecognition.error();
                case "VoiceRecognition::RetrievetResultText":
                case "VoiceRecognition::this.gdUtil.RetrievetResultText":
                    return this.state.voiceRecognition.result();
                case "Gamepads::this.gdUtil.GamepadType":
                    return this.state.gamepadType(JMath.toInt32(this.number(arg)));
                case "Gamepads::this.gdUtil.LastButtonString":
                    final int layoutComma = GDInstructionOperands.operator(arg, ",");
                    return this.state.lastGamepadButton(JMath.toInt32(this.number(arg.substring(0, layoutComma))), this.text(arg.substring(jint(layoutComma + 1))));
                case "CommonUtils::this.gdUtil.ToLocaleString":
                    return NumberFormat.getNumberInstance().format(this.number(arg));
                case "TimeFormatter::ClipTime":
                case "TimeFormatter::this.gdUtil.ClipTime":
                    {
                        final int seconds = JMath.maxInt(0, JMath.round(this.number(arg)));
                        final String partial = jstr(this.digits((seconds ~/ 60).remainder(60), 2)) + ":" + jstr(this.digits((seconds).remainder(60), 2));
                        return (seconds < 3600 ? partial : jstr(this.digits(seconds ~/ 3600, 2)) + ":" + jstr(partial));
                    }
                case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000":
                    final int millis = JMath.floorMod(JMath.toInt64((this.number(arg) * 1000.0)), 86400000);
                    final String clock = jstr(this.digits(millis ~/ 3600000, 2)) + ":" + jstr(this.digits((millis ~/ 60000).remainder(60), 2)) + ":" + jstr(this.digits((millis ~/ 1000).remainder(60), 2)) + "." + jstr(this.digits((millis).remainder(1000), 3));
                    return (millis < 3600000 ? clock.substring(3) : clock);
                case "PlayerAuthentication::this.gdUtil.Username":
                    return "";
                case "SwipeGesture::Layer":
                case "SwipeGesture::this.gdUtil.Layer":
                    return this.state.swipe.layer;
                case "LargeNumberToString":
                case "ToString":
                    return GDInstructionOperands.stringValue(this.number(arg));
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
                    if (function.endsWith(".VariableString") && this.selected < this.selection.size()) {
                        final GDObject anyType = this.selection.get(this.selected).gdObject;
                        if ((function == jfieldstr(() => anyType.name) + ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg));
                        }
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.substring(0, function.length - (".AnimationName".length as int)), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        final GDObject anyType = this.sourceLayer(this.other).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (function.endsWith(".ObjectName")) {
                        this.collect(function.substring(0, function.length - (".ObjectName".length as int)), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.name);
                    }
                    if (function.endsWith(".String")) {
                        this.collect(function.substring(0, function.length - (".String".length as int)), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).Text_Method());
                    }
                    if (function.endsWith("GDGameLayer.Text")) {
                        this.collect(function.substring(0, function.length - ("GDGameLayer.Text".length as int)), this.other);
                        return (this.other.isEmpty() ? "" : this.sourceLayer(this.other).Text_Method());
                    }
                    if (function.endsWith(".VariableString")) {
                        return this.objectText(function.substring(0, JString.indexOf(function, 46)), arg);
                    }
                    if (function.endsWith(".Animation::Name") || function.endsWith(".Animation::this.gdUtil.Name")) {
                        this.collect(function.substring(0, JString.indexOf(function, 46)), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        final GDObject animated = this.sourceLayer(this.other).gdObject;
                        return animated.getAnimationFromIndex(animated.animation);
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.substring(0, function.length - (".AnimationName".length as int)), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        final GDObject anyType = this.sourceLayer(this.other).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (function.endsWith(".ObjectName")) {
                        if (!this.state.clickedObject.isEmpty) {
                            return this.state.clickedObject;
                        }
                        this.collect(function.substring(0, function.length - 11), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.name);
                    }
                    if (function.endsWith(".Layer")) {
                        final String name = function.substring(0, function.length - 6);
                        if ((this.arguments.get(name) is GDGameLayer)) {
                            return (jJavaCast<GDGameLayer>(this.arguments.get(name))).gdObject.gdLayerName;
                        }
                        if (this.selected < this.selection.size() && (name == this.selection.get(this.selected).gdObject.name)) {
                            return this.selection.get(this.selected).gdObject.gdLayerName;
                        }
                        this.collect(name, this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.gdLayerName);
                    }
                    return GDInstructionOperands.stringValue(this.number(expression));
            }
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.state.eventNumbers.get(expression));
        }
        if (this.arguments.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.arguments.get(expression));
        }
        final String name = GDInstructionOperands.path(expression);
        final int separator = JString.indexOf(expression, 46);
        if (separator > 0 && !expression.startsWith("this.") && !expression.startsWith("globals.") && !expression.startsWith("gameGlobals.")) {
            this.collect(expression.substring(0, separator), this.other);
            if (!this.other.isEmpty()) {
                final GDObject data = this.sourceLayer(this.other).gdObject;
                final String property = expression.substring(jint(separator + 1));
                final int arrayStart = JString.indexOf(property, 91);
                if (arrayStart > 0 && property.endsWith("]") && this.variables.has(data, property.substring(0, arrayStart))) {
                    return this.variableText(data, property);
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property);
                }
            }
        }
        final int bracket = JString.indexOf(name, 91);
        if (bracket > 0 && name.endsWith("]") && this.variables.has(this.owner(name), name.substring(0, bracket))) {
            return this.variableText(this.owner(name), name);
        }
        final int close = JString.indexOf(name, "].", jint(bracket + 1));
        if (bracket > 0 && close > bracket) {
            final int index = JMath.toInt32(this.number(name.substring(jint(bracket + 1), close)));
            final String field = name.substring(0, jint(bracket + 1)) + jstr(index) + name.substring(close);
            if (this.state.structureStrings.containsKey(field)) {
                return this.state.structureStrings.get(field);
            }
            final String childPath = this.structurePath(field);
            final dynamic childOwner = this.scope(expression);
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath);
            }
        }
        final dynamic scope = this.scope(expression);
        if (this.variables.has(scope, name)) {
            return this.variableText(scope, name);
        }
        final int field = JString.indexOf(expression, 46);
        if (field > 0 && Character.isJavaIdentifierStart(expression.codeUnitAt(0))) {
            return this.objectText(expression.substring(0, field), expression.substring(jint(field + 1)));
        }
        return expression;
    }
    

    double numericVariable(dynamic scope, dynamic path) {
        if (jsame(scope, this.scene) && this.state.sliderNumbers.containsKey(path)) {
            return this.state.sliderNumbers.get(path);
        }
        if (!this.variables.has(scope, path)) {
            return 0.0;
        }
        final dynamic value = this.variables.get(scope, path);
        if ((value is num)) {
            return JBox.doubleValue((value));
        }
        if ((value is bool)) {
            return ((JBox.equals(true, value) ? 1 : 0)).toDouble();
        }
        final String literal = jToString(value).trim();
        if (literal.isEmpty) {
            return 0.0;
        }
        return Double.parseDouble(literal);
    }
    

    double behaviorValue(GDGameLayer layer, String function, String argument) {
        final String method = JString.replace(function, "::this.gdUtil.", "::");
        if (method.contains(".PlayingCard::")) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), method.substring(jint(JString.lastIndexOf(method, "::") + 2)));
        }
        if (method.endsWith("::AimingAngle")) {
            return layer.gdObject.turret(method.substring(jint(JString.indexOf(method, 46) + 1), JString.indexOf(method, "::"))).angle();
        }
        if (method.endsWith(".PathPainter::IntersectionX") || method.endsWith(".PathPainter::IntersectionY")) {
            if (this.state.fieldPaths.containsKey(layer)) {
                final GDFieldPath path = this.state.fieldPaths.get(layer);
                return (method.endsWith("IntersectionX") ? path.hitX : path.hitY);
            }
            final String field = "__behavior.PathPainter.MarchingSquare" + method.substring(jint(JString.indexOf(method, "::") + 2));
            if (this.variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field);
            }
        }
        throw JException('IllegalArgumentException', "Unknown behavior expression " + jstr(function));
    }
    

    double groupCenter(String group, bool horizontal) {
        final ArrayList layers = ArrayList();
        this.collect(group.trim(), layers);
        double min = Double.POSITIVE_INFINITY;
        double max = Double.NEGATIVE_INFINITY;
        for (GDGameLayer layer in jiterate<GDGameLayer>(layers)) {
            if (layer.isDestroyed()) {
                continue;
            }
            min = JMath.minDouble(min, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
            max = JMath.maxDouble(max, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
        }
        return (min <= max ? (min + max) * 0.5 : 0.0);
    }
    

    double betweenPositions(String coordinates, bool distance) {
        final int third = GDInstructionOperands.operator(coordinates, ",");
        final int second = GDInstructionOperands.operator(coordinates.substring(0, third), ",");
        final int first = GDInstructionOperands.operator(coordinates.substring(0, second), ",");
        final double x1 = this.number(coordinates.substring(0, first));
        final double y1 = this.number(coordinates.substring(jint(first + 1), second));
        final double x2 = this.number(coordinates.substring(jint(second + 1), third));
        final double y2 = this.number(coordinates.substring(jint(third + 1)));
        if (distance) {
            return JMath.hypot(x2 - x1, y2 - y1);
        }
        return JMath.toDegrees(JMath.atan2(y2 - y1, x2 - x1));
    }
    

    double number(dynamic value) {
        final String expression = GDInstructionOperands.term(value);
        if (expression.isEmpty) {
            return 0.0;
        }
        if ((expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime")) {
            return (this.util.globalsGameTickTimeDelayHelper.startTime).toDouble();
        }
        try {
            return Double.parseDouble(expression);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            if (jIsException(jcaught, 'NumberFormatException')) {
                final dynamic notLiteral = jcaught;
            } else {
                rethrow;
            }
        }
        int split = GDInstructionOperands.operator(expression, "+-");
        if (split < 0) {
            split = GDInstructionOperands.operator(expression, "*/");
        }
        if (split > 0) {
            final double left = this.number(expression.substring(0, split));
            final double right = this.number(expression.substring(jint(split + 1)));
            switch (expression.codeUnitAt(split)) {
                case 43:
                    return left + right;
                case 45:
                    return left - right;
                case 42:
                    return left * right;
                default:
                    return left / right;
            }
        }
        if (expression.startsWith("-")) {
            return -this.number(expression.substring(1));
        }
        final int open = JString.indexOf(expression, 40);
        if (open >= 0 && expression.endsWith(")")) {
            final String function = expression.substring(0, open);
            final String arg = expression.substring(jint(open + 1), expression.length - 1);
            if (function.contains(".Swipe::")) {
                return this.state.objectSwipe.measure(function);
            }
            if (function.startsWith("SwipeGesture::")) {
                return this.state.swipe.value(function, this.state.sceneTime());
            }
            switch (function) {
                case "Gamepads::GamepadCount":
                case "Gamepads::this.gdUtil.GamepadCount":
                    return (this.state.gamepadCount()).toDouble();
                case "SpriteMultitouchJoystick::StickAngle":
                case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
                case "SpriteMultitouchJoystick::StickForce":
                case "SpriteMultitouchJoystick::this.gdUtil.StickForce":
                    {
                        final int separator = GDInstructionOperands.operator(arg, ",");
                        if (separator < 0) {
                            return 0.0;
                        }
                        return this.state.touchStick(JMath.toInt32(this.number(arg.substring(0, separator))), this.text(arg.substring(jint(separator + 1))), function.endsWith("StickAngle"));
                    }
                case "Gamepads::StickAngle":
                case "Gamepads::this.gdUtil.StickAngle":
                case "Gamepads::StickForce":
                case "Gamepads::this.gdUtil.StickForce":
                    {
                        final int stickComma = GDInstructionOperands.operator(arg, ",");
                        return this.state.stick(JMath.toInt32(this.number(arg.substring(0, stickComma))), this.text(arg.substring(jint(stickComma + 1))), function.endsWith("StickAngle"));
                    }
                case "Gamepads::LastButtonID":
                case "Gamepads::this.gdUtil.LastButtonID":
                    return (this.state.lastButtonId(JMath.toInt32(this.number(arg)))).toDouble();
                case "Gamepads::AxisValue":
                case "Gamepads::this.gdUtil.AxisValue":
                    {
                        final int lastComma = GDInstructionOperands.operator(arg, ",");
                        final int firstComma = GDInstructionOperands.operator(arg.substring(0, lastComma), ",");
                        return this.state.axisValue(JMath.toInt32(this.number(arg.substring(0, firstComma))), this.text(arg.substring(jint(firstComma + 1), lastComma)), this.text(arg.substring(jint(lastComma + 1))));
                    }
                case "SettingsDialog::NumberValue":
                case "SettingsDialog::this.gdUtil.NumberValue":
                    return this.state.dialogs.number(this.text(arg));
                case "StrFind":
                    {
                        final int separator = GDInstructionOperands.operator(arg, ",");
                        if (separator < 0) {
                            return (-1).toDouble();
                        }
                        final String searched = this.text(arg.substring(0, separator));
                        return (JString.indexOf(searched, this.text(arg.substring(jint(separator + 1))))).toDouble();
                    }
                case "StrLength":
                    return (this.text(arg).length).toDouble();
                case "DistanceBetweenPositions":
                    return this.betweenPositions(arg, true);
                case "DeviceSensors::OrientationAlpha":
                case "DeviceSensors::this.gdUtil.OrientationAlpha":
                    return this.state.orientationAlpha();
                case "DeviceSensors::OrientationBeta":
                case "DeviceSensors::this.gdUtil.OrientationBeta":
                    return this.state.orientationBeta();
                case "DeviceSensors::OrientationGamma":
                case "DeviceSensors::this.gdUtil.OrientationGamma":
                    return this.state.orientationGamma();
                case "SaveState::TimeSinceLastSave":
                case "SaveState::this.gdUtil.TimeSinceLastSave":
                    return this.state.saves.elapsed(true, this.state.sceneTime());
                case "SaveState::TimeSinceLastLoad":
                case "SaveState::this.gdUtil.TimeSinceLastLoad":
                    return this.state.saves.elapsed(false, this.state.sceneTime());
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
                    final int axes = GDInstructionOperands.operator(arg, ",");
                    return JMath.atan2(this.number(arg.substring(0, axes)), this.number(arg.substring(jint(axes + 1))));
                case "AngleBetweenPositions":
                    return this.betweenPositions(arg, false);
                case "FindCenterOfObjects::CenterOfObjectsX":
                case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
                case "FindCenterOfObjects::CenterOfObjectsY":
                case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY":
                    {
                        this.collect(GDInstructionOperands.path(arg), this.other);
                        final bool horizontal = function.endsWith("X");
                        int min = Integer.MAX_VALUE;
                        int max = Integer.MIN_VALUE;
                        for (GDGameLayer item in jiterate<GDGameLayer>(this.other)) {
                            if (!item.isDestroyed()) {
                                min = JMath.minInt(min, (horizontal ? item.getXP() : item.getYP()));
                                max = JMath.maxInt(max, (horizontal ? item.getX2() : item.getY2()));
                            }
                        }
                        if (max < min) {
                            return (((horizontal ? jint(this.state.cameraLeft("") + (this.util.SceneWindowWidth() ~/ 2 as int)) : jint(this.state.cameraTop("") + (this.util.SceneWindowHeight() ~/ 2 as int))))).toDouble();
                        }
                        return ((max).toDouble() + (min).toDouble()) / 2.0;
                    }
                case "DungeonGenerator::RoomID":
                case "DungeonGenerator::this.gdUtil.RoomID":
                case "DungeonGenerator::NeighborCount":
                case "DungeonGenerator::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0.0 : this.numericVariable(this.sourceLayer(this.other).gdObject, (function.endsWith("RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
                case "MinesweeperFunctions::NeighborCount":
                case "MinesweeperFunctions::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0.0 : this.numericVariable(this.sourceLayer(this.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS));
                case "Count":
                    return (this.countInstances(GDInstructionOperands.path(arg), true)).toDouble();
                case "":
                case "Variable":
                case "VariableNumber":
                    if (arg.contains("][") || arg.contains("].") || arg.contains(".VariableString(") || arg.contains("[\"")) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg));
                    }
                    return this.number(arg);
                case "GlobalVariable":
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg));
                case "GetArgumentAsNumber":
                    {
                        final String argument = jToString(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)).trim();
                        return (argument.isEmpty ? 0.0 : Double.parseDouble(argument));
                    }
                case "SceneWindowWidth":
                case "CameraWidth":
                    return (this.util.SceneWindowWidth()).toDouble();
                case "ScreenHeight":
                case "SceneWindowHeight":
                case "CameraHeight":
                    return (this.util.SceneWindowHeight()).toDouble();
                case "MouseX":
                case "CursorX":
                    final double centerX = (this.util.SceneWindowWidth()).toDouble() / 2.0;
                    final String mouseLayerX = this.cameraLayer(arg);
                    return (this.state.projectedOrigin(mouseLayerX, true)).toDouble() + centerX + ((this.util.MouseX()).toDouble() - centerX) / this.state.cameraZoom(mouseLayerX);
                case "MouseY":
                case "CursorY":
                    final double centerY = (this.util.SceneWindowHeight()).toDouble() / 2.0;
                    final String mouseLayerY = this.cameraLayer(arg);
                    return (this.state.projectedOrigin(mouseLayerY, false)).toDouble() + centerY + ((this.util.MouseY()).toDouble() - centerY) / this.state.cameraZoom(mouseLayerY);
                case "min":
                case "max":
                    final int divider = GDInstructionOperands.operator(arg, ",");
                    final double lhs = this.number(arg.substring(0, divider));
                    final double rhs = this.number(arg.substring(jint(divider + 1)));
                    return (("min" == function) ? JMath.minDouble(lhs, rhs) : JMath.maxDouble(lhs, rhs));
                case "lerp":
                    final int weight = GDInstructionOperands.operator(arg, ",");
                    final int boundary = GDInstructionOperands.operator(arg.substring(0, weight), ",");
                    final double from = this.number(arg.substring(0, boundary));
                    return from + (this.number(arg.substring(jint(boundary + 1), weight)) - from) * this.number(arg.substring(jint(weight + 1)));
                case "clamp":
                    final int last = GDInstructionOperands.operator(arg, ",");
                    final int first = GDInstructionOperands.operator(arg.substring(0, last), ",");
                    return JMath.maxDouble(this.number(arg.substring(jint(first + 1), last)), JMath.minDouble(this.number(arg.substring(jint(last + 1))), this.number(arg.substring(0, first))));
                case "PinchGesture::CurrentCenterX":
                case "PinchGesture::this.gdUtil.CurrentCenterX":
                    return this.state.pinchCenter(true, this.text(arg));
                case "PinchGesture::CurrentCenterY":
                case "PinchGesture::this.gdUtil.CurrentCenterY":
                    return this.state.pinchCenter(false, this.text(arg));
                case "StartedTouchOrMouseCount":
                case "StartedTouchCount":
                    return (this.state.startedTouches()).toDouble();
                case "StartedTouchOrMouseId":
                case "StartedTouchId":
                    return (this.state.startedId(JMath.toInt32(this.number(arg)))).toDouble();
                case "TouchX":
                case "TouchY":
                    String idExpression = arg;
                    int touchSeparator = GDInstructionOperands.operator(idExpression, ",");
                    while (touchSeparator >= 0) {
                        idExpression = idExpression.substring(0, touchSeparator);
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",");
                    }
                    final int touchId = JMath.toInt32(this.number(idExpression));
                    return (this.state.touchCoordinate(touchId, ("TouchX" == function))).toDouble();
                case "ToNumber":
                    try {
                        return Double.parseDouble(this.text(arg));
                    } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                        if (jIsException(jcaught, 'NumberFormatException')) {
                            final dynamic invalid = jcaught;
                        return 0.0;
                        } else {
                            rethrow;
                        }
                    }
                continue jcase_76;
                jcase_76:
                case "sqrt":
                    return JMath.sqrt(this.number(arg));
                case "mod":
                    final int moduloComma = GDInstructionOperands.operator(arg, ",");
                    final double divisor = this.number(arg.substring(jint(moduloComma + 1)));
                    return (divisor == 0.0 ? 0.0 : (this.number(arg.substring(0, moduloComma))).remainder(divisor));
                case "pow":
                    final int powerComma = GDInstructionOperands.operator(arg, ",");
                    return JMath.pow(this.number(arg.substring(0, powerComma)), this.number(arg.substring(jint(powerComma + 1))));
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
                    final int pixelComma = GDInstructionOperands.operator(arg, ",");
                    final int px = JMath.toInt32(this.number(arg.substring(0, pixelComma)));
                    final int py = JMath.toInt32(this.number(arg.substring(jint(pixelComma + 1))));
                    return (this.state.channel(function, px, py)).toDouble();
                case "roundTo":
                    final int roundSeparator = GDInstructionOperands.operator(arg, ",");
                    final double precision = JMath.pow(10.0, this.number(arg.substring(jint(roundSeparator + 1))));
                    return JMath.floor(this.number(arg.substring(0, roundSeparator)) * precision + 0.5) / precision;
                case "round":
                    return JMath.floor(this.number(arg) + 0.5);
                case "ceil":
                    return JMath.ceil(this.number(arg));
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
                case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
                case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                    return this.groupCenter(arg, function.endsWith("X"));
                case "PlayingCard::Value":
                case "PlayingCard::this.gdUtil.Value":
                case "PlayingCard::SuiteId":
                case "PlayingCard::this.gdUtil.SuiteId":
                    return GDInstructionOperands.cardNumber(this.number(arg), JString.replace(function.substring(jint(JString.lastIndexOf(function, "::") + 2)), "this.gdUtil.", ""));
                case "PlayingCard::Count":
                case "PlayingCard::this.gdUtil.Count":
                    return (GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS).toDouble();
                case "RectangleMovement::DistanceToClosestEdge":
                case "RectangleMovement::this.gdUtil.DistanceToClosestEdge":
                    {
                        final int edgeSeparator = GDInstructionOperands.operator(arg, ",");
                        if (edgeSeparator < 0) {
                            return 0.0;
                        }
                        this.rectangleObjects(arg.substring(0, edgeSeparator).trim());
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        final GDGameLayer center = this.sourceLayer(this.other);
                        this.rectangleObjects(arg.substring(jint(edgeSeparator + 1)).trim());
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other));
                    }
                case "PlayingCard::MaxValue":
                case "PlayingCard::this.gdUtil.MaxValue":
                    return (GDInstructionOperands.RANKS_PER_SUIT - 1).toDouble();
                case "CurvedMovement::PathEndX":
                case "CurvedMovement::PathEndY":
                case "CurvedMovement::this.gdUtil.PathEndX":
                case "CurvedMovement::this.gdUtil.PathEndY":
                    return this.state.curves.endpoint(this.text(arg), function.endsWith("X"));
                case "XFromAngleAndDistance":
                case "YFromAngleAndDistance":
                    {
                        final int splitAt = GDInstructionOperands.operator(arg, ",");
                        if (splitAt < 0) {
                            throw JException('IllegalArgumentException', "Expected angle and distance");
                        }
                        final double radians = JMath.toRadians(this.number(arg.substring(0, splitAt)));
                        final double distance = this.number(arg.substring(jint(splitAt + 1)));
                        return distance * ((function.startsWith("X") ? JMath.cos(radians) : JMath.sin(radians)));
                    }
                case "Choose::RandomNumber":
                case "Choose::this.gdUtil.RandomNumber":
                    return GDInstructionOperands.parseChoice(this.choose(arg));
                case "RandomWithStep":
                    final int stepSeparator = GDInstructionOperands.operator(arg, ",");
                    final int limitSeparator = GDInstructionOperands.operator(arg.substring(0, stepSeparator), ",");
                    return (this.util.RandomWithStep(JMath.toInt32(this.number(arg.substring(0, limitSeparator))), JMath.toInt32(this.number(arg.substring(jint(limitSeparator + 1), stepSeparator))), JMath.toInt32(this.number(arg.substring(jint(stepSeparator + 1)))))).toDouble();
                case "Noise::Seed":
                case "Noise::this.gdUtil.Seed":
                    return (this.state.noise.seed()).toDouble();
                case "Noise::Simplex2":
                case "Noise::this.gdUtil.Simplex2":
                    {
                        final int noiseSeparator = GDInstructionOperands.operator(arg, ",");
                        return this.state.noise2d("", this.number(arg.substring(0, noiseSeparator)), this.number(arg.substring(jint(noiseSeparator + 1))));
                    }
                case "Noise::Noise2d":
                case "Noise::this.gdUtil.Noise2d":
                    {
                        final int noiseSecondComma = GDInstructionOperands.operator(arg, ",");
                        final int noiseFirstComma = GDInstructionOperands.operator(arg.substring(0, noiseSecondComma), ",");
                        final String generator = this.text(arg.substring(0, noiseFirstComma));
                        return this.state.noise2d(generator, this.number(arg.substring(jint(noiseFirstComma + 1), noiseSecondComma)), this.number(arg.substring(jint(noiseSecondComma + 1))));
                    }
                case "ExtendedMath::Map":
                case "ExtendedMath::this.gdUtil.Map":
                    {
                        final List<double> numbers = jTagJavaArray('DOUBLE', List<double>.filled(5, 0.0));
                        int end = arg.length;
                        for (int index = 4; index >= 0; index--) {
                            final int start = GDInstructionOperands.operator(arg.substring(0, end), ",");
                            numbers[index] = this.number(arg.substring(jint(start + 1), end));
                            end = start;
                        }
                        if (numbers[2] == numbers[1]) {
                            return numbers[3];
                        }
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1]);
                    }
                case "RandomFloat":
                    return this.util.RandomFloat(this.number(arg));
                case "RandomFloatInRange":
                    final int floatComma = GDInstructionOperands.operator(arg, ",");
                    return this.util.RandomFloatInRange(this.number(arg.substring(0, floatComma)), this.number(arg.substring(jint(floatComma + 1))));
                case "RandomInRange":
                    final int comma = GDInstructionOperands.operator(arg, ",");
                    return (this.util.RandomInRange(JMath.toInt32(this.number(arg.substring(0, comma))), JMath.toInt32(this.number(arg.substring(jint(comma + 1)))))).toDouble();
                case "Random":
                    return (this.util.Random(JMath.toInt32(this.number(arg)))).toDouble();
                case "DialogueTree::OptionsCount":
                case "DialogueTree::this.gdUtil.OptionsCount":
                    return (this.state.dialogue.optionCount()).toDouble();
                case "AngleDifference":
                    final int angleSeparator = GDInstructionOperands.operator(arg, ",");
                    return JMath.IEEEremainder(this.number(arg.substring(0, angleSeparator)) - this.number(arg.substring(jint(angleSeparator + 1))), 360.0);
                case "exp":
                    return JMath.exp(this.number(arg));
                case "abs":
                    return (this.number(arg)).abs();
                case "MousePointerLock::MovementX":
                case "MousePointerLock::this.gdUtil.MovementX":
                case "MousePointerLock::MovementY":
                case "MousePointerLock::this.gdUtil.MovementY":
                    this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                    return (function.endsWith("MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy);
                case "MousePointerLock::TouchSpeedFactor":
                case "MousePointerLock::this.gdUtil.TouchSpeedFactor":
                    return this.state.relativePointer.touchSpeed;
                case "MousePointerLock::TouchX":
                case "MousePointerLock::this.gdUtil.TouchX":
                case "MousePointerLock::TouchY":
                case "MousePointerLock::this.gdUtil.TouchY":
                    return (this.state.touchCoordinate(JMath.toInt32(this.number(arg)), function.endsWith("TouchX"))).toDouble();
                case "WithThreeJS::this.gdUtil.CameraAngle":
                    final String axis = this.text(arg);
                    if (("X" == axis)) {
                        return -JMath.IEEEremainder(this.state.cameraPitch, 360.0);
                    }
                    if (("Y" == axis)) {
                        return JMath.IEEEremainder(this.state.cameraYaw, 360.0);
                    }
                    throw JException('UnsupportedOperationException', "Camera axis " + jstr(axis));
                case "TimerElapsedTime":
                    return this.state.timerSeconds(this.text(arg));
                case "Raycaster3D::IntersectionX":
                case "Raycaster3D::this.gdUtil.IntersectionX":
                    return this.state.intersectionX;
                case "Raycaster3D::IntersectionY":
                case "Raycaster3D::this.gdUtil.IntersectionY":
                    return this.state.intersectionY;
                case "ColorConversion::Hue":
                case "ColorConversion::this.gdUtil.Hue":
                    return Hsl(GDInstruction.tintColor(this.text(arg))).hue * 360.0;
                case "ColorConversion::Saturation":
                case "ColorConversion::this.gdUtil.Saturation":
                    return Hsl(GDInstruction.tintColor(this.text(arg))).saturation * 100.0;
                case "ColorConversion::Lightness":
                case "ColorConversion::this.gdUtil.Lightness":
                    return Hsl(GDInstruction.tintColor(this.text(arg))).lightness * 100.0;
                case "LinkTools::CostSum":
                case "LinkTools::this.gdUtil.CostSum":
                    this.collect(arg.trim(), this.other);
                    if (this.other.isEmpty()) {
                        return 0.0;
                    }
                    return this.numericVariable(this.sourceLayer(this.other).gdObject, GDLinkedGrid.DISTANCE);
                case "FPS::FPS":
                case "FPS::PreciseFPS":
                    return this.state.frameRate();
                case "TimeDelta":
                    return this.util.TimeDelta();
                case "SoundChannelVolume":
                case "MusicChannelVolume":
                    {
                        final dynamic volumeChannel = ((("SoundChannelVolume" == function) ? this.game.soundChannels : this.game.musicChannels)).get(JMath.toInt32(this.number(arg)));
                        return (volumeChannel == null ? 0.0 : (volumeChannel.volume).toDouble() + volumeChannel.volumeFraction);
                    }
                case "MusicChannelPlayingOffset":
                    final dynamic music = this.game.musicChannels.get(JMath.toInt32(this.number(arg)));
                    return (music == null ? 0.0 : (music.player.getMediaTime()).toDouble() / 1000000.0);
                case "TimeFromStart":
                    return (this.state.sceneTime()).toDouble() * 0.001;
                case "TimeScale":
                    return this.state.timeScale;
                case "LayerTimeScale":
                    return this.state.layerTimeScale.getOrDefault(this.text(arg), 1.0);
                case "Time":
                    return (this.util.Time(this.text(arg))).toDouble();
                case "CameraZoom":
                    return this.state.cameraZoom(this.cameraLayer(arg));
                case "CameraX":
                case "CameraCenterX":
                    return (this.state.cameraLeft(this.cameraLayer(arg))).toDouble() + (this.util.SceneWindowWidth()).toDouble() / 2.0;
                case "CameraY":
                case "CameraCenterY":
                    return (this.state.cameraTop(this.cameraLayer(arg))).toDouble() + (this.util.SceneWindowHeight()).toDouble() / 2.0;
                case "CameraRotation":
                case "VueRotation":
                case "CameraAngle":
                    return this.state.cameraAngles.getOrDefault(this.cameraLayer(arg), 0.0);
                case "CameraBorderLeft":
                    return (this.state.cameraLeft(this.cameraLayer(arg))).toDouble();
                case "CameraBorderTop":
                    return (this.state.cameraTop(this.cameraLayer(arg))).toDouble();
                case "CameraBorderRight":
                    return (jint(this.state.cameraLeft(this.cameraLayer(arg)) + (this.util.SceneWindowWidth() as int))).toDouble();
                case "CameraBorderBottom":
                    return (jint(this.state.cameraTop(this.cameraLayer(arg)) + (this.util.SceneWindowHeight() as int))).toDouble();
                case "ArrayTools::IndexOf":
                case "ArrayTools::this.gdUtil.IndexOf":
                    final int splitAt = GDInstructionOperands.operator(arg, ",");
                    if (splitAt < 0) {
                        return (-1).toDouble();
                    }
                    final String sourceName = GDInstructionOperands.path(arg.substring(0, splitAt).trim());
                    final dynamic items = this.variables.get(this.scope(sourceName), sourceName);
                    if (!jClassName(items).isArray()) {
                        return (-1).toDouble();
                    }
                    final double sought = this.number(arg.substring(jint(splitAt + 1)));
                    for (int at = 0; at < Array.getLength(items); at++) {
                        final dynamic item = Array.get(items, at);
                        if ((item is num) && JBox.doubleValue(((item as num))) == sought) {
                            return (at).toDouble();
                        }
                    }
                    return (-1).toDouble();
                case "Inventory::Count":
                case "Inventories::ItemCount":
                case "Inventories::this.gdUtil.ItemCount":
                case "Inventories::ItemCapacity":
                case "Inventories::this.gdUtil.ItemCapacity":
                    final int separator = GDInstructionOperands.operator(arg, ",");
                    if (separator < 0) {
                        return 0.0;
                    }
                    final String inventoryName = this.text(arg.substring(0, separator));
                    final String itemName = this.text(arg.substring(jint(separator + 1)));
                    if (itemName.isEmpty) {
                        return 0.0;
                    }
                    return this.numericVariable(this.scene, "Inventories." + jstr(inventoryName) + "." + jstr(itemName) + jstr(((function.endsWith("ItemCapacity") ? ".Capacity" : ".Count"))));
                case "SceneInstancesCount":
                    return (this.countInstances(GDInstructionOperands.path(arg), false)).toDouble();
                case "PickedInstancesCount":
                    return (this.countInstances(GDInstructionOperands.path(arg), true)).toDouble();
                case "VariableChildCount":
                    return (this.variables.count(this.scope(arg), (arg.contains("][") ? this.structurePath(arg) : GDInstructionOperands.path(arg)))).toDouble();
                case "GlobalVariableChildCount":
                    return (this.variables.count(this.game, GDInstructionOperands.path(arg))).toDouble();
                default:
                    final int dot = JString.indexOf(function, 46);
                    if (dot > 0) {
                        final String name = function.substring(0, dot);
                        final String method = function.substring(jint(dot + 1));
                        late GDGameLayer layer;
                        if (this.selected < this.selection.size() && (name == this.selection.get(this.selected).gdObject.name)) {
                            layer = this.selection.get(this.selected);
                        } else {
                            this.collect(name, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            layer = this.sourceLayer(this.other);
                        }
                        final int behaviorSeparator = JString.indexOf(method, "::");
                        if (!identical(layer.dialogueBox, GDDialogueBox.EMPTY)) {
                            if ((method == "LineCount")) {
                                return (layer.dialogueBox.lineCount()).toDouble();
                            }
                            if ((method == "CurrentLineIndex")) {
                                return (layer.dialogueBox.lineIndex()).toDouble();
                            }
                        }
                        if (!identical(layer.weaponHud, GDWeaponHud.EMPTY) && (method == "ActiveSlot")) {
                            return (layer.weaponHud.selected()).toDouble();
                        }
                        if (method.startsWith("FireBullet::")) {
                            final String stat = GDInstructionOperands.term(method.substring("FireBullet::".length));
                            if ((stat == "ReloadTimeLeft")) {
                                return JMath.maxDouble(0.0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"));
                            }
                            if ((stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload") || (stat == "AmmoQuantity") || (stat == "ReloadDuration")) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." + jstr(stat));
                            }
                        }
                        if (!identical(layer.upgradePicker, GDUpgradePicker.EMPTY)) {
                            if ((method == "RerollCount") || (method == "this.gdUtil.RerollCount")) {
                                return (layer.upgradePicker.rerolls).toDouble();
                            }
                            if ((method == "CardCount") || (method == "this.gdUtil.CardCount")) {
                                return (layer.upgradePicker.count()).toDouble();
                            }
                        }
                        if (method.startsWith("PlayingCard::")) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if (behaviorSeparator > 0 && method.endsWith("Id") && arg.isEmpty) {
                            final String behavior = method.substring(0, jint(behaviorSeparator + 2));
                            final String property = GDInstructionOperands.term(method.substring(jint(behaviorSeparator + 2)));
                            return this.numericVariable(layer.gdObject, jstr(behavior) + jstr(property));
                        }
                        if ((method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress")) {
                            return this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime());
                        }
                        if (("JoystickAngle" == method) || ("JoystickForce" == method) || ("StickAngle" == method)) {
                            return this.state.joystick(layer, !("JoystickForce" == method));
                        }
                        if (("StickForce" == method) && (layer.gdObject is SoftJoystickInterface)) {
                            return this.state.joystick(layer, false);
                        }
                        if ((method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return this.state.platforms.maximumSpeed(layer);
                        }
                        if (method.startsWith("PlatformerObject::")) {
                            final String setting = JString.replace(method.substring(jint(behaviorSeparator + 2)), "this.gdUtil.", "");
                            switch (setting) {
                                case "Gravity":
                                    return this.state.platforms.gravity(layer);
                                case "MaxFallingSpeed":
                                    return this.state.platforms.maxFall(layer);
                                case "JumpSustainTime":
                                    return this.state.platforms.sustain(layer);
                                case "JumpSpeed":
                                    return this.state.platforms.jumpSpeed(layer);
                            }
                        }
                        if (method.startsWith("PlatformerEvaluator::")) {
                            final String measurement = JString.replace(method.substring(jint(behaviorSeparator + 2)), "this.gdUtil.", "");
                            final int jumpSeparator = GDInstructionOperands.operator(arg, ",");
                            if ((measurement == "JumpPeakY") || (measurement == "JumpPeakTime")) {
                                return this.state.platforms.evaluateJump(layer, measurement, 0.0, this.number(arg));
                            }
                            if (jumpSeparator >= 0 && ((measurement == "JumpY") || (measurement == "JumpUpTime") || (measurement == "JumpDownTime"))) {
                                return this.state.platforms.evaluateJump(layer, measurement, this.number(arg.substring(0, jumpSeparator)), this.number(arg.substring(jint(jumpSeparator + 1))));
                            }
                        }
                        if (method.endsWith("::CurrentSpeed") || method.endsWith("::this.gdUtil.CurrentSpeed")) {
                            return this.state.platforms.horizontalSpeed(layer);
                        }
                        if (method.startsWith("Physics2::") || method.startsWith("Physics2Behavior::")) {
                            final String property = JString.replace(method.substring(jint(JString.indexOf(method, "::") + 2)), "this.gdUtil.", "");
                            if ((property == "TimeScale")) {
                                return this.state.physics().timeScale();
                            }
                            if (property.contains("Joint") && !(property == "JointReactionForce")) {
                                return this.state.physics().jointValue(property, JMath.toInt32(this.number(arg)));
                            }
                            if ((property == "Mass")) {
                                return this.state.physics().mass(layer);
                            }
                            if ((property == "MassCenterX")) {
                                return this.state.physics().massCenter(layer, true);
                            }
                            if ((property == "MassCenterY")) {
                                return this.state.physics().massCenter(layer, false);
                            }
                            if ((property == "LinearVelocityAngle")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return JMath.toDegrees(JMath.atan2(this.state.physics().velocity(layer, false), this.state.physics().velocity(layer, true)));
                            }
                            if ((property == "LinearVelocity") || (property == "LinearVelocityLength")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return JMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false));
                            }
                            if ((property == "LinearVelocityX") || (property == "LinearVelocityY")) {
                                if (this.state.physics().ready()) {
                                    return this.state.physics().velocity(layer, property.endsWith("X"));
                                }
                            }
                        }
                        if (method.endsWith("::JointReactionForce") || method.endsWith("::this.gdUtil.JointReactionForce")) {
                            return this.state.physics().reactionForce(JMath.toInt32(this.number(arg)));
                        }
                        if (method.startsWith("RectangleMovement::")) {
                            return layer.rectanglePath.value(JString.replace(method.substring(jint(JString.lastIndexOf(method, 58) + 1)), "this.gdUtil.", ""));
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("MovementAngle")) {
                            return this.state.curves.angle(layer);
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("Speed")) {
                            return this.state.curves.speed(layer);
                        }
                        if (("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method)) {
                            return this.state.topDown.angle(layer);
                        }
                        if ((method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion")) {
                            return (layer.field.completion()).toDouble();
                        }
                        if (method.startsWith("MarchingSquaresBehavior::")) {
                            final String fieldMethod = GDInstructionOperands.term(method.substring(jint(JString.indexOf(method, "::") + 2)));
                            if (("CellWidth" == fieldMethod)) {
                                return layer.field.cellWidth();
                            }
                            if (("CellHeight" == fieldMethod)) {
                                return layer.field.cellHeight();
                            }
                            if (("ContourThreshold" == fieldMethod)) {
                                return layer.field.threshold();
                            }
                            if (("DimensionX" == fieldMethod)) {
                                return (layer.field.columns()).toDouble();
                            }
                            if (("DimensionY" == fieldMethod)) {
                                return (layer.field.rows()).toDouble();
                            }
                            if (("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod)) {
                                return 0.0;
                            }
                            if (("AreaRight" == fieldMethod)) {
                                return (layer.field.width()).toDouble();
                            }
                            if (("AreaBottom" == fieldMethod)) {
                                return (layer.field.height()).toDouble();
                            }
                            if (("NormalX" == fieldMethod) || ("NormalY" == fieldMethod) || ("NormalZ" == fieldMethod)) {
                                final int normalSeparator = GDInstructionOperands.operator(arg, ",");
                                return layer.field.normal(this.number(arg.substring(0, normalSeparator)), this.number(arg.substring(jint(normalSeparator + 1))), fieldMethod.codeUnitAt(6) - 88);
                            }
                            if (("FieldValue" == fieldMethod)) {
                                final int pointComma = GDInstructionOperands.operator(arg, ",");
                                return layer.field.valueAt(this.number(arg.substring(0, pointComma)), this.number(arg.substring(jint(pointComma + 1))));
                            }
                        }
                        if (method.contains("::") && !method.startsWith("DraggableSliderControl::") && !method.startsWith("Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if ((method == "Charges") || (method == "this.gdUtil.Charges")) {
                            return (layer.abilities.charges(this.text(arg))).toDouble();
                        }
                        if ((method == "ForceLength")) {
                            return this.state.eventForces.speed(layer);
                        }
                        if ((method == "ForceX") || (method == "ForceY")) {
                            return this.state.eventForces.component(layer, (method == "ForceX"), this.state.frameIndex());
                        }
                        if ((method == "ForceAngle")) {
                            return this.state.eventForces.angle(layer);
                        }
                        if ((method == "ObjectTimerElapsedTime")) {
                            return this.state.readObjectTimer(layer, this.text(arg));
                        }
                        if ((method == "AngleToObject")) {
                            this.collect(arg.trim(), this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            final GDObject center = this.sourceLayer(this.other).gdObject;
                            return JMath.toDegrees(JMath.atan2((jint(center.CenterY() - (layer.gdObject.CenterY() as int))).toDouble(), (jint(center.CenterX() - (layer.gdObject.CenterX() as int))).toDouble()));
                        }
                        if ((method == "AngleToPosition")) {
                            final int angleSeparatorForPoint = GDInstructionOperands.operator(arg, ",");
                            return JMath.toDegrees(JMath.atan2(this.number(arg.substring(jint(angleSeparatorForPoint + 1))) - (layer.gdObject.CenterY()).toDouble(), this.number(arg.substring(0, angleSeparatorForPoint)) - (layer.gdObject.CenterX()).toDouble()));
                        }
                        if ((method == "VariableChildCount")) {
                            return (this.variables.count(layer.gdObject, GDInstructionOperands.path(arg))).toDouble();
                        }
                        if ((method == "Sprite")) {
                            return (layer.getIndexedAnimationInterface().getFrame()).toDouble();
                        }
                        if ((method == "XOffset")) {
                            return layer.textureOffsetX;
                        }
                        if ((method == "YOffset")) {
                            return layer.textureOffsetY;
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
                            return (layer.isMovingX()).toDouble();
                        }
                        if (("Physics2::this.gdUtil.LinearVelocityY" == method)) {
                            return (layer.isMovingY()).toDouble();
                        }
                        if (("DistanceToPosition" == method)) {
                            final int distanceComma = GDInstructionOperands.operator(arg, ",");
                            return JMath.hypot(this.number(arg.substring(0, distanceComma)) - (layer.gdObject.CenterX()).toDouble(), this.number(arg.substring(jint(distanceComma + 1))) - (layer.gdObject.CenterY()).toDouble());
                        }
                        if (("Distance" == method)) {
                            this.collect(arg, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            final GDObject target = this.other.get(0).gdObject;
                            return JMath.hypot((jint(target.CenterX() - (layer.gdObject.CenterX() as int))).toDouble(), (jint(target.CenterY() - (layer.gdObject.CenterY() as int))).toDouble());
                        }
                        if (("ChosenLevel" == method)) {
                            return (layer.selector.chosen).toDouble();
                        }
                        if (("ItemLevel" == method)) {
                            return (layer.shop.level(this.text(arg))).toDouble();
                        }
                        if (("Money" == method)) {
                            return (layer.shop.money(this.text(arg))).toDouble();
                        }
                        if (("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method)) {
                            return layer.gdObject.scaleX;
                        }
                        if (("Value" == method) || ("this.gdUtil.Value" == method)) {
                            return this.state.panelControls.get(layer);
                        }
                        if (("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method)) {
                            return this.state.sliderValues.getOrDefault(layer, 0.0);
                        }
                        if ((("PointX" == method) || ("PointY" == method)) && this.state.hasPhysics() && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), ("PointX" == method));
                        }
                        if (("PointX" == method) || ("PointY" == method)) {
                            final bool horizontal = ("PointX" == method);
                            final String point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg));
                            if (this.state.hasOffsetOrigin(layer.gdObject, point) && !this.state.platforms.usesLayerBounds(layer)) {
                                return (this.state.spriteWorldPoint(layer.gdObject, point, horizontal)).toDouble();
                            }
                            final int coordinate = this.state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY));
                            final double scale = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY);
                            final int offset = jsaturate(JMath.round(jfloat((scale).abs() * jfloat((coordinate).toDouble()))));
                            final int dimension = (horizontal ? layer.gdObject.width : layer.gdObject.height);
                            return (jint(((horizontal ? layer.getXP() : layer.getYP())) + ((scale < 0.0 ? jint(dimension - offset) : offset)))).toDouble();
                        }
                        return this.expressionProperty(layer.gdObject, method);
                    }
            }
            throw JException('IllegalArgumentException', "Unsupported numeric expression " + jstr(expression));
        }
        if (this.arguments.containsKey(expression)) {
            return Double.parseDouble(jToString(this.arguments.get(expression)));
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return this.state.eventNumbers.get(expression);
        }
        final int arrayStart = JString.indexOf(expression, 91);
        final int arrayEnd = JString.indexOf(expression, "].", jint(arrayStart + 1));
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state.structureStrings.isEmpty()) {
            final String arrayName = GDInstructionOperands.path(expression.substring(0, arrayStart));
            final int item = JMath.toInt32(this.number(expression.substring(jint(arrayStart + 1), arrayEnd)));
            final String key = jstr(arrayName) + jchar(91) + jstr(item) + expression.substring(arrayEnd);
            if (this.state.structureStrings.containsKey(key)) {
                final String valueText = this.state.structureStrings.get(key);
                return (valueText.isEmpty ? 0.0 : Double.parseDouble(valueText));
            }
        }
        final int dot = JString.indexOf(expression, 46);
        if (dot > 0 && !expression.startsWith("this.")) {
            this.collect(expression.substring(0, dot), this.other);
            if (!this.other.isEmpty()) {
                final GDObject owner = this.sourceLayer(this.other).gdObject;
                final String path = expression.substring(jint(dot + 1));
                final int bracket = JString.indexOf(path, 91);
                if (bracket > 0 && path.endsWith("]")) {
                    final String fieldName = path.substring(0, bracket);
                    if (!this.variables.has(owner, fieldName)) {
                        return 0.0;
                    }
                    final dynamic array = this.variables.get(owner, fieldName);
                    final int index = JMath.toInt32(this.number(path.substring(jint(bracket + 1), path.length - 1)));
                    if (!jClassName(array).isArray() || index < 0 || index >= Array.getLength(array)) {
                        return 0.0;
                    }
                    return Double.parseDouble(jToString(Array.get(array, index)));
                }
                return this.numericVariable(owner, path);
            }
        }
        final int bracketStart = JString.indexOf(expression, 91);
        if (bracketStart > 0 && expression.endsWith("]")) {
            final String container = expression.substring(0, bracketStart);
            final dynamic parent = this.scope(container);
            final String field = GDInstructionOperands.path(container);
            if (!this.variables.has(parent, field)) {
                return 0.0;
            }
            final dynamic values = this.variables.get(parent, field);
            if (!jClassName(values).isArray() && expression.substring(bracketStart).contains(".")) {
                return this.numericVariable(parent, this.structurePath(expression));
            }
            final int nested = JString.indexOf(expression, "][", jint(bracketStart + 1));
            if (nested > 0 && (values is List<List<String?>?>)) {
                final int row = JMath.toInt32(this.number(expression.substring(jint(bracketStart + 1), nested)));
                final int col = JMath.toInt32(this.number(expression.substring(jint(nested + 2), expression.length - 1)));
                final List<List<String?>?> rows = (values as List<List<String?>?>);
                if (row < 0 || row >= rows.length || col < 0 || col >= rows[row]!.length) {
                    return 0.0;
                }
                return Double.parseDouble((rows[row]![col] as dynamic));
            }
            final int index = JMath.toInt32(this.number(expression.substring(jint(bracketStart + 1), expression.length - 1)));
            if (!jClassName(values).isArray() || index < 0 || index >= Array.getLength(values)) {
                return 0.0;
            }
            final dynamic entry = Array.get(values, index);
            if (entry == null) {
                return 0.0;
            }
            if ((entry is num)) {
                return JBox.doubleValue((entry));
            }
            return Double.parseDouble(jToString(entry));
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression));
    }
}

class PositionFilter {
    late String target;
    bool horizontal = false;
    dynamic op;
    late String threshold;
    bool inverted = false;

    // Java field initializers run after the base constructor
    void initFieldsPositionFilter() {
        
        
        
        
        
    }
        

        PositionFilter(String target, bool horizontal, String op, String threshold, bool inverted) {
            this.initFieldsPositionFilter();
            this.target = target;
            this.horizontal = horizontal;
            this.op = op;
            this.threshold = threshold;
            this.inverted = inverted;
        }
}


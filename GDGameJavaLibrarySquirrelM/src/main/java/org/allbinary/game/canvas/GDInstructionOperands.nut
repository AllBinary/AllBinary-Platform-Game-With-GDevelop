// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands extends ::JObject {
    static jclassname = "GDInstructionOperands";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDInstructionOperands"];
    scene = null;
    game = null;
    state = null;
    variables = null;
    util = null;
    arguments = null;
    selection = null;
    other = null;
    context = null;
    selected = 0;
    nearestNode = 0;
    instanceFilters = null;
    pointerSource = false;
    pointerSelection = null;
    countLayers = null;
    positionFilters = null;
    pointOffsetX = 0;
    pointOffsetY = 0;

    function initFields_GDInstructionOperands() {
        ;
        ;
        ;
        ;
        this.util = ::GDUtil.getInstance_0();
        this.arguments = ::HashMap().jinit_HashMap_0();
        this.selection = ::ArrayList().jinit_ArrayList_0();
        this.other = ::ArrayList().jinit_ArrayList_0();
        this.context = jnewarray(0, null);
        ;
        this.nearestNode = jint(-1);
        this.instanceFilters = ::GDInstructionOperands.staticGet_NO_FILTERS();
        ;
        this.pointerSelection = "";
        this.countLayers = ::ArrayList().jinit_ArrayList_0();
        this.positionFilters = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
    }
    function staticGet_RANKS_PER_SUIT() {
        if (!("GDInstructionOperands.RANKS_PER_SUIT" in ::jstatic)) ::jstatic["GDInstructionOperands.RANKS_PER_SUIT"] <- 13;
        return ::jstatic["GDInstructionOperands.RANKS_PER_SUIT"];
    }
    function staticSet_RANKS_PER_SUIT(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        ::jstatic["GDInstructionOperands.RANKS_PER_SUIT"] <- value;
        return value;
    };
    function staticGet_SUITS() {
        if (!("GDInstructionOperands.SUITS" in ::jstatic)) ::jstatic["GDInstructionOperands.SUITS"] <- 4;
        return ::jstatic["GDInstructionOperands.SUITS"];
    }
    function staticSet_SUITS(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        ::jstatic["GDInstructionOperands.SUITS"] <- value;
        return value;
    };
    function staticGet_GRID_NEIGHBORS() {
        if (!("GDInstructionOperands.GRID_NEIGHBORS" in ::jstatic)) ::jstatic["GDInstructionOperands.GRID_NEIGHBORS"] <- "__Minesweeper.Neighbors";
        return ::jstatic["GDInstructionOperands.GRID_NEIGHBORS"];
    }
    function staticSet_GRID_NEIGHBORS(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        ::jstatic["GDInstructionOperands.GRID_NEIGHBORS"] <- value;
        return value;
    };
    function staticGet_NO_FILTERS() {
        if (::GDInstructionOperands.jclinitstate[0] != 3) {
            jclinit(::GDInstructionOperands);
            if (!("GDInstructionOperands.NO_FILTERS" in ::jstatic)) {
                ::jstatic["GDInstructionOperands.NO_FILTERS"] <- null;
                ::jstatic["GDInstructionOperands.NO_FILTERS"] <- jnewarray(0, 0);
            }
        }
        return ::jstatic["GDInstructionOperands.NO_FILTERS"];
    }
    function staticSet_NO_FILTERS(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        ::jstatic["GDInstructionOperands.NO_FILTERS"] <- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GDInstructionOperands, ["RANKS_PER_SUIT", "SUITS", "GRID_NEIGHBORS", "NO_FILTERS"]);
    }
    

    function cardColor_1(id) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        return ((id <= (jint(jint(2 * ::GDInstructionOperands.staticGet_RANKS_PER_SUIT()) - 1)).tofloat()) ? "Red" : "Black");
    }
    

    function cardId_2(layer, behavior) {
        local path = (("__behavior." + behavior) + ".CardId");
        if (!this.variables.has_2(layer.gdObject, path)) {
            return 0.0;
        }
        return this.numericVariable_2(layer.gdObject, path);
    }
    

    function setCardId_3(layer, behavior, id) {
        this.variables.set_3(layer.gdObject, (("__behavior." + behavior) + ".CardId"), id);
    }
    

    function cardNumber_2(id, member) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        if ("Value".equals_1(member)) {
            return (id % (::GDInstructionOperands.staticGet_RANKS_PER_SUIT()).tofloat());
        }
        if ("SuiteId".equals_1(member)) {
            return ::Math.floor_1((id / ((::GDInstructionOperands.staticGet_RANKS_PER_SUIT()).tofloat()).tofloat()));
        }
        if ("Id".equals_1(member)) {
            return id;
        }
        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unknown card property " + member));
    }
    

    function checkCard_4(layer, type, behavior, expression) {
        local id = this.cardId_2(layer, behavior);
        if (type.endsWith_1("::CheckColor")) {
            return ::GDInstructionOperands.cardColor_1(id).equals_1(this.text_1(expression));
        }
        return (::GDInstructionOperands.cardNumber_2(id, type.substring_1(jint(type.lastIndexOf_1("::Check") + 7))) == this.number_1(expression));
    }
    

    function sourceLayer_1(candidates) {
        if (this.pointerSource) {
            foreach (candidate in ::jforeach(candidates)) {
                if (this.state.overPointer_3(candidate, this.util.MouseX_0(), this.util.MouseY_0())) {
                    return candidate;
                }
            }
        }
        if (((this.nearestNode >= 0) && this.state.nearestByNode.containsKey_1(this.nearestNode))) {
            local nearest = this.state.nearestByNode.get_1(this.nearestNode);
            if (candidates.contains_1(nearest)) {
                return nearest;
            }
        }
        if (((this.selected < this.selection.size_0()) && candidates.contains_1(this.selection.get_1(this.selected)))) {
            return this.selection.get_1(this.selected);
        }
        foreach (candidate in ::jforeach(this.context)) {
            if (((candidate != null) && candidates.contains_1(candidate))) {
                return candidate;
            }
        }
        return candidates.get_1(0);
    }
    

    function addPositionFilter_5(target, horizontal, op, threshold, inverted) {
        this.positionFilters.add_1(::GDInstructionOperands_PositionFilter().jinit_GDInstructionOperands_PositionFilter_5(target, horizontal, op, threshold, inverted));
    }
    

    function pickedCount_2(target, candidates) {
        if (this.positionFilters.isEmpty_0()) {
            return candidates.size_0();
        }
        local count = 0;
        foreach (candidate in ::jforeach(candidates)) {
            local picked = true;
            foreach (filter in ::jforeach(this.positionFilters)) {
                if (filter.target.equals_1(target)) {
                    local position = ((filter.horizontal ? candidate.gdObject.X_0() : candidate.gdObject.Y_0())).tofloat();
                    if ((filter.inverted == ::GDInstructionOperands.compare_3(position, filter.op, this.number_1(filter.threshold)))) {
                        picked = false;
                        break;
                    }
                }
            }
            if (picked) {
                count += (count != 2147483647 ? 1 : -4294967295);
            }
        }
        return count;
    }
    

    function countInstances_2(target, picked) {
        if (picked) {
            this.collect_2(target, this.countLayers);
        } else {
            this.collectScene_2(target, this.countLayers);
        }
        return (picked ? this.pickedCount_2(target, this.countLayers) : this.countLayers.size_0());
    }
    

    function jinit_GDInstructionOperands_2(scene, game) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        base.jinit_JObject_0();
        this.initFields_GDInstructionOperands();
        this.scene = scene;
        this.game = game;
        this.state = scene.instructions;
        this.variables = this.state.variables;
        return this;
    }
    

    function collect_2(name, list) {
        this.collectScene_2(name, list);
        if ((!this.pointerSelection.isEmpty_0() && this.pointerSelection.equals_1(name))) {
            for (local n = jint(list.size_0() - 1); (n >= 0); n--) {
                if (!this.state.overPointer_3(list.get_1(n), this.util.MouseX_0(), this.util.MouseY_0())) {
                    list.remove_1(n);
                }
            }
        }
        foreach (node in ::jforeach(this.instanceFilters)) {
            this.state.picks_1(node).restrict_1(list);
        }
    }
    

    function copyGridFields_3(source, target, fields) {
        if (((((source == null) || (target == null)) || source.isDestroyed_0()) || target.isDestroyed_0())) {
            return false;
        }
        foreach (field in ::jforeach(fields)) {
            if (!source.gdObject.name.equals_1(field[0])) {
                continue;
            }
            local path = field[1];
            local value = (this.variables.has_2(source.gdObject, path) ? this.variables.get_2(source.gdObject, path) : field[2]);
            this.variables.set_3(target.gdObject, path, value);
        }
        return true;
    }
    

    function collectScene_2(name, list) {
        list.clear_0();
        if (this.state.releasedGroups.containsKey_1(name)) {
            local picked = this.state.releasedGroups.get_1(name);
            if (!picked.isDestroyed_0()) {
                list.add_1(picked);
            }
            return;
        }
        this.variables.collect_3(this.scene, name, list);
        if (list.isEmpty_0()) {
            this.variables.collect_3(this.game, name, list);
        }
    }
    

    function owner_1(path) {
        local dot = path.indexOf_1('.');
        local bracket = path.indexOf_1('[');
        local end = ((bracket < 0) ? dot : ((dot < 0) ? bracket : ::Math.min_2(dot, bracket)));
        local root = ((end < 0) ? path : path.substring_2(0, end));
        if ((!this.variables.has_2(this.scene, root) && this.variables.has_2(this.game, root))) {
            return this.game;
        }
        return this.scene;
    }
    

    function unquote_1(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        if ((((value.length_0() >= 2) && value.startsWith_1("\"")) && value.endsWith_1("\""))) {
            local literal = value.substring_2(1, jint(value.length_0() - 1));
            if ((literal.indexOf_1('\\') < 0)) {
                return literal;
            }
            local text = ::StringBuilder().jinit_StringBuilder_0();
            for (local i = 0; (i < literal.length_0()); i++) {
                local ch = literal.charAt_1(i);
                if (((ch == '\\') && (jint(i + 1) < literal.length_0()))) {
                    local escaped = literal.charAt_1((++i == 2147483648 ? (i -= 4294967296) : i));
                    if (((escaped != '\\') && (escaped != '"'))) {
                        text.append_1(jcharstr('\\'));
                    }
                    text.append_1(jcharstr(escaped));
                } else {
                    text.append_1(jcharstr(ch));
                }
            }
            return text.toString_0();
        }
        return value;
    }
    

    function compare_3(left, op, right) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        switch (op) {
        case "=":
        case "==":
                return (left == right);
        case "!=":
        case "<>":
                return (left != right);
        case "<":
                return (left < right);
        case "<=":
                return (left <= right);
        case ">":
                return (left > right);
        case ">=":
                return (left >= right);
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Comparison " + op));
        }
    }
    

    function expressionProperty_2(anyType, name) {
        return ::GDInstructionOperands.property_2(anyType, name);
    }
    

    function halfExtent_2(anyType, horizontal) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local width = ((horizontal ? anyType.width : anyType.height)).tofloat();
        local height = ((horizontal ? anyType.height : anyType.width)).tofloat();
        local angle = (jint(anyType.Angle_0()) % 180);
        if ((angle == 0)) {
            return (width * 0.5);
        }
        if ((::Math.abs_1(angle) == 90)) {
            return (height * 0.5);
        }
        local radians = ::Math.toRadians_1(angle);
        return ((((::Math.abs_1(::Math.cos_1(radians)) * width) + (::Math.abs_1(::Math.sin_1(radians)) * height))) * 0.5);
    }
    

    function edgeCoordinate_2(layer, side) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local horizontal = ("BoundingBoxLeft".equals_1(side) || "BoundingBoxRight".equals_1(side));
        return (::GDInstructionOperands.property_2(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX_0() : layer.spriteOriginY_0())));
    }
    

    function movingCenter_2(layer, horizontal) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local origin = (horizontal ? layer.spriteOriginX_0() : layer.spriteOriginY_0());
        if ((origin == 0)) {
            return ::GDInstructionOperands.property_2(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        }
        return (((horizontal ? ((layer.gdObject.X_0()).tofloat() + ((layer.gdObject.width).tofloat() * 0.5)) : ((layer.gdObject.Y_0()).tofloat() + ((layer.gdObject.height).tofloat() * 0.5)))) - (origin).tofloat());
    }
    

    function distanceToClosestEdge_2(center, moving) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local x = ::GDInstructionOperands.movingCenter_2(moving, true);
        local y = ::GDInstructionOperands.movingCenter_2(moving, false);
        local left = ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxLeft");
        local right = ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxRight");
        local top = ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxTop");
        local bottom = ::GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxBottom");
        if (((((x >= left) && (x <= right)) && (y >= top)) && (y <= bottom))) {
            return ::Math.min_2(::Math.min_2((x - left), (right - x)), ::Math.min_2((y - top), (bottom - y)));
        }
        return ::Math.hypot_2((x - ::Math.max_2(left, ::Math.min_2(right, x))), (y - ::Math.max_2(top, ::Math.min_2(bottom, y))));
    }
    

    function rectangleObjects_1(name) {
        if (jinstanceof(this.arguments.get_1(name), "GDGameLayer")) {
            this.other.clear_0();
            this.other.add_1(this.arguments.get_1(name));
        } else {
            this.collect_2(name, this.other);
        }
    }
    

    function property_2(anyType, name) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        switch (name) {
        case "Opacity":
                return anyType.opacity;
        case "CurrentTime":
                return anyType.video.time_0();
        case "Duration":
                return anyType.video.duration_0();
        case "Volume":
                return anyType.video.volume_0();
        case "PlaybackSpeed":
                return 1.0;
        case "Width":
                return (anyType.width).tofloat();
        case "Height":
                return (anyType.height).tofloat();
        case "X":
                return (anyType.X_0()).tofloat();
        case "Y":
                return (anyType.Y_0()).tofloat();
        case "BoundingBoxLeft":
                return (((anyType.X_0()).tofloat() + ((anyType.width).tofloat() * 0.5)) - ::GDInstructionOperands.halfExtent_2(anyType, true));
        case "BoundingBoxTop":
                return (((anyType.Y_0()).tofloat() + ((anyType.height).tofloat() * 0.5)) - ::GDInstructionOperands.halfExtent_2(anyType, false));
        case "CenterX":
        case "BoundingBoxCenterX":
                return ((anyType.X_0()).tofloat() + ((anyType.width).tofloat() * ((0.5 - anyType.maskAnchorX))));
        case "CenterY":
        case "BoundingBoxCenterY":
                return ((anyType.Y_0()).tofloat() + ((anyType.height).tofloat() * ((0.5 - anyType.maskAnchorY))));
        case "BoundingBoxRight":
                return (((anyType.X_0()).tofloat() + ((anyType.width).tofloat() * 0.5)) + ::GDInstructionOperands.halfExtent_2(anyType, true));
        case "BoundingBoxBottom":
                return (((anyType.Y_0()).tofloat() + ((anyType.height).tofloat() * 0.5)) + ::GDInstructionOperands.halfExtent_2(anyType, false));
        case "Animation":
                return (anyType.animation).tofloat();
        case "AnimationSpeedScale":
                return anyType.timeScale;
        case "SpineObject::Animation":
        case "SpineObject::SpineObject::Animation":
                return anyType.animationMixingDuration;
        case "ZOrder":
                return (jint(anyType.zOrder - anyType.placementDepthBase)).tofloat();
        case "Direction":
                return (anyType.directionOrAngle_0()).tofloat();
        case "ScaleX":
                return anyType.scaleX;
        case "ScaleY":
                return anyType.scaleY;
        case "Angle":
                return (anyType.Angle_0()).tofloat();
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Object property " + name));
        }
    }
    

    function operator_2(expression, operators) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local depth = 0;
        local last = jint(-1);
        local quoted = false;
        for (local i = 0; (i < expression.length_0()); i++) {
            local ch = expression.charAt_1(i);
            if ((quoted && (ch == '\\'))) {
                i += (i != 2147483647 ? 1 : -4294967295);
                continue;
            }
            if ((ch == '"')) {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (((ch == '(') || (ch == '['))) {
                depth += (depth != 2147483647 ? 1 : -4294967295);
            }
            if (((ch == ')') || (ch == ']'))) {
                depth -= (depth != -2147483648 ? 1 : -4294967295);
            }
            if ((depth < 0)) {
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unbalanced expression " + expression));
            }
            if (((depth == 0) && (operators.indexOf_1(ch) >= 0))) {
                local previous = jint(i - 1);
                while (((previous >= 0) && ::Character.isWhitespace_1(expression.charAt_1(previous)))) {
                    previous -= (previous != -2147483648 ? 1 : -4294967295);
                }
                if (((previous < 0) || ("+-*/(".indexOf_1(expression.charAt_1(previous)) >= 0))) {
                    continue;
                }
                if (((((previous > 0) && ("eE".indexOf_1(expression.charAt_1(previous)) >= 0)) && ::Character.isDigit_1(expression.charAt_1(jint(previous - 1)))) && (((ch == '+') || (ch == '-'))))) {
                    continue;
                }
                last = i;
            }
        }
        if (((depth != 0) || quoted)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unbalanced expression " + expression));
        }
        return last;
    }
    

    function term_1(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local term = value.trim_0();
        if (term.startsWith_1("this.gdUtil.")) {
            return term.substring_1("this.gdUtil.".length_0());
        }
        if (term.startsWith_1("gdUtil.")) {
            return term.substring_1("gdUtil.".length_0());
        }
        return term;
    }
    

    function path_1(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local name = value.trim_0();
        if (name.startsWith_1("this.globals.")) {
            return name.substring_1("this.globals.".length_0());
        }
        if (name.startsWith_1("this.gameGlobals.")) {
            return name.substring_1("this.gameGlobals.".length_0());
        }
        if (name.startsWith_1("globals.")) {
            return name.substring_1("globals.".length_0());
        }
        if (name.startsWith_1("gameGlobals.")) {
            return name.substring_1("gameGlobals.".length_0());
        }
        if (name.startsWith_1("this.")) {
            return name.substring_1("this.".length_0());
        }
        return name;
    }
    

    function scope_1(expression) {
        if ((expression.startsWith_1("this.gameGlobals.") || expression.startsWith_1("gameGlobals."))) {
            return this.game;
        }
        if ((expression.startsWith_1("this.") || expression.startsWith_1("globals."))) {
            return this.scene;
        }
        return this.owner_1(expression);
    }
    

    function stringValue_1(value) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        if (jinstanceof(value, "Number")) {
            local number = value;
            if ((number.doubleValue_0() == (number.longValue_0()).tofloat())) {
                return ::Long.toString_1(number.longValue_0());
            }
        }
        return ::String.valueOf_1(value);
    }
    

    function variableText_2(owner, path) {
        local open = path.indexOf_1('[');
        if ((((open > 0) && path.endsWith_1("]")) && !path.contains_1("]["))) {
            local base_ = path.substring_2(0, open);
            if (this.variables.has_2(owner, base_)) {
                local array = this.variables.get_2(owner, base_);
                if (jgetclass(array).isArray_0()) {
                    local index = jd2i(this.number_1(path.substring_2(jint(open + 1), jint(path.length_0() - 1))));
                    if (((index < 0) || (index >= ::Array.getLength_1(array)))) {
                        return "";
                    }
                    return ::GDInstructionOperands.stringValue_1(::Array.get_2(array, index));
                }
            }
        }
        if (!this.variables.has_2(owner, path)) {
            return "";
        }
        return ::GDInstructionOperands.stringValue_1(this.variables.get_2(owner, path));
    }
    

    function channel_4(hue, saturation, lightness, offset) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local k = ((((offset).tofloat() + (hue / (30.0).tofloat()))) % 12.0);
        local amplitude = (saturation * ::Math.min_2(lightness, (1.0 - lightness)));
        local factor = ::Math.max_2(jint(-1), ::Math.min_2(1, ::Math.min_2((k - 3.0), (9.0 - k))));
        return jint(::Math.round_1((255.0 * ((lightness - (amplitude * factor))))));
    }
    

    function rgbMean_1(arguments) {
        local last = ::GDInstructionOperands.operator_2(arguments, ",");
        local first = ::GDInstructionOperands.operator_2(arguments.substring_2(0, last), ",");
        local low = ::GDRichText.rgb_1(this.text_1(arguments.substring_2(0, first)));
        local high = ::GDRichText.rgb_1(this.text_1(arguments.substring_2(jint(first + 1), last)));
        local ratio = this.number_1(arguments.substring_1(jint(last + 1)));
        local color = ::StringBuilder().jinit_StringBuilder_0();
        for (local shift = 16; (shift >= 0); shift -= (shift >= -2147483640 ? 8 : 8 - 4294967296)) {
            if ((shift < 16)) {
                color.append_1(jcharstr(';'));
            }
            local a = ((jint((low & 0xFFFFFFFF) >>> (shift & 31))) & 255);
            local b = ((jint((high & 0xFFFFFFFF) >>> (shift & 31))) & 255);
            color.append_1(::Math.max_2(0, ::Math.min_2(255, jint(::Math.round_1(((a).tofloat() + (ratio * ((jint(b - a))).tofloat())))))));
        }
        return color.toString_0();
    }
    

    function hslToRgb_1(arguments) {
        local last = ::GDInstructionOperands.operator_2(arguments, ",");
        if ((last <= 0)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Expected HSL components");
        }
        local first = ::GDInstructionOperands.operator_2(arguments.substring_2(0, last), ",");
        if (((first <= 0) || (::GDInstructionOperands.operator_2(arguments.substring_2(0, first), ",") >= 0))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Expected three HSL components");
        }
        local hue = ((((this.number_1(arguments.substring_2(0, first)) % 360.0) + 360.0)) % 360.0);
        local saturation = (::Math.max_2(0, ::Math.min_2(100, this.number_1(arguments.substring_2(jint(first + 1), last)))) / 100);
        local lightness = (::Math.max_2(0, ::Math.min_2(100, this.number_1(arguments.substring_1(jint(last + 1))))) / 100);
        return ((((jstr(::GDInstructionOperands.channel_4(hue, saturation, lightness, 0)) + ";") + jstr(::GDInstructionOperands.channel_4(hue, saturation, lightness, 8))) + ";") + jstr(::GDInstructionOperands.channel_4(hue, saturation, lightness, 4)));
    }
    

    function cameraLayer_1(arguments) {
        local comma = ::GDInstructionOperands.operator_2(arguments, ",");
        return this.text_1(((comma < 0) ? arguments : arguments.substring_2(0, comma)));
    }
    

    function structurePath_1(raw) {
        local path = ::GDInstructionOperands.path_1(raw);
        local result = ::StringBuilder().jinit_StringBuilder_0();
        local start = 0;
        local open = path.indexOf_1('[');
        while ((open >= 0)) {
            local end = path.indexOf_2(']', open);
            if ((end == jint(-1))) {
                return path;
            }
            local identifier = path.substring_2(jint(open + 1), end);
            local base_ = path.substring_2(0, open);
            local arrayOwner = this.owner_1(base_);
            if ((((start == 0) && this.variables.has_2(arrayOwner, base_)) && jgetclass(this.variables.get_2(arrayOwner, base_)).isArray_0())) {
                result.append_1(base_).append_1(jcharstr('.')).append_1(jd2i(this.number_1(identifier)));
            } else if (((identifier.indexOf_1('.') > 0) && !identifier.startsWith_1("\""))) {
                result.append_3(path, start, open).append_1(jcharstr('.')).append_1(this.text_1(identifier));
            } else if (this.arguments.containsKey_1(identifier)) {
                result.append_3(path, start, open).append_1(jcharstr('.')).append_1(this.arguments.get_1(identifier));
            } else if ((identifier.startsWith_1("\"") || identifier.endsWith_1(")"))) {
                result.append_3(path, start, open).append_1(jcharstr('.')).append_1(this.text_1(identifier));
            } else {
                result.append_3(path, start, open).append_1(jcharstr('.')).append_1(identifier);
            }
            start = jint(end + 1);
            open = path.indexOf_2('[', start);
        }
        return result.append_1(path.substring_1(start)).toString_0();
    }
    

    function objectText_2(name, field) {
        this.collect_2(name, this.other);
        if (this.other.isEmpty_0()) {
            return "";
        }
        local owner = this.sourceLayer_1(this.other).gdObject;
        return (this.variables.has_2(owner, field) ? this.variableText_2(owner, field) : "");
    }
    

    function choose_1(argument) {
        local choices = this.text_1(argument).split_2(",", jint(-1));
        return choices[this.util.Random_1(jint(choices.len() - 1))];
    }
    

    function parseChoice_1(raw) {
        if (::GDInstructionOperands.jclinitstate[0] != 3) jclinit(::GDInstructionOperands);
        local value = raw.trim_0();
        local index = ((value.startsWith_1("+") || value.startsWith_1("-")) ? 1 : 0);
        local start = index;
        while ((((index < value.length_0()) && (value.charAt_1(index) >= '0')) && (value.charAt_1(index) <= '9'))) {
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        local digits = jint(index - start);
        if (((index < value.length_0()) && (value.charAt_1(index) == '.'))) {
            index += (index != 2147483647 ? 1 : -4294967295);
            while ((((index < value.length_0()) && (value.charAt_1(index) >= '0')) && (value.charAt_1(index) <= '9'))) {
                index += (index != 2147483647 ? 1 : -4294967295);
                digits += (digits != 2147483647 ? 1 : -4294967295);
            }
        }
        if ((digits == 0)) {
            return ::Double.staticGet_NaN();
        }
        if (((index < value.length_0()) && (((value.charAt_1(index) == 'E') || (value.charAt_1(index) == 'e'))))) {
            local exp = (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1);
            if (((index < value.length_0()) && (((value.charAt_1(index) == '-') || (value.charAt_1(index) == '+'))))) {
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            local after = index;
            while ((((index < value.length_0()) && (value.charAt_1(index) >= '0')) && (value.charAt_1(index) <= '9'))) {
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            if ((index == after)) {
                index = exp;
            }
        }
        return ::Double.parseDouble_1(value.substring_2(0, index));
    }
    

    function digits_2(value, size) {
        local text = ::Long.toString_1(value);
        return ((text.length_0() < size) ? ("000".substring_2(0, jint(size - text.length_0())) + text) : text);
    }
    

    function text_1(value) {
        local expression = ::GDInstructionOperands.term_1(value);
        if ((expression.isEmpty_0() || expression.equals_1("EMPTY_STRING"))) {
            return "";
        }
        local plus = ::GDInstructionOperands.operator_2(expression, "+");
        if ((plus > 0)) {
            return (this.text_1(expression.substring_2(0, plus)) + this.text_1(expression.substring_1(jint(plus + 1))));
        }
        if (expression.startsWith_1("\"")) {
            return ::GDInstructionOperands.unquote_1(expression);
        }
        if (expression.endsWith_1(".ClickedButtonId()")) {
            local objectName = ::GDInstructionOperands.path_1(expression.substring_2(0, expression.indexOf_1(".ClickedButtonId()")));
            return this.state.titleClicks.getOrDefault_2(objectName, "");
        }
        local open = expression.indexOf_1('(');
        if (((open >= 0) && expression.endsWith_1(")"))) {
            local function_ = expression.substring_2(0, open);
            local arg = expression.substring_2(jint(open + 1), jint(expression.length_0() - 1)).trim_0();
            if (function_.startsWith_1("DialogueTree::")) {
                local operation = ::GDInstructionOperands.term_1(function_.substring_1("DialogueTree::".length_0()));
                if ("Option".equals_1(operation)) {
                    return this.state.dialogue.option_1(jd2i(this.number_1(arg)));
                }
                if ("OptionsCount".equals_1(operation)) {
                    return ::Integer.toString_1(this.state.dialogue.optionCount_0());
                }
                return this.state.dialogue.expression_2(operation, ::GDInstructionOperands.unquote_1(arg));
            }
            if ((((function_.endsWith_1(".PickedChoice") || function_.endsWith_1(".FocusedChoice")) || function_.endsWith_1(".Speaker")) || function_.endsWith_1(".Portrait"))) {
                this.collect_2(function_.substring_2(0, function_.indexOf_1('.')), this.other);
                if (!this.other.isEmpty_0()) {
                    local box = this.sourceLayer_1(this.other).dialogueBox;
                    if ((box != ::GDDialogueBox.staticGet_EMPTY())) {
                        if (function_.endsWith_1(".PickedChoice")) {
                            return box.picked_1(this.state.frameIndex_0());
                        }
                        if (function_.endsWith_1(".FocusedChoice")) {
                            return box.focusedChoice_0();
                        }
                        if (function_.endsWith_1(".Speaker")) {
                            return box.speaker_0();
                        }
                        return box.portrait_0();
                    }
                }
            }
            if (((function_.endsWith_1(".SelectedItem") || function_.endsWith_1(".LockedItemChoice")) || function_.endsWith_1(".FocusedItem"))) {
                this.collect_2(function_.substring_2(0, function_.indexOf_1('.')), this.other);
                if (this.other.isEmpty_0()) {
                    return "";
                }
                local owner = this.sourceLayer_1(this.other);
                if ((owner.characterSelector != ::GDCharacterSelector.staticGet_EMPTY())) {
                    if (function_.endsWith_1(".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice_0();
                    }
                    if (function_.endsWith_1(".FocusedItem")) {
                        return owner.characterSelector.focused_0();
                    }
                    return owner.characterSelector.selected_0();
                }
                return this.variableText_2(owner.gdObject, "SelectedItemId");
            }
            if (((function_.endsWith_1(".ItemIcon") || function_.endsWith_1(".EquippedItem")) || function_.endsWith_1(".FailureReason"))) {
                this.collect_2(function_.substring_2(0, function_.indexOf_1('.')), this.other);
                if (this.other.isEmpty_0()) {
                    return "";
                }
                local shop = this.other.get_1(0).shop;
                if (function_.endsWith_1(".FailureReason")) {
                    return shop.failure_0();
                }
                return (function_.endsWith_1(".ItemIcon") ? shop.image_1(this.text_1(arg)) : shop.equipped_1(this.text_1(arg)));
            }
            if ((function_.equals_1("SettingsDialog::ChoiceValue") || function_.equals_1("SettingsDialog::this.gdUtil.ChoiceValue"))) {
                return this.state.dialogs.label_1(this.text_1(arg));
            }
            if ((function_.contains_1(".Swipe::") && function_.endsWith_1("Average4Direction"))) {
                return this.state.objectSwipe.average_1(false);
            }
            if ((function_.contains_1(".Swipe::") && function_.endsWith_1("Average8Direction"))) {
                return this.state.objectSwipe.average_1(true);
            }
            switch (function_) {
            case "":
                    return this.text_1(arg);
            case "FileSystem.DesktopPath":
            case "FileSystem::DesktopPath":
            case "FileSystem::this.gdUtil.DesktopPath":
                    return ::GDDirectories.getInstance_0().desktopPath_0();
            case "FileSystem.DocumentsPath":
            case "FileSystem::DocumentsPath":
            case "FileSystem::this.gdUtil.DocumentsPath":
                    return ::GDDirectories.getInstance_0().documentsPath_0();
            case "FileSystem.PathDelimiter":
            case "FileSystem::PathDelimiter":
            case "FileSystem::this.gdUtil.PathDelimiter":
                    return ::String.valueOf_1(jcharstr(::FileSystem.PathDelimiter_0()));
            case "FileSystem.UserHomePath":
            case "FileSystem::UserHomePath":
            case "FileSystem::this.gdUtil.UserHomePath":
                    return ::FileSystem.UserHomePath_0();
            case "FileSystem.DirectoryName":
            case "FileSystem::DirectoryName":
            case "FileSystem::this.gdUtil.DirectoryName":
                    return ::FileSystem.DirectoryName_1(this.text_1(arg));
            case "FileSystem.ExtensionName":
            case "FileSystem::ExtensionName":
            case "FileSystem::this.gdUtil.ExtensionName":
                    return ::FileSystem.ExtensionName_1(this.text_1(arg));
            case "LastPressedKey":
                    return this.state.lastPressedKey_0();
            case "Toolbar::SelectedTool":
            case "Toolbar::this.gdUtil.SelectedTool":
                    return this.state.selectedTool;
            case "NewLine":
                    return "\n";
            case "GetArgumentAsString":
                    return ::GDInstructionOperands.stringValue_1(this.arguments.getOrDefault_2(::GDInstructionOperands.unquote_1(arg), ""));
            case "VariableString":
                    return this.variableText_2(this.scope_1(arg), (arg.contains_1("[") ? this.structurePath_1(arg) : ::GDInstructionOperands.path_1(arg)));
            case "GlobalVariableString":
                    local globalTextPath = ((arg.contains_1("][") || arg.contains_1(".")) ? this.structurePath_1(arg) : ::GDInstructionOperands.path_1(arg));
                    if (this.game.implicitStructureStrings.containsKey_1(globalTextPath)) {
                        return this.game.implicitStructureStrings.get_1(globalTextPath);
                    }
                    return this.variableText_2(this.game, globalTextPath);
            case "Choose::RandomString":
            case "Choose::this.gdUtil.RandomString":
                    return this.choose_1(arg);
            case "ArrayTools::Join":
            case "ArrayTools::this.gdUtil.Join":
                    local comma = ::GDInstructionOperands.operator_2(arg, ",");
                    local source = arg.substring_2(0, comma).trim_0();
                    local values = this.variables.get_2(this.scope_1(source), ::GDInstructionOperands.path_1(source));
                    if (!(jinstanceof(values, ""))) {
                        return "";
                    }
                    return ::String.join_2(this.text_1(arg.substring_1(jint(comma + 1))), values);
            case "StrReplaceAll":
            case "StrReplaceOne":
                    local last = ::GDInstructionOperands.operator_2(arg, ",");
                    local first = ::GDInstructionOperands.operator_2(arg.substring_2(0, last), ",");
                    local whole = this.text_1(arg.substring_2(0, first));
                    local find = this.text_1(arg.substring_2(jint(first + 1), last));
                    local replacement = this.text_1(arg.substring_1(jint(last + 1)));
                    if (function_.equals_1("StrReplaceAll")) {
                        return whole.replace_2(find, replacement);
                    }
                    local found = whole.indexOf_1(find);
                    return ((found < 0) ? whole : ((whole.substring_2(0, found) + replacement) + whole.substring_1(jint(found + find.length_0()))));
            case "SubStr":
                    local end = ::GDInstructionOperands.operator_2(arg, ",");
                    local split = ::GDInstructionOperands.operator_2(arg.substring_2(0, end), ",");
                    local original = this.text_1(arg.substring_2(0, split));
                    local begin = ::Math.min_2(original.length_0(), ::Math.max_2(0, jd2i(this.number_1(arg.substring_2(jint(split + 1), end)))));
                    local length = ::Math.max_2(0, jd2i(this.number_1(arg.substring_1(jint(end + 1)))));
                    return original.substring_2(begin, (begin + ::Math.min_2(length, jint(original.length_0() - begin))));
            case "VoiceRecognition::RetrieveStatus":
            case "VoiceRecognition::this.gdUtil.RetrieveStatus":
                    return this.state.voiceRecognition.status_0();
            case "VoiceRecognition::RetrieveError":
            case "VoiceRecognition::this.gdUtil.RetrieveError":
                    return this.state.voiceRecognition.error_0();
            case "VoiceRecognition::RetrievetResultText":
            case "VoiceRecognition::this.gdUtil.RetrievetResultText":
                    return this.state.voiceRecognition.result_0();
            case "Gamepads::this.gdUtil.GamepadType":
                    return this.state.gamepadType_1(jd2i(this.number_1(arg)));
            case "Gamepads::this.gdUtil.LastButtonString":
                    local layoutComma = ::GDInstructionOperands.operator_2(arg, ",");
                    return this.state.lastGamepadButton_2(jd2i(this.number_1(arg.substring_2(0, layoutComma))), this.text_1(arg.substring_1(jint(layoutComma + 1))));
            case "CommonUtils::this.gdUtil.ToLocaleString":
                    return ::NumberFormat.getNumberInstance_0().format_1(this.number_1(arg));
            case "TimeFormatter::ClipTime":
            case "TimeFormatter::this.gdUtil.ClipTime":
                    {
                        local seconds = ::Math.max_2(0, ::Math.round_1(this.number_1(arg)));
                        local partial = ((jstr(this.digits_2(((seconds / 60) % 60), 2)) + ":") + jstr(this.digits_2((seconds % 60), 2)));
                        return ((seconds < 3600) ? partial : ((jstr(this.digits_2((seconds / 3600), 2)) + ":") + partial));
                    }
            case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000":
                    local millis = ::Math.floorMod_2(jd2l(((this.number_1(arg) * 1000.0))), 86400000);
                    local clock = ((((((jstr(this.digits_2((millis / 3600000), 2)) + ":") + jstr(this.digits_2(((millis / 60000) % 60), 2))) + ":") + jstr(this.digits_2(((millis / 1000) % 60), 2))) + ".") + jstr(this.digits_2((millis % 1000), 3)));
                    return ((millis < 3600000) ? clock.substring_1(3) : clock);
            case "PlayerAuthentication::this.gdUtil.Username":
                    return "";
            case "SwipeGesture::Layer":
            case "SwipeGesture::this.gdUtil.Layer":
                    return this.state.swipe.layer;
            case "LargeNumberToString":
            case "ToString":
                    return ::GDInstructionOperands.stringValue_1(this.number_1(arg));
            case "PlayingCard::Color":
            case "PlayingCard::this.gdUtil.Color":
                    return ::GDInstructionOperands.cardColor_1(this.number_1(arg));
            case "ColorConversion::HslToRgb":
            case "ColorConversion::this.gdUtil.HslToRgb":
                    return this.hslToRgb_1(arg);
            case "ColorConversion::RgbMean":
            case "ColorConversion::this.gdUtil.RgbMean":
                    return this.rgbMean_1(arg);
            default:
                    if ((function_.endsWith_1(".VariableString") && (this.selected < this.selection.size_0()))) {
                        local anyType = this.selection.get_1(this.selected).gdObject;
                        if (function_.equals_1((jstr(anyType.name) + ".VariableString"))) {
                            return this.variableText_2(anyType, ::GDInstructionOperands.path_1(arg));
                        }
                    }
                    if (function_.endsWith_1(".AnimationName")) {
                        this.collect_2(function_.substring_2(0, jint(function_.length_0() - ".AnimationName".length_0())), this.other);
                        if (this.other.isEmpty_0()) {
                            return "";
                        }
                        local anyType = this.sourceLayer_1(this.other).gdObject;
                        return anyType.getAnimationFromIndex_1(anyType.animation);
                    }
                    if (function_.endsWith_1(".ObjectName")) {
                        this.collect_2(function_.substring_2(0, jint(function_.length_0() - ".ObjectName".length_0())), this.other);
                        return (this.other.isEmpty_0() ? "" : this.other.get_1(0).gdObject.name);
                    }
                    if (function_.endsWith_1(".String")) {
                        this.collect_2(function_.substring_2(0, jint(function_.length_0() - ".String".length_0())), this.other);
                        return (this.other.isEmpty_0() ? "" : this.other.get_1(0).Text_0());
                    }
                    if (function_.endsWith_1("GDGameLayer.Text")) {
                        this.collect_2(function_.substring_2(0, jint(function_.length_0() - "GDGameLayer.Text".length_0())), this.other);
                        return (this.other.isEmpty_0() ? "" : this.sourceLayer_1(this.other).Text_0());
                    }
                    if (function_.endsWith_1(".VariableString")) {
                        return this.objectText_2(function_.substring_2(0, function_.indexOf_1('.')), arg);
                    }
                    if ((function_.endsWith_1(".Animation::Name") || function_.endsWith_1(".Animation::this.gdUtil.Name"))) {
                        this.collect_2(function_.substring_2(0, function_.indexOf_1('.')), this.other);
                        if (this.other.isEmpty_0()) {
                            return "";
                        }
                        local animated = this.sourceLayer_1(this.other).gdObject;
                        return animated.getAnimationFromIndex_1(animated.animation);
                    }
                    if (function_.endsWith_1(".AnimationName")) {
                        this.collect_2(function_.substring_2(0, jint(function_.length_0() - ".AnimationName".length_0())), this.other);
                        if (this.other.isEmpty_0()) {
                            return "";
                        }
                        local anyType = this.sourceLayer_1(this.other).gdObject;
                        return anyType.getAnimationFromIndex_1(anyType.animation);
                    }
                    if (function_.endsWith_1(".ObjectName")) {
                        if (!this.state.clickedObject.isEmpty_0()) {
                            return this.state.clickedObject;
                        }
                        this.collect_2(function_.substring_2(0, jint(function_.length_0() - 11)), this.other);
                        return (this.other.isEmpty_0() ? "" : this.other.get_1(0).gdObject.name);
                    }
                    if (function_.endsWith_1(".Layer")) {
                        local name = function_.substring_2(0, jint(function_.length_0() - 6));
                        if (jinstanceof(this.arguments.get_1(name), "GDGameLayer")) {
                            return (this.arguments.get_1(name)).gdObject.gdLayerName;
                        }
                        if (((this.selected < this.selection.size_0()) && name.equals_1(this.selection.get_1(this.selected).gdObject.name))) {
                            return this.selection.get_1(this.selected).gdObject.gdLayerName;
                        }
                        this.collect_2(name, this.other);
                        return (this.other.isEmpty_0() ? "" : this.other.get_1(0).gdObject.gdLayerName);
                    }
                    return ::GDInstructionOperands.stringValue_1(this.number_1(expression));
            }
        }
        if (this.state.eventNumbers.containsKey_1(expression)) {
            return ::GDInstructionOperands.stringValue_1(this.state.eventNumbers.get_1(expression));
        }
        if (this.arguments.containsKey_1(expression)) {
            return ::GDInstructionOperands.stringValue_1(this.arguments.get_1(expression));
        }
        local name = ::GDInstructionOperands.path_1(expression);
        local separator = expression.indexOf_1('.');
        if (((((separator > 0) && !expression.startsWith_1("this.")) && !expression.startsWith_1("globals.")) && !expression.startsWith_1("gameGlobals."))) {
            this.collect_2(expression.substring_2(0, separator), this.other);
            if (!this.other.isEmpty_0()) {
                local data = this.sourceLayer_1(this.other).gdObject;
                local property = expression.substring_1(jint(separator + 1));
                local arrayStart = property.indexOf_1('[');
                if ((((arrayStart > 0) && property.endsWith_1("]")) && this.variables.has_2(data, property.substring_2(0, arrayStart)))) {
                    return this.variableText_2(data, property);
                }
                if (this.variables.has_2(data, property)) {
                    return this.variableText_2(data, property);
                }
            }
        }
        local bracket = name.indexOf_1('[');
        if ((((bracket > 0) && name.endsWith_1("]")) && this.variables.has_2(this.owner_1(name), name.substring_2(0, bracket)))) {
            return this.variableText_2(this.owner_1(name), name);
        }
        local close = name.indexOf_2("].", jint(bracket + 1));
        if (((bracket > 0) && (close > bracket))) {
            local index = jd2i(this.number_1(name.substring_2(jint(bracket + 1), close)));
            local field = ((name.substring_2(0, jint(bracket + 1)) + jstr(index)) + name.substring_1(close));
            if (this.state.structureStrings.containsKey_1(field)) {
                return this.state.structureStrings.get_1(field);
            }
            local childPath = this.structurePath_1(field);
            local childOwner = this.scope_1(expression);
            if (this.variables.has_2(childOwner, childPath)) {
                return this.variableText_2(childOwner, childPath);
            }
        }
        local scope = this.scope_1(expression);
        if (this.variables.has_2(scope, name)) {
            return this.variableText_2(scope, name);
        }
        local field = expression.indexOf_1('.');
        if (((field > 0) && ::Character.isJavaIdentifierStart_1(expression.charAt_1(0)))) {
            return this.objectText_2(expression.substring_2(0, field), expression.substring_1((field + 1)));
        }
        return expression;
    }
    

    function numericVariable_2(scope, path) {
        if (((scope == this.scene) && this.state.sliderNumbers.containsKey_1(path))) {
            return this.state.sliderNumbers.get_1(path);
        }
        if (!this.variables.has_2(scope, path)) {
            return 0.0;
        }
        local value = this.variables.get_2(scope, path);
        if (jinstanceof(value, "Number")) {
            return (value).doubleValue_0();
        }
        if (jinstanceof(value, "Boolean")) {
            return ((true.equals_1(value) ? 1 : 0)).tofloat();
        }
        local literal = value.toString_0().trim_0();
        if (literal.isEmpty_0()) {
            return 0.0;
        }
        return ::Double.parseDouble_1(literal);
    }
    

    function behaviorValue_3(layer, function_, argument) {
        local method = function_.replace_2("::this.gdUtil.", "::");
        if (method.contains_1(".PlayingCard::")) {
            return ::GDInstructionOperands.cardNumber_2(this.cardId_2(layer, "PlayingCard"), method.substring_1(jint(method.lastIndexOf_1("::") + 2)));
        }
        if (method.endsWith_1("::AimingAngle")) {
            return layer.gdObject.turret_1(method.substring_2(jint(method.indexOf_1('.') + 1), method.indexOf_1("::"))).angle_0();
        }
        if ((method.endsWith_1(".PathPainter::IntersectionX") || method.endsWith_1(".PathPainter::IntersectionY"))) {
            if (this.state.fieldPaths.containsKey_1(layer)) {
                local path = this.state.fieldPaths.get_1(layer);
                return (method.endsWith_1("IntersectionX") ? path.hitX : path.hitY);
            }
            local field = ("__behavior.PathPainter.MarchingSquare" + method.substring_1(jint(method.indexOf_1("::") + 2)));
            if (this.variables.has_2(layer.gdObject, field)) {
                return this.numericVariable_2(layer.gdObject, field);
            }
        }
        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unknown behavior expression " + function_));
    }
    

    function groupCenter_2(group, horizontal) {
        local layers = ::ArrayList().jinit_ArrayList_0();
        this.collect_2(group.trim_0(), layers);
        local min = ::Double.staticGet_POSITIVE_INFINITY();
        local max = ::Double.staticGet_NEGATIVE_INFINITY();
        foreach (layer in ::jforeach(layers)) {
            if (layer.isDestroyed_0()) {
                continue;
            }
            min = ::Math.min_2(min, ::GDInstructionOperands.property_2(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
            max = ::Math.max_2(max, ::GDInstructionOperands.property_2(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
        }
        return ((min <= max) ? (((min + max)) * 0.5) : 0);
    }
    

    function betweenPositions_2(coordinates, distance) {
        local third = ::GDInstructionOperands.operator_2(coordinates, ",");
        local second = ::GDInstructionOperands.operator_2(coordinates.substring_2(0, third), ",");
        local first = ::GDInstructionOperands.operator_2(coordinates.substring_2(0, second), ",");
        local x1 = this.number_1(coordinates.substring_2(0, first));
        local y1 = this.number_1(coordinates.substring_2(jint(first + 1), second));
        local x2 = this.number_1(coordinates.substring_2(jint(second + 1), third));
        local y2 = this.number_1(coordinates.substring_1(jint(third + 1)));
        if (distance) {
            return ::Math.hypot_2((x2 - x1), (y2 - y1));
        }
        return ::Math.toDegrees_1(::Math.atan2_2((y2 - y1), (x2 - x1)));
    }
    

    function number_1(value) {
        local expression = ::GDInstructionOperands.term_1(value);
        if (expression.isEmpty_0()) {
            return 0.0;
        }
        if ((expression.equals_1("gameTickTimeDelayHelper.startTime") || expression.equals_1("this.gameTickTimeDelayHelper.startTime"))) {
            return (this.util.globalsGameTickTimeDelayHelper.startTime).tofloat();
        }
        try {
            return ::Double.parseDouble_1(expression);
        } catch (jcaught0) {
            jcaught0 = jcatch(jcaught0);
            if (jinstanceof(jcaught0, "NumberFormatException")) {
                local notLiteral = jcaught0;
            } else {
                throw jcaught0;
            }
        }
        local split = ::GDInstructionOperands.operator_2(expression, "+-");
        if ((split < 0)) {
            split = ::GDInstructionOperands.operator_2(expression, "*/");
        }
        if ((split > 0)) {
            local left = this.number_1(expression.substring_2(0, split));
            local right = this.number_1(expression.substring_1(jint(split + 1)));
            switch (expression.charAt_1(split)) {
            case '+':
                    return (left + right);
            case '-':
                    return (left - right);
            case '*':
                    return (left * right);
            default:
                    return (left / right);
            }
        }
        if (expression.startsWith_1("-")) {
            return -this.number_1(expression.substring_1(1));
        }
        local open = expression.indexOf_1('(');
        if (((open >= 0) && expression.endsWith_1(")"))) {
            local function_ = expression.substring_2(0, open);
            local arg = expression.substring_2(jint(open + 1), jint(expression.length_0() - 1));
            if (function_.contains_1(".Swipe::")) {
                return this.state.objectSwipe.measure_1(function_);
            }
            if (function_.startsWith_1("SwipeGesture::")) {
                return this.state.swipe.value_2(function_, this.state.sceneTime_0());
            }
            switch (function_) {
            case "Gamepads::GamepadCount":
            case "Gamepads::this.gdUtil.GamepadCount":
                    return (this.state.gamepadCount_0()).tofloat();
            case "SpriteMultitouchJoystick::StickAngle":
            case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
            case "SpriteMultitouchJoystick::StickForce":
            case "SpriteMultitouchJoystick::this.gdUtil.StickForce":
                    {
                        local separator = ::GDInstructionOperands.operator_2(arg, ",");
                        if ((separator < 0)) {
                            return 0.0;
                        }
                        return this.state.touchStick_3(jd2i(this.number_1(arg.substring_2(0, separator))), this.text_1(arg.substring_1(jint(separator + 1))), function_.endsWith_1("StickAngle"));
                    }
            case "Gamepads::StickAngle":
            case "Gamepads::this.gdUtil.StickAngle":
            case "Gamepads::StickForce":
            case "Gamepads::this.gdUtil.StickForce":
                    {
                        local stickComma = ::GDInstructionOperands.operator_2(arg, ",");
                        return this.state.stick_3(jd2i(this.number_1(arg.substring_2(0, stickComma))), this.text_1(arg.substring_1(jint(stickComma + 1))), function_.endsWith_1("StickAngle"));
                    }
            case "Gamepads::LastButtonID":
            case "Gamepads::this.gdUtil.LastButtonID":
                    return (this.state.lastButtonId_1(jd2i(this.number_1(arg)))).tofloat();
            case "Gamepads::AxisValue":
            case "Gamepads::this.gdUtil.AxisValue":
                    {
                        local lastComma = ::GDInstructionOperands.operator_2(arg, ",");
                        local firstComma = ::GDInstructionOperands.operator_2(arg.substring_2(0, lastComma), ",");
                        return this.state.axisValue_3(jd2i(this.number_1(arg.substring_2(0, firstComma))), this.text_1(arg.substring_2(jint(firstComma + 1), lastComma)), this.text_1(arg.substring_1(jint(lastComma + 1))));
                    }
            case "SettingsDialog::NumberValue":
            case "SettingsDialog::this.gdUtil.NumberValue":
                    return this.state.dialogs.number_1(this.text_1(arg));
            case "StrFind":
                    {
                        local separator = ::GDInstructionOperands.operator_2(arg, ",");
                        if ((separator < 0)) {
                            return (jint(-1)).tofloat();
                        }
                        local searched = this.text_1(arg.substring_2(0, separator));
                        return (searched.indexOf_1(this.text_1(arg.substring_1(jint(separator + 1))))).tofloat();
                    }
            case "StrLength":
                    return (this.text_1(arg).length_0()).tofloat();
            case "DistanceBetweenPositions":
                    return this.betweenPositions_2(arg, true);
            case "DeviceSensors::OrientationAlpha":
            case "DeviceSensors::this.gdUtil.OrientationAlpha":
                    return this.state.orientationAlpha_0();
            case "DeviceSensors::OrientationBeta":
            case "DeviceSensors::this.gdUtil.OrientationBeta":
                    return this.state.orientationBeta_0();
            case "DeviceSensors::OrientationGamma":
            case "DeviceSensors::this.gdUtil.OrientationGamma":
                    return this.state.orientationGamma_0();
            case "SaveState::TimeSinceLastSave":
            case "SaveState::this.gdUtil.TimeSinceLastSave":
                    return this.state.saves.elapsed_2(true, this.state.sceneTime_0());
            case "SaveState::TimeSinceLastLoad":
            case "SaveState::this.gdUtil.TimeSinceLastLoad":
                    return this.state.saves.elapsed_2(false, this.state.sceneTime_0());
            case "ToRad":
                    return ::Math.toRadians_1(this.number_1(arg));
            case "ToDeg":
                    return ::Math.toDegrees_1(this.number_1(arg));
            case "cos":
                    return ::Math.cos_1(this.number_1(arg));
            case "sign":
                    return ::Math.signum_1(this.number_1(arg));
            case "sin":
                    return ::Math.sin_1(this.number_1(arg));
            case "atan2":
                    local axes = ::GDInstructionOperands.operator_2(arg, ",");
                    return ::Math.atan2_2(this.number_1(arg.substring_2(0, axes)), this.number_1(arg.substring_1(jint(axes + 1))));
            case "AngleBetweenPositions":
                    return this.betweenPositions_2(arg, false);
            case "FindCenterOfObjects::CenterOfObjectsX":
            case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
            case "FindCenterOfObjects::CenterOfObjectsY":
            case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY":
                    {
                        this.collect_2(::GDInstructionOperands.path_1(arg), this.other);
                        local horizontal = function_.endsWith_1("X");
                        local min = ::Integer.staticGet_MAX_VALUE();
                        local max = ::Integer.staticGet_MIN_VALUE();
                        foreach (item in ::jforeach(this.other)) {
                            if (!item.isDestroyed_0()) {
                                min = ::Math.min_2(min, (horizontal ? item.getXP_0() : item.getYP_0()));
                                max = ::Math.max_2(max, (horizontal ? item.getX2_0() : item.getY2_0()));
                            }
                        }
                        if ((max < min)) {
                            return (((horizontal ? jint(this.state.cameraLeft_1("") + (this.util.SceneWindowWidth_0() / 2)) : jint(this.state.cameraTop_1("") + (this.util.SceneWindowHeight_0() / 2))))).tofloat();
                        }
                        return ((((max).tofloat() + (min).tofloat())) / (2.0).tofloat());
                    }
            case "DungeonGenerator::RoomID":
            case "DungeonGenerator::this.gdUtil.RoomID":
            case "DungeonGenerator::NeighborCount":
            case "DungeonGenerator::this.gdUtil.NeighborCount":
                    this.collect_2(::GDInstructionOperands.path_1(arg), this.other);
                    return (this.other.isEmpty_0() ? 0 : this.numericVariable_2(this.sourceLayer_1(this.other).gdObject, (function_.endsWith_1("RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
            case "MinesweeperFunctions::NeighborCount":
            case "MinesweeperFunctions::this.gdUtil.NeighborCount":
                    this.collect_2(::GDInstructionOperands.path_1(arg), this.other);
                    return (this.other.isEmpty_0() ? 0 : this.numericVariable_2(this.sourceLayer_1(this.other).gdObject, ::GDInstructionOperands.staticGet_GRID_NEIGHBORS()));
            case "Count":
                    return (this.countInstances_2(::GDInstructionOperands.path_1(arg), true)).tofloat();
            case "":
            case "Variable":
            case "VariableNumber":
                    if ((((arg.contains_1("][") || arg.contains_1("].")) || arg.contains_1(".VariableString(")) || arg.contains_1("[\""))) {
                        return this.numericVariable_2(this.scope_1(arg), this.structurePath_1(arg));
                    }
                    return this.number_1(arg);
            case "GlobalVariable":
                    return this.numericVariable_2(this.game, ::GDInstructionOperands.path_1(arg));
            case "GetArgumentAsNumber":
                    {
                        local argument = this.arguments.getOrDefault_2(::GDInstructionOperands.unquote_1(arg), 0).toString_0().trim_0();
                        return (argument.isEmpty_0() ? 0.0 : ::Double.parseDouble_1(argument));
                    }
            case "SceneWindowWidth":
            case "CameraWidth":
                    return (this.util.SceneWindowWidth_0()).tofloat();
            case "ScreenHeight":
            case "SceneWindowHeight":
            case "CameraHeight":
                    return (this.util.SceneWindowHeight_0()).tofloat();
            case "MouseX":
            case "CursorX":
                    local centerX = (((this.util.SceneWindowWidth_0()).tofloat()).tofloat() / 2.0);
                    local mouseLayerX = this.cameraLayer_1(arg);
                    return (((this.state.projectedOrigin_2(mouseLayerX, true)).tofloat() + centerX) + ((((this.util.MouseX_0()).tofloat() - centerX)) / this.state.cameraZoom_1(mouseLayerX)));
            case "MouseY":
            case "CursorY":
                    local centerY = (((this.util.SceneWindowHeight_0()).tofloat()).tofloat() / 2.0);
                    local mouseLayerY = this.cameraLayer_1(arg);
                    return (((this.state.projectedOrigin_2(mouseLayerY, false)).tofloat() + centerY) + ((((this.util.MouseY_0()).tofloat() - centerY)) / this.state.cameraZoom_1(mouseLayerY)));
            case "min":
            case "max":
                    local divider = ::GDInstructionOperands.operator_2(arg, ",");
                    local lhs = this.number_1(arg.substring_2(0, divider));
                    local rhs = this.number_1(arg.substring_1(jint(divider + 1)));
                    return ("min".equals_1(function_) ? ::Math.min_2(lhs, rhs) : ::Math.max_2(lhs, rhs));
            case "lerp":
                    local weight = ::GDInstructionOperands.operator_2(arg, ",");
                    local boundary = ::GDInstructionOperands.operator_2(arg.substring_2(0, weight), ",");
                    local from = this.number_1(arg.substring_2(0, boundary));
                    return (from + (((this.number_1(arg.substring_2(jint(boundary + 1), weight)) - from)) * this.number_1(arg.substring_1(jint(weight + 1)))));
            case "clamp":
                    local last = ::GDInstructionOperands.operator_2(arg, ",");
                    local first = ::GDInstructionOperands.operator_2(arg.substring_2(0, last), ",");
                    return ::Math.max_2(this.number_1(arg.substring_2(jint(first + 1), last)), ::Math.min_2(this.number_1(arg.substring_1(jint(last + 1))), this.number_1(arg.substring_2(0, first))));
            case "PinchGesture::CurrentCenterX":
            case "PinchGesture::this.gdUtil.CurrentCenterX":
                    return this.state.pinchCenter_2(true, this.text_1(arg));
            case "PinchGesture::CurrentCenterY":
            case "PinchGesture::this.gdUtil.CurrentCenterY":
                    return this.state.pinchCenter_2(false, this.text_1(arg));
            case "StartedTouchOrMouseCount":
            case "StartedTouchCount":
                    return (this.state.startedTouches_0()).tofloat();
            case "StartedTouchOrMouseId":
            case "StartedTouchId":
                    return (this.state.startedId_1(jd2i(this.number_1(arg)))).tofloat();
            case "TouchX":
            case "TouchY":
                    local idExpression = arg;
                    local touchSeparator = ::GDInstructionOperands.operator_2(idExpression, ",");
                    while ((touchSeparator >= 0)) {
                        idExpression = idExpression.substring_2(0, touchSeparator);
                        touchSeparator = ::GDInstructionOperands.operator_2(idExpression, ",");
                    }
                    local touchId = jd2i(this.number_1(idExpression));
                    return (this.state.touchCoordinate_2(touchId, "TouchX".equals_1(function_))).tofloat();
            case "ToNumber":
                    try {
                        return ::Double.parseDouble_1(this.text_1(arg));
                    } catch (jcaught1) {
                        jcaught1 = jcatch(jcaught1);
                        if (jinstanceof(jcaught1, "NumberFormatException")) {
                            local invalid = jcaught1;
                        return 0.0;
                        } else {
                            throw jcaught1;
                        }
                    }
            case "sqrt":
                    return ::Math.sqrt_1(this.number_1(arg));
            case "mod":
                    local moduloComma = ::GDInstructionOperands.operator_2(arg, ",");
                    local divisor = this.number_1(arg.substring_1(jint(moduloComma + 1)));
                    return ((divisor == 0.0) ? 0 : (this.number_1(arg.substring_2(0, moduloComma)) % divisor));
            case "pow":
                    local powerComma = ::GDInstructionOperands.operator_2(arg, ",");
                    return ::Math.pow_2(this.number_1(arg.substring_2(0, powerComma)), this.number_1(arg.substring_1(jint(powerComma + 1))));
            case "floor":
                    return ::Math.floor_1(this.number_1(arg));
            case "ReadPixels::this.gdUtil.ReadPixelRed":
            case "ReadPixels::this.gdUtil.ReadPixelGreen":
            case "ReadPixels::this.gdUtil.ReadPixelBlue":
            case "ReadPixels::this.gdUtil.ReadPixelAlpha":
            case "ReadPixels::ReadPixelRed":
            case "ReadPixels::ReadPixelGreen":
            case "ReadPixels::ReadPixelBlue":
            case "ReadPixels::ReadPixelAlpha":
                    local pixelComma = ::GDInstructionOperands.operator_2(arg, ",");
                    local px = jd2i(this.number_1(arg.substring_2(0, pixelComma)));
                    local py = jd2i(this.number_1(arg.substring_1(jint(pixelComma + 1))));
                    return this.state.channel_3(function_, px, py);
            case "roundTo":
                    local roundSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                    local precision = ::Math.pow_2(10, this.number_1(arg.substring_1(jint(roundSeparator + 1))));
                    return (::Math.floor_1(((this.number_1(arg.substring_2(0, roundSeparator)) * precision) + 0.5)) / precision);
            case "round":
                    return ::Math.floor_1((this.number_1(arg) + 0.5));
            case "ceil":
                    return ::Math.ceil_1(this.number_1(arg));
            case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
            case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
            case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
            case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                    return this.groupCenter_2(arg, function_.endsWith_1("X"));
            case "PlayingCard::Value":
            case "PlayingCard::this.gdUtil.Value":
            case "PlayingCard::SuiteId":
            case "PlayingCard::this.gdUtil.SuiteId":
                    return ::GDInstructionOperands.cardNumber_2(this.number_1(arg), function_.substring_1(jint(function_.lastIndexOf_1("::") + 2)).replace_2("this.gdUtil.", ""));
            case "PlayingCard::Count":
            case "PlayingCard::this.gdUtil.Count":
                    return (jint(::GDInstructionOperands.staticGet_RANKS_PER_SUIT() * ::GDInstructionOperands.staticGet_SUITS())).tofloat();
            case "RectangleMovement::DistanceToClosestEdge":
            case "RectangleMovement::this.gdUtil.DistanceToClosestEdge":
                    {
                        local edgeSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                        if ((edgeSeparator < 0)) {
                            return 0.0;
                        }
                        this.rectangleObjects_1(arg.substring_2(0, edgeSeparator).trim_0());
                        if (this.other.isEmpty_0()) {
                            return 0.0;
                        }
                        local center = this.sourceLayer_1(this.other);
                        this.rectangleObjects_1(arg.substring_1(jint(edgeSeparator + 1)).trim_0());
                        if (this.other.isEmpty_0()) {
                            return 0.0;
                        }
                        return ::GDInstructionOperands.distanceToClosestEdge_2(center, this.sourceLayer_1(this.other));
                    }
            case "PlayingCard::MaxValue":
            case "PlayingCard::this.gdUtil.MaxValue":
                    return (jint(::GDInstructionOperands.staticGet_RANKS_PER_SUIT() - 1)).tofloat();
            case "CurvedMovement::PathEndX":
            case "CurvedMovement::PathEndY":
            case "CurvedMovement::this.gdUtil.PathEndX":
            case "CurvedMovement::this.gdUtil.PathEndY":
                    return this.state.curves.endpoint_2(this.text_1(arg), function_.endsWith_1("X"));
            case "XFromAngleAndDistance":
            case "YFromAngleAndDistance":
                    {
                        local splitAt = ::GDInstructionOperands.operator_2(arg, ",");
                        if ((splitAt < 0)) {
                            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Expected angle and distance");
                        }
                        local radians = ::Math.toRadians_1(this.number_1(arg.substring_2(0, splitAt)));
                        local distance = this.number_1(arg.substring_1(jint(splitAt + 1)));
                        return (distance * ((function_.startsWith_1("X") ? ::Math.cos_1(radians) : ::Math.sin_1(radians))));
                    }
            case "Choose::RandomNumber":
            case "Choose::this.gdUtil.RandomNumber":
                    return ::GDInstructionOperands.parseChoice_1(this.choose_1(arg));
            case "RandomWithStep":
                    local stepSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                    local limitSeparator = ::GDInstructionOperands.operator_2(arg.substring_2(0, stepSeparator), ",");
                    return this.util.RandomWithStep_3(jd2i(this.number_1(arg.substring_2(0, limitSeparator))), jd2i(this.number_1(arg.substring_2(jint(limitSeparator + 1), stepSeparator))), jd2i(this.number_1(arg.substring_1(jint(stepSeparator + 1)))));
            case "Noise::Seed":
            case "Noise::this.gdUtil.Seed":
                    return (this.state.noise.seed_0()).tofloat();
            case "Noise::Simplex2":
            case "Noise::this.gdUtil.Simplex2":
                    {
                        local noiseSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                        return this.state.noise2d_3("", this.number_1(arg.substring_2(0, noiseSeparator)), this.number_1(arg.substring_1(jint(noiseSeparator + 1))));
                    }
            case "Noise::Noise2d":
            case "Noise::this.gdUtil.Noise2d":
                    {
                        local noiseSecondComma = ::GDInstructionOperands.operator_2(arg, ",");
                        local noiseFirstComma = ::GDInstructionOperands.operator_2(arg.substring_2(0, noiseSecondComma), ",");
                        local generator = this.text_1(arg.substring_2(0, noiseFirstComma));
                        return this.state.noise2d_3(generator, this.number_1(arg.substring_2(jint(noiseFirstComma + 1), noiseSecondComma)), this.number_1(arg.substring_1(jint(noiseSecondComma + 1))));
                    }
            case "ExtendedMath::Map":
            case "ExtendedMath::this.gdUtil.Map":
                    {
                        local numbers = jnewarray(5, 0.0);
                        local end = arg.length_0();
                        for (local index = 4; (index >= 0); index--) {
                            local start = ::GDInstructionOperands.operator_2(arg.substring_2(0, end), ",");
                            numbers[index] = this.number_1(arg.substring_2(jint(start + 1), end));
                            end = start;
                        }
                        if ((numbers[2] == numbers[1])) {
                            return numbers[3];
                        }
                        return (numbers[3] + ((((numbers[0] - numbers[1])) * ((numbers[4] - numbers[3]))) / ((numbers[2] - numbers[1]))));
                    }
            case "RandomFloat":
                    return this.util.RandomFloat_1(this.number_1(arg));
            case "RandomFloatInRange":
                    local floatComma = ::GDInstructionOperands.operator_2(arg, ",");
                    return this.util.RandomFloatInRange_2(this.number_1(arg.substring_2(0, floatComma)), this.number_1(arg.substring_1(jint(floatComma + 1))));
            case "RandomInRange":
                    local comma = ::GDInstructionOperands.operator_2(arg, ",");
                    return (this.util.RandomInRange_2(jd2i(this.number_1(arg.substring_2(0, comma))), jd2i(this.number_1(arg.substring_1(jint(comma + 1)))))).tofloat();
            case "Random":
                    return this.util.Random_1(jd2i(this.number_1(arg)));
            case "DialogueTree::OptionsCount":
            case "DialogueTree::this.gdUtil.OptionsCount":
                    return (this.state.dialogue.optionCount_0()).tofloat();
            case "AngleDifference":
                    local angleSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                    return ::Math.IEEEremainder_2((this.number_1(arg.substring_2(0, angleSeparator)) - this.number_1(arg.substring_1(jint(angleSeparator + 1)))), 360.0);
            case "exp":
                    return ::Math.exp_1(this.number_1(arg));
            case "abs":
                    return ::Math.abs_1(this.number_1(arg));
            case "MousePointerLock::MovementX":
            case "MousePointerLock::this.gdUtil.MovementX":
            case "MousePointerLock::MovementY":
            case "MousePointerLock::this.gdUtil.MovementY":
                    this.state.relativePointer.hover_2(this.util.MouseX_0(), this.util.MouseY_0());
                    return (function_.endsWith_1("MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy);
            case "MousePointerLock::TouchSpeedFactor":
            case "MousePointerLock::this.gdUtil.TouchSpeedFactor":
                    return this.state.relativePointer.touchSpeed;
            case "MousePointerLock::TouchX":
            case "MousePointerLock::this.gdUtil.TouchX":
            case "MousePointerLock::TouchY":
            case "MousePointerLock::this.gdUtil.TouchY":
                    return (this.state.touchCoordinate_2(jd2i(this.number_1(arg)), function_.endsWith_1("TouchX"))).tofloat();
            case "WithThreeJS::this.gdUtil.CameraAngle":
                    local axis = this.text_1(arg);
                    if ("X".equals_1(axis)) {
                        return -::Math.IEEEremainder_2(this.state.cameraPitch, 360);
                    }
                    if ("Y".equals_1(axis)) {
                        return ::Math.IEEEremainder_2(this.state.cameraYaw, 360);
                    }
                    throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1(("Camera axis " + axis));
            case "TimerElapsedTime":
                    return this.state.timerSeconds_1(this.text_1(arg));
            case "Raycaster3D::IntersectionX":
            case "Raycaster3D::this.gdUtil.IntersectionX":
                    return this.state.intersectionX;
            case "Raycaster3D::IntersectionY":
            case "Raycaster3D::this.gdUtil.IntersectionY":
                    return this.state.intersectionY;
            case "ColorConversion::Hue":
            case "ColorConversion::this.gdUtil.Hue":
                    return (::GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl_1(::GDInstruction.tintColor_1(this.text_1(arg))).hue * 360);
            case "ColorConversion::Saturation":
            case "ColorConversion::this.gdUtil.Saturation":
                    return (::GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl_1(::GDInstruction.tintColor_1(this.text_1(arg))).saturation * 100);
            case "ColorConversion::Lightness":
            case "ColorConversion::this.gdUtil.Lightness":
                    return (::GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl_1(::GDInstruction.tintColor_1(this.text_1(arg))).lightness * 100);
            case "LinkTools::CostSum":
            case "LinkTools::this.gdUtil.CostSum":
                    this.collect_2(arg.trim_0(), this.other);
                    if (this.other.isEmpty_0()) {
                        return 0.0;
                    }
                    return this.numericVariable_2(this.sourceLayer_1(this.other).gdObject, ::GDLinkedGrid.staticGet_DISTANCE());
            case "FPS::FPS":
            case "FPS::PreciseFPS":
                    return this.state.frameRate_0();
            case "TimeDelta":
                    return this.util.TimeDelta_0();
            case "SoundChannelVolume":
            case "MusicChannelVolume":
                    {
                        local volumeChannel = (("SoundChannelVolume".equals_1(function_) ? this.game.soundChannels : this.game.musicChannels)).get_1(jd2i(this.number_1(arg)));
                        return ((volumeChannel == null) ? 0 : (volumeChannel.volume + volumeChannel.volumeFraction));
                    }
            case "MusicChannelPlayingOffset":
                    local music = this.game.musicChannels.get_1(jd2i(this.number_1(arg)));
                    return ((music == null) ? 0 : (((music.player.getMediaTime_0()).tofloat()).tofloat() / 1000000.0));
            case "TimeFromStart":
                    return ((this.state.sceneTime_0()).tofloat() * 0.001);
            case "TimeScale":
                    return this.state.timeScale;
            case "LayerTimeScale":
                    return this.state.layerTimeScale.getOrDefault_2(this.text_1(arg), 1.0);
            case "Time":
                    return (this.util.Time_1(this.text_1(arg))).tofloat();
            case "CameraZoom":
                    return this.state.cameraZoom_1(this.cameraLayer_1(arg));
            case "CameraX":
            case "CameraCenterX":
                    return ((this.state.cameraLeft_1(this.cameraLayer_1(arg))).tofloat() + (((this.util.SceneWindowWidth_0()).tofloat()).tofloat() / 2.0));
            case "CameraY":
            case "CameraCenterY":
                    return ((this.state.cameraTop_1(this.cameraLayer_1(arg))).tofloat() + (((this.util.SceneWindowHeight_0()).tofloat()).tofloat() / 2.0));
            case "CameraRotation":
            case "VueRotation":
            case "CameraAngle":
                    return this.state.cameraAngles.getOrDefault_2(this.cameraLayer_1(arg), 0.0);
            case "CameraBorderLeft":
                    return (this.state.cameraLeft_1(this.cameraLayer_1(arg))).tofloat();
            case "CameraBorderTop":
                    return (this.state.cameraTop_1(this.cameraLayer_1(arg))).tofloat();
            case "CameraBorderRight":
                    return (jint(this.state.cameraLeft_1(this.cameraLayer_1(arg)) + this.util.SceneWindowWidth_0())).tofloat();
            case "CameraBorderBottom":
                    return (jint(this.state.cameraTop_1(this.cameraLayer_1(arg)) + this.util.SceneWindowHeight_0())).tofloat();
            case "ArrayTools::IndexOf":
            case "ArrayTools::this.gdUtil.IndexOf":
                    local splitAt = ::GDInstructionOperands.operator_2(arg, ",");
                    if ((splitAt < 0)) {
                        return (jint(-1)).tofloat();
                    }
                    local sourceName = ::GDInstructionOperands.path_1(arg.substring_2(0, splitAt).trim_0());
                    local items = this.variables.get_2(this.scope_1(sourceName), sourceName);
                    if (!jgetclass(items).isArray_0()) {
                        return (jint(-1)).tofloat();
                    }
                    local sought = this.number_1(arg.substring_1(jint(splitAt + 1)));
                    for (local at = 0; (at < ::Array.getLength_1(items)); at++) {
                        local item = ::Array.get_2(items, at);
                        if ((jinstanceof(item, "Number") && ((item).doubleValue_0() == sought))) {
                            return (at).tofloat();
                        }
                    }
                    return (jint(-1)).tofloat();
            case "Inventory::Count":
            case "Inventories::ItemCount":
            case "Inventories::this.gdUtil.ItemCount":
            case "Inventories::ItemCapacity":
            case "Inventories::this.gdUtil.ItemCapacity":
                    local separator = ::GDInstructionOperands.operator_2(arg, ",");
                    if ((separator < 0)) {
                        return 0.0;
                    }
                    local inventoryName = this.text_1(arg.substring_2(0, separator));
                    local itemName = this.text_1(arg.substring_1(jint(separator + 1)));
                    if (itemName.isEmpty_0()) {
                        return 0.0;
                    }
                    return this.numericVariable_2(this.scene, (((("Inventories." + inventoryName) + ".") + itemName) + jstr(((function_.endsWith_1("ItemCapacity") ? ".Capacity" : ".Count")))));
            case "SceneInstancesCount":
                    return (this.countInstances_2(::GDInstructionOperands.path_1(arg), false)).tofloat();
            case "PickedInstancesCount":
                    return (this.countInstances_2(::GDInstructionOperands.path_1(arg), true)).tofloat();
            case "VariableChildCount":
                    return (this.variables.count_2(this.scope_1(arg), (arg.contains_1("][") ? this.structurePath_1(arg) : ::GDInstructionOperands.path_1(arg)))).tofloat();
            case "GlobalVariableChildCount":
                    return (this.variables.count_2(this.game, ::GDInstructionOperands.path_1(arg))).tofloat();
            default:
                    local dot = function_.indexOf_1('.');
                    if ((dot > 0)) {
                        local name = function_.substring_2(0, dot);
                        local method = function_.substring_1(jint(dot + 1));
                        local layer = null;
                        if (((this.selected < this.selection.size_0()) && name.equals_1(this.selection.get_1(this.selected).gdObject.name))) {
                            layer = this.selection.get_1(this.selected);
                        } else {
                            this.collect_2(name, this.other);
                            if (this.other.isEmpty_0()) {
                                return 0.0;
                            }
                            layer = this.sourceLayer_1(this.other);
                        }
                        local behaviorSeparator = method.indexOf_1("::");
                        if ((layer.dialogueBox != ::GDDialogueBox.staticGet_EMPTY())) {
                            if (method.equals_1("LineCount")) {
                                return (layer.dialogueBox.lineCount_0()).tofloat();
                            }
                            if (method.equals_1("CurrentLineIndex")) {
                                return (layer.dialogueBox.lineIndex_0()).tofloat();
                            }
                        }
                        if (((layer.weaponHud != ::GDWeaponHud.staticGet_EMPTY()) && method.equals_1("ActiveSlot"))) {
                            return layer.weaponHud.selected_0();
                        }
                        if (method.startsWith_1("FireBullet::")) {
                            local stat = ::GDInstructionOperands.term_1(method.substring_1("FireBullet::".length_0()));
                            if (stat.equals_1("ReloadTimeLeft")) {
                                return ::Math.max_2(0, (this.numericVariable_2(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer_2(layer, "__FireBullet.ReloadingTimer")));
                            }
                            if ((((stat.equals_1("ShotsPerReload") || stat.equals_1("ShotsBeforeNextReload")) || stat.equals_1("AmmoQuantity")) || stat.equals_1("ReloadDuration"))) {
                                return this.numericVariable_2(layer.gdObject, ("__behavior.FireBullet." + stat));
                            }
                        }
                        if ((layer.upgradePicker != ::GDUpgradePicker.staticGet_EMPTY())) {
                            if ((method.equals_1("RerollCount") || method.equals_1("this.gdUtil.RerollCount"))) {
                                return (layer.upgradePicker.rerolls).tofloat();
                            }
                            if ((method.equals_1("CardCount") || method.equals_1("this.gdUtil.CardCount"))) {
                                return (layer.upgradePicker.count_0()).tofloat();
                            }
                        }
                        if (method.startsWith_1("PlayingCard::")) {
                            return this.behaviorValue_3(layer, function_, arg);
                        }
                        if ((((behaviorSeparator > 0) && method.endsWith_1("Id")) && arg.isEmpty_0())) {
                            local behavior = method.substring_2(0, jint(behaviorSeparator + 2));
                            local property = ::GDInstructionOperands.term_1(method.substring_1(jint(behaviorSeparator + 2)));
                            return this.numericVariable_2(layer.gdObject, (behavior + property));
                        }
                        if ((method.equals_1("TweenBehavior::Progress") || method.equals_1("TweenBehavior::this.gdUtil.Progress"))) {
                            return this.state.tweens.progress_3(layer, this.text_1(arg), this.state.sceneTime_0());
                        }
                        if ((("JoystickAngle".equals_1(method) || "JoystickForce".equals_1(method)) || "StickAngle".equals_1(method))) {
                            return this.state.joystick_2(layer, !"JoystickForce".equals_1(method));
                        }
                        if (("StickForce".equals_1(method) && jinstanceof(layer.gdObject, "SoftJoystickInterface"))) {
                            return this.state.joystick_2(layer, false);
                        }
                        if ((method.equals_1("PlatformerObject::MaxSpeed") || method.equals_1("PlatformerObject::this.gdUtil.MaxSpeed"))) {
                            return this.state.platforms.maximumSpeed_1(layer);
                        }
                        if (method.startsWith_1("PlatformerObject::")) {
                            local setting = method.substring_1(jint(behaviorSeparator + 2)).replace_2("this.gdUtil.", "");
                            switch (setting) {
                            case "Gravity":
                                    return this.state.platforms.gravity_1(layer);
                            case "MaxFallingSpeed":
                                    return this.state.platforms.maxFall_1(layer);
                            case "JumpSustainTime":
                                    return this.state.platforms.sustain_1(layer);
                            case "JumpSpeed":
                                    return this.state.platforms.jumpSpeed_1(layer);
                            }
                        }
                        if (method.startsWith_1("PlatformerEvaluator::")) {
                            local measurement = method.substring_1(jint(behaviorSeparator + 2)).replace_2("this.gdUtil.", "");
                            local jumpSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                            if ((measurement.equals_1("JumpPeakY") || measurement.equals_1("JumpPeakTime"))) {
                                return this.state.platforms.evaluateJump_4(layer, measurement, 0, this.number_1(arg));
                            }
                            if (((jumpSeparator >= 0) && (((measurement.equals_1("JumpY") || measurement.equals_1("JumpUpTime")) || measurement.equals_1("JumpDownTime"))))) {
                                return this.state.platforms.evaluateJump_4(layer, measurement, this.number_1(arg.substring_2(0, jumpSeparator)), this.number_1(arg.substring_1(jint(jumpSeparator + 1))));
                            }
                        }
                        if ((method.endsWith_1("::CurrentSpeed") || method.endsWith_1("::this.gdUtil.CurrentSpeed"))) {
                            return this.state.platforms.horizontalSpeed_1(layer);
                        }
                        if ((method.startsWith_1("Physics2::") || method.startsWith_1("Physics2Behavior::"))) {
                            local property = method.substring_1(jint(method.indexOf_1("::") + 2)).replace_2("this.gdUtil.", "");
                            if (property.equals_1("TimeScale")) {
                                return this.state.physics_0().timeScale_0();
                            }
                            if ((property.contains_1("Joint") && !property.equals_1("JointReactionForce"))) {
                                return this.state.physics_0().jointValue_2(property, jd2i(this.number_1(arg)));
                            }
                            if (property.equals_1("Mass")) {
                                return this.state.physics_0().mass_1(layer);
                            }
                            if (property.equals_1("MassCenterX")) {
                                return this.state.physics_0().massCenter_2(layer, true);
                            }
                            if (property.equals_1("MassCenterY")) {
                                return this.state.physics_0().massCenter_2(layer, false);
                            }
                            if (property.equals_1("LinearVelocityAngle")) {
                                if (!this.state.physics_0().ready_0()) {
                                    return 0.0;
                                }
                                return ::Math.toDegrees_1(::Math.atan2_2(this.state.physics_0().velocity_2(layer, false), this.state.physics_0().velocity_2(layer, true)));
                            }
                            if ((property.equals_1("LinearVelocity") || property.equals_1("LinearVelocityLength"))) {
                                if (!this.state.physics_0().ready_0()) {
                                    return 0.0;
                                }
                                return ::Math.hypot_2(this.state.physics_0().velocity_2(layer, true), this.state.physics_0().velocity_2(layer, false));
                            }
                            if ((property.equals_1("LinearVelocityX") || property.equals_1("LinearVelocityY"))) {
                                if (this.state.physics_0().ready_0()) {
                                    return this.state.physics_0().velocity_2(layer, property.endsWith_1("X"));
                                }
                            }
                        }
                        if ((method.endsWith_1("::JointReactionForce") || method.endsWith_1("::this.gdUtil.JointReactionForce"))) {
                            return this.state.physics_0().reactionForce_1(jd2i(this.number_1(arg)));
                        }
                        if (method.startsWith_1("RectangleMovement::")) {
                            return layer.rectanglePath.value_1(method.substring_1(jint(method.lastIndexOf_1(':') + 1)).replace_2("this.gdUtil.", ""));
                        }
                        if ((method.startsWith_1("SpeedPathMovement::") && method.endsWith_1("MovementAngle"))) {
                            return this.state.curves.angle_1(layer);
                        }
                        if ((method.startsWith_1("SpeedPathMovement::") && method.endsWith_1("Speed"))) {
                            return this.state.curves.speed_1(layer);
                        }
                        if (("TopDownMovement::Angle".equals_1(method) || "TopDownMovement::this.gdUtil.Angle".equals_1(method))) {
                            return this.state.topDown.angle_1(layer);
                        }
                        if ((method.equals_1("Territory::Completion") || method.equals_1("Territory::this.gdUtil.Completion"))) {
                            return (layer.field.completion_0()).tofloat();
                        }
                        if (method.startsWith_1("MarchingSquaresBehavior::")) {
                            local fieldMethod = ::GDInstructionOperands.term_1(method.substring_1(jint(method.indexOf_1("::") + 2)));
                            if ("CellWidth".equals_1(fieldMethod)) {
                                return layer.field.cellWidth_0();
                            }
                            if ("CellHeight".equals_1(fieldMethod)) {
                                return layer.field.cellHeight_0();
                            }
                            if ("ContourThreshold".equals_1(fieldMethod)) {
                                return layer.field.threshold_0();
                            }
                            if ("DimensionX".equals_1(fieldMethod)) {
                                return (layer.field.columns_0()).tofloat();
                            }
                            if ("DimensionY".equals_1(fieldMethod)) {
                                return (layer.field.rows_0()).tofloat();
                            }
                            if (("AreaLeft".equals_1(fieldMethod) || "AreaTop".equals_1(fieldMethod))) {
                                return 0.0;
                            }
                            if ("AreaRight".equals_1(fieldMethod)) {
                                return (layer.field.width_0()).tofloat();
                            }
                            if ("AreaBottom".equals_1(fieldMethod)) {
                                return (layer.field.height_0()).tofloat();
                            }
                            if ((("NormalX".equals_1(fieldMethod) || "NormalY".equals_1(fieldMethod)) || "NormalZ".equals_1(fieldMethod))) {
                                local normalSeparator = ::GDInstructionOperands.operator_2(arg, ",");
                                return layer.field.normal_3(this.number_1(arg.substring_2(0, normalSeparator)), this.number_1(arg.substring_1(jint(normalSeparator + 1))), jint(fieldMethod.charAt_1(6) - 'X'));
                            }
                            if ("FieldValue".equals_1(fieldMethod)) {
                                local pointComma = ::GDInstructionOperands.operator_2(arg, ",");
                                return layer.field.valueAt_2(this.number_1(arg.substring_2(0, pointComma)), this.number_1(arg.substring_1(jint(pointComma + 1))));
                            }
                        }
                        if (((method.contains_1("::") && !method.startsWith_1("DraggableSliderControl::")) && !method.startsWith_1("Physics2::this.gdUtil.LinearVelocity"))) {
                            return this.behaviorValue_3(layer, function_, arg);
                        }
                        if ((method.equals_1("Charges") || method.equals_1("this.gdUtil.Charges"))) {
                            return (layer.abilities.charges_1(this.text_1(arg))).tofloat();
                        }
                        if (method.equals_1("ForceLength")) {
                            return this.state.eventForces.speed_1(layer);
                        }
                        if ((method.equals_1("ForceX") || method.equals_1("ForceY"))) {
                            return this.state.eventForces.component_3(layer, method.equals_1("ForceX"), this.state.frameIndex_0());
                        }
                        if (method.equals_1("ForceAngle")) {
                            return this.state.eventForces.angle_1(layer);
                        }
                        if (method.equals_1("ObjectTimerElapsedTime")) {
                            return this.state.readObjectTimer_2(layer, this.text_1(arg));
                        }
                        if (method.equals_1("AngleToObject")) {
                            this.collect_2(arg.trim_0(), this.other);
                            if (this.other.isEmpty_0()) {
                                return 0.0;
                            }
                            local center = this.sourceLayer_1(this.other).gdObject;
                            return ::Math.toDegrees_1(::Math.atan2_2(jint(center.CenterY_0() - layer.gdObject.CenterY_0()), jint(center.CenterX_0() - layer.gdObject.CenterX_0())));
                        }
                        if (method.equals_1("AngleToPosition")) {
                            local angleSeparatorForPoint = ::GDInstructionOperands.operator_2(arg, ",");
                            return ::Math.toDegrees_1(::Math.atan2_2((this.number_1(arg.substring_1(jint(angleSeparatorForPoint + 1))) - (layer.gdObject.CenterY_0()).tofloat()), (this.number_1(arg.substring_2(0, angleSeparatorForPoint)) - (layer.gdObject.CenterX_0()).tofloat())));
                        }
                        if (method.equals_1("VariableChildCount")) {
                            return (this.variables.count_2(layer.gdObject, ::GDInstructionOperands.path_1(arg))).tofloat();
                        }
                        if (method.equals_1("Sprite")) {
                            return layer.getIndexedAnimationInterface_0().getFrame_0();
                        }
                        if (method.equals_1("XOffset")) {
                            return layer.textureOffsetX;
                        }
                        if (method.equals_1("YOffset")) {
                            return layer.textureOffsetY;
                        }
                        if (method.equals_1("ClaimedReward")) {
                            return this.numericVariable_2(layer.gdObject, "ClaimedAmount");
                        }
                        if (method.equals_1("ActiveSlot")) {
                            return this.numericVariable_2(layer.gdObject, "ActiveSlotNum");
                        }
                        if (method.equals_1("Variable")) {
                            return this.numericVariable_2(layer.gdObject, arg);
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityX".equals_1(method)) {
                            return (layer.isMovingX_0()).tofloat();
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityY".equals_1(method)) {
                            return (layer.isMovingY_0()).tofloat();
                        }
                        if ("DistanceToPosition".equals_1(method)) {
                            local distanceComma = ::GDInstructionOperands.operator_2(arg, ",");
                            return ::Math.hypot_2((this.number_1(arg.substring_2(0, distanceComma)) - (layer.gdObject.CenterX_0()).tofloat()), (this.number_1(arg.substring_1(jint(distanceComma + 1))) - (layer.gdObject.CenterY_0()).tofloat()));
                        }
                        if ("Distance".equals_1(method)) {
                            this.collect_2(arg, this.other);
                            if (this.other.isEmpty_0()) {
                                return 0.0;
                            }
                            local target = this.other.get_1(0).gdObject;
                            return ::Math.hypot_2(jint(target.CenterX_0() - layer.gdObject.CenterX_0()), jint(target.CenterY_0() - layer.gdObject.CenterY_0()));
                        }
                        if ("ChosenLevel".equals_1(method)) {
                            return (layer.selector.chosen).tofloat();
                        }
                        if ("ItemLevel".equals_1(method)) {
                            return (layer.shop.level_1(this.text_1(arg))).tofloat();
                        }
                        if ("Money".equals_1(method)) {
                            return (layer.shop.money_1(this.text_1(arg))).tofloat();
                        }
                        if (("Scale::Value".equals_1(method) || "Scale::this.gdUtil.Value".equals_1(method))) {
                            return layer.gdObject.scaleX;
                        }
                        if (("Value".equals_1(method) || "this.gdUtil.Value".equals_1(method))) {
                            return this.state.panelControls.get_1(layer);
                        }
                        if (("DraggableSliderControl::this.gdUtil.Value".equals_1(method) || "DraggableSliderControl::Value".equals_1(method))) {
                            return this.state.sliderValues.getOrDefault_2(layer, 0.0);
                        }
                        if ((((("PointX".equals_1(method) || "PointY".equals_1(method))) && this.state.hasPhysics_0()) && this.state.physics_0().hasAnchor_2(layer, ::GDInstructionOperands.path_1(::GDInstructionOperands.unquote_1(arg))))) {
                            return this.state.physics_0().anchorValue_3(layer, ::GDInstructionOperands.path_1(::GDInstructionOperands.unquote_1(arg)), "PointX".equals_1(method));
                        }
                        if (("PointX".equals_1(method) || "PointY".equals_1(method))) {
                            local horizontal = "PointX".equals_1(method);
                            local point = ::GDInstructionOperands.path_1(::GDInstructionOperands.unquote_1(arg));
                            if ((this.state.hasOffsetOrigin_2(layer.gdObject, point) && !this.state.platforms.usesLayerBounds_1(layer))) {
                                return (this.state.spriteWorldPoint_3(layer.gdObject, point, horizontal)).tofloat();
                            }
                            local coordinate = this.state.pointOffset_4(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY));
                            local scale = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY);
                            local offset = ::Math.round_1((::Math.abs_1(scale) * coordinate));
                            local dimension = (horizontal ? layer.gdObject.width : layer.gdObject.height);
                            return (jint(((horizontal ? layer.getXP_0() : layer.getYP_0())) + (((scale < 0.0) ? jint(dimension - offset) : offset)))).tofloat();
                        }
                        return this.expressionProperty_2(layer.gdObject, method);
                    }
            }
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unsupported numeric expression " + expression));
        }
        if (this.arguments.containsKey_1(expression)) {
            return ::Double.parseDouble_1(this.arguments.get_1(expression).toString_0());
        }
        if (this.state.eventNumbers.containsKey_1(expression)) {
            return this.state.eventNumbers.get_1(expression);
        }
        local arrayStart = expression.indexOf_1('[');
        local arrayEnd = expression.indexOf_2("].", jint(arrayStart + 1));
        if ((((arrayStart > 0) && (arrayEnd > arrayStart)) && !this.state.structureStrings.isEmpty_0())) {
            local arrayName = ::GDInstructionOperands.path_1(expression.substring_2(0, arrayStart));
            local item = jd2i(this.number_1(expression.substring_2(jint(arrayStart + 1), arrayEnd)));
            local key = (((arrayName + jcharstr('[')) + jstr(item)) + expression.substring_1(arrayEnd));
            if (this.state.structureStrings.containsKey_1(key)) {
                local valueText = this.state.structureStrings.get_1(key);
                return (valueText.isEmpty_0() ? 0 : ::Double.parseDouble_1(valueText));
            }
        }
        local dot = expression.indexOf_1('.');
        if (((dot > 0) && !expression.startsWith_1("this."))) {
            this.collect_2(expression.substring_2(0, dot), this.other);
            if (!this.other.isEmpty_0()) {
                local owner = this.sourceLayer_1(this.other).gdObject;
                local path = expression.substring_1(jint(dot + 1));
                local bracket = path.indexOf_1('[');
                if (((bracket > 0) && path.endsWith_1("]"))) {
                    local fieldName = path.substring_2(0, bracket);
                    if (!this.variables.has_2(owner, fieldName)) {
                        return 0.0;
                    }
                    local array = this.variables.get_2(owner, fieldName);
                    local index = jd2i(this.number_1(path.substring_2(jint(bracket + 1), jint(path.length_0() - 1))));
                    if (((!jgetclass(array).isArray_0() || (index < 0)) || (index >= ::Array.getLength_1(array)))) {
                        return 0.0;
                    }
                    return ::Double.parseDouble_1(::Array.get_2(array, index).toString_0());
                }
                return this.numericVariable_2(owner, path);
            }
        }
        local bracketStart = expression.indexOf_1('[');
        if (((bracketStart > 0) && expression.endsWith_1("]"))) {
            local container = expression.substring_2(0, bracketStart);
            local parent = this.scope_1(container);
            local field = ::GDInstructionOperands.path_1(container);
            if (!this.variables.has_2(parent, field)) {
                return 0.0;
            }
            local values = this.variables.get_2(parent, field);
            if ((!jgetclass(values).isArray_0() && expression.substring_1(bracketStart).contains_1("."))) {
                return this.numericVariable_2(parent, this.structurePath_1(expression));
            }
            local nested = expression.indexOf_2("][", jint(bracketStart + 1));
            if (((nested > 0) && jinstanceof(values, ""))) {
                local row = jd2i(this.number_1(expression.substring_2(jint(bracketStart + 1), nested)));
                local col = jd2i(this.number_1(expression.substring_2(jint(nested + 2), jint(expression.length_0() - 1))));
                local rows = values;
                if (((((row < 0) || (row >= rows.len())) || (col < 0)) || (col >= rows[row].len()))) {
                    return 0.0;
                }
                return ::Double.parseDouble_1(rows[row][col]);
            }
            local index = jd2i(this.number_1(expression.substring_2(jint(bracketStart + 1), jint(expression.length_0() - 1))));
            if (((!jgetclass(values).isArray_0() || (index < 0)) || (index >= ::Array.getLength_1(values)))) {
                return 0.0;
            }
            local entry = ::Array.get_2(values, index);
            if ((entry == null)) {
                return 0.0;
            }
            if (jinstanceof(entry, "Number")) {
                return (entry).doubleValue_0();
            }
            return ::Double.parseDouble_1(entry.toString_0());
        }
        return this.numericVariable_2(this.scope_1(expression), ::GDInstructionOperands.path_1(expression));
    }
}

class GDInstructionOperands_PositionFilter extends ::JObject {
    static jclassname = "GDInstructionOperands_PositionFilter";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    target = null;
    horizontal = false;
    op = null;
    threshold = null;
    inverted = false;

    function initFields_GDInstructionOperands_PositionFilter() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionOperands_PositionFilter_5(target, horizontal, op, threshold, inverted) {
            base.jinit_JObject_0();
            this.initFields_GDInstructionOperands_PositionFilter();
            this.target = target;
            this.horizontal = horizontal;
            this.op = op;
            this.threshold = threshold;
            this.inverted = inverted;
            return this;
        }
}



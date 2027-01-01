/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.logic.io.file.FileSystem;
import java.lang.reflect.Array;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.HashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.SoftJoystickInterface;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDUtil;

/** Resolve operands against the selected instance and the generated scene and game globals. */
@groovy.transform.CompileStatic
class GDInstructionOperands {
    private static final int RANKS_PER_SUIT = 13;

    private static final int SUITS = 4;

    @groovy.transform.PackageScope static String cardColor(final double id) {
        return id <= 2 * GDInstructionOperands.RANKS_PER_SUIT - 1 ? 'Red' : 'Black';
    }

    @groovy.transform.PackageScope double cardId(final GDGameLayer layer, final String behavior) throws Exception {
        final String path = '__behavior.' + behavior + '.CardId';
        if (!this.variables.has(layer.@gdObject, path)) {
            return 0;
        }
        return this.numericVariable(layer.@gdObject, path);
    }

    @groovy.transform.PackageScope void setCardId(final GDGameLayer layer, final String behavior, final double id) throws Exception {
        this.variables.set(layer.@gdObject, '__behavior.' + behavior + '.CardId', id);
    }

    @groovy.transform.PackageScope static double cardNumber(final double id, final String member) {
        if ('Value'.equals(member)) {
            return id % GDInstructionOperands.RANKS_PER_SUIT;
        }
        if ('SuiteId'.equals(member)) {
            return Math.floor(id / GDInstructionOperands.RANKS_PER_SUIT);
        }
        if ('Id'.equals(member)) {
            return id;
        }
        throw new IllegalArgumentException('Unknown card property ' + member);
    }

    @groovy.transform.PackageScope boolean checkCard(final GDGameLayer layer, final String type, final String behavior, final String expression) throws Exception {
        final double id = this.cardId(layer, behavior);
        if (type.endsWith('::CheckColor')) {
            return GDInstructionOperands.cardColor(id).equals(this.text(expression));
        }
        return GDInstructionOperands.cardNumber(id, type.substring(type.lastIndexOf('::Check') + 7)) == this.number(expression);
    }

    @groovy.transform.PackageScope final GDSceneGlobals scene;

    @groovy.transform.PackageScope final GDGlobals game;

    @groovy.transform.PackageScope final GDInstructionState state;

    @groovy.transform.PackageScope final GDInstructionVariables variables;

    @groovy.transform.PackageScope final GDUtil util = GDUtil.getInstance();

    @groovy.transform.PackageScope final HashMap<String, Object> arguments = new HashMap<>();

    @groovy.transform.PackageScope final ArrayList<GDGameLayer> selection = new ArrayList<>();

    private final ArrayList<GDGameLayer> other = new ArrayList<>();

    @groovy.transform.PackageScope GDGameLayer[] context = new GDGameLayer[0];

    @groovy.transform.PackageScope int selected;

    @groovy.transform.PackageScope static final String GRID_NEIGHBORS = '__Minesweeper.Neighbors';

    @groovy.transform.PackageScope int nearestNode = -1;

    private static final int[] NO_FILTERS = new int[0];

    @groovy.transform.PackageScope int[] instanceFilters = GDInstructionOperands.NO_FILTERS;

    @groovy.transform.PackageScope boolean pointerSource;

    @groovy.transform.PackageScope String pointerSelection = '';

    @groovy.transform.PackageScope GDGameLayer sourceLayer(final ArrayList<GDGameLayer> candidates) {
        if (this.pointerSource) {
            for (final GDGameLayer candidate : candidates) {
                if (this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                    return candidate;
                }
            }
        }
        if (this.nearestNode >= 0 && this.state.@nearestByNode.containsKey(this.nearestNode)) {
            final GDGameLayer nearest = this.state.@nearestByNode.get(this.nearestNode);
            if (candidates.contains(nearest)) {
                return nearest;
            }
        }
        if (this.selected < this.selection.size() && candidates.contains(this.selection.get(this.selected))) {
            return this.selection.get(this.selected);
        }
        for (final GDGameLayer candidate : this.context) {
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get(0);
    }

    private final ArrayList<GDGameLayer> countLayers = new ArrayList<>();

    private final ArrayList<PositionFilter> positionFilters = new ArrayList<>();

    private static final class PositionFilter {
        @groovy.transform.PackageScope final String target;

        @groovy.transform.PackageScope final boolean horizontal;

        @groovy.transform.PackageScope final String op;

        @groovy.transform.PackageScope final String threshold;

        @groovy.transform.PackageScope final boolean inverted;

        PositionFilter(final String target, final boolean horizontal, final String op, final String threshold, final boolean inverted) {
            this.@target = target;
            this.@horizontal = horizontal;
            this.@op = op;
            this.@threshold = threshold;
            this.@inverted = inverted;
        }

    }

    @groovy.transform.PackageScope void addPositionFilter(final String target, final boolean horizontal, final String op, final String threshold, final boolean inverted) {
        this.positionFilters.add(new PositionFilter(target, horizontal, op, threshold, inverted));
    }

    @groovy.transform.PackageScope int pickedCount(final String target, final ArrayList<GDGameLayer> candidates) throws Exception {
        if (this.positionFilters.isEmpty()) {
            return candidates.size();
        }
        int count = 0;
        for (final GDGameLayer candidate : candidates) {
            boolean picked = true;
            for (final PositionFilter filter : this.positionFilters) {
                if (filter.@target.equals(target)) {
                    final double position = filter.@horizontal ? candidate.@gdObject.X() : candidate.@gdObject.Y();
                    if (filter.@inverted == GDInstructionOperands.compare(position, filter.@op, this.number(filter.@threshold))) {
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

    @groovy.transform.PackageScope int countInstances(final String target, final boolean picked) throws Exception {
        if (picked) {
            this.collect(target, this.countLayers);
        } else {
            this.collectScene(target, this.countLayers);
        }
        return picked ? this.pickedCount(target, this.countLayers) : this.countLayers.size();
    }

    GDInstructionOperands(final GDSceneGlobals scene, final GDGlobals game) {
        this.@scene = scene;
        this.@game = game;
        this.@state = scene.@instructions;
        this.@variables = this.state.@variables;
    }

    @groovy.transform.PackageScope void collect(final String name, final ArrayList<GDGameLayer> list) throws Exception {
        this.collectScene(name, list);
        if (!this.pointerSelection.isEmpty() && this.pointerSelection.equals(name)) {
            for (int n = list.size() - 1; n >= 0; n--) {
                if (!this.state.overPointer(list.get(n), this.util.MouseX(), this.util.MouseY())) {
                    list.remove(n);
                }
            }
        }
        for (final int node : this.instanceFilters) {
            this.state.picks(node).restrict(list);
        }
    }

    /** Copy declared terrain scalars into the new tile, including the nested movement costs.      * The declaration values also cover fields unavailable to reflection in GWT. */
    public boolean copyGridFields(final GDGameLayer source, final GDGameLayer target, final String[][] fields) throws Exception {
        if (source == null || target == null || source.isDestroyed() || target.isDestroyed()) {
            return false;
        }
        for (final String[] field : fields) {
            if (!source.@gdObject.@name.equals(field[0])) {
                continue;
            }
            final String path = field[1];
            final Object value = this.variables.has(source.@gdObject, path) ? this.variables.get(source.@gdObject, path) : field[2];
            this.variables.set(target.@gdObject, path, value);
        }
        return true;
    }

    @groovy.transform.PackageScope void collectScene(final String name, final ArrayList<GDGameLayer> list) throws Exception {
        list.clear();
        if (this.state.@releasedGroups.containsKey(name)) {
            final GDGameLayer picked = this.state.@releasedGroups.get(name);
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

    @groovy.transform.PackageScope Object owner(final String path) throws Exception {
        final int dot = path.indexOf(((int) ('.' as char)));
        final int bracket = path.indexOf(((int) ('[' as char)));
        final int end = bracket < 0 ? dot : dot < 0 ? bracket : Math.min(dot, bracket);
        final String root = end < 0 ? path : path.substring(0, end);
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return this.game;
        }
        return this.scene;
    }

    @groovy.transform.PackageScope static String unquote(final String value) {
        if (value.length() >= 2 && value.startsWith('\"') && value.endsWith('\"')) {
            final String literal = value.substring(1, value.length() - 1);
            if (literal.indexOf(((int) ('\\' as char))) < 0) {
                return literal;
            }
            final StringBuilder text = new StringBuilder();
            for (int i = 0; i < literal.length(); i++) {
                final char ch = literal.charAt(i);
                if (ch == ('\\' as char) && i + 1 < literal.length()) {
                    final char escaped = literal.charAt(++i);
                    if (escaped != ('\\' as char) && escaped != ('"' as char)) {
                        text.append(('\\' as char));
                    }
                    text.append(escaped);
                } else {
                    text.append(ch);
                }
            }
            return text.toString();
        }
        return value;
    }

    @groovy.transform.PackageScope static boolean compare(final double left, final String op, final double right) {
        switch (op) {
            case '=':
            case '==':
                return left == right;
            case '!=':
            case '<>':
                return left != right;
            case '<':
                return left < right;
            case '<=':
                return left <= right;
            case '>':
                return left > right;
            case '>=':
                return left >= right;
            default:
                throw new IllegalArgumentException('Comparison ' + op);
        }
    }

    @groovy.transform.PackageScope int pointOffsetX;

    @groovy.transform.PackageScope int pointOffsetY;

    @groovy.transform.PackageScope double expressionProperty(final GDObject anyType, final String name) {
        return GDInstructionOperands.property(anyType, name);
    }

    private static double halfExtent(final GDObject anyType, final boolean horizontal) {
        final double width = horizontal ? anyType.@width : anyType.@height;
        final double height = horizontal ? anyType.@height : anyType.@width;
        final int angle = anyType.Angle() % 180;
        if (angle == 0) {
            return width * 0.5d;
        }
        if (Math.abs(angle) == 90) {
            return height * 0.5d;
        }
        final double radians = Math.toRadians(angle);
        return (Math.abs(Math.cos(radians)) * width + Math.abs(Math.sin(radians)) * height) * 0.5d;
    }

    @groovy.transform.PackageScope static double edgeCoordinate(final GDGameLayer layer, final String side) {
        final boolean horizontal = 'BoundingBoxLeft'.equals(side) || 'BoundingBoxRight'.equals(side);
        return GDInstructionOperands.property(layer.@gdObject, side) - (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());
    }

    @groovy.transform.PackageScope static double movingCenter(final GDGameLayer layer, final boolean horizontal) {
        final int origin = horizontal ? layer.spriteOriginX() : layer.spriteOriginY();
        if (origin == 0) {
            return GDInstructionOperands.property(layer.@gdObject, horizontal ? 'BoundingBoxCenterX' : 'BoundingBoxCenterY');
        }
        return (horizontal ? layer.@gdObject.X() + layer.@gdObject.@width * 0.5d : layer.@gdObject.Y() + layer.@gdObject.@height * 0.5d) - origin;
    }

    @groovy.transform.PackageScope static double distanceToClosestEdge(final GDGameLayer center, final GDGameLayer moving) {
        final double x = GDInstructionOperands.movingCenter(moving, true);
        final double y = GDInstructionOperands.movingCenter(moving, false);
        final double left = GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxLeft');
        final double right = GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxRight');
        final double top = GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxTop');
        final double bottom = GDInstructionOperands.edgeCoordinate(center, 'BoundingBoxBottom');
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return Math.min(Math.min(x - left, right - x), Math.min(y - top, bottom - y));
        }
        return Math.hypot(x - Math.max(left, Math.min(right, x)), y - Math.max(top, Math.min(bottom, y)));
    }

    private void rectangleObjects(final String name) throws Exception {
        if (this.arguments.get(name) instanceof GDGameLayer) {
            this.other.clear();
            this.other.add(((GDGameLayer) this.arguments.get(name)));
        } else {
            this.collect(name, this.other);
        }
    }

    @groovy.transform.PackageScope static double property(final GDObject anyType, final String name) {
        switch (name) {
            case 'Opacity':
                return anyType.@opacity;
            case 'CurrentTime':
                return anyType.@video.time();
            case 'Duration':
                return anyType.@video.duration();
            case 'Volume':
                return anyType.@video.volume();
            case 'PlaybackSpeed':
                return 1;
            case 'Width':
                return anyType.@width;
            case 'Height':
                return anyType.@height;
            case 'X':
                return anyType.X();
            case 'Y':
                return anyType.Y();
            case 'BoundingBoxLeft':
                return anyType.X() + anyType.@width * 0.5d - GDInstructionOperands.halfExtent(anyType, true);
            case 'BoundingBoxTop':
                return anyType.Y() + anyType.@height * 0.5d - GDInstructionOperands.halfExtent(anyType, false);
            case 'CenterX':
            case 'BoundingBoxCenterX':
                return anyType.X() + anyType.@width * (0.5d - anyType.@maskAnchorX);
            case 'CenterY':
            case 'BoundingBoxCenterY':
                return anyType.Y() + anyType.@height * (0.5d - anyType.@maskAnchorY);
            case 'BoundingBoxRight':
                return anyType.X() + anyType.@width * 0.5d + GDInstructionOperands.halfExtent(anyType, true);
            case 'BoundingBoxBottom':
                return anyType.Y() + anyType.@height * 0.5d + GDInstructionOperands.halfExtent(anyType, false);
            case 'Animation':
                return anyType.@animation;
            case 'AnimationSpeedScale':
                return anyType.@timeScale;
            case 'SpineObject::Animation':
            case 'SpineObject::SpineObject::Animation':
                return anyType.@animationMixingDuration;
            case 'ZOrder':
                return anyType.@zOrder - anyType.@placementDepthBase;
            case 'Direction':
                return anyType.directionOrAngle();
            case 'ScaleX':
                return anyType.@scaleX;
            case 'ScaleY':
                return anyType.@scaleY;
            case 'Angle':
                return anyType.Angle();
            default:
                throw new IllegalArgumentException('Object property ' + name);
        }
    }

    @groovy.transform.PackageScope static int operator(final String expression, final String operators) {
        int depth = 0;
        int last = -1;
        boolean quoted = false;
        for (int i = 0; i < expression.length(); i++) {
            final char ch = expression.charAt(i);
            if (quoted && ch == ('\\' as char)) {
                i++;
                continue;
            }
            if (ch == ('"' as char)) {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == ('(' as char) || ch == ('[' as char)) {
                depth++;
            }
            if (ch == (')' as char) || ch == (']' as char)) {
                depth--;
            }
            if (depth < 0) {
                throw new IllegalArgumentException('Unbalanced expression ' + expression);
            }
            if (depth == 0 && operators.indexOf(((int) ch)) >= 0) {
                int previous = i - 1;
                while (previous >= 0 && Character.isWhitespace(expression.charAt(previous))) {
                    previous--;
                }
                if (previous < 0 || '+-*/('.indexOf(((int) expression.charAt(previous))) >= 0) {
                    continue;
                }
                if (previous > 0 && 'eE'.indexOf(((int) expression.charAt(previous))) >= 0 && Character.isDigit(expression.charAt(previous - 1)) && (ch == ('+' as char) || ch == ('-' as char))) {
                    continue;
                }
                last = i;
            }
        }
        if (depth != 0 || quoted) {
            throw new IllegalArgumentException('Unbalanced expression ' + expression);
        }
        return last;
    }

    // Remove the helper prefix only at the beginning of a term, never within a literal.
    private static String term(final String value) {
        final String term = value.trim();
        if (term.startsWith('this.gdUtil.')) {
            return term.substring('this.gdUtil.'.length());
        }
        if (term.startsWith('gdUtil.')) {
            return term.substring('gdUtil.'.length());
        }
        return term;
    }

    private static String path(final String value) {
        final String name = value.trim();
        if (name.startsWith('this.globals.')) {
            return name.substring('this.globals.'.length());
        }
        if (name.startsWith('this.gameGlobals.')) {
            return name.substring('this.gameGlobals.'.length());
        }
        if (name.startsWith('globals.')) {
            return name.substring('globals.'.length());
        }
        if (name.startsWith('gameGlobals.')) {
            return name.substring('gameGlobals.'.length());
        }
        if (name.startsWith('this.')) {
            return name.substring('this.'.length());
        }
        return name;
    }

    private Object scope(final String expression) throws Exception {
        if (expression.startsWith('this.gameGlobals.') || expression.startsWith('gameGlobals.')) {
            return this.game;
        }
        if (expression.startsWith('this.') || expression.startsWith('globals.')) {
            return this.scene;
        }
        return this.owner(expression);
    }

    @groovy.transform.PackageScope static String stringValue(final Object value) {
        if (value instanceof Number) {
            final Number number = ((Number) value);
            if (number.doubleValue() == number.longValue()) {
                return Long.toString(number.longValue());
            }
        }
        return String.valueOf(value);
    }

    private String variableText(final Object owner, final String path) throws Exception {
        final int open = path.indexOf(((int) ('[' as char)));
        if (open > 0 && path.endsWith(']') && !path.contains('][')) {
            final String base = path.substring(0, open);
            if (this.variables.has(owner, base)) {
                final Object array = this.variables.get(owner, base);
                if (array.getClass().isArray()) {
                    final int index = ((int) this.number(path.substring(open + 1, path.length() - 1)));
                    if (index < 0 || index >= Array.getLength(array)) {
                        return '';
                    }
                    return GDInstructionOperands.stringValue(Array.get(array, index));
                }
            }
        }
        if (!this.variables.has(owner, path)) {
            return '';
        }
        return GDInstructionOperands.stringValue(this.variables.get(owner, path));
    }

    @groovy.transform.PackageScope static int channel(final double hue, final double saturation, final double lightness, final int offset) {
        final double k = (offset + hue / 30) % 12;
        final double amplitude = saturation * Math.min(lightness, 1 - lightness);
        final double factor = Math.max(-1, Math.min(1, Math.min(k - 3, 9 - k)));
        return ((int) Math.round(255 * (lightness - amplitude * factor)));
    }

    private String rgbMean(final String arguments) throws Exception {
        final int last = GDInstructionOperands.operator(arguments, ',');
        final int first = GDInstructionOperands.operator(arguments.substring(0, last), ',');
        final int low = GDRichText.rgb(this.text(arguments.substring(0, first)));
        final int high = GDRichText.rgb(this.text(arguments.substring(first + 1, last)));
        final double ratio = this.number(arguments.substring(last + 1));
        final StringBuilder color = new StringBuilder();
        for (int shift = 16; shift >= 0; shift -= 8) {
            if (shift < 16) {
                color.append((';' as char));
            }
            final int a = (low >>> shift) & 255;
            final int b = (high >>> shift) & 255;
            color.append(Math.max(0, Math.min(255, ((int) Math.round(a + ratio * (b - a))))));
        }
        return color.toString();
    }

    private String hslToRgb(final String arguments) throws Exception {
        final int last = GDInstructionOperands.operator(arguments, ',');
        if (last <= 0) {
            throw new IllegalArgumentException('Expected HSL components');
        }
        final int first = GDInstructionOperands.operator(arguments.substring(0, last), ',');
        if (first <= 0 || GDInstructionOperands.operator(arguments.substring(0, first), ',') >= 0) {
            throw new IllegalArgumentException('Expected three HSL components');
        }
        final double hue = (this.number(arguments.substring(0, first)) % 360 + 360) % 360;
        final double saturation = Math.max(0, Math.min(100, this.number(arguments.substring(first + 1, last)))) / 100;
        final double lightness = Math.max(0, Math.min(100, this.number(arguments.substring(last + 1)))) / 100;
        return GDInstructionOperands.channel(hue, saturation, lightness, 0) + ';' + GDInstructionOperands.channel(hue, saturation, lightness, 8) + ';' + GDInstructionOperands.channel(hue, saturation, lightness, 4);
    }

    private String cameraLayer(final String arguments) throws Exception {
        final int comma = GDInstructionOperands.operator(arguments, ',');
        return this.text(comma < 0 ? arguments : arguments.substring(0, comma));
    }

    @groovy.transform.PackageScope String structurePath(final String raw) throws Exception {
        final String path = GDInstructionOperands.path(raw);
        final StringBuilder result = new StringBuilder();
        int start = 0;
        int open = path.indexOf(((int) ('[' as char)));
        while (open >= 0) {
            final int end = path.indexOf(((int) (']' as char)), open);
            if (end == -1) {
                return path;
            }
            final String identifier = path.substring(open + 1, end);
            final String base = path.substring(0, open);
            final Object arrayOwner = this.owner(base);
            if (start == 0 && this.variables.has(arrayOwner, base) && this.variables.get(arrayOwner, base).getClass().isArray()) {
                result.append(base).append(('.' as char)).append(((int) this.number(identifier)));
            } else if (identifier.indexOf(((int) ('.' as char))) > 0 && !identifier.startsWith('\"')) {
                result.append(path, start, open).append(('.' as char)).append(this.text(identifier));
            } else if (this.arguments.containsKey(identifier)) {
                result.append(path, start, open).append(('.' as char)).append(this.arguments.get(identifier));
            } else if (identifier.startsWith('\"') || identifier.endsWith(')')) {
                result.append(path, start, open).append(('.' as char)).append(this.text(identifier));
            } else {
                result.append(path, start, open).append(('.' as char)).append(identifier);
            }
            start = end + 1;
            open = path.indexOf(((int) ('[' as char)), start);
        }
        return result.append(path.substring(start)).toString();
    }

    private String objectText(final String name, final String field) throws Exception {
        this.collect(name, this.other);
        if (this.other.isEmpty()) {
            return '';
        }
        final GDObject owner = this.sourceLayer(this.other).@gdObject;
        return this.variables.has(owner, field) ? this.variableText(owner, field) : '';
    }

    private String choose(final String argument) throws Exception {
        final String[] choices = this.text(argument).split(',', -1);
        return choices[this.util.Random(choices.length - 1)];
    }

    // The original extension accepts a leading decimal (including a signed exponent) like parseFloat.
    private static double parseChoice(final String raw) {
        final String value = raw.trim();
        int index = value.startsWith('+') || value.startsWith('-') ? 1 : 0;
        final int start = index;
        while (index < value.length() && value.charAt(index) >= ('0' as char) && value.charAt(index) <= ('9' as char)) {
            index++;
        }
        int digits = index - start;
        if (index < value.length() && value.charAt(index) == ('.' as char)) {
            index++;
            while (index < value.length() && value.charAt(index) >= ('0' as char) && value.charAt(index) <= ('9' as char)) {
                index++;
                digits++;
            }
        }
        if (digits == 0) {
            return Double.NaN;
        }
        if (index < value.length() && (value.charAt(index) == ('E' as char) || value.charAt(index) == ('e' as char))) {
            final int exp = index++;
            if (index < value.length() && (value.charAt(index) == ('-' as char) || value.charAt(index) == ('+' as char))) {
                index++;
            }
            final int after = index;
            while (index < value.length() && value.charAt(index) >= ('0' as char) && value.charAt(index) <= ('9' as char)) {
                index++;
            }
            if (index == after) {
                index = exp;
            }
        }
        return Double.parseDouble(value.substring(0, index));
    }

    private String digits(final long value, final int size) {
        final String text = Long.toString(value);
        return text.length() < size ? '000'.substring(0, size - text.length()) + text : text;
    }

    @groovy.transform.PackageScope String text(final String value) throws Exception {
        final String expression = GDInstructionOperands.term(value);
        if (expression.isEmpty() || expression.equals('EMPTY_STRING')) {
            return '';
        }
        final int plus = GDInstructionOperands.operator(expression, '+');
        if (plus > 0) {
            return this.text(expression.substring(0, plus)) + this.text(expression.substring(plus + 1));
        }
        if (expression.startsWith('\"')) {
            return GDInstructionOperands.unquote(expression);
        }
        if (expression.endsWith('.ClickedButtonId()')) {
            final String objectName = GDInstructionOperands.path(expression.substring(0, expression.indexOf('.ClickedButtonId()')));
            return this.state.@titleClicks.getOrDefault(objectName, '');
        }
        final int open = expression.indexOf(((int) ('(' as char)));
        if (open >= 0 && expression.endsWith(')')) {
            final String function = expression.substring(0, open);
            final String arg = expression.substring(open + 1, expression.length() - 1).trim();
            if (function.startsWith('DialogueTree::')) {
                final String operation = GDInstructionOperands.term(function.substring('DialogueTree::'.length()));
                if ('Option'.equals(operation)) {
                    return this.state.@dialogue.option(((int) this.number(arg)));
                }
                if ('OptionsCount'.equals(operation)) {
                    return Integer.toString(this.state.@dialogue.optionCount());
                }
                return this.state.@dialogue.expression(operation, GDInstructionOperands.unquote(arg));
            }
            if (function.endsWith('.PickedChoice') || function.endsWith('.FocusedChoice') || function.endsWith('.Speaker') || function.endsWith('.Portrait')) {
                this.collect(function.substring(0, function.indexOf(((int) ('.' as char)))), this.other);
                if (!this.other.isEmpty()) {
                    final GDDialogueBox box = this.sourceLayer(this.other).@dialogueBox;
                    if (box !== GDDialogueBox.EMPTY) {
                        if (function.endsWith('.PickedChoice')) {
                            return box.picked(this.state.frameIndex());
                        }
                        if (function.endsWith('.FocusedChoice')) {
                            return box.focusedChoice();
                        }
                        if (function.endsWith('.Speaker')) {
                            return box.speaker();
                        }
                        return box.portrait();
                    }
                }
            }
            if (function.endsWith('.SelectedItem') || function.endsWith('.LockedItemChoice') || function.endsWith('.FocusedItem')) {
                this.collect(function.substring(0, function.indexOf(((int) ('.' as char)))), this.other);
                if (this.other.isEmpty()) {
                    return '';
                }
                final GDGameLayer owner = this.sourceLayer(this.other);
                if (owner.@characterSelector !== GDCharacterSelector.EMPTY) {
                    if (function.endsWith('.LockedItemChoice')) {
                        return owner.@characterSelector.lockedChoice();
                    }
                    if (function.endsWith('.FocusedItem')) {
                        return owner.@characterSelector.focused();
                    }
                    return owner.@characterSelector.selected();
                }
                return this.variableText(owner.@gdObject, 'SelectedItemId');
            }
            if (function.endsWith('.ItemIcon') || function.endsWith('.EquippedItem') || function.endsWith('.FailureReason')) {
                this.collect(function.substring(0, function.indexOf(((int) ('.' as char)))), this.other);
                if (this.other.isEmpty()) {
                    return '';
                }
                final GDShopDialog shop = this.other.get(0).@shop;
                if (function.endsWith('.FailureReason')) {
                    return shop.failure();
                }
                return function.endsWith('.ItemIcon') ? shop.image(this.text(arg)) : shop.equipped(this.text(arg));
            }
            if (function.equals('SettingsDialog::ChoiceValue') || function.equals('SettingsDialog::this.gdUtil.ChoiceValue')) {
                return this.state.@dialogs.label(this.text(arg));
            }
            if (function.contains('.Swipe::') && function.endsWith('Average4Direction')) {
                return this.state.@objectSwipe.average(false);
            }
            if (function.contains('.Swipe::') && function.endsWith('Average8Direction')) {
                return this.state.@objectSwipe.average(true);
            }
            switch (function) {
                case '':
                    return this.text(arg);
                case 'FileSystem.DesktopPath':
                case 'FileSystem::DesktopPath':
                case 'FileSystem::this.gdUtil.DesktopPath':
                    return GDDirectories.getInstance().desktopPath();
                case 'FileSystem.DocumentsPath':
                case 'FileSystem::DocumentsPath':
                case 'FileSystem::this.gdUtil.DocumentsPath':
                    return GDDirectories.getInstance().documentsPath();
                case 'FileSystem.PathDelimiter':
                case 'FileSystem::PathDelimiter':
                case 'FileSystem::this.gdUtil.PathDelimiter':
                    return String.valueOf(FileSystem.PathDelimiter());
                case 'FileSystem.UserHomePath':
                case 'FileSystem::UserHomePath':
                case 'FileSystem::this.gdUtil.UserHomePath':
                    return FileSystem.UserHomePath();
                case 'FileSystem.DirectoryName':
                case 'FileSystem::DirectoryName':
                case 'FileSystem::this.gdUtil.DirectoryName':
                    return FileSystem.DirectoryName(this.text(arg));
                case 'FileSystem.ExtensionName':
                case 'FileSystem::ExtensionName':
                case 'FileSystem::this.gdUtil.ExtensionName':
                    return FileSystem.ExtensionName(this.text(arg));
                case 'LastPressedKey':
                    return this.state.lastPressedKey();
                case 'Toolbar::SelectedTool':
                case 'Toolbar::this.gdUtil.SelectedTool':
                    return this.state.@selectedTool;
                case 'NewLine':
                    return '\n';
                case 'GetArgumentAsString':
                    return GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ''));
                case 'VariableString':
                    return this.variableText(this.scope(arg), arg.contains('[') ? this.structurePath(arg) : GDInstructionOperands.path(arg));
                case 'GlobalVariableString':
                    final String globalTextPath = arg.contains('][') || arg.contains('.') ? this.structurePath(arg) : GDInstructionOperands.path(arg);
                    if (this.game.@implicitStructureStrings.containsKey(globalTextPath)) {
                        return this.game.@implicitStructureStrings.get(globalTextPath);
                    }
                    return this.variableText(this.game, globalTextPath);
                case 'Choose::RandomString':
                case 'Choose::this.gdUtil.RandomString':
                    return this.choose(arg);
                case 'ArrayTools::Join':
                case 'ArrayTools::this.gdUtil.Join':
                    final int comma = GDInstructionOperands.operator(arg, ',');
                    final String source = arg.substring(0, comma).trim();
                    final Object values = this.variables.get(this.scope(source), GDInstructionOperands.path(source));
                    if (!(values instanceof String[])) {
                        return '';
                    }
                    return String.join(this.text(arg.substring(comma + 1)), ((String[]) values));
                case 'StrReplaceAll':
                case 'StrReplaceOne':
                    final int last = GDInstructionOperands.operator(arg, ',');
                    final int first = GDInstructionOperands.operator(arg.substring(0, last), ',');
                    final String whole = this.text(arg.substring(0, first));
                    final String find = this.text(arg.substring(first + 1, last));
                    final String replacement = this.text(arg.substring(last + 1));
                    if (function.equals('StrReplaceAll')) {
                        return whole.replace(find, replacement);
                    }
                    final int found = whole.indexOf(find);
                    return found < 0 ? whole : whole.substring(0, found) + replacement + whole.substring(found + find.length());
                case 'SubStr':
                    final int end = GDInstructionOperands.operator(arg, ',');
                    final int split = GDInstructionOperands.operator(arg.substring(0, end), ',');
                    final String original = this.text(arg.substring(0, split));
                    final int begin = Math.min(original.length(), Math.max(0, ((int) this.number(arg.substring(split + 1, end)))));
                    final int length = Math.max(0, ((int) this.number(arg.substring(end + 1))));
                    return original.substring(begin, begin + Math.min(length, original.length() - begin));
                case 'VoiceRecognition::RetrieveStatus':
                case 'VoiceRecognition::this.gdUtil.RetrieveStatus':
                    return this.state.@voiceRecognition.status();
                case 'VoiceRecognition::RetrieveError':
                case 'VoiceRecognition::this.gdUtil.RetrieveError':
                    return this.state.@voiceRecognition.error();
                case 'VoiceRecognition::RetrievetResultText':
                case 'VoiceRecognition::this.gdUtil.RetrievetResultText':
                    return this.state.@voiceRecognition.result();
                case 'Gamepads::this.gdUtil.GamepadType':
                    return this.state.gamepadType(((int) this.number(arg)));
                case 'Gamepads::this.gdUtil.LastButtonString':
                    final int layoutComma = GDInstructionOperands.operator(arg, ',');
                    return this.state.lastGamepadButton(((int) this.number(arg.substring(0, layoutComma))), this.text(arg.substring(layoutComma + 1)));
                case 'CommonUtils::this.gdUtil.ToLocaleString':
                    return NumberFormat.getNumberInstance().format(this.number(arg));
                case 'TimeFormatter::ClipTime':
                case 'TimeFormatter::this.gdUtil.ClipTime':
                    {
                        final long seconds = Math.max(0L, Math.round(this.number(arg)));
                        final String partial = this.digits(Math.divideExact(seconds, ((long) 60)) % 60, 2) + ':' + this.digits(seconds % 60, 2);
                        return seconds < 3600 ? partial : this.digits(Math.divideExact(seconds, ((long) 3600)), 2) + ':' + partial;
                    }
                case 'TimeFormatter::this.gdUtil.SecondsToHHMMSS000':
                    final long millis = Math.floorMod(((long) (this.number(arg) * 1000)), 86400000L);
                    final String clock = this.digits(Math.divideExact(millis, ((long) 3600000)), 2) + ':' + this.digits(Math.divideExact(millis, ((long) 60000)) % 60, 2) + ':' + this.digits(Math.divideExact(millis, ((long) 1000)) % 60, 2) + '.' + this.digits(millis % 1000, 3);
                    return millis < 3600000 ? clock.substring(3) : clock;
                case 'PlayerAuthentication::this.gdUtil.Username':
                    // The offline desktop session has no authenticated GDevelop player.
                    return '';
                case 'SwipeGesture::Layer':
                case 'SwipeGesture::this.gdUtil.Layer':
                    return this.state.@swipe.@layer;
                case 'LargeNumberToString':
                case 'ToString':
                    return GDInstructionOperands.stringValue(this.number(arg));
                case 'PlayingCard::Color':
                case 'PlayingCard::this.gdUtil.Color':
                    return GDInstructionOperands.cardColor(this.number(arg));
                case 'ColorConversion::HslToRgb':
                case 'ColorConversion::this.gdUtil.HslToRgb':
                    return this.hslToRgb(arg);
                case 'ColorConversion::RgbMean':
                case 'ColorConversion::this.gdUtil.RgbMean':
                    return this.rgbMean(arg);
                default:
                    if (function.endsWith('.VariableString') && this.selected < this.selection.size()) {
                        final GDObject anyType = this.selection.get(this.selected).@gdObject;
                        if (function.equals(anyType.@name + '.VariableString')) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg));
                        }
                    }
                    if (function.endsWith('.AnimationName')) {
                        this.collect(function.substring(0, function.length() - '.AnimationName'.length()), this.other);
                        if (this.other.isEmpty()) {
                            return '';
                        }
                        final GDObject anyType = this.sourceLayer(this.other).@gdObject;
                        return anyType.getAnimationFromIndex(anyType.@animation);
                    }
                    if (function.endsWith('.ObjectName')) {
                        this.collect(function.substring(0, function.length() - '.ObjectName'.length()), this.other);
                        return this.other.isEmpty() ? '' : this.other.get(0).@gdObject.name;
                    }
                    if (function.endsWith('.String')) {
                        this.collect(function.substring(0, function.length() - '.String'.length()), this.other);
                        return this.other.isEmpty() ? '' : this.other.get(0).Text();
                    }
                    if (function.endsWith('GDGameLayer.Text')) {
                        this.collect(function.substring(0, function.length() - 'GDGameLayer.Text'.length()), this.other);
                        return this.other.isEmpty() ? '' : this.sourceLayer(this.other).Text();
                    }
                    if (function.endsWith('.VariableString')) {
                        return this.objectText(function.substring(0, function.indexOf(((int) ('.' as char)))), arg);
                    }
                    if (function.endsWith('.Animation::Name') || function.endsWith('.Animation::this.gdUtil.Name')) {
                        this.collect(function.substring(0, function.indexOf(((int) ('.' as char)))), this.other);
                        if (this.other.isEmpty()) {
                            return '';
                        }
                        final GDObject animated = this.sourceLayer(this.other).@gdObject;
                        return animated.getAnimationFromIndex(animated.@animation);
                    }
                    if (function.endsWith('.AnimationName')) {
                        this.collect(function.substring(0, function.length() - '.AnimationName'.length()), this.other);
                        if (this.other.isEmpty()) {
                            return '';
                        }
                        final GDObject anyType = this.sourceLayer(this.other).@gdObject;
                        return anyType.getAnimationFromIndex(anyType.@animation);
                    }
                    if (function.endsWith('.ObjectName')) {
                        if (!this.state.@clickedObject.isEmpty()) {
                            return this.state.@clickedObject;
                        }
                        this.collect(function.substring(0, function.length() - 11), this.other);
                        return this.other.isEmpty() ? '' : this.other.get(0).@gdObject.name;
                    }
                    if (function.endsWith('.Layer')) {
                        final String name = function.substring(0, function.length() - 6);
                        if (this.arguments.get(name) instanceof GDGameLayer) {
                            return (((GDGameLayer) this.arguments.get(name))).@gdObject.@gdLayerName;
                        }
                        if (this.selected < this.selection.size() && name.equals(this.selection.get(this.selected).@gdObject.name)) {
                            return this.selection.get(this.selected).@gdObject.gdLayerName;
                        }
                        this.collect(name, this.other);
                        return this.other.isEmpty() ? '' : this.other.get(0).@gdObject.gdLayerName;
                    }
                    return GDInstructionOperands.stringValue(this.number(expression));
            }
        }
        if (this.state.@eventNumbers.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.state.@eventNumbers.get(expression));
        }
        if (this.arguments.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.arguments.get(expression));
        }
        final String name = GDInstructionOperands.path(expression);
        final int separator = expression.indexOf(((int) ('.' as char)));
        if (separator > 0 && !expression.startsWith('this.') && !expression.startsWith('globals.') && !expression.startsWith('gameGlobals.')) {
            this.collect(expression.substring(0, separator), this.other);
            if (!this.other.isEmpty()) {
                final GDObject data = this.sourceLayer(this.other).@gdObject;
                final String property = expression.substring(separator + 1);
                final int arrayStart = property.indexOf(((int) ('[' as char)));
                if (arrayStart > 0 && property.endsWith(']') && this.variables.has(data, property.substring(0, arrayStart))) {
                    return this.variableText(data, property);
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property);
                }
            }
        }
        final int bracket = name.indexOf(((int) ('[' as char)));
        if (bracket > 0 && name.endsWith(']') && this.variables.has(this.owner(name), name.substring(0, bracket))) {
            return this.variableText(this.owner(name), name);
        }
        final int close = name.indexOf('].', bracket + 1);
        if (bracket > 0 && close > bracket) {
            final int index = ((int) this.number(name.substring(bracket + 1, close)));
            final String field = name.substring(0, bracket + 1) + index + name.substring(close);
            if (this.state.@structureStrings.containsKey(field)) {
                return this.state.@structureStrings.get(field);
            }
            final String childPath = this.structurePath(field);
            final Object childOwner = this.scope(expression);
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath);
            }
        }
        final Object scope = this.scope(expression);
        if (this.variables.has(scope, name)) {
            return this.variableText(scope, name);
        }
        final int field = expression.indexOf(((int) ('.' as char)));
        if (field > 0 && Character.isJavaIdentifierStart(expression.charAt(0))) {
            return this.objectText(expression.substring(0, field), expression.substring(field + 1));
        }
        return expression;
    }

    @groovy.transform.PackageScope double numericVariable(final Object scope, final String path) throws Exception {
        if (scope === this.scene && this.state.@sliderNumbers.containsKey(path)) {
            return this.state.@sliderNumbers.get(path);
        }
        if (!this.variables.has(scope, path)) {
            return 0;
        }
        final Object value = this.variables.get(scope, path);
        if (value instanceof Number) {
            return (((Number) value)).doubleValue();
        }
        if (value instanceof Boolean) {
            return Boolean.TRUE.equals(value) ? 1 : 0;
        }
        final String literal = value.toString().trim();
        if (literal.isEmpty()) {
            return 0;
        }
        return Double.parseDouble(literal);
    }

    @groovy.transform.PackageScope double behaviorValue(final GDGameLayer layer, final String function, final String argument) throws Exception {
        final String method = function.replace('::this.gdUtil.', '::');
        if (method.contains('.PlayingCard::')) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, 'PlayingCard'), method.substring(method.lastIndexOf('::') + 2));
        }
        if (method.endsWith('::AimingAngle')) {
            return layer.@gdObject.turret(method.substring(method.indexOf(((int) ('.' as char))) + 1, method.indexOf('::'))).angle();
        }
        if (method.endsWith('.PathPainter::IntersectionX') || method.endsWith('.PathPainter::IntersectionY')) {
            if (this.state.@fieldPaths.containsKey(layer)) {
                final GDFieldPath path = this.state.@fieldPaths.get(layer);
                return method.endsWith('IntersectionX') ? path.@hitX : path.@hitY;
            }
            final String field = '__behavior.PathPainter.MarchingSquare' + method.substring(method.indexOf('::') + 2);
            if (this.variables.has(layer.@gdObject, field)) {
                return this.numericVariable(layer.@gdObject, field);
            }
        }
        throw new IllegalArgumentException('Unknown behavior expression ' + function);
    }

    private double groupCenter(final String group, final boolean horizontal) throws Exception {
        final ArrayList<GDGameLayer> layers = new ArrayList<>();
        this.collect(group.trim(), layers);
        double min = Double.POSITIVE_INFINITY;
        double max = Double.NEGATIVE_INFINITY;
        for (final GDGameLayer layer : layers) {
            if (layer.isDestroyed()) {
                continue;
            }
            min = Math.min(min, GDInstructionOperands.property(layer.@gdObject, horizontal ? 'BoundingBoxLeft' : 'BoundingBoxTop'));
            max = Math.max(max, GDInstructionOperands.property(layer.@gdObject, horizontal ? 'BoundingBoxRight' : 'BoundingBoxBottom'));
        }
        return min <= max ? (min + max) * 0.5d : 0;
    }

    private double betweenPositions(final String coordinates, final boolean distance) throws Exception {
        final int third = GDInstructionOperands.operator(coordinates, ',');
        final int second = GDInstructionOperands.operator(coordinates.substring(0, third), ',');
        final int first = GDInstructionOperands.operator(coordinates.substring(0, second), ',');
        final double x1 = this.number(coordinates.substring(0, first));
        final double y1 = this.number(coordinates.substring(first + 1, second));
        final double x2 = this.number(coordinates.substring(second + 1, third));
        final double y2 = this.number(coordinates.substring(third + 1));
        if (distance) {
            return Math.hypot(x2 - x1, y2 - y1);
        }
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1));
    }

    @groovy.transform.PackageScope double number(final String value) throws Exception {
        final String expression = GDInstructionOperands.term(value);
        if (expression.isEmpty()) {
            return 0;
        }
        if (expression.equals('gameTickTimeDelayHelper.startTime') || expression.equals('this.gameTickTimeDelayHelper.startTime')) {
            return this.util.@globalsGameTickTimeDelayHelper.@startTime;
        }
        try {
            return Double.parseDouble(expression);
        } catch (final NumberFormatException notLiteral) {
        }
        int split = GDInstructionOperands.operator(expression, '+-');
        if (split < 0) {
            split = GDInstructionOperands.operator(expression, '*/');
        }
        if (split > 0) {
            final double left = this.number(expression.substring(0, split));
            final double right = this.number(expression.substring(split + 1));
            jSwitchN142791: {
                final char jSwitchValueN142791 = expression.charAt(split);
                int jSwitchIndexN142791 = 3;
                if (jSwitchValueN142791 == ('+' as char)) { jSwitchIndexN142791 = 0; } else if (jSwitchValueN142791 == ('-' as char)) { jSwitchIndexN142791 = 1; } else if (jSwitchValueN142791 == ('*' as char)) { jSwitchIndexN142791 = 2; }
                if (jSwitchIndexN142791 <= 0) {
                    return left + right;
                }
                if (jSwitchIndexN142791 <= 1) {
                    return left - right;
                }
                if (jSwitchIndexN142791 <= 2) {
                    return left * right;
                }
                if (jSwitchIndexN142791 <= 3) {
                    return left / right;
                }
            }
        }
        if (expression.startsWith('-')) {
            return -this.number(expression.substring(1));
        }
        final int open = expression.indexOf(((int) ('(' as char)));
        if (open >= 0 && expression.endsWith(')')) {
            final String function = expression.substring(0, open);
            final String arg = expression.substring(open + 1, expression.length() - 1);
            if (function.contains('.Swipe::')) {
                return this.state.@objectSwipe.measure(function);
            }
            if (function.startsWith('SwipeGesture::')) {
                return this.state.@swipe.value(function, this.state.sceneTime());
            }
            switch (function) {
                case 'Gamepads::GamepadCount':
                case 'Gamepads::this.gdUtil.GamepadCount':
                    return this.state.gamepadCount();
                case 'SpriteMultitouchJoystick::StickAngle':
                case 'SpriteMultitouchJoystick::this.gdUtil.StickAngle':
                case 'SpriteMultitouchJoystick::StickForce':
                case 'SpriteMultitouchJoystick::this.gdUtil.StickForce':
                    {
                        final int separator = GDInstructionOperands.operator(arg, ',');
                        if (separator < 0) {
                            return 0;
                        }
                        return this.state.touchStick(((int) this.number(arg.substring(0, separator))), this.text(arg.substring(separator + 1)), function.endsWith('StickAngle'));
                    }
                case 'Gamepads::StickAngle':
                case 'Gamepads::this.gdUtil.StickAngle':
                case 'Gamepads::StickForce':
                case 'Gamepads::this.gdUtil.StickForce':
                    {
                        final int stickComma = GDInstructionOperands.operator(arg, ',');
                        return this.state.stick(((int) this.number(arg.substring(0, stickComma))), this.text(arg.substring(stickComma + 1)), function.endsWith('StickAngle'));
                    }
                case 'Gamepads::LastButtonID':
                case 'Gamepads::this.gdUtil.LastButtonID':
                    return this.state.lastButtonId(((int) this.number(arg)));
                case 'Gamepads::AxisValue':
                case 'Gamepads::this.gdUtil.AxisValue':
                    {
                        final int lastComma = GDInstructionOperands.operator(arg, ',');
                        final int firstComma = GDInstructionOperands.operator(arg.substring(0, lastComma), ',');
                        return this.state.axisValue(((int) this.number(arg.substring(0, firstComma))), this.text(arg.substring(firstComma + 1, lastComma)), this.text(arg.substring(lastComma + 1)));
                    }
                case 'SettingsDialog::NumberValue':
                case 'SettingsDialog::this.gdUtil.NumberValue':
                    return this.state.@dialogs.number(this.text(arg));
                case 'StrFind':
                    {
                        final int separator = GDInstructionOperands.operator(arg, ',');
                        if (separator < 0) {
                            return -1;
                        }
                        final String searched = this.text(arg.substring(0, separator));
                        return searched.indexOf(this.text(arg.substring(separator + 1)));
                    }
                case 'StrLength':
                    return this.text(arg).length();
                case 'DistanceBetweenPositions':
                    return this.betweenPositions(arg, true);
                case 'DeviceSensors::OrientationAlpha':
                case 'DeviceSensors::this.gdUtil.OrientationAlpha':
                    return this.state.orientationAlpha();
                case 'DeviceSensors::OrientationBeta':
                case 'DeviceSensors::this.gdUtil.OrientationBeta':
                    return this.state.orientationBeta();
                case 'DeviceSensors::OrientationGamma':
                case 'DeviceSensors::this.gdUtil.OrientationGamma':
                    return this.state.orientationGamma();
                case 'SaveState::TimeSinceLastSave':
                case 'SaveState::this.gdUtil.TimeSinceLastSave':
                    return this.state.@saves.elapsed(true, this.state.sceneTime());
                case 'SaveState::TimeSinceLastLoad':
                case 'SaveState::this.gdUtil.TimeSinceLastLoad':
                    return this.state.@saves.elapsed(false, this.state.sceneTime());
                case 'ToRad':
                    return Math.toRadians(this.number(arg));
                case 'ToDeg':
                    return Math.toDegrees(this.number(arg));
                case 'cos':
                    return Math.cos(this.number(arg));
                case 'sign':
                    return Math.signum(this.number(arg));
                case 'sin':
                    return Math.sin(this.number(arg));
                case 'atan2':
                    final int axes = GDInstructionOperands.operator(arg, ',');
                    return Math.atan2(this.number(arg.substring(0, axes)), this.number(arg.substring(axes + 1)));
                case 'AngleBetweenPositions':
                    return this.betweenPositions(arg, false);
                case 'FindCenterOfObjects::CenterOfObjectsX':
                case 'FindCenterOfObjects::this.gdUtil.CenterOfObjectsX':
                case 'FindCenterOfObjects::CenterOfObjectsY':
                case 'FindCenterOfObjects::this.gdUtil.CenterOfObjectsY':
                    {
                        this.collect(GDInstructionOperands.path(arg), this.other);
                        final boolean horizontal = function.endsWith('X');
                        int min = Integer.MAX_VALUE;
                        int max = Integer.MIN_VALUE;
                        for (final GDGameLayer item : this.other) {
                            if (!item.isDestroyed()) {
                                min = Math.min(min, horizontal ? item.getXP() : item.getYP());
                                max = Math.max(max, horizontal ? item.getX2() : item.getY2());
                            }
                        }
                        if (max < min) {
                            return (horizontal ? this.state.cameraLeft('') + Math.divideExact(this.util.SceneWindowWidth(), 2) : this.state.cameraTop('') + Math.divideExact(this.util.SceneWindowHeight(), 2));
                        }
                        return (max + ((double) min)) / 2;
                    }
                case 'DungeonGenerator::RoomID':
                case 'DungeonGenerator::this.gdUtil.RoomID':
                case 'DungeonGenerator::NeighborCount':
                case 'DungeonGenerator::this.gdUtil.NeighborCount':
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).@gdObject, function.endsWith('RoomID') ? '__DungeonGenerator.RoomID' : '__DungeonGenerator.Neighbors');
                case 'MinesweeperFunctions::NeighborCount':
                case 'MinesweeperFunctions::this.gdUtil.NeighborCount':
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).@gdObject, GDInstructionOperands.GRID_NEIGHBORS);
                case 'Count':
                    return this.countInstances(GDInstructionOperands.path(arg), true);
                case '':
                case 'Variable':
                case 'VariableNumber':
                    if (arg.contains('][') || arg.contains('].') || arg.contains('.VariableString(') || arg.contains('[\"')) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg));
                    }
                    return this.number(arg);
                case 'GlobalVariable':
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg));
                case 'GetArgumentAsNumber':
                    {
                        final String argument = this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0).toString().trim();
                        return argument.isEmpty() ? 0.0d : Double.parseDouble(argument);
                    }
                case 'SceneWindowWidth':
                case 'CameraWidth':
                    return this.util.SceneWindowWidth();
                case 'ScreenHeight':
                case 'SceneWindowHeight':
                case 'CameraHeight':
                    return this.util.SceneWindowHeight();
                case 'MouseX':
                case 'CursorX':
                    final double centerX = this.util.SceneWindowWidth() / 2.0d;
                    final String mouseLayerX = this.cameraLayer(arg);
                    return this.state.projectedOrigin(mouseLayerX, true) + centerX + (this.util.MouseX() - centerX) / this.state.cameraZoom(mouseLayerX);
                case 'MouseY':
                case 'CursorY':
                    final double centerY = this.util.SceneWindowHeight() / 2.0d;
                    final String mouseLayerY = this.cameraLayer(arg);
                    return this.state.projectedOrigin(mouseLayerY, false) + centerY + (this.util.MouseY() - centerY) / this.state.cameraZoom(mouseLayerY);
                case 'min':
                case 'max':
                    final int divider = GDInstructionOperands.operator(arg, ',');
                    final double lhs = this.number(arg.substring(0, divider));
                    final double rhs = this.number(arg.substring(divider + 1));
                    return 'min'.equals(function) ? Math.min(lhs, rhs) : Math.max(lhs, rhs);
                case 'lerp':
                    final int weight = GDInstructionOperands.operator(arg, ',');
                    final int boundary = GDInstructionOperands.operator(arg.substring(0, weight), ',');
                    final double from = this.number(arg.substring(0, boundary));
                    return from + (this.number(arg.substring(boundary + 1, weight)) - from) * this.number(arg.substring(weight + 1));
                case 'clamp':
                    final int last = GDInstructionOperands.operator(arg, ',');
                    final int first = GDInstructionOperands.operator(arg.substring(0, last), ',');
                    return Math.max(this.number(arg.substring(first + 1, last)), Math.min(this.number(arg.substring(last + 1)), this.number(arg.substring(0, first))));
                case 'PinchGesture::CurrentCenterX':
                case 'PinchGesture::this.gdUtil.CurrentCenterX':
                    return this.state.pinchCenter(true, this.text(arg));
                case 'PinchGesture::CurrentCenterY':
                case 'PinchGesture::this.gdUtil.CurrentCenterY':
                    return this.state.pinchCenter(false, this.text(arg));
                case 'StartedTouchOrMouseCount':
                case 'StartedTouchCount':
                    return this.state.startedTouches();
                case 'StartedTouchOrMouseId':
                case 'StartedTouchId':
                    return this.state.startedId(((int) this.number(arg)));
                case 'TouchX':
                case 'TouchY':
                    // TouchX/Y may append layer and camera parameters. Keep nested calls intact.
                    String idExpression = arg;
                    int touchSeparator = GDInstructionOperands.operator(idExpression, ',');
                    while (touchSeparator >= 0) {
                        idExpression = idExpression.substring(0, touchSeparator);
                        touchSeparator = GDInstructionOperands.operator(idExpression, ',');
                    }
                    final int touchId = ((int) this.number(idExpression));
                    return this.state.touchCoordinate(touchId, 'TouchX'.equals(function));
                case 'ToNumber':
                    try {
                        return Double.parseDouble(this.text(arg));
                    } catch (final NumberFormatException invalid) {
                        return 0;
                    }
                case 'sqrt':
                    return Math.sqrt(this.number(arg));
                case 'mod':
                    final int moduloComma = GDInstructionOperands.operator(arg, ',');
                    final double divisor = this.number(arg.substring(moduloComma + 1));
                    return divisor == 0 ? 0 : this.number(arg.substring(0, moduloComma)) % divisor;
                case 'pow':
                    final int powerComma = GDInstructionOperands.operator(arg, ',');
                    return Math.pow(this.number(arg.substring(0, powerComma)), this.number(arg.substring(powerComma + 1)));
                case 'floor':
                    return Math.floor(this.number(arg));
                case 'ReadPixels::this.gdUtil.ReadPixelRed':
                case 'ReadPixels::this.gdUtil.ReadPixelGreen':
                case 'ReadPixels::this.gdUtil.ReadPixelBlue':
                case 'ReadPixels::this.gdUtil.ReadPixelAlpha':
                case 'ReadPixels::ReadPixelRed':
                case 'ReadPixels::ReadPixelGreen':
                case 'ReadPixels::ReadPixelBlue':
                case 'ReadPixels::ReadPixelAlpha':
                    final int pixelComma = GDInstructionOperands.operator(arg, ',');
                    final int px = ((int) this.number(arg.substring(0, pixelComma)));
                    final int py = ((int) this.number(arg.substring(pixelComma + 1)));
                    return this.state.channel(function, px, py);
                case 'roundTo':
                    final int roundSeparator = GDInstructionOperands.operator(arg, ',');
                    final double precision = Math.pow(10, this.number(arg.substring(roundSeparator + 1)));
                    return Math.floor(this.number(arg.substring(0, roundSeparator)) * precision + 0.5d) / precision;
                case 'round':
                    return Math.floor(this.number(arg) + 0.5d);
                case 'ceil':
                    return Math.ceil(this.number(arg));
                case 'ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX':
                case 'ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY':
                case 'ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX':
                case 'ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY':
                    return this.groupCenter(arg, function.endsWith('X'));
                case 'PlayingCard::Value':
                case 'PlayingCard::this.gdUtil.Value':
                case 'PlayingCard::SuiteId':
                case 'PlayingCard::this.gdUtil.SuiteId':
                    return GDInstructionOperands.cardNumber(this.number(arg), function.substring(function.lastIndexOf('::') + 2).replace('this.gdUtil.', ''));
                case 'PlayingCard::Count':
                case 'PlayingCard::this.gdUtil.Count':
                    return GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS;
                case 'RectangleMovement::DistanceToClosestEdge':
                case 'RectangleMovement::this.gdUtil.DistanceToClosestEdge':
                    {
                        final int edgeSeparator = GDInstructionOperands.operator(arg, ',');
                        if (edgeSeparator < 0) {
                            return 0;
                        }
                        this.rectangleObjects(arg.substring(0, edgeSeparator).trim());
                        if (this.other.isEmpty()) {
                            return 0;
                        }
                        final GDGameLayer center = this.sourceLayer(this.other);
                        this.rectangleObjects(arg.substring(edgeSeparator + 1).trim());
                        if (this.other.isEmpty()) {
                            return 0;
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other));
                    }
                case 'PlayingCard::MaxValue':
                case 'PlayingCard::this.gdUtil.MaxValue':
                    return GDInstructionOperands.RANKS_PER_SUIT - 1;
                case 'CurvedMovement::PathEndX':
                case 'CurvedMovement::PathEndY':
                case 'CurvedMovement::this.gdUtil.PathEndX':
                case 'CurvedMovement::this.gdUtil.PathEndY':
                    return this.state.@curves.endpoint(this.text(arg), function.endsWith('X'));
                case 'XFromAngleAndDistance':
                case 'YFromAngleAndDistance':
                    {
                        final int splitAt = GDInstructionOperands.operator(arg, ',');
                        if (splitAt < 0) {
                            throw new IllegalArgumentException('Expected angle and distance');
                        }
                        final double radians = Math.toRadians(this.number(arg.substring(0, splitAt)));
                        final double distance = this.number(arg.substring(splitAt + 1));
                        return distance * (function.startsWith('X') ? Math.cos(radians) : Math.sin(radians));
                    }
                case 'Choose::RandomNumber':
                case 'Choose::this.gdUtil.RandomNumber':
                    return GDInstructionOperands.parseChoice(this.choose(arg));
                case 'RandomWithStep':
                    final int stepSeparator = GDInstructionOperands.operator(arg, ',');
                    final int limitSeparator = GDInstructionOperands.operator(arg.substring(0, stepSeparator), ',');
                    return this.util.RandomWithStep(((int) this.number(arg.substring(0, limitSeparator))), ((int) this.number(arg.substring(limitSeparator + 1, stepSeparator))), ((int) this.number(arg.substring(stepSeparator + 1))));
                case 'Noise::Seed':
                case 'Noise::this.gdUtil.Seed':
                    return this.state.@noise.seed();
                case 'Noise::Simplex2':
                case 'Noise::this.gdUtil.Simplex2':
                    {
                        final int noiseSeparator = GDInstructionOperands.operator(arg, ',');
                        return this.state.noise2d('', this.number(arg.substring(0, noiseSeparator)), this.number(arg.substring(noiseSeparator + 1)));
                    }
                case 'Noise::Noise2d':
                case 'Noise::this.gdUtil.Noise2d':
                    {
                        final int noiseSecondComma = GDInstructionOperands.operator(arg, ',');
                        final int noiseFirstComma = GDInstructionOperands.operator(arg.substring(0, noiseSecondComma), ',');
                        final String generator = this.text(arg.substring(0, noiseFirstComma));
                        return this.state.noise2d(generator, this.number(arg.substring(noiseFirstComma + 1, noiseSecondComma)), this.number(arg.substring(noiseSecondComma + 1)));
                    }
                case 'ExtendedMath::Map':
                case 'ExtendedMath::this.gdUtil.Map':
                    {
                        final double[] numbers = new double[5];
                        int end = arg.length();
                        for (int index = 4; index >= 0; index--) {
                            final int start = GDInstructionOperands.operator(arg.substring(0, end), ',');
                            numbers[index] = this.number(arg.substring(start + 1, end));
                            end = start;
                        }
                        if (numbers[2] == numbers[1]) {
                            return numbers[3];
                        }
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1]);
                    }
                case 'RandomFloat':
                    return this.util.RandomFloat(this.number(arg));
                case 'RandomFloatInRange':
                    final int floatComma = GDInstructionOperands.operator(arg, ',');
                    return this.util.RandomFloatInRange(this.number(arg.substring(0, floatComma)), this.number(arg.substring(floatComma + 1)));
                case 'RandomInRange':
                    final int comma = GDInstructionOperands.operator(arg, ',');
                    return this.util.RandomInRange(((int) this.number(arg.substring(0, comma))), ((int) this.number(arg.substring(comma + 1))));
                case 'Random':
                    return this.util.Random(((int) this.number(arg)));
                case 'DialogueTree::OptionsCount':
                case 'DialogueTree::this.gdUtil.OptionsCount':
                    return this.state.@dialogue.optionCount();
                case 'AngleDifference':
                    final int angleSeparator = GDInstructionOperands.operator(arg, ',');
                    return Math.IEEEremainder(this.number(arg.substring(0, angleSeparator)) - this.number(arg.substring(angleSeparator + 1)), 360.0d);
                case 'exp':
                    return Math.exp(this.number(arg));
                case 'abs':
                    return Math.abs(this.number(arg));
                case 'MousePointerLock::MovementX':
                case 'MousePointerLock::this.gdUtil.MovementX':
                case 'MousePointerLock::MovementY':
                case 'MousePointerLock::this.gdUtil.MovementY':
                    this.state.@relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                    return function.endsWith('MovementX') ? this.state.@relativePointer.@dx : this.state.@relativePointer.@dy;
                case 'MousePointerLock::TouchSpeedFactor':
                case 'MousePointerLock::this.gdUtil.TouchSpeedFactor':
                    return this.state.@relativePointer.@touchSpeed;
                case 'MousePointerLock::TouchX':
                case 'MousePointerLock::this.gdUtil.TouchX':
                case 'MousePointerLock::TouchY':
                case 'MousePointerLock::this.gdUtil.TouchY':
                    return this.state.touchCoordinate(((int) this.number(arg)), function.endsWith('TouchX'));
                case 'WithThreeJS::this.gdUtil.CameraAngle':
                    final String axis = this.text(arg);
                    if ('X'.equals(axis)) {
                        return -Math.IEEEremainder(this.state.@cameraPitch, 360);
                    }
                    if ('Y'.equals(axis)) {
                        return Math.IEEEremainder(this.state.@cameraYaw, 360);
                    }
                    throw new UnsupportedOperationException('Camera axis ' + axis);
                case 'TimerElapsedTime':
                    return this.state.timerSeconds(this.text(arg));
                case 'Raycaster3D::IntersectionX':
                case 'Raycaster3D::this.gdUtil.IntersectionX':
                    return this.state.@intersectionX;
                case 'Raycaster3D::IntersectionY':
                case 'Raycaster3D::this.gdUtil.IntersectionY':
                    return this.state.@intersectionY;
                case 'ColorConversion::Hue':
                case 'ColorConversion::this.gdUtil.Hue':
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).@hue * 360;
                case 'ColorConversion::Saturation':
                case 'ColorConversion::this.gdUtil.Saturation':
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).@saturation * 100;
                case 'ColorConversion::Lightness':
                case 'ColorConversion::this.gdUtil.Lightness':
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).@lightness * 100;
                case 'LinkTools::CostSum':
                case 'LinkTools::this.gdUtil.CostSum':
                    this.collect(arg.trim(), this.other);
                    if (this.other.isEmpty()) {
                        return 0;
                    }
                    return this.numericVariable(this.sourceLayer(this.other).@gdObject, GDLinkedGrid.DISTANCE);
                case 'FPS::FPS':
                case 'FPS::PreciseFPS':
                    return this.state.frameRate();
                case 'TimeDelta':
                    return this.util.TimeDelta();
                case 'SoundChannelVolume':
                case 'MusicChannelVolume':
                    {
                        final GDGlobals.Channel volumeChannel = ('SoundChannelVolume'.equals(function) ? this.game.@soundChannels : this.game.@musicChannels).get(((int) this.number(arg)));
                        return volumeChannel == null ? 0 : volumeChannel.@volume + volumeChannel.@volumeFraction;
                    }
                case 'MusicChannelPlayingOffset':
                    final GDGlobals.Channel music = this.game.@musicChannels.get(((int) this.number(arg)));
                    return music == null ? 0 : music.@player.getMediaTime() / 1000000.0d;
                case 'TimeFromStart':
                    return this.state.sceneTime() * 0.001d;
                case 'TimeScale':
                    return this.state.@timeScale;
                case 'LayerTimeScale':
                    return this.state.@layerTimeScale.getOrDefault(this.text(arg), 1.0d);
                case 'Time':
                    return this.util.Time(this.text(arg));
                case 'CameraZoom':
                    return this.state.cameraZoom(this.cameraLayer(arg));
                case 'CameraX':
                case 'CameraCenterX':
                    return this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth() / 2.0d;
                case 'CameraY':
                case 'CameraCenterY':
                    return this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight() / 2.0d;
                case 'CameraRotation':
                case 'VueRotation':
                case 'CameraAngle':
                    return this.state.@cameraAngles.getOrDefault(this.cameraLayer(arg), 0.0d);
                case 'CameraBorderLeft':
                    return this.state.cameraLeft(this.cameraLayer(arg));
                case 'CameraBorderTop':
                    return this.state.cameraTop(this.cameraLayer(arg));
                case 'CameraBorderRight':
                    return this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth();
                case 'CameraBorderBottom':
                    return this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight();
                case 'ArrayTools::IndexOf':
                case 'ArrayTools::this.gdUtil.IndexOf':
                    final int splitAt = GDInstructionOperands.operator(arg, ',');
                    if (splitAt < 0) {
                        return -1;
                    }
                    final String sourceName = GDInstructionOperands.path(arg.substring(0, splitAt).trim());
                    final Object items = this.variables.get(this.scope(sourceName), sourceName);
                    if (!items.getClass().isArray()) {
                        return -1;
                    }
                    final double sought = this.number(arg.substring(splitAt + 1));
                    for (int at = 0; at < Array.getLength(items); at++) {
                        final Object item = Array.get(items, at);
                        if (item instanceof Number && (((Number) item)).doubleValue() == sought) {
                            return at;
                        }
                    }
                    return -1;
                case 'Inventory::Count':
                case 'Inventories::ItemCount':
                case 'Inventories::this.gdUtil.ItemCount':
                case 'Inventories::ItemCapacity':
                case 'Inventories::this.gdUtil.ItemCapacity':
                    final int separator = GDInstructionOperands.operator(arg, ',');
                    if (separator < 0) {
                        return 0;
                    }
                    final String inventoryName = this.text(arg.substring(0, separator));
                    final String itemName = this.text(arg.substring(separator + 1));
                    if (itemName.isEmpty()) {
                        return 0;
                    }
                    return this.numericVariable(this.scene, 'Inventories.' + inventoryName + '.' + itemName + (function.endsWith('ItemCapacity') ? '.Capacity' : '.Count'));
                case 'SceneInstancesCount':
                    return this.countInstances(GDInstructionOperands.path(arg), false);
                case 'PickedInstancesCount':
                    return this.countInstances(GDInstructionOperands.path(arg), true);
                case 'VariableChildCount':
                    return this.variables.count(this.scope(arg), arg.contains('][') ? this.structurePath(arg) : GDInstructionOperands.path(arg));
                case 'GlobalVariableChildCount':
                    return this.variables.count(this.game, GDInstructionOperands.path(arg));
                default:
                    final int dot = function.indexOf(((int) ('.' as char)));
                    if (dot > 0) {
                        final String name = function.substring(0, dot);
                        final String method = function.substring(dot + 1);
                        final GDGameLayer layer;
                        if (this.selected < this.selection.size() && name.equals(this.selection.get(this.selected).@gdObject.name)) {
                            layer = this.selection.get(this.selected);
                        } else {
                            this.collect(name, this.other);
                            if (this.other.isEmpty()) {
                                return 0;
                            }
                            layer = this.sourceLayer(this.other);
                        }
                        final int behaviorSeparator = method.indexOf('::');
                        if (layer.@dialogueBox !== GDDialogueBox.EMPTY) {
                            if (method.equals('LineCount')) {
                                return layer.@dialogueBox.lineCount();
                            }
                            if (method.equals('CurrentLineIndex')) {
                                return layer.@dialogueBox.lineIndex();
                            }
                        }
                        if (layer.@weaponHud !== GDWeaponHud.EMPTY && method.equals('ActiveSlot')) {
                            return layer.@weaponHud.selected();
                        }
                        if (method.startsWith('FireBullet::')) {
                            final String stat = GDInstructionOperands.term(method.substring('FireBullet::'.length()));
                            if (stat.equals('ReloadTimeLeft')) {
                                return Math.max(0, this.numericVariable(layer.@gdObject, '__behavior.FireBullet.ReloadDuration') - this.state.readObjectTimer(layer, '__FireBullet.ReloadingTimer'));
                            }
                            if (stat.equals('ShotsPerReload') || stat.equals('ShotsBeforeNextReload') || stat.equals('AmmoQuantity') || stat.equals('ReloadDuration')) {
                                return this.numericVariable(layer.@gdObject, '__behavior.FireBullet.' + stat);
                            }
                        }
                        if (layer.@upgradePicker !== GDUpgradePicker.EMPTY) {
                            if (method.equals('RerollCount') || method.equals('this.gdUtil.RerollCount')) {
                                return layer.@upgradePicker.@rerolls;
                            }
                            if (method.equals('CardCount') || method.equals('this.gdUtil.CardCount')) {
                                return layer.@upgradePicker.count();
                            }
                        }
                        // PlayingCard computes Id and SuiteId from the per-instance CardId.
                        if (method.startsWith('PlayingCard::')) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if (behaviorSeparator > 0 && method.endsWith('Id') && arg.isEmpty()) {
                            final String behavior = method.substring(0, behaviorSeparator + 2);
                            final String property = GDInstructionOperands.term(method.substring(behaviorSeparator + 2));
                            return this.numericVariable(layer.@gdObject, behavior + property);
                        }
                        if (method.equals('TweenBehavior::Progress') || method.equals('TweenBehavior::this.gdUtil.Progress')) {
                            return this.state.@tweens.progress(layer, this.text(arg), this.state.sceneTime());
                        }
                        if ('JoystickAngle'.equals(method) || 'JoystickForce'.equals(method) || 'StickAngle'.equals(method)) {
                            return this.state.joystick(layer, !'JoystickForce'.equals(method));
                        }
                        if ('StickForce'.equals(method) && layer.@gdObject instanceof SoftJoystickInterface) {
                            return this.state.joystick(layer, false);
                        }
                        if (method.equals('PlatformerObject::MaxSpeed') || method.equals('PlatformerObject::this.gdUtil.MaxSpeed')) {
                            return this.state.@platforms.maximumSpeed(layer);
                        }
                        if (method.startsWith('PlatformerObject::')) {
                            final String setting = method.substring(behaviorSeparator + 2).replace('this.gdUtil.', '');
                            switch (setting) {
                                case 'Gravity':
                                    return this.state.@platforms.gravity(layer);
                                case 'MaxFallingSpeed':
                                    return this.state.@platforms.maxFall(layer);
                                case 'JumpSustainTime':
                                    return this.state.@platforms.sustain(layer);
                                case 'JumpSpeed':
                                    return this.state.@platforms.jumpSpeed(layer);
                            }
                        }
                        if (method.startsWith('PlatformerEvaluator::')) {
                            final String measurement = method.substring(behaviorSeparator + 2).replace('this.gdUtil.', '');
                            final int jumpSeparator = GDInstructionOperands.operator(arg, ',');
                            if (measurement.equals('JumpPeakY') || measurement.equals('JumpPeakTime')) {
                                return this.state.@platforms.evaluateJump(layer, measurement, 0, this.number(arg));
                            }
                            if (jumpSeparator >= 0 && (measurement.equals('JumpY') || measurement.equals('JumpUpTime') || measurement.equals('JumpDownTime'))) {
                                return this.state.@platforms.evaluateJump(layer, measurement, this.number(arg.substring(0, jumpSeparator)), this.number(arg.substring(jumpSeparator + 1)));
                            }
                        }
                        if (method.endsWith('::CurrentSpeed') || method.endsWith('::this.gdUtil.CurrentSpeed')) {
                            return this.state.@platforms.horizontalSpeed(layer);
                        }
                        if (method.startsWith('Physics2::') || method.startsWith('Physics2Behavior::')) {
                            final String property = method.substring(method.indexOf('::') + 2).replace('this.gdUtil.', '');
                            if (property.equals('TimeScale')) {
                                return this.state.physics().timeScale();
                            }
                            if (property.contains('Joint') && !property.equals('JointReactionForce')) {
                                return this.state.physics().jointValue(property, ((int) this.number(arg)));
                            }
                            if (property.equals('Mass')) {
                                return this.state.physics().mass(layer);
                            }
                            if (property.equals('MassCenterX')) {
                                return this.state.physics().massCenter(layer, true);
                            }
                            if (property.equals('MassCenterY')) {
                                return this.state.physics().massCenter(layer, false);
                            }
                            if (property.equals('LinearVelocityAngle')) {
                                if (!this.state.physics().ready()) {
                                    return 0;
                                }
                                return Math.toDegrees(Math.atan2(this.state.physics().velocity(layer, false), this.state.physics().velocity(layer, true)));
                            }
                            if (property.equals('LinearVelocity') || property.equals('LinearVelocityLength')) {
                                if (!this.state.physics().ready()) {
                                    return 0;
                                }
                                return Math.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false));
                            }
                            if (property.equals('LinearVelocityX') || property.equals('LinearVelocityY')) {
                                if (this.state.physics().ready()) {
                                    return this.state.physics().velocity(layer, property.endsWith('X'));
                                }
                            }
                        }
                        if (method.endsWith('::JointReactionForce') || method.endsWith('::this.gdUtil.JointReactionForce')) {
                            return this.state.physics().reactionForce(((int) this.number(arg)));
                        }
                        if (method.startsWith('RectangleMovement::')) {
                            return layer.@rectanglePath.value(method.substring(method.lastIndexOf(((int) (':' as char))) + 1).replace('this.gdUtil.', ''));
                        }
                        if (method.startsWith('SpeedPathMovement::') && method.endsWith('MovementAngle')) {
                            return this.state.@curves.angle(layer);
                        }
                        if (method.startsWith('SpeedPathMovement::') && method.endsWith('Speed')) {
                            return this.state.@curves.speed(layer);
                        }
                        if ('TopDownMovement::Angle'.equals(method) || 'TopDownMovement::this.gdUtil.Angle'.equals(method)) {
                            return this.state.@topDown.angle(layer);
                        }
                        if (method.equals('Territory::Completion') || method.equals('Territory::this.gdUtil.Completion')) {
                            return layer.@field.completion();
                        }
                        if (method.startsWith('MarchingSquaresBehavior::')) {
                            final String fieldMethod = GDInstructionOperands.term(method.substring(method.indexOf('::') + 2));
                            if ('CellWidth'.equals(fieldMethod)) {
                                return layer.@field.cellWidth();
                            }
                            if ('CellHeight'.equals(fieldMethod)) {
                                return layer.@field.cellHeight();
                            }
                            if ('ContourThreshold'.equals(fieldMethod)) {
                                return layer.@field.threshold();
                            }
                            if ('DimensionX'.equals(fieldMethod)) {
                                return layer.@field.columns();
                            }
                            if ('DimensionY'.equals(fieldMethod)) {
                                return layer.@field.rows();
                            }
                            if ('AreaLeft'.equals(fieldMethod) || 'AreaTop'.equals(fieldMethod)) {
                                return 0;
                            }
                            if ('AreaRight'.equals(fieldMethod)) {
                                return layer.@field.width();
                            }
                            if ('AreaBottom'.equals(fieldMethod)) {
                                return layer.@field.height();
                            }
                            if ('NormalX'.equals(fieldMethod) || 'NormalY'.equals(fieldMethod) || 'NormalZ'.equals(fieldMethod)) {
                                final int normalSeparator = GDInstructionOperands.operator(arg, ',');
                                return layer.@field.normal(this.number(arg.substring(0, normalSeparator)), this.number(arg.substring(normalSeparator + 1)), ((int) fieldMethod.charAt(6)) - ((int) ('X' as char)));
                            }
                            if ('FieldValue'.equals(fieldMethod)) {
                                final int pointComma = GDInstructionOperands.operator(arg, ',');
                                return layer.@field.valueAt(this.number(arg.substring(0, pointComma)), this.number(arg.substring(pointComma + 1)));
                            }
                        }
                        if (method.contains('::') && !method.startsWith('DraggableSliderControl::') && !method.startsWith('Physics2::this.gdUtil.LinearVelocity')) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if (method.equals('Charges') || method.equals('this.gdUtil.Charges')) {
                            return layer.@abilities.charges(this.text(arg));
                        }
                        if (method.equals('ForceLength')) {
                            return this.state.@eventForces.speed(layer);
                        }
                        if (method.equals('ForceX') || method.equals('ForceY')) {
                            return this.state.@eventForces.component(layer, method.equals('ForceX'), this.state.frameIndex());
                        }
                        if (method.equals('ForceAngle')) {
                            return this.state.@eventForces.angle(layer);
                        }
                        if (method.equals('ObjectTimerElapsedTime')) {
                            return this.state.readObjectTimer(layer, this.text(arg));
                        }
                        if (method.equals('AngleToObject')) {
                            this.collect(arg.trim(), this.other);
                            if (this.other.isEmpty()) {
                                return 0;
                            }
                            final GDObject center = this.sourceLayer(this.other).@gdObject;
                            return Math.toDegrees(Math.atan2(center.CenterY() - layer.@gdObject.CenterY(), center.CenterX() - layer.@gdObject.CenterX()));
                        }
                        if (method.equals('AngleToPosition')) {
                            final int angleSeparatorForPoint = GDInstructionOperands.operator(arg, ',');
                            return Math.toDegrees(Math.atan2(this.number(arg.substring(angleSeparatorForPoint + 1)) - layer.@gdObject.CenterY(), this.number(arg.substring(0, angleSeparatorForPoint)) - layer.@gdObject.CenterX()));
                        }
                        if (method.equals('VariableChildCount')) {
                            return this.variables.count(layer.@gdObject, GDInstructionOperands.path(arg));
                        }
                        if (method.equals('Sprite')) {
                            return layer.getIndexedAnimationInterface().getFrame();
                        }
                        if (method.equals('XOffset')) {
                            return layer.@textureOffsetX;
                        }
                        if (method.equals('YOffset')) {
                            return layer.@textureOffsetY;
                        }
                        if (method.equals('ClaimedReward')) {
                            return this.numericVariable(layer.@gdObject, 'ClaimedAmount');
                        }
                        if (method.equals('ActiveSlot')) {
                            return this.numericVariable(layer.@gdObject, 'ActiveSlotNum');
                        }
                        if (method.equals('Variable')) {
                            return this.numericVariable(layer.@gdObject, arg);
                        }
                        if ('Physics2::this.gdUtil.LinearVelocityX'.equals(method)) {
                            return layer.isMovingX();
                        }
                        if ('Physics2::this.gdUtil.LinearVelocityY'.equals(method)) {
                            return layer.isMovingY();
                        }
                        if ('DistanceToPosition'.equals(method)) {
                            final int distanceComma = GDInstructionOperands.operator(arg, ',');
                            return Math.hypot(this.number(arg.substring(0, distanceComma)) - layer.@gdObject.CenterX(), this.number(arg.substring(distanceComma + 1)) - layer.@gdObject.CenterY());
                        }
                        if ('Distance'.equals(method)) {
                            this.collect(arg, this.other);
                            if (this.other.isEmpty()) {
                                return 0;
                            }
                            final GDObject target = this.other.get(0).@gdObject;
                            return Math.hypot(target.CenterX() - layer.@gdObject.CenterX(), target.CenterY() - layer.@gdObject.CenterY());
                        }
                        if ('ChosenLevel'.equals(method)) {
                            return layer.@selector.@chosen;
                        }
                        if ('ItemLevel'.equals(method)) {
                            return layer.@shop.level(this.text(arg));
                        }
                        if ('Money'.equals(method)) {
                            return layer.@shop.money(this.text(arg));
                        }
                        if ('Scale::Value'.equals(method) || 'Scale::this.gdUtil.Value'.equals(method)) {
                            return layer.@gdObject.@scaleX;
                        }
                        if ('Value'.equals(method) || 'this.gdUtil.Value'.equals(method)) {
                            return this.state.@panelControls.get(layer);
                        }
                        if ('DraggableSliderControl::this.gdUtil.Value'.equals(method) || 'DraggableSliderControl::Value'.equals(method)) {
                            return this.state.@sliderValues.getOrDefault(layer, 0.0d);
                        }
                        if (('PointX'.equals(method) || 'PointY'.equals(method)) && this.state.hasPhysics() && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), 'PointX'.equals(method));
                        }
                        if ('PointX'.equals(method) || 'PointY'.equals(method)) {
                            final boolean horizontal = 'PointX'.equals(method);
                            final String point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg));
                            if (this.state.hasOffsetOrigin(layer.@gdObject, point) && !this.state.@platforms.usesLayerBounds(layer)) {
                                return this.state.spriteWorldPoint(layer.@gdObject, point, horizontal);
                            }
                            final int coordinate = this.state.pointOffset(layer, point, horizontal ? 0 : 1, horizontal ? this.pointOffsetX : this.pointOffsetY);
                            final float scale = horizontal ? layer.@gdObject.@scaleX : layer.@gdObject.@scaleY;
                            final int offset = Math.round(((float) (Math.abs(scale) * coordinate)));
                            final int dimension = horizontal ? layer.@gdObject.@width : layer.@gdObject.@height;
                            return (horizontal ? layer.getXP() : layer.getYP()) + (scale < 0 ? dimension - offset : offset);
                        }
                        return this.expressionProperty(layer.@gdObject, method);
                    }
            }
            throw new IllegalArgumentException('Unsupported numeric expression ' + expression);
        }
        if (this.arguments.containsKey(expression)) {
            return Double.parseDouble(this.arguments.get(expression).toString());
        }
        if (this.state.@eventNumbers.containsKey(expression)) {
            return this.state.@eventNumbers.get(expression);
        }
        final int arrayStart = expression.indexOf(((int) ('[' as char)));
        final int arrayEnd = expression.indexOf('].', arrayStart + 1);
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state.@structureStrings.isEmpty()) {
            final String arrayName = GDInstructionOperands.path(expression.substring(0, arrayStart));
            final int item = ((int) this.number(expression.substring(arrayStart + 1, arrayEnd)));
            final String key = arrayName + ('[' as char) + item + expression.substring(arrayEnd);
            if (this.state.@structureStrings.containsKey(key)) {
                final String valueText = this.state.@structureStrings.get(key);
                return valueText.isEmpty() ? 0 : Double.parseDouble(valueText);
            }
        }
        final int dot = expression.indexOf(((int) ('.' as char)));
        if (dot > 0 && !expression.startsWith('this.')) {
            this.collect(expression.substring(0, dot), this.other);
            if (!this.other.isEmpty()) {
                final GDObject owner = this.sourceLayer(this.other).@gdObject;
                final String path = expression.substring(dot + 1);
                final int bracket = path.indexOf(((int) ('[' as char)));
                if (bracket > 0 && path.endsWith(']')) {
                    final String fieldName = path.substring(0, bracket);
                    if (!this.variables.has(owner, fieldName)) {
                        return 0;
                    }
                    final Object array = this.variables.get(owner, fieldName);
                    final int index = ((int) this.number(path.substring(bracket + 1, path.length() - 1)));
                    if (!array.getClass().isArray() || index < 0 || index >= Array.getLength(array)) {
                        return 0;
                    }
                    return Double.parseDouble(Array.get(array, index).toString());
                }
                return this.numericVariable(owner, path);
            }
        }
        final int bracketStart = expression.indexOf(((int) ('[' as char)));
        if (bracketStart > 0 && expression.endsWith(']')) {
            final String container = expression.substring(0, bracketStart);
            final Object parent = this.scope(container);
            final String field = GDInstructionOperands.path(container);
            if (!this.variables.has(parent, field)) {
                return 0;
            }
            final Object values = this.variables.get(parent, field);
            if (!values.getClass().isArray() && expression.substring(bracketStart).contains('.')) {
                return this.numericVariable(parent, this.structurePath(expression));
            }
            final int nested = expression.indexOf('][', bracketStart + 1);
            if (nested > 0 && values instanceof String[][]) {
                final int row = ((int) this.number(expression.substring(bracketStart + 1, nested)));
                final int col = ((int) this.number(expression.substring(nested + 2, expression.length() - 1)));
                final String[][] rows = ((String[][]) values);
                if (row < 0 || row >= rows.length || col < 0 || col >= rows[row].length) {
                    return 0;
                }
                return Double.parseDouble(rows[row][col]);
            }
            final int index = ((int) this.number(expression.substring(bracketStart + 1, expression.length() - 1)));
            if (!values.getClass().isArray() || index < 0 || index >= Array.getLength(values)) {
                return 0;
            }
            final Object entry = Array.get(values, index);
            if (entry == null) {
                return 0;
            }
            if (entry instanceof Number) {
                return (((Number) entry)).doubleValue();
            }
            return Double.parseDouble(entry.toString());
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression));
    }

}



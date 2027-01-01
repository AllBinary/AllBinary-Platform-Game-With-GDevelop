// Generated Code Do Not Modify

using System;
using System.Linq;
using FileSystem = org.allbinary.logic.io.file.FileSystem;
//using Array = java.lang.reflect.Array;
using NumberFormat = java.text.NumberFormat;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDRichText = org.allbinary.game.layer.GDRichText;
using SoftJoystickInterface = org.allbinary.game.layer.SoftJoystickInterface;
using GDObject = org.allbinary.game.layout.GDObject;
using GDUtil = org.allbinary.game.layout.GDUtil;

namespace org.allbinary.game.canvas;

// Resolve operands against the selected instance and the generated scene and game globals. 
public class GDInstructionOperands
{
    private const int RANKS_PER_SUIT = 13;
    private const int SUITS = 4;
    public static string cardColor(double id)
    {
        return (id <= 2 * GDInstructionOperands.RANKS_PER_SUIT - 1 ? "Red" : "Black");
    }

    // throws Exception
    public virtual double cardId(GDGameLayer layer, string behavior)
    {
        string path = "__behavior." + JavaText.of(behavior) + ".CardId";
        if (!this.variables.has(layer.gdObject, path)) {
            return 0.0;
        }
        return this.numericVariable(layer.gdObject, path);
    }

    // throws Exception
    public virtual void setCardId(GDGameLayer layer, string behavior, double id)
    {
        this.variables.set(layer.gdObject, "__behavior." + JavaText.of(behavior) + ".CardId", id);
    }

    public static double cardNumber(double id, string member)
    {
        if ("Value".Equals(member)) {
            return id % GDInstructionOperands.RANKS_PER_SUIT;
        }
        if ("SuiteId".Equals(member)) {
            return Math.Floor(id / GDInstructionOperands.RANKS_PER_SUIT);
        }
        if ("Id".Equals(member)) {
            return id;
        }
        throw new ArgumentException("Unknown card property " + JavaText.of(member));
    }

    // throws Exception
    public virtual bool checkCard(GDGameLayer layer, string type, string behavior, string expression)
    {
        double id = this.cardId(layer, behavior);
        if (type.endsWith("::CheckColor")) {
            return GDInstructionOperands.cardColor(id).Equals(this.text(expression));
        }
        return GDInstructionOperands.cardNumber(id, type.Substring(type.lastIndexOf("::Check") + 7)) == this.number(expression);
    }

    public readonly GDSceneGlobals scene;
    public readonly GDGlobals game;
    public readonly GDInstructionState state;
    public readonly GDInstructionVariables variables;
    public readonly GDUtil util = GDUtil.getInstance();
    public readonly HashMap<string, object> arguments = new HashMap<string, object>();
    public readonly ArrayList<GDGameLayer> selection = new ArrayList<GDGameLayer>();
    private readonly ArrayList<GDGameLayer> other = new ArrayList<GDGameLayer>();
    public GDGameLayer[] context = new GDGameLayer[0];
    public int selected = 0;
    public const string GRID_NEIGHBORS = "__Minesweeper.Neighbors";
    public int nearestNode = -1;
    private static readonly int[] NO_FILTERS = new int[0];
    public int[] instanceFilters = GDInstructionOperands.NO_FILTERS;
    public bool pointerSource = false;
    public string pointerSelection = "";
    public virtual GDGameLayer sourceLayer(ArrayList<GDGameLayer> candidates)
    {
        if (this.pointerSource) {
            foreach (GDGameLayer candidate_swtLocal0 in candidates) {
                if (this.state.overPointer(candidate_swtLocal0, this.util.MouseX(), this.util.MouseY())) {
                    return candidate_swtLocal0;
                }
            }
        }
        if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(this.nearestNode)) {
            GDGameLayer nearest = this.state.nearestByNode.get(this.nearestNode);
            if (candidates.contains(nearest)) {
                return nearest;
            }
        }
        if (this.selected < this.selection.size() && candidates.contains(this.selection.get(this.selected))) {
            return this.selection.get(this.selected);
        }
        foreach (GDGameLayer candidate_swtLocal1 in this.context) {
            if (candidate_swtLocal1 != null && candidates.contains(candidate_swtLocal1)) {
                return candidate_swtLocal1;
            }
        }
        return candidates.get(0);
    }

    private readonly ArrayList<GDGameLayer> countLayers = new ArrayList<GDGameLayer>();
    private readonly ArrayList<PositionFilter> positionFilters = new ArrayList<PositionFilter>();
    public class PositionFilter
    {
        public readonly string target;
        public readonly bool horizontal;
        public readonly string op;
        public readonly string threshold;
        public readonly bool inverted;
        public PositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
        {
            this.target = target;
            this.horizontal = horizontal;
            this.op = op;
            this.threshold = threshold;
            this.inverted = inverted;
        }

    }
    public virtual void addPositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
    {
        this.positionFilters.add(new PositionFilter(target, horizontal, op, threshold, inverted));
    }

    // throws Exception
    public virtual int pickedCount(string target, ArrayList<GDGameLayer> candidates)
    {
        if (this.positionFilters.isEmpty()) {
            return candidates.size();
        }
        int count = 0;
        foreach (GDGameLayer candidate in candidates) {
            bool picked = true;
            foreach (PositionFilter filter in this.positionFilters) {
                if (filter.target.Equals(target)) {
                    double position = (filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y());
                    if (filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold))) {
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
    public virtual int countInstances(string target, bool picked)
    {
        if (picked) {
            this.collect(target, this.countLayers);
        } else {
            this.collectScene(target, this.countLayers);
        }
        return (picked ? this.pickedCount(target, this.countLayers) : this.countLayers.size());
    }

    public GDInstructionOperands(GDSceneGlobals scene, GDGlobals game)
    {
        this.scene = scene;
        this.game = game;
        this.state = scene.instructions;
        this.variables = this.state.variables;
    }

    // throws Exception
    public virtual void collect(string name, ArrayList<GDGameLayer> list)
    {
        this.collectScene(name, list);
        if (!(this.pointerSelection.Length == 0) && this.pointerSelection.Equals(name)) {
            for (int n = list.size() - 1; n >= 0; n--) {
                if (!this.state.overPointer(list.get(n), this.util.MouseX(), this.util.MouseY())) {
                    list.remove(n);
                }
            }
        }
        foreach (int node in this.instanceFilters) {
            this.state.picks(node).restrict(list);
        }
    }

    // throws Exception
    public virtual bool copyGridFields(GDGameLayer source, GDGameLayer target, string[][] fields)
    {
        if (source == null || target == null || source.isDestroyed() || target.isDestroyed()) {
            return false;
        }
        foreach (string[] field in fields) {
            if (!source.gdObject.name.Equals(field[0])) {
                continue;
            }
            string path = field[1];
            object value = (this.variables.has(source.gdObject, path) ? this.variables.get(source.gdObject, path) : field[2]);
            this.variables.set(target.gdObject, path, value);
        }
        return true;
    }

    // throws Exception
    public virtual void collectScene(string name, ArrayList<GDGameLayer> list)
    {
        list.clear();
        if (this.state.releasedGroups.containsKey(name)) {
            GDGameLayer picked = this.state.releasedGroups.get(name);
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
    public virtual object owner(string path)
    {
        int dot = path.indexOf('.');
        int bracket = path.indexOf('[');
        int end = (bracket < 0 ? dot : (dot < 0 ? bracket : Math.Min(dot, bracket)));
        string root = (end < 0 ? path : path.Substring(0, (end) - (0)));
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return this.game;
        }
        return this.scene;
    }

    public static string unquote(string value)
    {
        if (value.Length >= 2 && value.startsWith("\"") && value.endsWith("\"")) {
            string literal = value.Substring(1, (value.Length - 1) - (1));
            if (literal.indexOf('\\') < 0) {
                return literal;
            }
            System.Text.StringBuilder text = new System.Text.StringBuilder();
            for (int i = 0; i < literal.Length; i++) {
                char ch = literal[i];
                if (ch == '\\' && i + 1 < literal.Length) {
                    char escaped = literal[++i];
                    if (escaped != '\\' && escaped != '"') {
                        text.Append('\\');
                    }
                    text.append(escaped);
                } else {
                    text.append(ch);
                }
            }
            return text.ToString();
        }
        return value;
    }

    public static bool compare(double left, string op, double right)
    {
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
                throw new ArgumentException("Comparison " + JavaText.of(op));
        }
    }

    public int pointOffsetX = 0;
    public int pointOffsetY = 0;
    public virtual double expressionProperty(GDObject anyType, string name)
    {
        return GDInstructionOperands.property(anyType, name);
    }

    private static double halfExtent(GDObject anyType, bool horizontal)
    {
        double width = (horizontal ? anyType.width : anyType.height);
        double height = (horizontal ? anyType.height : anyType.width);
        int angle = anyType.Angle() % 180;
        if (angle == 0) {
            return width * 0.5;
        }
        if (JavaOps.abs(angle) == 90) {
            return height * 0.5;
        }
        double radians = ((angle) * 0.017453292519943295);
        return (JavaOps.abs(Math.Cos(radians)) * width + JavaOps.abs(Math.Sin(radians)) * height) * 0.5;
    }

    public static double edgeCoordinate(GDGameLayer layer, string side)
    {
        bool horizontal = "BoundingBoxLeft".Equals(side) || "BoundingBoxRight".Equals(side);
        return GDInstructionOperands.property(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()));
    }

    public static double movingCenter(GDGameLayer layer, bool horizontal)
    {
        int origin = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());
        if (origin == 0) {
            return GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        }
        return ((horizontal ? JavaOps.plus(layer.gdObject.X(), layer.gdObject.width * 0.5) : JavaOps.plus(layer.gdObject.Y(), layer.gdObject.height * 0.5))) - origin;
    }

    public static double distanceToClosestEdge(GDGameLayer center, GDGameLayer moving)
    {
        double x = GDInstructionOperands.movingCenter(moving, true);
        double y = GDInstructionOperands.movingCenter(moving, false);
        double left = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft");
        double right = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight");
        double top = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop");
        double bottom = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom");
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return Math.Min(Math.Min(x - left, right - x), Math.Min(y - top, bottom - y));
        }
        return global::java.lang.JavaMath.hypot(x - Math.Max(left, Math.Min(right, x)), y - Math.Max(top, Math.Min(bottom, y)));
    }

    // throws Exception
    private void rectangleObjects(string name)
    {
        if (this.arguments.get(name) is GDGameLayer) {
            this.other.clear();
            this.other.add(((GDGameLayer) this.arguments.get(name)));
        } else {
            this.collect(name, this.other);
        }
    }

    public static double property(GDObject anyType, string name)
    {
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
                return anyType.width;
            case "Height":
                return anyType.height;
            case "X":
                return anyType.X();
            case "Y":
                return anyType.Y();
            case "BoundingBoxLeft":
                return anyType.X() + anyType.width * 0.5 - GDInstructionOperands.halfExtent(anyType, true);
            case "BoundingBoxTop":
                return anyType.Y() + anyType.height * 0.5 - GDInstructionOperands.halfExtent(anyType, false);
            case "CenterX":
            case "BoundingBoxCenterX":
                return anyType.X() + anyType.width * (0.5 - anyType.maskAnchorX);
            case "CenterY":
            case "BoundingBoxCenterY":
                return anyType.Y() + anyType.height * (0.5 - anyType.maskAnchorY);
            case "BoundingBoxRight":
                return anyType.X() + anyType.width * 0.5 + GDInstructionOperands.halfExtent(anyType, true);
            case "BoundingBoxBottom":
                return anyType.Y() + anyType.height * 0.5 + GDInstructionOperands.halfExtent(anyType, false);
            case "Animation":
                return anyType.animation;
            case "AnimationSpeedScale":
                return anyType.timeScale;
            case "SpineObject::Animation":
            case "SpineObject::SpineObject::Animation":
                return anyType.animationMixingDuration;
            case "ZOrder":
                return anyType.zOrder - anyType.placementDepthBase;
            case "Direction":
                return anyType.directionOrAngle();
            case "ScaleX":
                return anyType.scaleX;
            case "ScaleY":
                return anyType.scaleY;
            case "Angle":
                return anyType.Angle();
            default:
                throw new ArgumentException("Object property " + JavaText.of(name));
        }
    }

    public static int @operator(string expression, string operators)
    {
        int depth = 0;
        int last = -1;
        bool quoted = false;
        for (int i = 0; i < expression.Length; i++) {
            char ch = expression[i];
            if (quoted && ch == '\\') {
                i++;
                continue;
            }
            if (ch == '"') {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == '(' || ch == '[') {
                depth++;
            }
            if (ch == ')' || ch == ']') {
                depth--;
            }
            if (depth < 0) {
                throw new ArgumentException("Unbalanced expression " + JavaText.of(expression));
            }
            if (depth == 0 && operators.indexOf(ch) >= 0) {
                int previous = i - 1;
                while (previous >= 0 && global::java.lang.JavaCharacter.isWhitespace(expression[previous])) {
                    previous--;
                }
                if (previous < 0 || "+-*/(".indexOf(expression[previous]) >= 0) {
                    continue;
                }
                if (previous > 0 && "eE".indexOf(expression[previous]) >= 0 && global::java.lang.JavaCharacter.isDigit(expression[previous - 1]) && (ch == '+' || ch == '-')) {
                    continue;
                }
                last = i;
            }
        }
        if (depth != 0 || quoted) {
            throw new ArgumentException("Unbalanced expression " + JavaText.of(expression));
        }
        return last;
    }

    private static string term(string value)
    {
        string term = value.trim();
        if (term.startsWith("this.gdUtil.")) {
            return term.Substring("this.gdUtil.".Length);
        }
        if (term.startsWith("gdUtil.")) {
            return term.Substring("gdUtil.".Length);
        }
        return term;
    }

    private static string path(string value)
    {
        string name = value.trim();
        if (name.startsWith("this.globals.")) {
            return name.Substring("this.globals.".Length);
        }
        if (name.startsWith("this.gameGlobals.")) {
            return name.Substring("this.gameGlobals.".Length);
        }
        if (name.startsWith("globals.")) {
            return name.Substring("globals.".Length);
        }
        if (name.startsWith("gameGlobals.")) {
            return name.Substring("gameGlobals.".Length);
        }
        if (name.startsWith("this.")) {
            return name.Substring("this.".Length);
        }
        return name;
    }

    // throws Exception
    private object scope(string expression)
    {
        if (expression.startsWith("this.gameGlobals.") || expression.startsWith("gameGlobals.")) {
            return this.game;
        }
        if (expression.startsWith("this.") || expression.startsWith("globals.")) {
            return this.scene;
        }
        return this.owner(expression);
    }

    public static string stringValue(object value)
    {
        if (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
            object number = ((object) value);
            if (global::java.lang.JavaNumber.doubleValue(number) == global::java.lang.JavaNumber.longValue(number)) {
                return (global::java.lang.JavaNumber.longValue(number)).ToString();
            }
        }
        return JavaText.valueOf(value);
    }

    // throws Exception
    private string variableText(object owner, string path)
    {
        int open = path.indexOf('[');
        if (open > 0 && path.endsWith("]") && !path.Contains("][")) {
            string @base = path.Substring(0, (open) - (0));
            if (this.variables.has(owner, @base)) {
                object array = this.variables.get(owner, @base);
                if (array.GetType().isArray()) {
                    int index = ((int) this.number(path.Substring(open + 1, (path.Length - 1) - (open + 1))));
                    if (index < 0 || index >= global::java.lang.reflect.JavaArray.getLength(array)) {
                        return "";
                    }
                    return GDInstructionOperands.stringValue(global::java.lang.reflect.JavaArray.get(array, index));
                }
            }
        }
        if (!this.variables.has(owner, path)) {
            return "";
        }
        return GDInstructionOperands.stringValue(this.variables.get(owner, path));
    }

    public static int channel(double hue, double saturation, double lightness, int offset)
    {
        double k = (((double) offset) + hue / 30.0) % 12.0;
        double amplitude = saturation * Math.Min(lightness, 1.0 - lightness);
        double factor = Math.Max(-1, Math.Min(1, Math.Min(k - 3.0, 9.0 - k)));
        return ((int) global::java.lang.JavaMath.round(255.0 * (lightness - amplitude * factor)));
    }

    // throws Exception
    private string rgbMean(string arguments)
    {
        int last = GDInstructionOperands.@operator(arguments, ",");
        int first = GDInstructionOperands.@operator(arguments.Substring(0, (last) - (0)), ",");
        int low = GDRichText.rgb(this.text(arguments.Substring(0, (first) - (0))));
        int high = GDRichText.rgb(this.text(arguments.Substring(first + 1, (last) - (first + 1))));
        double ratio = this.number(arguments.Substring(last + 1));
        System.Text.StringBuilder color = new System.Text.StringBuilder();
        for (int shift = 16; shift >= 0; shift -= 8) {
            if (shift < 16) {
                color.Append(';');
            }
            int a = (low >>> shift) & 255;
            int b = (high >>> shift) & 255;
            color.append(Math.Max(0, Math.Min(255, ((int) global::java.lang.JavaMath.round(((double) a) + ratio * ((double) (b - a)))))));
        }
        return color.ToString();
    }

    // throws Exception
    private string hslToRgb(string arguments)
    {
        int last = GDInstructionOperands.@operator(arguments, ",");
        if (last <= 0) {
            throw new ArgumentException("Expected HSL components");
        }
        int first = GDInstructionOperands.@operator(arguments.Substring(0, (last) - (0)), ",");
        if (first <= 0 || GDInstructionOperands.@operator(arguments.Substring(0, (first) - (0)), ",") >= 0) {
            throw new ArgumentException("Expected three HSL components");
        }
        double hue = (this.number(arguments.Substring(0, (first) - (0))) % 360.0 + 360.0) % 360.0;
        double saturation = Math.Max(0, Math.Min(100, this.number(arguments.Substring(first + 1, (last) - (first + 1))))) / 100;
        double lightness = Math.Max(0, Math.Min(100, this.number(arguments.Substring(last + 1)))) / 100;
        return JavaText.of(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + ";" + JavaText.of(GDInstructionOperands.channel(hue, saturation, lightness, 8)) + ";" + JavaText.of(GDInstructionOperands.channel(hue, saturation, lightness, 4));
    }

    // throws Exception
    private string cameraLayer(string arguments)
    {
        int comma = GDInstructionOperands.@operator(arguments, ",");
        return this.text((comma < 0 ? arguments : arguments.Substring(0, (comma) - (0))));
    }

    // throws Exception
    public virtual string structurePath(string raw)
    {
        string path = GDInstructionOperands.path(raw);
        System.Text.StringBuilder result = new System.Text.StringBuilder();
        int start = 0;
        int open = path.indexOf('[');
        while (open >= 0) {
            int end = path.indexOf(']', open);
            if (end == -1) {
                return path;
            }
            string identifier = path.Substring(open + 1, (end) - (open + 1));
            string @base = path.Substring(0, (open) - (0));
            object arrayOwner = this.owner(@base);
            if (start == 0 && this.variables.has(arrayOwner, @base) && this.variables.get(arrayOwner, @base).GetType().isArray()) {
                result.append(@base).append('.').append(((int) this.number(identifier)));
            } else if (identifier.indexOf('.') > 0 && !identifier.startsWith("\"")) {
                result.append(path, start, open).append('.').append(this.text(identifier));
            } else if (this.arguments.containsKey(identifier)) {
                result.append(path, start, open).append('.').append(this.arguments.get(identifier));
            } else if (identifier.startsWith("\"") || identifier.endsWith(")")) {
                result.append(path, start, open).append('.').append(this.text(identifier));
            } else {
                result.append(path, start, open).append('.').append(identifier);
            }
            start = end + 1;
            open = path.indexOf('[', start);
        }
        return result.append(path.Substring(start)).ToString();
    }

    // throws Exception
    private string objectText(string name, string field)
    {
        this.collect(name, this.other);
        if (this.other.isEmpty()) {
            return "";
        }
        GDObject owner = this.sourceLayer(this.other).gdObject;
        return (this.variables.has(owner, field) ? this.variableText(owner, field) : "");
    }

    // throws Exception
    private string choose(string argument)
    {
        string[] choices = this.text(argument).split(",", -1);
        return choices[this.util.Random(choices.Length - 1)];
    }

    private static double parseChoice(string raw)
    {
        string value = raw.trim();
        int index = (value.startsWith("+") || value.startsWith("-") ? 1 : 0);
        int start = index;
        while (index < value.Length && value[index] >= '0' && value[index] <= '9') {
            index++;
        }
        int digits = index - start;
        if (index < value.Length && value[index] == '.') {
            index++;
            while (index < value.Length && value[index] >= '0' && value[index] <= '9') {
                index++;
                digits++;
            }
        }
        if (digits == 0) {
            return double.NaN;
        }
        if (index < value.Length && (value[index] == 'E' || value[index] == 'e')) {
            int exp = index++;
            if (index < value.Length && (value[index] == '-' || value[index] == '+')) {
                index++;
            }
            int after = index;
            while (index < value.Length && value[index] >= '0' && value[index] <= '9') {
                index++;
            }
            if (index == after) {
                index = exp;
            }
        }
        return JavaOps.parseDouble(value.Substring(0, (index) - (0)));
    }

    private string digits(long value, int size)
    {
        string text = (value).ToString();
        return (text.Length < size ? "000".Substring(0, (size - text.Length) - (0)) + JavaText.of(text) : text);
    }

    // throws Exception
    public virtual string text(string value)
    {
        string expression = GDInstructionOperands.term(value);
        if ((expression.Length == 0) || expression.Equals("EMPTY_STRING")) {
            return "";
        }
        int plus = GDInstructionOperands.@operator(expression, "+");
        if (plus > 0) {
            return this.text(expression.Substring(0, (plus) - (0))) + this.text(expression.Substring(plus + 1));
        }
        if (expression.startsWith("\"")) {
            return GDInstructionOperands.unquote(expression);
        }
        if (expression.endsWith(".ClickedButtonId()")) {
            string objectName = GDInstructionOperands.path(expression.Substring(0, (expression.indexOf(".ClickedButtonId()")) - (0)));
            return this.state.titleClicks.getOrDefault(objectName, "");
        }
        int open = expression.indexOf('(');
        if (open >= 0 && expression.endsWith(")")) {
            string function = expression.Substring(0, (open) - (0));
            string arg = expression.Substring(open + 1, (expression.Length - 1) - (open + 1)).trim();
            if (function.startsWith("DialogueTree::")) {
                string operation = GDInstructionOperands.term(function.Substring("DialogueTree::".Length));
                if ("Option".Equals(operation)) {
                    return this.state.dialogue.option(((int) this.number(arg)));
                }
                if ("OptionsCount".Equals(operation)) {
                    return (this.state.dialogue.optionCount()).ToString();
                }
                return this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg));
            }
            if (function.endsWith(".PickedChoice") || function.endsWith(".FocusedChoice") || function.endsWith(".Speaker") || function.endsWith(".Portrait")) {
                this.collect(function.Substring(0, (function.indexOf('.')) - (0)), this.other);
                if (!this.other.isEmpty()) {
                    GDDialogueBox box = this.sourceLayer(this.other).dialogueBox;
                    if (box != GDDialogueBox.EMPTY) {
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
                this.collect(function.Substring(0, (function.indexOf('.')) - (0)), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                GDGameLayer owner = this.sourceLayer(this.other);
                if (owner.characterSelector != GDCharacterSelector.EMPTY) {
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
                this.collect(function.Substring(0, (function.indexOf('.')) - (0)), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                GDShopDialog shop = this.other.get(0).shop;
                if (function.endsWith(".FailureReason")) {
                    return shop.failure();
                }
                return (function.endsWith(".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)));
            }
            if (function.Equals("SettingsDialog::ChoiceValue") || function.Equals("SettingsDialog::this.gdUtil.ChoiceValue")) {
                return this.state.dialogs.label(this.text(arg));
            }
            if (function.Contains(".Swipe::") && function.endsWith("Average4Direction")) {
                return this.state.objectSwipe.average(false);
            }
            if (function.Contains(".Swipe::") && function.endsWith("Average8Direction")) {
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
                    return JavaText.valueOf(FileSystem.PathDelimiter());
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
                    return this.variableText(this.scope(arg), (arg.Contains("[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));
                case "GlobalVariableString": {
                    string globalTextPath = (arg.Contains("][") || arg.Contains(".") ? this.structurePath(arg) : GDInstructionOperands.path(arg));
                    if (this.game.implicitStructureStrings.containsKey(globalTextPath)) {
                        return this.game.implicitStructureStrings.get(globalTextPath);
                    }
                    return this.variableText(this.game, globalTextPath);
                }
                case "Choose::RandomString":
                case "Choose::this.gdUtil.RandomString":
                    return this.choose(arg);
                case "ArrayTools::Join":
                case "ArrayTools::this.gdUtil.Join": {
                    int comma = GDInstructionOperands.@operator(arg, ",");
                    string source = arg.Substring(0, (comma) - (0)).trim();
                    object values = this.variables.get(this.scope(source), GDInstructionOperands.path(source));
                    if (!(values is string[])) {
                        return "";
                    }
                    return string.Join(this.text(arg.Substring(comma + 1)), ((string[]) values));
                }
                case "StrReplaceAll":
                case "StrReplaceOne": {
                    int last = GDInstructionOperands.@operator(arg, ",");
                    int first = GDInstructionOperands.@operator(arg.Substring(0, (last) - (0)), ",");
                    string whole = this.text(arg.Substring(0, (first) - (0)));
                    string find = this.text(arg.Substring(first + 1, (last) - (first + 1)));
                    string replacement = this.text(arg.Substring(last + 1));
                    if (function.Equals("StrReplaceAll")) {
                        return whole.Replace(find, replacement);
                    }
                    int found = whole.indexOf(find);
                    return (found < 0 ? whole : whole.Substring(0, (found) - (0)) + JavaText.of(replacement) + whole.Substring(found + find.Length));
                }
                case "SubStr": {
                    int end = GDInstructionOperands.@operator(arg, ",");
                    int split = GDInstructionOperands.@operator(arg.Substring(0, (end) - (0)), ",");
                    string original = this.text(arg.Substring(0, (split) - (0)));
                    int begin = Math.Min(original.Length, Math.Max(0, ((int) this.number(arg.Substring(split + 1, (end) - (split + 1))))));
                    int length = Math.Max(0, ((int) this.number(arg.Substring(end + 1))));
                    return original.Substring(begin, (begin + Math.Min(length, original.Length - begin)) - (begin));
                }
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
                    return this.state.gamepadType(((int) this.number(arg)));
                case "Gamepads::this.gdUtil.LastButtonString": {
                    int layoutComma = GDInstructionOperands.@operator(arg, ",");
                    return this.state.lastGamepadButton(((int) this.number(arg.Substring(0, (layoutComma) - (0)))), this.text(arg.Substring(layoutComma + 1)));
                }
                case "CommonUtils::this.gdUtil.ToLocaleString":
                    return NumberFormat.getNumberInstance().format(this.number(arg));
                case "TimeFormatter::ClipTime":
                case "TimeFormatter::this.gdUtil.ClipTime":
                    {
                        long seconds = Math.Max(0L, global::java.lang.JavaMath.round(this.number(arg)));
                        string partial = this.digits(seconds / 60L % 60L, 2) + ":" + this.digits(seconds % 60L, 2);
                        return (seconds < 3600L ? partial : this.digits(seconds / 3600L, 2) + ":" + JavaText.of(partial));
                    }
                case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000": {
                    long millis = global::java.lang.JavaMath.floorMod(((long) (this.number(arg) * 1000.0)), 86400000L);
                    string clock = this.digits(millis / 3600000L, 2) + ":" + this.digits(millis / 60000L % 60L, 2) + ":" + this.digits(millis / 1000L % 60L, 2) + "." + this.digits(millis % 1000L, 3);
                    return (millis < 3600000L ? clock.Substring(3) : clock);
                }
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
                        GDObject anyType_swtLocal2 = this.selection.get(this.selected).gdObject;
                        if (function.Equals(JavaText.of(anyType_swtLocal2.name) + ".VariableString")) {
                            return this.variableText(anyType_swtLocal2, GDInstructionOperands.path(arg));
                        }
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.Substring(0, (function.Length - ".AnimationName".Length) - (0)), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        GDObject anyType_swtLocal3 = this.sourceLayer(this.other).gdObject;
                        return anyType_swtLocal3.getAnimationFromIndex(anyType_swtLocal3.animation);
                    }
                    if (function.endsWith(".ObjectName")) {
                        this.collect(function.Substring(0, (function.Length - ".ObjectName".Length) - (0)), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.name);
                    }
                    if (function.endsWith(".String")) {
                        this.collect(function.Substring(0, (function.Length - ".String".Length) - (0)), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).Text());
                    }
                    if (function.endsWith("GDGameLayer.Text")) {
                        this.collect(function.Substring(0, (function.Length - "GDGameLayer.Text".Length) - (0)), this.other);
                        return (this.other.isEmpty() ? "" : this.sourceLayer(this.other).Text());
                    }
                    if (function.endsWith(".VariableString")) {
                        return this.objectText(function.Substring(0, (function.indexOf('.')) - (0)), arg);
                    }
                    if (function.endsWith(".Animation::Name") || function.endsWith(".Animation::this.gdUtil.Name")) {
                        this.collect(function.Substring(0, (function.indexOf('.')) - (0)), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        GDObject animated = this.sourceLayer(this.other).gdObject;
                        return animated.getAnimationFromIndex(animated.animation);
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.Substring(0, (function.Length - ".AnimationName".Length) - (0)), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        GDObject anyType_swtLocal4 = this.sourceLayer(this.other).gdObject;
                        return anyType_swtLocal4.getAnimationFromIndex(anyType_swtLocal4.animation);
                    }
                    if (function.endsWith(".ObjectName")) {
                        if (!this.state.clickedObject.isEmpty()) {
                            return this.state.clickedObject;
                        }
                        this.collect(function.Substring(0, (function.Length - 11) - (0)), this.other);
                        return (this.other.isEmpty() ? "" : this.other.get(0).gdObject.name);
                    }
                    if (function.endsWith(".Layer")) {
                        string name_swtLocal5 = function.Substring(0, (function.Length - 6) - (0));
                        if (this.arguments.get(name_swtLocal5) is GDGameLayer) {
                            return (((GDGameLayer) this.arguments.get(name_swtLocal5))).gdObject.gdLayerName;
                        }
                        if (this.selected < this.selection.size() && name_swtLocal5.Equals(this.selection.get(this.selected).gdObject.name)) {
                            return this.selection.get(this.selected).gdObject.gdLayerName;
                        }
                        this.collect(name_swtLocal5, this.other);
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
        string name_swtLocal6 = GDInstructionOperands.path(expression);
        int separator = expression.indexOf('.');
        if (separator > 0 && !expression.startsWith("this.") && !expression.startsWith("globals.") && !expression.startsWith("gameGlobals.")) {
            this.collect(expression.Substring(0, (separator) - (0)), this.other);
            if (!this.other.isEmpty()) {
                GDObject data = this.sourceLayer(this.other).gdObject;
                string property = expression.Substring(separator + 1);
                int arrayStart = property.indexOf('[');
                if (arrayStart > 0 && property.endsWith("]") && this.variables.has(data, property.Substring(0, (arrayStart) - (0)))) {
                    return this.variableText(data, property);
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property);
                }
            }
        }
        int bracket = name_swtLocal6.indexOf('[');
        if (bracket > 0 && name_swtLocal6.endsWith("]") && this.variables.has(this.owner(name_swtLocal6), name_swtLocal6.Substring(0, (bracket) - (0)))) {
            return this.variableText(this.owner(name_swtLocal6), name_swtLocal6);
        }
        int close = name_swtLocal6.indexOf("].", bracket + 1);
        if (bracket > 0 && close > bracket) {
            int index = ((int) this.number(name_swtLocal6.Substring(bracket + 1, (close) - (bracket + 1))));
            string field_swtLocal7 = name_swtLocal6.Substring(0, (bracket + 1) - (0)) + index + name_swtLocal6.Substring(close);
            if (this.state.structureStrings.containsKey(field_swtLocal7)) {
                return this.state.structureStrings.get(field_swtLocal7);
            }
            string childPath = this.structurePath(field_swtLocal7);
            object childOwner = this.scope(expression);
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath);
            }
        }
        object scope = this.scope(expression);
        if (this.variables.has(scope, name_swtLocal6)) {
            return this.variableText(scope, name_swtLocal6);
        }
        int field_swtLocal8 = expression.indexOf('.');
        if (field_swtLocal8 > 0 && JavaOps.isJavaIdentifierStart(expression[0])) {
            return this.objectText(expression.Substring(0, (field_swtLocal8) - (0)), expression.Substring(field_swtLocal8 + 1));
        }
        return expression;
    }

    // throws Exception
    public virtual double numericVariable(object scope, string path)
    {
        if (scope == this.scene && this.state.sliderNumbers.containsKey(path)) {
            return ((double) this.state.sliderNumbers.get(path));
        }
        if (!this.variables.has(scope, path)) {
            return 0.0;
        }
        object value = this.variables.get(scope, path);
        if (value is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
            return global::java.lang.JavaNumber.doubleValue((((object) value)));
        }
        if (value is bool) {
            return ((double) ((true.Equals(value) ? 1 : 0)));
        }
        string literal = JavaText.toString(value).trim();
        if ((literal.Length == 0)) {
            return 0.0;
        }
        return JavaOps.parseDouble(literal);
    }

    // throws Exception
    public virtual double behaviorValue(GDGameLayer layer, string function, string argument)
    {
        string method = function.Replace("::this.gdUtil.", "::");
        if (method.Contains(".PlayingCard::")) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), method.Substring(method.lastIndexOf("::") + 2));
        }
        if (method.endsWith("::AimingAngle")) {
            return layer.gdObject.turret(method.substring(method.indexOf('.') + 1, method.indexOf("::"))).angle();
        }
        if (method.endsWith(".PathPainter::IntersectionX") || method.endsWith(".PathPainter::IntersectionY")) {
            if (this.state.fieldPaths.containsKey(layer)) {
                GDFieldPath path = this.state.fieldPaths.get(layer);
                return (method.endsWith("IntersectionX") ? path.hitX : path.hitY);
            }
            string field = "__behavior.PathPainter.MarchingSquare" + method.Substring(method.indexOf("::") + 2);
            if (this.variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field);
            }
        }
        throw new ArgumentException("Unknown behavior expression " + JavaText.of(function));
    }

    // throws Exception
    private double groupCenter(string group, bool horizontal)
    {
        ArrayList<GDGameLayer> layers = new ArrayList<GDGameLayer>();
        this.collect(group.trim(), layers);
        double min = double.PositiveInfinity;
        double max = double.NegativeInfinity;
        foreach (GDGameLayer layer in layers) {
            if (layer.isDestroyed()) {
                continue;
            }
            min = Math.Min(min, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
            max = Math.Max(max, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
        }
        return (min <= max ? (min + max) * 0.5 : 0);
    }

    // throws Exception
    private double betweenPositions(string coordinates, bool distance)
    {
        int third = GDInstructionOperands.@operator(coordinates, ",");
        int second = GDInstructionOperands.@operator(coordinates.Substring(0, (third) - (0)), ",");
        int first = GDInstructionOperands.@operator(coordinates.Substring(0, (second) - (0)), ",");
        double x1 = this.number(coordinates.Substring(0, (first) - (0)));
        double y1 = this.number(coordinates.Substring(first + 1, (second) - (first + 1)));
        double x2 = this.number(coordinates.Substring(second + 1, (third) - (second + 1)));
        double y2 = this.number(coordinates.Substring(third + 1));
        if (distance) {
            return global::java.lang.JavaMath.hypot(x2 - x1, y2 - y1);
        }
        return ((Math.Atan2(y2 - y1, x2 - x1)) * 57.29577951308232);
    }

    // throws Exception
    public virtual double number(string value)
    {
        string expression = GDInstructionOperands.term(value);
        if ((expression.Length == 0)) {
            return 0.0;
        }
        if (expression.Equals("gameTickTimeDelayHelper.startTime") || expression.Equals("this.gameTickTimeDelayHelper.startTime")) {
            return this.util.globalsGameTickTimeDelayHelper.startTime;
        }
        try {
            return JavaOps.parseDouble(expression);
        } catch (FormatException notLiteral) {
        }
        int split = GDInstructionOperands.@operator(expression, "+-");
        if (split < 0) {
            split = GDInstructionOperands.@operator(expression, "*/");
        }
        if (split > 0) {
            double left = this.number(expression.Substring(0, (split) - (0)));
            double right = this.number(expression.Substring(split + 1));
            switch (expression[split]) {
                case '+':
                    return left + right;
                case '-':
                    return left - right;
                case '*':
                    return left * right;
                default:
                    return left / right;
            }
        }
        if (expression.startsWith("-")) {
            return -this.number(expression.Substring(1));
        }
        int open = expression.indexOf('(');
        if (open >= 0 && expression.endsWith(")")) {
            string function = expression.Substring(0, (open) - (0));
            string arg = expression.Substring(open + 1, (expression.Length - 1) - (open + 1));
            if (function.Contains(".Swipe::")) {
                return this.state.objectSwipe.measure(function);
            }
            if (function.startsWith("SwipeGesture::")) {
                return this.state.swipe.value(function, this.state.sceneTime());
            }
            switch (function) {
                case "Gamepads::GamepadCount":
                case "Gamepads::this.gdUtil.GamepadCount":
                    return this.state.gamepadCount();
                case "SpriteMultitouchJoystick::StickAngle":
                case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
                case "SpriteMultitouchJoystick::StickForce":
                case "SpriteMultitouchJoystick::this.gdUtil.StickForce":
                    {
                        int separator_swtLocal9 = GDInstructionOperands.@operator(arg, ",");
                        if (separator_swtLocal9 < 0) {
                            return 0.0;
                        }
                        return this.state.touchStick(((int) this.number(arg.Substring(0, (separator_swtLocal9) - (0)))), this.text(arg.Substring(separator_swtLocal9 + 1)), function.endsWith("StickAngle"));
                    }
                case "Gamepads::StickAngle":
                case "Gamepads::this.gdUtil.StickAngle":
                case "Gamepads::StickForce":
                case "Gamepads::this.gdUtil.StickForce":
                    {
                        int stickComma = GDInstructionOperands.@operator(arg, ",");
                        return this.state.stick(((int) this.number(arg.Substring(0, (stickComma) - (0)))), this.text(arg.Substring(stickComma + 1)), function.endsWith("StickAngle"));
                    }
                case "Gamepads::LastButtonID":
                case "Gamepads::this.gdUtil.LastButtonID":
                    return this.state.lastButtonId(((int) this.number(arg)));
                case "Gamepads::AxisValue":
                case "Gamepads::this.gdUtil.AxisValue":
                    {
                        int lastComma = GDInstructionOperands.@operator(arg, ",");
                        int firstComma = GDInstructionOperands.@operator(arg.Substring(0, (lastComma) - (0)), ",");
                        return this.state.axisValue(((int) this.number(arg.Substring(0, (firstComma) - (0)))), this.text(arg.Substring(firstComma + 1, (lastComma) - (firstComma + 1))), this.text(arg.Substring(lastComma + 1)));
                    }
                case "SettingsDialog::NumberValue":
                case "SettingsDialog::this.gdUtil.NumberValue":
                    return this.state.dialogs.number(this.text(arg));
                case "StrFind":
                    {
                        int separator_swtLocal10 = GDInstructionOperands.@operator(arg, ",");
                        if (separator_swtLocal10 < 0) {
                            return ((double) (-1));
                        }
                        string searched = this.text(arg.Substring(0, (separator_swtLocal10) - (0)));
                        return searched.indexOf(this.text(arg.Substring(separator_swtLocal10 + 1)));
                    }
                case "StrLength":
                    return ((double) this.text(arg).Length);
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
                    return ((this.number(arg)) * 0.017453292519943295);
                case "ToDeg":
                    return ((this.number(arg)) * 57.29577951308232);
                case "cos":
                    return Math.Cos(this.number(arg));
                case "sign":
                    return global::java.lang.JavaMath.signum(this.number(arg));
                case "sin":
                    return Math.Sin(this.number(arg));
                case "atan2": {
                    int axes = GDInstructionOperands.@operator(arg, ",");
                    return Math.Atan2(this.number(arg.Substring(0, (axes) - (0))), this.number(arg.Substring(axes + 1)));
                }
                case "AngleBetweenPositions":
                    return this.betweenPositions(arg, false);
                case "FindCenterOfObjects::CenterOfObjectsX":
                case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
                case "FindCenterOfObjects::CenterOfObjectsY":
                case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY":
                    {
                        this.collect(GDInstructionOperands.path(arg), this.other);
                        bool horizontal_swtLocal12 = function.endsWith("X");
                        int min = int.MaxValue;
                        int max = int.MinValue;
                        foreach (GDGameLayer item_swtLocal14 in this.other) {
                            if (!item_swtLocal14.isDestroyed()) {
                                min = Math.Min(min, (horizontal_swtLocal12 ? item_swtLocal14.getXP() : item_swtLocal14.getYP()));
                                max = Math.Max(max, (horizontal_swtLocal12 ? item_swtLocal14.getX2() : item_swtLocal14.getY2()));
                            }
                        }
                        if (max < min) {
                            return ((horizontal_swtLocal12 ? JavaOps.plus(this.state.cameraLeft(""), this.util.SceneWindowWidth() / 2) : JavaOps.plus(this.state.cameraTop(""), this.util.SceneWindowHeight() / 2)));
                        }
                        return (((double) max) + ((double) min)) / 2.0;
                    }
                case "DungeonGenerator::RoomID":
                case "DungeonGenerator::this.gdUtil.RoomID":
                case "DungeonGenerator::NeighborCount":
                case "DungeonGenerator::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).gdObject, (function.endsWith("RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
                case "MinesweeperFunctions::NeighborCount":
                case "MinesweeperFunctions::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS));
                case "Count":
                    return ((double) this.countInstances(GDInstructionOperands.path(arg), true));
                case "":
                case "Variable":
                case "VariableNumber":
                    if (arg.Contains("][") || arg.Contains("].") || arg.Contains(".VariableString(") || arg.Contains("[\"")) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg));
                    }
                    return this.number(arg);
                case "GlobalVariable":
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg));
                case "GetArgumentAsNumber":
                    {
                        string argument = JavaText.toString(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)).trim();
                        return ((argument.Length == 0) ? 0.0 : JavaOps.parseDouble(argument));
                    }
                case "SceneWindowWidth":
                case "CameraWidth":
                    return this.util.SceneWindowWidth();
                case "ScreenHeight":
                case "SceneWindowHeight":
                case "CameraHeight":
                    return this.util.SceneWindowHeight();
                case "MouseX":
                case "CursorX": {
                    double centerX = this.util.SceneWindowWidth() / 2.0;
                    string mouseLayerX = this.cameraLayer(arg);
                    return this.state.projectedOrigin(mouseLayerX, true) + centerX + JavaOps.div((this.util.MouseX() - centerX), this.state.cameraZoom(mouseLayerX));
                }
                case "MouseY":
                case "CursorY": {
                    double centerY = this.util.SceneWindowHeight() / 2.0;
                    string mouseLayerY = this.cameraLayer(arg);
                    return this.state.projectedOrigin(mouseLayerY, false) + centerY + JavaOps.div((this.util.MouseY() - centerY), this.state.cameraZoom(mouseLayerY));
                }
                case "min":
                case "max": {
                    int divider = GDInstructionOperands.@operator(arg, ",");
                    double lhs = this.number(arg.Substring(0, (divider) - (0)));
                    double rhs = this.number(arg.Substring(divider + 1));
                    return ("min".Equals(function) ? Math.Min(lhs, rhs) : Math.Max(lhs, rhs));
                }
                case "lerp": {
                    int weight = GDInstructionOperands.@operator(arg, ",");
                    int boundary = GDInstructionOperands.@operator(arg.Substring(0, (weight) - (0)), ",");
                    double from = this.number(arg.Substring(0, (boundary) - (0)));
                    return from + (this.number(arg.Substring(boundary + 1, (weight) - (boundary + 1))) - from) * this.number(arg.Substring(weight + 1));
                }
                case "clamp": {
                    int last = GDInstructionOperands.@operator(arg, ",");
                    int first = GDInstructionOperands.@operator(arg.Substring(0, (last) - (0)), ",");
                    return Math.Max(this.number(arg.Substring(first + 1, (last) - (first + 1))), Math.Min(this.number(arg.Substring(last + 1)), this.number(arg.Substring(0, (first) - (0)))));
                }
                case "PinchGesture::CurrentCenterX":
                case "PinchGesture::this.gdUtil.CurrentCenterX":
                    return this.state.pinchCenter(true, this.text(arg));
                case "PinchGesture::CurrentCenterY":
                case "PinchGesture::this.gdUtil.CurrentCenterY":
                    return this.state.pinchCenter(false, this.text(arg));
                case "StartedTouchOrMouseCount":
                case "StartedTouchCount":
                    return this.state.startedTouches();
                case "StartedTouchOrMouseId":
                case "StartedTouchId":
                    return this.state.startedId(((int) this.number(arg)));
                case "TouchX":
                case "TouchY": {
                    string idExpression = arg;
                    int touchSeparator = GDInstructionOperands.@operator(idExpression, ",");
                    while (touchSeparator >= 0) {
                        idExpression = idExpression.Substring(0, (touchSeparator) - (0));
                        touchSeparator = GDInstructionOperands.@operator(idExpression, ",");
                    }
                    int touchId = ((int) this.number(idExpression));
                    return this.state.touchCoordinate(touchId, "TouchX".Equals(function));
                }
                case "ToNumber":
                    try {
                        return JavaOps.parseDouble(this.text(arg));
                    } catch (FormatException invalid) {
                        return 0.0;
                    }
                    goto case "sqrt";
                case "sqrt":
                    return Math.Sqrt(this.number(arg));
                case "mod": {
                    int moduloComma = GDInstructionOperands.@operator(arg, ",");
                    double divisor = this.number(arg.Substring(moduloComma + 1));
                    return (divisor == 0.0 ? 0 : this.number(arg.Substring(0, (moduloComma) - (0))) % divisor);
                }
                case "pow": {
                    int powerComma = GDInstructionOperands.@operator(arg, ",");
                    return Math.Pow(this.number(arg.Substring(0, (powerComma) - (0))), this.number(arg.Substring(powerComma + 1)));
                }
                case "floor":
                    return Math.Floor(this.number(arg));
                case "ReadPixels::this.gdUtil.ReadPixelRed":
                case "ReadPixels::this.gdUtil.ReadPixelGreen":
                case "ReadPixels::this.gdUtil.ReadPixelBlue":
                case "ReadPixels::this.gdUtil.ReadPixelAlpha":
                case "ReadPixels::ReadPixelRed":
                case "ReadPixels::ReadPixelGreen":
                case "ReadPixels::ReadPixelBlue":
                case "ReadPixels::ReadPixelAlpha": {
                    int pixelComma = GDInstructionOperands.@operator(arg, ",");
                    int px = ((int) this.number(arg.Substring(0, (pixelComma) - (0))));
                    int py = ((int) this.number(arg.Substring(pixelComma + 1)));
                    return this.state.channel(function, px, py);
                }
                case "roundTo": {
                    int roundSeparator = GDInstructionOperands.@operator(arg, ",");
                    double precision = Math.Pow(10, this.number(arg.Substring(roundSeparator + 1)));
                    return Math.Floor(this.number(arg.Substring(0, (roundSeparator) - (0))) * precision + 0.5) / precision;
                }
                case "round":
                    return Math.Floor(this.number(arg) + 0.5);
                case "ceil":
                    return Math.Ceiling(this.number(arg));
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
                case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
                case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                    return this.groupCenter(arg, function.endsWith("X"));
                case "PlayingCard::Value":
                case "PlayingCard::this.gdUtil.Value":
                case "PlayingCard::SuiteId":
                case "PlayingCard::this.gdUtil.SuiteId":
                    return GDInstructionOperands.cardNumber(this.number(arg), function.Substring(function.lastIndexOf("::") + 2).Replace("this.gdUtil.", ""));
                case "PlayingCard::Count":
                case "PlayingCard::this.gdUtil.Count":
                    return GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS;
                case "RectangleMovement::DistanceToClosestEdge":
                case "RectangleMovement::this.gdUtil.DistanceToClosestEdge":
                    {
                        int edgeSeparator = GDInstructionOperands.@operator(arg, ",");
                        if (edgeSeparator < 0) {
                            return 0.0;
                        }
                        this.rectangleObjects(arg.Substring(0, (edgeSeparator) - (0)).trim());
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        GDGameLayer center_swtLocal17 = this.sourceLayer(this.other);
                        this.rectangleObjects(arg.Substring(edgeSeparator + 1).trim());
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center_swtLocal17, this.sourceLayer(this.other));
                    }
                case "PlayingCard::MaxValue":
                case "PlayingCard::this.gdUtil.MaxValue":
                    return GDInstructionOperands.RANKS_PER_SUIT - 1;
                case "CurvedMovement::PathEndX":
                case "CurvedMovement::PathEndY":
                case "CurvedMovement::this.gdUtil.PathEndX":
                case "CurvedMovement::this.gdUtil.PathEndY":
                    return this.state.curves.endpoint(this.text(arg), function.endsWith("X"));
                case "XFromAngleAndDistance":
                case "YFromAngleAndDistance":
                    {
                        int splitAt_swtLocal19 = GDInstructionOperands.@operator(arg, ",");
                        if (splitAt_swtLocal19 < 0) {
                            throw new ArgumentException("Expected angle and distance");
                        }
                        double radians = ((this.number(arg.Substring(0, (splitAt_swtLocal19) - (0)))) * 0.017453292519943295);
                        double distance = this.number(arg.Substring(splitAt_swtLocal19 + 1));
                        return distance * ((function.startsWith("X") ? Math.Cos(radians) : Math.Sin(radians)));
                    }
                case "Choose::RandomNumber":
                case "Choose::this.gdUtil.RandomNumber":
                    return GDInstructionOperands.parseChoice(this.choose(arg));
                case "RandomWithStep": {
                    int stepSeparator = GDInstructionOperands.@operator(arg, ",");
                    int limitSeparator = GDInstructionOperands.@operator(arg.Substring(0, (stepSeparator) - (0)), ",");
                    return this.util.RandomWithStep(((int) this.number(arg.Substring(0, (limitSeparator) - (0)))), ((int) this.number(arg.Substring(limitSeparator + 1, (stepSeparator) - (limitSeparator + 1)))), ((int) this.number(arg.Substring(stepSeparator + 1))));
                }
                case "Noise::Seed":
                case "Noise::this.gdUtil.Seed":
                    return this.state.noise.seed();
                case "Noise::Simplex2":
                case "Noise::this.gdUtil.Simplex2":
                    {
                        int noiseSeparator = GDInstructionOperands.@operator(arg, ",");
                        return this.state.noise2d("", this.number(arg.Substring(0, (noiseSeparator) - (0))), this.number(arg.Substring(noiseSeparator + 1)));
                    }
                case "Noise::Noise2d":
                case "Noise::this.gdUtil.Noise2d":
                    {
                        int noiseSecondComma = GDInstructionOperands.@operator(arg, ",");
                        int noiseFirstComma = GDInstructionOperands.@operator(arg.Substring(0, (noiseSecondComma) - (0)), ",");
                        string generator = this.text(arg.Substring(0, (noiseFirstComma) - (0)));
                        return this.state.noise2d(generator, this.number(arg.Substring(noiseFirstComma + 1, (noiseSecondComma) - (noiseFirstComma + 1))), this.number(arg.Substring(noiseSecondComma + 1)));
                    }
                case "ExtendedMath::Map":
                case "ExtendedMath::this.gdUtil.Map":
                    {
                        double[] numbers = new double[5];
                        int end = arg.Length;
                        for (int index_swtLocal21 = 4; index_swtLocal21 >= 0; index_swtLocal21--) {
                            int start = GDInstructionOperands.@operator(arg.Substring(0, (end) - (0)), ",");
                            numbers[index_swtLocal21] = this.number(arg.Substring(start + 1, (end) - (start + 1)));
                            end = start;
                        }
                        if (numbers[2] == numbers[1]) {
                            return numbers[3];
                        }
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1]);
                    }
                case "RandomFloat":
                    return this.util.RandomFloat(this.number(arg));
                case "RandomFloatInRange": {
                    int floatComma = GDInstructionOperands.@operator(arg, ",");
                    return this.util.RandomFloatInRange(this.number(arg.Substring(0, (floatComma) - (0))), this.number(arg.Substring(floatComma + 1)));
                }
                case "RandomInRange": {
                    int comma = GDInstructionOperands.@operator(arg, ",");
                    return this.util.RandomInRange(((int) this.number(arg.Substring(0, (comma) - (0)))), ((int) this.number(arg.Substring(comma + 1))));
                }
                case "Random":
                    return this.util.Random(((int) this.number(arg)));
                case "DialogueTree::OptionsCount":
                case "DialogueTree::this.gdUtil.OptionsCount":
                    return this.state.dialogue.optionCount();
                case "AngleDifference": {
                    int angleSeparator = GDInstructionOperands.@operator(arg, ",");
                    return global::java.lang.JavaMath.IEEEremainder(this.number(arg.Substring(0, (angleSeparator) - (0))) - this.number(arg.Substring(angleSeparator + 1)), 360.0);
                }
                case "exp":
                    return Math.Exp(this.number(arg));
                case "abs":
                    return JavaOps.abs(this.number(arg));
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
                    return this.state.touchCoordinate(((int) this.number(arg)), function.endsWith("TouchX"));
                case "WithThreeJS::this.gdUtil.CameraAngle": {
                    string axis = this.text(arg);
                    if ("X".Equals(axis)) {
                        return -global::java.lang.JavaMath.IEEEremainder(this.state.cameraPitch, 360);
                    }
                    if ("Y".Equals(axis)) {
                        return global::java.lang.JavaMath.IEEEremainder(this.state.cameraYaw, 360);
                    }
                    throw new NotSupportedException("Camera axis " + JavaText.of(axis));
                }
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
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).hue * 360;
                case "ColorConversion::Saturation":
                case "ColorConversion::this.gdUtil.Saturation":
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).saturation * 100;
                case "ColorConversion::Lightness":
                case "ColorConversion::this.gdUtil.Lightness":
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).lightness * 100;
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
                        GDGlobals.Channel volumeChannel = (("SoundChannelVolume".Equals(function) ? this.game.soundChannels : this.game.musicChannels)).get(((int) this.number(arg)));
                        return (volumeChannel == null ? 0 : JavaOps.plus(volumeChannel.volume, volumeChannel.volumeFraction));
                    }
                case "MusicChannelPlayingOffset": {
                    GDGlobals.Channel music = this.game.musicChannels.get(((int) this.number(arg)));
                    return (music == null ? 0 : music.player.getMediaTime() / 1000000.0);
                }
                case "TimeFromStart":
                    return this.state.sceneTime() * 0.001;
                case "TimeScale":
                    return this.state.timeScale;
                case "LayerTimeScale":
                    return ((double) this.state.layerTimeScale.getOrDefault(this.text(arg), 1.0));
                case "Time":
                    return this.util.Time(this.text(arg));
                case "CameraZoom":
                    return this.state.cameraZoom(this.cameraLayer(arg));
                case "CameraX":
                case "CameraCenterX":
                    return this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth() / 2.0;
                case "CameraY":
                case "CameraCenterY":
                    return this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight() / 2.0;
                case "CameraRotation":
                case "VueRotation":
                case "CameraAngle":
                    return ((double) this.state.cameraAngles.getOrDefault(this.cameraLayer(arg), 0.0));
                case "CameraBorderLeft":
                    return this.state.cameraLeft(this.cameraLayer(arg));
                case "CameraBorderTop":
                    return this.state.cameraTop(this.cameraLayer(arg));
                case "CameraBorderRight":
                    return this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth();
                case "CameraBorderBottom":
                    return this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight();
                case "ArrayTools::IndexOf":
                case "ArrayTools::this.gdUtil.IndexOf": {
                    int splitAt_swtLocal20 = GDInstructionOperands.@operator(arg, ",");
                    if (splitAt_swtLocal20 < 0) {
                        return ((double) (-1));
                    }
                    string sourceName = GDInstructionOperands.path(arg.Substring(0, (splitAt_swtLocal20) - (0)).trim());
                    object items = this.variables.get(this.scope(sourceName), sourceName);
                    if (!items.GetType().isArray()) {
                        return ((double) (-1));
                    }
                    double sought = this.number(arg.Substring(splitAt_swtLocal20 + 1));
                    for (int at = 0; at < global::java.lang.reflect.JavaArray.getLength(items); at++) {
                        object item_swtLocal15 = global::java.lang.reflect.JavaArray.get(items, at);
                        if (item_swtLocal15 is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal && global::java.lang.JavaNumber.doubleValue((((object) item_swtLocal15))) == sought) {
                            return ((double) at);
                        }
                    }
                    return ((double) (-1));
                }
                case "Inventory::Count":
                case "Inventories::ItemCount":
                case "Inventories::this.gdUtil.ItemCount":
                case "Inventories::ItemCapacity":
                case "Inventories::this.gdUtil.ItemCapacity": {
                    int separator_swtLocal11 = GDInstructionOperands.@operator(arg, ",");
                    if (separator_swtLocal11 < 0) {
                        return 0.0;
                    }
                    string inventoryName = this.text(arg.Substring(0, (separator_swtLocal11) - (0)));
                    string itemName = this.text(arg.Substring(separator_swtLocal11 + 1));
                    if ((itemName.Length == 0)) {
                        return 0.0;
                    }
                    return this.numericVariable(this.scene, "Inventories." + JavaText.of(inventoryName) + "." + JavaText.of(itemName) + JavaText.of(((function.endsWith("ItemCapacity") ? ".Capacity" : ".Count"))));
                }
                case "SceneInstancesCount":
                    return ((double) this.countInstances(GDInstructionOperands.path(arg), false));
                case "PickedInstancesCount":
                    return ((double) this.countInstances(GDInstructionOperands.path(arg), true));
                case "VariableChildCount":
                    return this.variables.count(this.scope(arg), (arg.Contains("][") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));
                case "GlobalVariableChildCount":
                    return this.variables.count(this.game, GDInstructionOperands.path(arg));
                default: {
                    int dot_swtLocal24 = function.indexOf('.');
                    if (dot_swtLocal24 > 0) {
                        string name = function.Substring(0, (dot_swtLocal24) - (0));
                        string method = function.Substring(dot_swtLocal24 + 1);
                        GDGameLayer layer = null;
                        if (this.selected < this.selection.size() && name.Equals(this.selection.get(this.selected).gdObject.name)) {
                            layer = this.selection.get(this.selected);
                        } else {
                            this.collect(name, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            layer = this.sourceLayer(this.other);
                        }
                        int behaviorSeparator = method.indexOf("::");
                        if (layer.dialogueBox != GDDialogueBox.EMPTY) {
                            if (method.Equals("LineCount")) {
                                return layer.dialogueBox.lineCount();
                            }
                            if (method.Equals("CurrentLineIndex")) {
                                return layer.dialogueBox.lineIndex();
                            }
                        }
                        if (layer.weaponHud != GDWeaponHud.EMPTY && method.Equals("ActiveSlot")) {
                            return layer.weaponHud.selected();
                        }
                        if (method.startsWith("FireBullet::")) {
                            string stat = GDInstructionOperands.term(method.Substring("FireBullet::".Length));
                            if (stat.Equals("ReloadTimeLeft")) {
                                return Math.Max(0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"));
                            }
                            if (stat.Equals("ShotsPerReload") || stat.Equals("ShotsBeforeNextReload") || stat.Equals("AmmoQuantity") || stat.Equals("ReloadDuration")) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." + JavaText.of(stat));
                            }
                        }
                        if (layer.upgradePicker != GDUpgradePicker.EMPTY) {
                            if (method.Equals("RerollCount") || method.Equals("this.gdUtil.RerollCount")) {
                                return layer.upgradePicker.rerolls;
                            }
                            if (method.Equals("CardCount") || method.Equals("this.gdUtil.CardCount")) {
                                return layer.upgradePicker.count();
                            }
                        }
                        if (method.startsWith("PlayingCard::")) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if (behaviorSeparator > 0 && method.endsWith("Id") && (arg.Length == 0)) {
                            string behavior = method.Substring(0, (behaviorSeparator + 2) - (0));
                            string property_swtLocal26 = GDInstructionOperands.term(method.Substring(behaviorSeparator + 2));
                            return this.numericVariable(layer.gdObject, JavaText.of(behavior) + JavaText.of(property_swtLocal26));
                        }
                        if (method.Equals("TweenBehavior::Progress") || method.Equals("TweenBehavior::this.gdUtil.Progress")) {
                            return this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime());
                        }
                        if ("JoystickAngle".Equals(method) || "JoystickForce".Equals(method) || "StickAngle".Equals(method)) {
                            return this.state.joystick(layer, !"JoystickForce".Equals(method));
                        }
                        if ("StickForce".Equals(method) && layer.gdObject is SoftJoystickInterface) {
                            return this.state.joystick(layer, false);
                        }
                        if (method.Equals("PlatformerObject::MaxSpeed") || method.Equals("PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return this.state.platforms.maximumSpeed(layer);
                        }
                        if (method.startsWith("PlatformerObject::")) {
                            string setting = method.Substring(behaviorSeparator + 2).Replace("this.gdUtil.", "");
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
                            string measurement = method.Substring(behaviorSeparator + 2).Replace("this.gdUtil.", "");
                            int jumpSeparator = GDInstructionOperands.@operator(arg, ",");
                            if (measurement.Equals("JumpPeakY") || measurement.Equals("JumpPeakTime")) {
                                return this.state.platforms.evaluateJump(layer, measurement, 0, this.number(arg));
                            }
                            if (jumpSeparator >= 0 && (measurement.Equals("JumpY") || measurement.Equals("JumpUpTime") || measurement.Equals("JumpDownTime"))) {
                                return this.state.platforms.evaluateJump(layer, measurement, this.number(arg.Substring(0, (jumpSeparator) - (0))), this.number(arg.Substring(jumpSeparator + 1)));
                            }
                        }
                        if (method.endsWith("::CurrentSpeed") || method.endsWith("::this.gdUtil.CurrentSpeed")) {
                            return this.state.platforms.horizontalSpeed(layer);
                        }
                        if (method.startsWith("Physics2::") || method.startsWith("Physics2Behavior::")) {
                            string property_swtLocal27 = method.Substring(method.indexOf("::") + 2).Replace("this.gdUtil.", "");
                            if (property_swtLocal27.Equals("TimeScale")) {
                                return this.state.physics().timeScale();
                            }
                            if (property_swtLocal27.Contains("Joint") && !property_swtLocal27.Equals("JointReactionForce")) {
                                return this.state.physics().jointValue(property_swtLocal27, ((int) this.number(arg)));
                            }
                            if (property_swtLocal27.Equals("Mass")) {
                                return this.state.physics().mass(layer);
                            }
                            if (property_swtLocal27.Equals("MassCenterX")) {
                                return this.state.physics().massCenter(layer, true);
                            }
                            if (property_swtLocal27.Equals("MassCenterY")) {
                                return this.state.physics().massCenter(layer, false);
                            }
                            if (property_swtLocal27.Equals("LinearVelocityAngle")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return ((Math.Atan2(this.state.physics().velocity(layer, false), this.state.physics().velocity(layer, true))) * 57.29577951308232);
                            }
                            if (property_swtLocal27.Equals("LinearVelocity") || property_swtLocal27.Equals("LinearVelocityLength")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return global::java.lang.JavaMath.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false));
                            }
                            if (property_swtLocal27.Equals("LinearVelocityX") || property_swtLocal27.Equals("LinearVelocityY")) {
                                if (this.state.physics().ready()) {
                                    return this.state.physics().velocity(layer, property_swtLocal27.endsWith("X"));
                                }
                            }
                        }
                        if (method.endsWith("::JointReactionForce") || method.endsWith("::this.gdUtil.JointReactionForce")) {
                            return this.state.physics().reactionForce(((int) this.number(arg)));
                        }
                        if (method.startsWith("RectangleMovement::")) {
                            return layer.rectanglePath.value(method.Substring(method.lastIndexOf(':') + 1).Replace("this.gdUtil.", ""));
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("MovementAngle")) {
                            return this.state.curves.angle(layer);
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("Speed")) {
                            return this.state.curves.speed(layer);
                        }
                        if ("TopDownMovement::Angle".Equals(method) || "TopDownMovement::this.gdUtil.Angle".Equals(method)) {
                            return this.state.topDown.angle(layer);
                        }
                        if (method.Equals("Territory::Completion") || method.Equals("Territory::this.gdUtil.Completion")) {
                            return layer.field.completion();
                        }
                        if (method.startsWith("MarchingSquaresBehavior::")) {
                            string fieldMethod = GDInstructionOperands.term(method.Substring(method.indexOf("::") + 2));
                            if ("CellWidth".Equals(fieldMethod)) {
                                return layer.field.cellWidth();
                            }
                            if ("CellHeight".Equals(fieldMethod)) {
                                return layer.field.cellHeight();
                            }
                            if ("ContourThreshold".Equals(fieldMethod)) {
                                return layer.field.threshold();
                            }
                            if ("DimensionX".Equals(fieldMethod)) {
                                return layer.field.columns();
                            }
                            if ("DimensionY".Equals(fieldMethod)) {
                                return layer.field.rows();
                            }
                            if ("AreaLeft".Equals(fieldMethod) || "AreaTop".Equals(fieldMethod)) {
                                return 0.0;
                            }
                            if ("AreaRight".Equals(fieldMethod)) {
                                return layer.field.width();
                            }
                            if ("AreaBottom".Equals(fieldMethod)) {
                                return layer.field.height();
                            }
                            if ("NormalX".Equals(fieldMethod) || "NormalY".Equals(fieldMethod) || "NormalZ".Equals(fieldMethod)) {
                                int normalSeparator = GDInstructionOperands.@operator(arg, ",");
                                return layer.field.normal(this.number(arg.Substring(0, (normalSeparator) - (0))), this.number(arg.Substring(normalSeparator + 1)), fieldMethod[6] - 'X');
                            }
                            if ("FieldValue".Equals(fieldMethod)) {
                                int pointComma = GDInstructionOperands.@operator(arg, ",");
                                return layer.field.valueAt(this.number(arg.Substring(0, (pointComma) - (0))), this.number(arg.Substring(pointComma + 1)));
                            }
                        }
                        if (method.Contains("::") && !method.startsWith("DraggableSliderControl::") && !method.startsWith("Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if (method.Equals("Charges") || method.Equals("this.gdUtil.Charges")) {
                            return layer.abilities.charges(this.text(arg));
                        }
                        if (method.Equals("ForceLength")) {
                            return this.state.eventForces.speed(layer);
                        }
                        if (method.Equals("ForceX") || method.Equals("ForceY")) {
                            return this.state.eventForces.component(layer, method.Equals("ForceX"), this.state.frameIndex());
                        }
                        if (method.Equals("ForceAngle")) {
                            return this.state.eventForces.angle(layer);
                        }
                        if (method.Equals("ObjectTimerElapsedTime")) {
                            return this.state.readObjectTimer(layer, this.text(arg));
                        }
                        if (method.Equals("AngleToObject")) {
                            this.collect(arg.trim(), this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            GDObject center_swtLocal18 = this.sourceLayer(this.other).gdObject;
                            return ((Math.Atan2(center_swtLocal18.CenterY() - layer.gdObject.CenterY(), center_swtLocal18.CenterX() - layer.gdObject.CenterX())) * 57.29577951308232);
                        }
                        if (method.Equals("AngleToPosition")) {
                            int angleSeparatorForPoint = GDInstructionOperands.@operator(arg, ",");
                            return ((Math.Atan2(this.number(arg.Substring(angleSeparatorForPoint + 1)) - layer.gdObject.CenterY(), this.number(arg.Substring(0, (angleSeparatorForPoint) - (0))) - layer.gdObject.CenterX())) * 57.29577951308232);
                        }
                        if (method.Equals("VariableChildCount")) {
                            return this.variables.count(layer.gdObject, GDInstructionOperands.path(arg));
                        }
                        if (method.Equals("Sprite")) {
                            return layer.getIndexedAnimationInterface().getFrame();
                        }
                        if (method.Equals("XOffset")) {
                            return layer.textureOffsetX;
                        }
                        if (method.Equals("YOffset")) {
                            return layer.textureOffsetY;
                        }
                        if (method.Equals("ClaimedReward")) {
                            return this.numericVariable(layer.gdObject, "ClaimedAmount");
                        }
                        if (method.Equals("ActiveSlot")) {
                            return this.numericVariable(layer.gdObject, "ActiveSlotNum");
                        }
                        if (method.Equals("Variable")) {
                            return this.numericVariable(layer.gdObject, arg);
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityX".Equals(method)) {
                            return layer.isMovingX();
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityY".Equals(method)) {
                            return layer.isMovingY();
                        }
                        if ("DistanceToPosition".Equals(method)) {
                            int distanceComma = GDInstructionOperands.@operator(arg, ",");
                            return global::java.lang.JavaMath.hypot(this.number(arg.Substring(0, (distanceComma) - (0))) - layer.gdObject.CenterX(), this.number(arg.Substring(distanceComma + 1)) - layer.gdObject.CenterY());
                        }
                        if ("Distance".Equals(method)) {
                            this.collect(arg, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            GDObject target = this.other.get(0).gdObject;
                            return global::java.lang.JavaMath.hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY());
                        }
                        if ("ChosenLevel".Equals(method)) {
                            return layer.selector.chosen;
                        }
                        if ("ItemLevel".Equals(method)) {
                            return layer.shop.level(this.text(arg));
                        }
                        if ("Money".Equals(method)) {
                            return layer.shop.money(this.text(arg));
                        }
                        if ("Scale::Value".Equals(method) || "Scale::this.gdUtil.Value".Equals(method)) {
                            return layer.gdObject.scaleX;
                        }
                        if ("Value".Equals(method) || "this.gdUtil.Value".Equals(method)) {
                            return this.state.panelControls.get(layer);
                        }
                        if ("DraggableSliderControl::this.gdUtil.Value".Equals(method) || "DraggableSliderControl::Value".Equals(method)) {
                            return ((double) this.state.sliderValues.getOrDefault(layer, 0.0));
                        }
                        if (("PointX".Equals(method) || "PointY".Equals(method)) && this.state.hasPhysics() && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), "PointX".Equals(method));
                        }
                        if ("PointX".Equals(method) || "PointY".Equals(method)) {
                            bool horizontal_swtLocal13 = "PointX".Equals(method);
                            string point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg));
                            if (this.state.hasOffsetOrigin(layer.gdObject, point) && !this.state.platforms.usesLayerBounds(layer)) {
                                return this.state.spriteWorldPoint(layer.gdObject, point, horizontal_swtLocal13);
                            }
                            int coordinate = this.state.pointOffset(layer, point, (horizontal_swtLocal13 ? 0 : 1), (horizontal_swtLocal13 ? this.pointOffsetX : this.pointOffsetY));
                            float scale = (horizontal_swtLocal13 ? layer.gdObject.scaleX : layer.gdObject.scaleY);
                            int offset = global::java.lang.JavaMath.round(JavaOps.abs(scale) * coordinate);
                            int dimension = (horizontal_swtLocal13 ? layer.gdObject.width : layer.gdObject.height);
                            return ((horizontal_swtLocal13 ? layer.getXP() : layer.getYP())) + ((scale < 0f ? dimension - offset : offset));
                        }
                        return this.expressionProperty(layer.gdObject, method);
                    }
                }
                    break;
            }
            throw new ArgumentException("Unsupported numeric expression " + JavaText.of(expression));
        }
        if (this.arguments.containsKey(expression)) {
            return JavaOps.parseDouble(JavaText.toString(this.arguments.get(expression)));
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return ((double) this.state.eventNumbers.get(expression));
        }
        int arrayStart = expression.indexOf('[');
        int arrayEnd = expression.indexOf("].", arrayStart + 1);
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state.structureStrings.isEmpty()) {
            string arrayName = GDInstructionOperands.path(expression.Substring(0, (arrayStart) - (0)));
            int item_swtLocal16 = ((int) this.number(expression.Substring(arrayStart + 1, (arrayEnd) - (arrayStart + 1))));
            string key = JavaText.of(arrayName) + '[' + item_swtLocal16 + expression.Substring(arrayEnd);
            if (this.state.structureStrings.containsKey(key)) {
                string valueText = this.state.structureStrings.get(key);
                return ((valueText.Length == 0) ? 0 : JavaOps.parseDouble(valueText));
            }
        }
        int dot_swtLocal25 = expression.indexOf('.');
        if (dot_swtLocal25 > 0 && !expression.startsWith("this.")) {
            this.collect(expression.Substring(0, (dot_swtLocal25) - (0)), this.other);
            if (!this.other.isEmpty()) {
                GDObject owner = this.sourceLayer(this.other).gdObject;
                string path = expression.Substring(dot_swtLocal25 + 1);
                int bracket = path.indexOf('[');
                if (bracket > 0 && path.endsWith("]")) {
                    string fieldName = path.Substring(0, (bracket) - (0));
                    if (!this.variables.has(owner, fieldName)) {
                        return 0.0;
                    }
                    object array = this.variables.get(owner, fieldName);
                    int index_swtLocal22 = ((int) this.number(path.Substring(bracket + 1, (path.Length - 1) - (bracket + 1))));
                    if (!array.GetType().isArray() || index_swtLocal22 < 0 || index_swtLocal22 >= global::java.lang.reflect.JavaArray.getLength(array)) {
                        return 0.0;
                    }
                    return JavaOps.parseDouble(JavaText.toString(global::java.lang.reflect.JavaArray.get(array, index_swtLocal22)));
                }
                return this.numericVariable(owner, path);
            }
        }
        int bracketStart = expression.indexOf('[');
        if (bracketStart > 0 && expression.endsWith("]")) {
            string container = expression.Substring(0, (bracketStart) - (0));
            object parent = this.scope(container);
            string field = GDInstructionOperands.path(container);
            if (!this.variables.has(parent, field)) {
                return 0.0;
            }
            object values = this.variables.get(parent, field);
            if (!values.GetType().isArray() && expression.Substring(bracketStart).Contains(".")) {
                return this.numericVariable(parent, this.structurePath(expression));
            }
            int nested = expression.indexOf("][", bracketStart + 1);
            if (nested > 0 && values is string[][]) {
                int row = ((int) this.number(expression.Substring(bracketStart + 1, (nested) - (bracketStart + 1))));
                int col = ((int) this.number(expression.Substring(nested + 2, (expression.Length - 1) - (nested + 2))));
                string[][] rows = ((string[][]) values);
                if (row < 0 || row >= rows.Length || col < 0 || col >= rows[row].Length) {
                    return 0.0;
                }
                return JavaOps.parseDouble(rows[row][col]);
            }
            int index_swtLocal23 = ((int) this.number(expression.Substring(bracketStart + 1, (expression.Length - 1) - (bracketStart + 1))));
            if (!values.GetType().isArray() || index_swtLocal23 < 0 || index_swtLocal23 >= global::java.lang.reflect.JavaArray.getLength(values)) {
                return 0.0;
            }
            object entry = global::java.lang.reflect.JavaArray.get(values, index_swtLocal23);
            if (entry == null) {
                return 0.0;
            }
            if (entry is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
                return global::java.lang.JavaNumber.doubleValue((((object) entry)));
            }
            return JavaOps.parseDouble(JavaText.toString(entry));
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression));
    }

}


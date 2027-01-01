// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDInstructionOperands;

import jall;
static import org_allbinary_logic_io_file_FileSystem;
static import java_lang_reflect_Array;
static import java_text_NumberFormat;
static import java_util_ArrayList;
static import java_util_HashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_SoftJoystickInterface;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDGlobals;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDInstructionVariables;
static import org_allbinary_game_canvas_GDDialogueBox;
static import org_allbinary_game_canvas_GDCharacterSelector;
static import org_allbinary_game_canvas_GDShopDialog;
static import org_allbinary_game_canvas_GDDirectories;
static import org_allbinary_game_canvas_GDFieldPath;
static import org_allbinary_game_canvas_GDRecolorizer;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDLinkedGrid;
static import org_allbinary_game_canvas_GDWeaponHud;
static import org_allbinary_game_canvas_GDUpgradePicker;

//Resolve operands against the selected instance and the generated scene and game globals.
class GDInstructionOperands : JObjectBase
{
    alias FileSystem = org_allbinary_logic_io_file_FileSystem.FileSystem;
    alias Array = java_lang_reflect_Array.Array;
    alias NumberFormat = java_text_NumberFormat.NumberFormat;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias SoftJoystickInterface = org_allbinary_game_layer_SoftJoystickInterface.SoftJoystickInterface;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDGlobals = org_allbinary_game_canvas_GDGlobals.GDGlobals;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDInstructionVariables = org_allbinary_game_canvas_GDInstructionVariables.GDInstructionVariables;
    alias GDDialogueBox = org_allbinary_game_canvas_GDDialogueBox.GDDialogueBox;
    alias GDCharacterSelector = org_allbinary_game_canvas_GDCharacterSelector.GDCharacterSelector;
    alias GDShopDialog = org_allbinary_game_canvas_GDShopDialog.GDShopDialog;
    alias GDDirectories = org_allbinary_game_canvas_GDDirectories.GDDirectories;
    alias GDFieldPath = org_allbinary_game_canvas_GDFieldPath.GDFieldPath;
    alias GDRecolorizer = org_allbinary_game_canvas_GDRecolorizer.GDRecolorizer;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDLinkedGrid = org_allbinary_game_canvas_GDLinkedGrid.GDLinkedGrid;
    alias GDWeaponHud = org_allbinary_game_canvas_GDWeaponHud.GDWeaponHud;
    alias GDUpgradePicker = org_allbinary_game_canvas_GDUpgradePicker.GDUpgradePicker;
    GDSceneGlobals scene; alias scene_jfield = scene;
    GDGlobals game; alias game_jfield = game;
    GDInstructionState state; alias state_jfield = state;
    GDInstructionVariables variables; alias variables_jfield = variables;
    GDUtil util; alias util_jfield = util;
    HashMap arguments; alias arguments_jfield = arguments;
    ArrayList selection; alias selection_jfield = selection;
    private ArrayList other; alias other_jfield = other;
    GDGameLayer[] context; alias context_jfield = context;
    int selected; alias selected_jfield = selected;
    int nearestNode = -1; alias nearestNode_jfield = nearestNode;
    int[] instanceFilters; alias instanceFilters_jfield = instanceFilters;
    bool pointerSource; alias pointerSource_jfield = pointerSource;
    string pointerSelection = ""; alias pointerSelection_jfield = pointerSelection;
    private ArrayList countLayers; alias countLayers_jfield = countLayers;
    private ArrayList positionFilters; alias positionFilters_jfield = positionFilters;
    int pointOffsetX; alias pointOffsetX_jfield = pointOffsetX;
    int pointOffsetY; alias pointOffsetY_jfield = pointOffsetY;
    enum int RANKS_PER_SUIT = 13;
    enum int SUITS = 4;
    enum string GRID_NEIGHBORS = "__Minesweeper.Neighbors";
    private static __gshared int[] jcell_NO_FILTERS;
    private static ref int[] NO_FILTERS() { jclinit(); return jcell_NO_FILTERS; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_FILTERS = jnewArray!(int[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstructionOperands()
{
    this.util = GDUtil.getInstance();
    this.arguments = new HashMap();
    this.selection = new ArrayList();
    this.other = new ArrayList();
    this.context = jnewArray!(GDGameLayer[])(0);
    this.instanceFilters = GDInstructionOperands.NO_FILTERS;
    this.countLayers = new ArrayList();
    this.positionFilters = new ArrayList();
}
    

    static string cardColor(double id)
    {
        return (id <= cast(double) (2 * GDInstructionOperands.RANKS_PER_SUIT - 1) ? "Red" : "Black");
    }
    

    double cardId(GDGameLayer layer, string behavior)
    {
        string path = "__behavior." ~ jstr(behavior) ~ ".CardId";
        if (!this.variables.has(layer.gdObject, path)) {
            return 0.0;
        }
        return this.numericVariable(layer.gdObject, path);
    }
    

    void setCardId(GDGameLayer layer, string behavior, double id)
    {
        this.variables.set(layer.gdObject, "__behavior." ~ jstr(behavior) ~ ".CardId", Double.valueOf(id));
    }
    

    static double cardNumber(double id, string member)
    {
        if (jstring_equals("Value", member)) {
            return id % cast(double) (GDInstructionOperands.RANKS_PER_SUIT);
        }
        if (jstring_equals("SuiteId", member)) {
            return Math.floor(id / cast(double) (GDInstructionOperands.RANKS_PER_SUIT));
        }
        if (jstring_equals("Id", member)) {
            return id;
        }
        throw jthrowable(new JIllegalArgumentException("Unknown card property " ~ jstr(member)));
    }
    

    bool checkCard(GDGameLayer layer, string type, string behavior, string expression)
    {
        double id = this.cardId(layer, behavior);
        if (jstring_endsWith(type, "::CheckColor")) {
            return jstring_equals(GDInstructionOperands.cardColor(id), this.text(expression));
        }
        return GDInstructionOperands.cardNumber(id, jstring_substring(type, jstring_lastIndexOf(type, "::Check") + 7)) == this.number(expression);
    }
    

    GDGameLayer sourceLayer(ArrayList candidates)
    {
        if (this.pointerSource) {
            foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(candidates)) {
                if (this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                    return candidate;
                }
            }
        }
        if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(Integer.valueOf(this.nearestNode))) {
            GDGameLayer nearest = jcast!(GDGameLayer)(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode)));
            if (candidates.contains(nearest)) {
                return nearest;
            }
        }
        if (this.selected_jfield < this.selection.size() && candidates.contains(jcast!(GDGameLayer)(this.selection.get(this.selected_jfield)))) {
            return (jcast!(GDGameLayer)(this.selection.get(this.selected_jfield)));
        }
        foreach (GDGameLayer candidate; this.context) {
            if (candidate !is null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return (jcast!(GDGameLayer)(candidates.get(0)));
    }
    

    void addPositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
    {
        this.positionFilters.add(new GDInstructionOperands.PositionFilter(target, horizontal, op, threshold, inverted));
    }
    

    int pickedCount(string target, ArrayList candidates)
    {
        if (this.positionFilters.isEmpty()) {
            return candidates.size();
        }
        int count = 0;
        foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(candidates)) {
            bool picked = true;
            foreach (GDInstructionOperands.PositionFilter filter; jiterableOf!(GDInstructionOperands.PositionFilter)(this.positionFilters)) {
                if (filter.target_jfield.equals(jbox(target))) {
                    double position = cast(double) ((filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y()));
                    if (filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold_jfield))) {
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
    

    int countInstances(string target, bool picked)
    {
        if (picked) {
            this.collect(target, this.countLayers);
        } else {
            this.collectScene(target, this.countLayers);
        }
        return (picked ? this.pickedCount(target, this.countLayers) : this.countLayers.size());
    }
    

    this(GDSceneGlobals scene, GDGlobals game)
    {
        this.jfields_GDInstructionOperands();
        this.scene = scene;
        this.game = game;
        this.state = scene.instructions;
        this.variables = this.state.variables;
    }
    

    void collect(string name, ArrayList list)
    {
        this.collectScene(name, list);
        if (!jstring_isEmpty(this.pointerSelection) && jstring_equals(this.pointerSelection, name)) {
            for (int n = list.size() - 1; n >= 0; n--) {
                if (!this.state.overPointer(jcast!(GDGameLayer)(list.get(n)), this.util.MouseX(), this.util.MouseY())) {
                    list.remove(n);
                }
            }
        }
        foreach (int node; this.instanceFilters) {
            this.state.picks(node).restrict(list);
        }
    }
    

    bool copyGridFields(GDGameLayer source, GDGameLayer target, string[][] fields)
    {
        if (source is null || target is null || source.isDestroyed() || target.isDestroyed()) {
            return false;
        }
        foreach (string[] field; fields) {
            if (!source.gdObject.name.equals(jbox(field[0]))) {
                continue;
            }
            string path = field[1];
            JObject value = jboxAny((this.variables.has(source.gdObject, path) ? this.variables.get(source.gdObject, path) : (jbox(field[2]))));
            this.variables.set(target.gdObject, path, value);
        }
        return true;
    }
    

    void collectScene(string name, ArrayList list)
    {
        list.clear();
        if (this.state.releasedGroups.containsKey(jbox(name))) {
            GDGameLayer picked = jcast!(GDGameLayer)(this.state.releasedGroups.get(jbox(name)));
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
    

    JObject owner(string path)
    {
        int dot = jstring_indexOf(path, cast(wchar) '.');
        int bracket = jstring_indexOf(path, cast(wchar) '[');
        int end = (bracket < 0 ? dot : (dot < 0 ? bracket : Math.min(dot, bracket)));
        string root = (end < 0 ? path : jstring_substring(path, 0, end));
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return jboxAny(this.game);
        }
        return jboxAny(this.scene);
    }
    

    static string unquote(string value)
    {
        if (jlength(value) >= 2 && jstring_startsWith(value, "\"") && jstring_endsWith(value, "\"")) {
            string literal = jstring_substring(value, 1, jlength(value) - 1);
            if (jstring_indexOf(literal, cast(wchar) '\\') < 0) {
                return literal;
            }
            StringBuilder text = new StringBuilder();
            for (int i = 0; i < jlength(literal); i++) {
                wchar ch = jstring_charAt(literal, i);
                if (ch == cast(wchar) '\\' && i + 1 < jlength(literal)) {
                    wchar escaped = jstring_charAt(literal, ++i);
                    if (escaped != cast(wchar) '\\' && escaped != cast(wchar) '"') {
                        text.append(cast(wchar) '\\');
                    }
                    text.append(escaped);
                } else {
                    text.append(ch);
                }
            }
            return jstr(text);
        }
        return value;
    }
    

    static bool compare(double left, string op, double right)
    {
        switch (op) {
        case "=":
        case "==": {
                return left == right;
        }
        case "!=":
        case "<>": {
                return left != right;
        }
        case "<": {
                return left < right;
        }
        case "<=": {
                return left <= right;
        }
        case ">": {
                return left > right;
        }
        case ">=": {
                return left >= right;
        }
        default: {
                throw jthrowable(new JIllegalArgumentException("Comparison " ~ jstr(op)));
        }
        }
        return false;
    }
    

    double expressionProperty(GDObject anyType, string name)
    {
        return GDInstructionOperands.property(anyType, name);
    }
    

    static double halfExtent(GDObject anyType, bool horizontal)
    {
        double width = cast(double) ((horizontal ? anyType.width_jfield : anyType.height_jfield));
        double height = cast(double) ((horizontal ? anyType.height_jfield : anyType.width_jfield));
        int angle = cast(int) (anyType.Angle()) % 180;
        if (angle == 0) {
            return width * 0.5;
        }
        if (Math.abs(angle) == 90) {
            return height * 0.5;
        }
        double radians = Math.toRadians(angle);
        return (Math.abs(Math.cos(radians)) * width + Math.abs(Math.sin(radians)) * height) * 0.5;
    }
    

    static double edgeCoordinate(GDGameLayer layer, string side)
    {
        bool horizontal = jstring_equals("BoundingBoxLeft", side) || jstring_equals("BoundingBoxRight", side);
        return GDInstructionOperands.property(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()));
    }
    

    static double movingCenter(GDGameLayer layer, bool horizontal)
    {
        int origin = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());
        if (origin == 0) {
            return GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        }
        return ((horizontal ? layer.gdObject.X() + layer.gdObject.width_jfield * 0.5 : layer.gdObject.Y() + layer.gdObject.height_jfield * 0.5)) - origin;
    }
    

    static double distanceToClosestEdge(GDGameLayer center, GDGameLayer moving)
    {
        double x = GDInstructionOperands.movingCenter(moving, true);
        double y = GDInstructionOperands.movingCenter(moving, false);
        double left = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft");
        double right = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight");
        double top = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop");
        double bottom = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom");
        if (x >= left && x <= right && y >= top && y <= bottom) {
            return Math.min(Math.min(x - left, right - x), Math.min(y - top, bottom - y));
        }
        return Math.hypot(x - Math.max(left, Math.min(right, x)), y - Math.max(top, Math.min(bottom, y)));
    }
    

    private void rectangleObjects(string name)
    {
        if ((jcast!(GDGameLayer)(this.arguments.get(jbox(name))) !is null)) {
            this.other.clear();
            this.other.add(jcast!(GDGameLayer)(this.arguments.get(jbox(name))));
        } else {
            this.collect(name, this.other);
        }
    }
    

    static double property(GDObject anyType, string name)
    {
        switch (name) {
        case "Opacity": {
                return cast(double) (anyType.opacity);
        }
        case "CurrentTime": {
                return anyType.video.time();
        }
        case "Duration": {
                return anyType.video.duration();
        }
        case "Volume": {
                return anyType.video.volume();
        }
        case "PlaybackSpeed": {
                return 1.0;
        }
        case "Width": {
                return cast(double) (anyType.width_jfield);
        }
        case "Height": {
                return cast(double) (anyType.height_jfield);
        }
        case "X": {
                return cast(double) (anyType.X());
        }
        case "Y": {
                return cast(double) (anyType.Y());
        }
        case "BoundingBoxLeft": {
                return cast(double) (anyType.X()) + cast(double) (anyType.width_jfield) * 0.5 - GDInstructionOperands.halfExtent(anyType, true);
        }
        case "BoundingBoxTop": {
                return cast(double) (anyType.Y()) + cast(double) (anyType.height_jfield) * 0.5 - GDInstructionOperands.halfExtent(anyType, false);
        }
        case "CenterX":
        case "BoundingBoxCenterX": {
                return cast(double) (anyType.X()) + cast(double) (anyType.width_jfield) * (0.5 - anyType.maskAnchorX);
        }
        case "CenterY":
        case "BoundingBoxCenterY": {
                return cast(double) (anyType.Y()) + cast(double) (anyType.height_jfield) * (0.5 - anyType.maskAnchorY);
        }
        case "BoundingBoxRight": {
                return cast(double) (anyType.X()) + cast(double) (anyType.width_jfield) * 0.5 + GDInstructionOperands.halfExtent(anyType, true);
        }
        case "BoundingBoxBottom": {
                return cast(double) (anyType.Y()) + cast(double) (anyType.height_jfield) * 0.5 + GDInstructionOperands.halfExtent(anyType, false);
        }
        case "Animation": {
                return cast(double) (anyType.animation);
        }
        case "AnimationSpeedScale": {
                return cast(double) (anyType.timeScale);
        }
        case "SpineObject::Animation":
        case "SpineObject::SpineObject::Animation": {
                return cast(double) (anyType.animationMixingDuration);
        }
        case "ZOrder": {
                return cast(double) (anyType.zOrder - anyType.placementDepthBase);
        }
        case "Direction": {
                return cast(double) (anyType.directionOrAngle());
        }
        case "ScaleX": {
                return cast(double) (anyType.scaleX);
        }
        case "ScaleY": {
                return cast(double) (anyType.scaleY);
        }
        case "Angle": {
                return cast(double) (anyType.Angle());
        }
        default: {
                throw jthrowable(new JIllegalArgumentException("Object property " ~ jstr(name)));
        }
        }
        return 0.0;
    }
    

    static int operator(string expression, string operators)
    {
        int depth = 0;
        int last = -1;
        bool quoted = false;
        for (int i = 0; i < jlength(expression); i++) {
            wchar ch = jstring_charAt(expression, i);
            if (quoted && ch == cast(wchar) '\\') {
                i++;
                continue;
            }
            if (ch == cast(wchar) '"') {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == cast(wchar) '(' || ch == cast(wchar) '[') {
                depth++;
            }
            if (ch == cast(wchar) ')' || ch == cast(wchar) ']') {
                depth--;
            }
            if (depth < 0) {
                throw jthrowable(new JIllegalArgumentException("Unbalanced expression " ~ jstr(expression)));
            }
            if (depth == 0 && jstring_indexOf(operators, ch) >= 0) {
                int previous = i - 1;
                while (previous >= 0 && Character.isWhitespace(jstring_charAt(expression, previous))) {
                    previous--;
                }
                if (previous < 0 || jstring_indexOf("+-*/(", jstring_charAt(expression, previous)) >= 0) {
                    continue;
                }
                if (previous > 0 && jstring_indexOf("eE", jstring_charAt(expression, previous)) >= 0 && Character.isDigit(jstring_charAt(expression, previous - 1)) && (ch == cast(wchar) '+' || ch == cast(wchar) '-')) {
                    continue;
                }
                last = i;
            }
        }
        if (depth != 0 || quoted) {
            throw jthrowable(new JIllegalArgumentException("Unbalanced expression " ~ jstr(expression)));
        }
        return last;
    }
    

    static string term(string value)
    {
        string term = jstring_trim(value);
        if (jstring_startsWith(term, "this.gdUtil.")) {
            return jstring_substring(term, jlength("this.gdUtil."));
        }
        if (jstring_startsWith(term, "gdUtil.")) {
            return jstring_substring(term, jlength("gdUtil."));
        }
        return term;
    }
    

    static string path(string value)
    {
        string name = jstring_trim(value);
        if (jstring_startsWith(name, "this.globals.")) {
            return jstring_substring(name, jlength("this.globals."));
        }
        if (jstring_startsWith(name, "this.gameGlobals.")) {
            return jstring_substring(name, jlength("this.gameGlobals."));
        }
        if (jstring_startsWith(name, "globals.")) {
            return jstring_substring(name, jlength("globals."));
        }
        if (jstring_startsWith(name, "gameGlobals.")) {
            return jstring_substring(name, jlength("gameGlobals."));
        }
        if (jstring_startsWith(name, "this.")) {
            return jstring_substring(name, jlength("this."));
        }
        return name;
    }
    

    private JObject scope_(string expression)
    {
        if (jstring_startsWith(expression, "this.gameGlobals.") || jstring_startsWith(expression, "gameGlobals.")) {
            return jboxAny(this.game);
        }
        if (jstring_startsWith(expression, "this.") || jstring_startsWith(expression, "globals.")) {
            return jboxAny(this.scene);
        }
        return jbox(this.owner(expression));
    }
    

    static string stringValue(JObject value)
    {
        if ((jcast!(Number)(value) !is null)) {
            Number number = jcast!(Number)(value);
            if (number.doubleValue() == number.longValue()) {
                return Long.toString(number.longValue());
            }
        }
        return jstr(value);
    }
    

    private string variableText(JObject owner, string path)
    {
        int open = jstring_indexOf(path, cast(wchar) '[');
        if (open > 0 && jstring_endsWith(path, "]") && !jstring_contains(path, "][")) {
            string base = jstring_substring(path, 0, open);
            if (this.variables.has(owner, base)) {
                JObject array = jboxAny(this.variables.get(owner, base));
                if (jclassName(array).isArray()) {
                    int index = jdoubleToInt(this.number(jstring_substring(path, open + 1, jlength(path) - 1)));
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
    

    static int channel(double hue, double saturation, double lightness, int offset)
    {
        double k = (cast(double) (offset) + hue / 30.0) % 12.0;
        double amplitude = saturation * Math.min(lightness, 1.0 - lightness);
        double factor = Math.max(-1, Math.min(1, Math.min(k - 3.0, 9.0 - k)));
        return jprim!(int)(Math.round(255.0 * (lightness - amplitude * factor)));
    }
    

    private string rgbMean(string arguments)
    {
        int last = GDInstructionOperands.operator(arguments, ",");
        int first = GDInstructionOperands.operator(jstring_substring(arguments, 0, last), ",");
        int low = GDRichText.rgb(this.text(jstring_substring(arguments, 0, first)));
        int high = GDRichText.rgb(this.text(jstring_substring(arguments, first + 1, last)));
        double ratio = this.number(jstring_substring(arguments, last + 1));
        StringBuilder color = new StringBuilder();
        for (int shift = 16; shift >= 0; shift -= 8) {
            if (shift < 16) {
                color.append(cast(wchar) ';');
            }
            int a = (jushr(low, shift)) & 255;
            int b = (jushr(high, shift)) & 255;
            color.append(Math.max(0, Math.min(255, jprim!(int)(Math.round(cast(double) (a) + ratio * cast(double) ((b - a)))))));
        }
        return jstr(color);
    }
    

    private string hslToRgb(string arguments)
    {
        int last = GDInstructionOperands.operator(arguments, ",");
        if (last <= 0) {
            throw jthrowable(new JIllegalArgumentException("Expected HSL components"));
        }
        int first = GDInstructionOperands.operator(jstring_substring(arguments, 0, last), ",");
        if (first <= 0 || GDInstructionOperands.operator(jstring_substring(arguments, 0, first), ",") >= 0) {
            throw jthrowable(new JIllegalArgumentException("Expected three HSL components"));
        }
        double hue = (this.number(jstring_substring(arguments, 0, first)) % 360.0 + 360.0) % 360.0;
        double saturation = Math.max(0, Math.min(100, this.number(jstring_substring(arguments, first + 1, last)))) / 100;
        double lightness = Math.max(0, Math.min(100, this.number(jstring_substring(arguments, last + 1)))) / 100;
        return jstr(GDInstructionOperands.channel(hue, saturation, lightness, 0)) ~ ";" ~ jstr(GDInstructionOperands.channel(hue, saturation, lightness, 8)) ~ ";" ~ jstr(GDInstructionOperands.channel(hue, saturation, lightness, 4));
    }
    

    private string cameraLayer(string arguments)
    {
        int comma = GDInstructionOperands.operator(arguments, ",");
        return this.text((comma < 0 ? arguments : jstring_substring(arguments, 0, comma)));
    }
    

    string structurePath(string raw)
    {
        string path = GDInstructionOperands.path(raw);
        StringBuilder result = new StringBuilder();
        int start = 0;
        int open = jstring_indexOf(path, cast(wchar) '[');
        while (open >= 0) {
            int end = jstring_indexOf(path, cast(wchar) ']', open);
            if (end == -1) {
                return path;
            }
            string identifier = jstring_substring(path, open + 1, end);
            string base = jstring_substring(path, 0, open);
            JObject arrayOwner = jboxAny(this.owner(base));
            if (start == 0 && this.variables.has(arrayOwner, base) && jclassName(this.variables.get(arrayOwner, base)).isArray()) {
                result.append(base).append(cast(wchar) '.').append(jdoubleToInt(this.number(identifier)));
            } else if (jstring_indexOf(identifier, cast(wchar) '.') > 0 && !jstring_startsWith(identifier, "\"")) {
                result.append(path, start, open).append(cast(wchar) '.').append(this.text(identifier));
            } else if (this.arguments.containsKey(jbox(identifier))) {
                result.append(path, start, open).append(cast(wchar) '.').append(this.arguments.get(jbox(identifier)));
            } else if (jstring_startsWith(identifier, "\"") || jstring_endsWith(identifier, ")")) {
                result.append(path, start, open).append(cast(wchar) '.').append(this.text(identifier));
            } else {
                result.append(path, start, open).append(cast(wchar) '.').append(identifier);
            }
            start = end + 1;
            open = jstring_indexOf(path, cast(wchar) '[', start);
        }
        return jstr(result.append(jstring_substring(path, start)));
    }
    

    private string objectText(string name, string field)
    {
        this.collect(name, this.other);
        if (this.other.isEmpty()) {
            return "";
        }
        GDObject owner = this.sourceLayer(this.other).gdObject;
        return (this.variables.has(owner, field) ? this.variableText(owner, field) : "");
    }
    

    private string choose(string argument)
    {
        string[] choices = jstring_split(this.text(argument), ",", -1);
        return choices[this.util.Random(cast(int) choices.length - 1)];
    }
    

    static double parseChoice(string raw)
    {
        string value = jstring_trim(raw);
        int index = (jstring_startsWith(value, "+") || jstring_startsWith(value, "-") ? 1 : 0);
        int start = index;
        while (index < jlength(value) && jstring_charAt(value, index) >= cast(wchar) '0' && jstring_charAt(value, index) <= cast(wchar) '9') {
            index++;
        }
        int digits = index - start;
        if (index < jlength(value) && jstring_charAt(value, index) == cast(wchar) '.') {
            index++;
            while (index < jlength(value) && jstring_charAt(value, index) >= cast(wchar) '0' && jstring_charAt(value, index) <= cast(wchar) '9') {
                index++;
                digits++;
            }
        }
        if (digits == 0) {
            return Double.NaN;
        }
        if (index < jlength(value) && (jstring_charAt(value, index) == cast(wchar) 'E' || jstring_charAt(value, index) == cast(wchar) 'e')) {
            int exp = index++;
            if (index < jlength(value) && (jstring_charAt(value, index) == cast(wchar) '-' || jstring_charAt(value, index) == cast(wchar) '+')) {
                index++;
            }
            int after = index;
            while (index < jlength(value) && jstring_charAt(value, index) >= cast(wchar) '0' && jstring_charAt(value, index) <= cast(wchar) '9') {
                index++;
            }
            if (index == after) {
                index = exp;
            }
        }
        return Double.parseDouble(jstring_substring(value, 0, index));
    }
    

    private string digits(long value, int size)
    {
        string text = Long.toString(value);
        return (jlength(text) < size ? jnonNull(jstr(jstring_substring("000", 0, size - jlength(text))) ~ jstr(text)) : text);
    }
    

    string text(string value)
    {
        string expression = GDInstructionOperands.term(value);
        if (jstring_isEmpty(expression) || jstring_equals(expression, "EMPTY_STRING")) {
            return "";
        }
        int plus = GDInstructionOperands.operator(expression, "+");
        if (plus > 0) {
            return jnonNull(jstr(this.text(jstring_substring(expression, 0, plus))) ~ jstr(this.text(jstring_substring(expression, plus + 1))));
        }
        if (jstring_startsWith(expression, "\"")) {
            return GDInstructionOperands.unquote(expression);
        }
        if (jstring_endsWith(expression, ".ClickedButtonId()")) {
            string objectName = GDInstructionOperands.path(jstring_substring(expression, 0, jstring_indexOf(expression, ".ClickedButtonId()")));
            return (jstringOf(this.state.titleClicks.getOrDefault(jbox(objectName), jbox(""))));
        }
        int open = jstring_indexOf(expression, cast(wchar) '(');
        if (open >= 0 && jstring_endsWith(expression, ")")) {
            string function_ = jstring_substring(expression, 0, open);
            string arg = jstring_trim(jstring_substring(expression, open + 1, jlength(expression) - 1));
            if (jstring_startsWith(function_, "DialogueTree::")) {
                string operation = GDInstructionOperands.term(jstring_substring(function_, jlength("DialogueTree::")));
                if (jstring_equals("Option", operation)) {
                    return this.state.dialogue.option(jdoubleToInt(this.number(arg)));
                }
                if (jstring_equals("OptionsCount", operation)) {
                    return Integer.toString(this.state.dialogue.optionCount());
                }
                return this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg));
            }
            if (jstring_endsWith(function_, ".PickedChoice") || jstring_endsWith(function_, ".FocusedChoice") || jstring_endsWith(function_, ".Speaker") || jstring_endsWith(function_, ".Portrait")) {
                this.collect(jstring_substring(function_, 0, jstring_indexOf(function_, cast(wchar) '.')), this.other);
                if (!this.other.isEmpty()) {
                    GDDialogueBox box = this.sourceLayer(this.other).dialogueBox;
                    if (box !is GDDialogueBox.EMPTY) {
                        if (jstring_endsWith(function_, ".PickedChoice")) {
                            return box.picked(this.state.frameIndex());
                        }
                        if (jstring_endsWith(function_, ".FocusedChoice")) {
                            return box.focusedChoice();
                        }
                        if (jstring_endsWith(function_, ".Speaker")) {
                            return box.speaker();
                        }
                        return box.portrait();
                    }
                }
            }
            if (jstring_endsWith(function_, ".SelectedItem") || jstring_endsWith(function_, ".LockedItemChoice") || jstring_endsWith(function_, ".FocusedItem")) {
                this.collect(jstring_substring(function_, 0, jstring_indexOf(function_, cast(wchar) '.')), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                GDGameLayer owner = this.sourceLayer(this.other);
                if (owner.characterSelector !is GDCharacterSelector.EMPTY) {
                    if (jstring_endsWith(function_, ".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice();
                    }
                    if (jstring_endsWith(function_, ".FocusedItem")) {
                        return owner.characterSelector.focused();
                    }
                    return owner.characterSelector.selected();
                }
                return this.variableText(owner.gdObject, "SelectedItemId");
            }
            if (jstring_endsWith(function_, ".ItemIcon") || jstring_endsWith(function_, ".EquippedItem") || jstring_endsWith(function_, ".FailureReason")) {
                this.collect(jstring_substring(function_, 0, jstring_indexOf(function_, cast(wchar) '.')), this.other);
                if (this.other.isEmpty()) {
                    return "";
                }
                GDShopDialog shop = (jcast!(GDGameLayer)(this.other.get(0))).shop;
                if (jstring_endsWith(function_, ".FailureReason")) {
                    return shop.failure();
                }
                return (jstring_endsWith(function_, ".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)));
            }
            if (jstring_equals(function_, "SettingsDialog::ChoiceValue") || jstring_equals(function_, "SettingsDialog::this.gdUtil.ChoiceValue")) {
                return this.state.dialogs.label(this.text(arg));
            }
            if (jstring_contains(function_, ".Swipe::") && jstring_endsWith(function_, "Average4Direction")) {
                return this.state.objectSwipe.average(false);
            }
            if (jstring_contains(function_, ".Swipe::") && jstring_endsWith(function_, "Average8Direction")) {
                return this.state.objectSwipe.average(true);
            }
            switch (function_) {
            case "": {
                    return this.text(arg);
            }
            case "FileSystem.DesktopPath":
            case "FileSystem::DesktopPath":
            case "FileSystem::this.gdUtil.DesktopPath": {
                    return GDDirectories.getInstance().desktopPath();
            }
            case "FileSystem.DocumentsPath":
            case "FileSystem::DocumentsPath":
            case "FileSystem::this.gdUtil.DocumentsPath": {
                    return GDDirectories.getInstance().documentsPath();
            }
            case "FileSystem.PathDelimiter":
            case "FileSystem::PathDelimiter":
            case "FileSystem::this.gdUtil.PathDelimiter": {
                    return jstr(FileSystem.PathDelimiter());
            }
            case "FileSystem.UserHomePath":
            case "FileSystem::UserHomePath":
            case "FileSystem::this.gdUtil.UserHomePath": {
                    return FileSystem.UserHomePath();
            }
            case "FileSystem.DirectoryName":
            case "FileSystem::DirectoryName":
            case "FileSystem::this.gdUtil.DirectoryName": {
                    return FileSystem.DirectoryName(this.text(arg));
            }
            case "FileSystem.ExtensionName":
            case "FileSystem::ExtensionName":
            case "FileSystem::this.gdUtil.ExtensionName": {
                    return FileSystem.ExtensionName(this.text(arg));
            }
            case "LastPressedKey": {
                    return this.state.lastPressedKey();
            }
            case "Toolbar::SelectedTool":
            case "Toolbar::this.gdUtil.SelectedTool": {
                    return this.state.selectedTool;
            }
            case "NewLine": {
                    return "\n";
            }
            case "GetArgumentAsString": {
                    return GDInstructionOperands.stringValue(this.arguments.getOrDefault(jbox(GDInstructionOperands.unquote(arg)), jbox("")));
            }
            case "VariableString": {
                    return this.variableText(this.scope_(arg), (jstring_contains(arg, "[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));
            }
            case "GlobalVariableString": {
                    string globalTextPath = (jstring_contains(arg, "][") || jstring_contains(arg, ".") ? this.structurePath(arg) : GDInstructionOperands.path(arg));
                    if (this.game.implicitStructureStrings.containsKey(jbox(globalTextPath))) {
                        return (jstringOf(this.game.implicitStructureStrings.get(jbox(globalTextPath))));
                    }
                    return this.variableText(this.game, globalTextPath);
            }
            case "Choose::RandomString":
            case "Choose::this.gdUtil.RandomString": {
                    return this.choose(arg);
            }
            case "ArrayTools::Join":
            case "ArrayTools::this.gdUtil.Join": {
                    int comma = GDInstructionOperands.operator(arg, ",");
                    string source = jstring_trim(jstring_substring(arg, 0, comma));
                    JObject values = jboxAny(this.variables.get(this.scope_(source), GDInstructionOperands.path(source)));
                    if (!((jcast!(string[])(values) !is null))) {
                        return "";
                    }
                    return JString.join(this.text(jstring_substring(arg, comma + 1)), jarrayOf!(string[])(values));
            }
            case "StrReplaceAll":
            case "StrReplaceOne": {
                    int last = GDInstructionOperands.operator(arg, ",");
                    int first = GDInstructionOperands.operator(jstring_substring(arg, 0, last), ",");
                    string whole = this.text(jstring_substring(arg, 0, first));
                    string find = this.text(jstring_substring(arg, first + 1, last));
                    string replacement = this.text(jstring_substring(arg, last + 1));
                    if (jstring_equals(function_, "StrReplaceAll")) {
                        return jstring_replace(whole, find, replacement);
                    }
                    int found = jstring_indexOf(whole, find);
                    return (found < 0 ? whole : jnonNull(jstr(jstring_substring(whole, 0, found)) ~ jstr(replacement) ~ jstr(jstring_substring(whole, found + jlength(find)))));
            }
            case "SubStr": {
                    int end = GDInstructionOperands.operator(arg, ",");
                    int split = GDInstructionOperands.operator(jstring_substring(arg, 0, end), ",");
                    string original = this.text(jstring_substring(arg, 0, split));
                    int begin = Math.min(jlength(original), Math.max(0, jdoubleToInt(this.number(jstring_substring(arg, split + 1, end)))));
                    int length = Math.max(0, jdoubleToInt(this.number(jstring_substring(arg, end + 1))));
                    return jstring_substring(original, begin, begin + Math.min(length, jlength(original) - begin));
            }
            case "VoiceRecognition::RetrieveStatus":
            case "VoiceRecognition::this.gdUtil.RetrieveStatus": {
                    return this.state.voiceRecognition.status();
            }
            case "VoiceRecognition::RetrieveError":
            case "VoiceRecognition::this.gdUtil.RetrieveError": {
                    return this.state.voiceRecognition.error();
            }
            case "VoiceRecognition::RetrievetResultText":
            case "VoiceRecognition::this.gdUtil.RetrievetResultText": {
                    return this.state.voiceRecognition.result();
            }
            case "Gamepads::this.gdUtil.GamepadType": {
                    return this.state.gamepadType(jdoubleToInt(this.number(arg)));
            }
            case "Gamepads::this.gdUtil.LastButtonString": {
                    int layoutComma = GDInstructionOperands.operator(arg, ",");
                    return this.state.lastGamepadButton(jdoubleToInt(this.number(jstring_substring(arg, 0, layoutComma))), this.text(jstring_substring(arg, layoutComma + 1)));
            }
            case "CommonUtils::this.gdUtil.ToLocaleString": {
                    return NumberFormat.getNumberInstance().format(this.number(arg));
            }
            case "TimeFormatter::ClipTime":
            case "TimeFormatter::this.gdUtil.ClipTime": {
                    {
                        long seconds = Math.max(0L, Math.round(this.number(arg)));
                        string partial = jstr(this.digits(seconds / 60L % 60L, 2)) ~ ":" ~ jstr(this.digits(seconds % 60L, 2));
                        return (seconds < 3600L ? partial : jstr(this.digits(seconds / 3600L, 2)) ~ ":" ~ jstr(partial));
                    }
            }
            case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000": {
                    long millis = Math.floorMod(jdoubleToLong((this.number(arg) * 1000.0)), 86400000L);
                    string clock = jstr(this.digits(millis / 3600000L, 2)) ~ ":" ~ jstr(this.digits(millis / 60000L % 60L, 2)) ~ ":" ~ jstr(this.digits(millis / 1000L % 60L, 2)) ~ "." ~ jstr(this.digits(millis % 1000L, 3));
                    return (millis < 3600000L ? jstring_substring(clock, 3) : clock);
            }
            case "PlayerAuthentication::this.gdUtil.Username": {
                    return "";
            }
            case "SwipeGesture::Layer":
            case "SwipeGesture::this.gdUtil.Layer": {
                    return this.state.swipe.layer;
            }
            case "LargeNumberToString":
            case "ToString": {
                    return GDInstructionOperands.stringValue(Double.valueOf(this.number(arg)));
            }
            case "PlayingCard::Color":
            case "PlayingCard::this.gdUtil.Color": {
                    return GDInstructionOperands.cardColor(this.number(arg));
            }
            case "ColorConversion::HslToRgb":
            case "ColorConversion::this.gdUtil.HslToRgb": {
                    return this.hslToRgb(arg);
            }
            case "ColorConversion::RgbMean":
            case "ColorConversion::this.gdUtil.RgbMean": {
                    return this.rgbMean(arg);
            }
            default: {
                    if (jstring_endsWith(function_, ".VariableString") && this.selected_jfield < this.selection.size()) {
                        GDObject anyType = (jcast!(GDGameLayer)(this.selection.get(this.selected_jfield))).gdObject;
                        if (jstring_equals(function_, jstr(anyType.name) ~ ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg));
                        }
                    }
                    if (jstring_endsWith(function_, ".AnimationName")) {
                        this.collect(jstring_substring(function_, 0, jlength(function_) - jlength(".AnimationName")), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        GDObject anyType = this.sourceLayer(this.other).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (jstring_endsWith(function_, ".ObjectName")) {
                        this.collect(jstring_substring(function_, 0, jlength(function_) - jlength(".ObjectName")), this.other);
                        return (this.other.isEmpty() ? "" : (jcast!(GDGameLayer)(this.other.get(0))).gdObject.name);
                    }
                    if (jstring_endsWith(function_, ".String")) {
                        this.collect(jstring_substring(function_, 0, jlength(function_) - jlength(".String")), this.other);
                        return (this.other.isEmpty() ? "" : (jcast!(GDGameLayer)(this.other.get(0))).Text());
                    }
                    if (jstring_endsWith(function_, "GDGameLayer.Text")) {
                        this.collect(jstring_substring(function_, 0, jlength(function_) - jlength("GDGameLayer.Text")), this.other);
                        return (this.other.isEmpty() ? "" : this.sourceLayer(this.other).Text());
                    }
                    if (jstring_endsWith(function_, ".VariableString")) {
                        return this.objectText(jstring_substring(function_, 0, jstring_indexOf(function_, cast(wchar) '.')), arg);
                    }
                    if (jstring_endsWith(function_, ".Animation::Name") || jstring_endsWith(function_, ".Animation::this.gdUtil.Name")) {
                        this.collect(jstring_substring(function_, 0, jstring_indexOf(function_, cast(wchar) '.')), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        GDObject animated = this.sourceLayer(this.other).gdObject;
                        return animated.getAnimationFromIndex(animated.animation);
                    }
                    if (jstring_endsWith(function_, ".AnimationName")) {
                        this.collect(jstring_substring(function_, 0, jlength(function_) - jlength(".AnimationName")), this.other);
                        if (this.other.isEmpty()) {
                            return "";
                        }
                        GDObject anyType = this.sourceLayer(this.other).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (jstring_endsWith(function_, ".ObjectName")) {
                        if (!jstring_isEmpty(this.state.clickedObject)) {
                            return this.state.clickedObject;
                        }
                        this.collect(jstring_substring(function_, 0, jlength(function_) - 11), this.other);
                        return (this.other.isEmpty() ? "" : (jcast!(GDGameLayer)(this.other.get(0))).gdObject.name);
                    }
                    if (jstring_endsWith(function_, ".Layer")) {
                        string name = jstring_substring(function_, 0, jlength(function_) - 6);
                        if ((jcast!(GDGameLayer)(this.arguments.get(jbox(name))) !is null)) {
                            return (jcast!(GDGameLayer)(this.arguments.get(jbox(name)))).gdObject.gdLayerName;
                        }
                        if (this.selected_jfield < this.selection.size() && jstring_equals(name, (jcast!(GDGameLayer)(this.selection.get(this.selected_jfield))).gdObject.name)) {
                            return (jcast!(GDGameLayer)(this.selection.get(this.selected_jfield))).gdObject.gdLayerName;
                        }
                        this.collect(name, this.other);
                        return (this.other.isEmpty() ? "" : (jcast!(GDGameLayer)(this.other.get(0))).gdObject.gdLayerName);
                    }
                    return GDInstructionOperands.stringValue(Double.valueOf(this.number(expression)));
            }
            }
        }
        if (this.state.eventNumbers.containsKey(jbox(expression))) {
            return GDInstructionOperands.stringValue(jcast!(Double)(this.state.eventNumbers.get(jbox(expression))));
        }
        if (this.arguments.containsKey(jbox(expression))) {
            return GDInstructionOperands.stringValue(this.arguments.get(jbox(expression)));
        }
        string name = GDInstructionOperands.path(expression);
        int separator = jstring_indexOf(expression, cast(wchar) '.');
        if (separator > 0 && !jstring_startsWith(expression, "this.") && !jstring_startsWith(expression, "globals.") && !jstring_startsWith(expression, "gameGlobals.")) {
            this.collect(jstring_substring(expression, 0, separator), this.other);
            if (!this.other.isEmpty()) {
                GDObject data = this.sourceLayer(this.other).gdObject;
                string property = jstring_substring(expression, separator + 1);
                int arrayStart = jstring_indexOf(property, cast(wchar) '[');
                if (arrayStart > 0 && jstring_endsWith(property, "]") && this.variables.has(data, jstring_substring(property, 0, arrayStart))) {
                    return this.variableText(data, property);
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property);
                }
            }
        }
        int bracket = jstring_indexOf(name, cast(wchar) '[');
        if (bracket > 0 && jstring_endsWith(name, "]") && this.variables.has(this.owner(name), jstring_substring(name, 0, bracket))) {
            return this.variableText(this.owner(name), name);
        }
        int close = jstring_indexOf(name, "].", bracket + 1);
        if (bracket > 0 && close > bracket) {
            int index = jdoubleToInt(this.number(jstring_substring(name, bracket + 1, close)));
            string field = jstr(jstring_substring(name, 0, bracket + 1)) ~ jstr(index) ~ jstr(jstring_substring(name, close));
            if (this.state.structureStrings.containsKey(jbox(field))) {
                return (jstringOf(this.state.structureStrings.get(jbox(field))));
            }
            string childPath = this.structurePath(field);
            JObject childOwner = jboxAny(this.scope_(expression));
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath);
            }
        }
        JObject scope_ = jboxAny(this.scope_(expression));
        if (this.variables.has(scope_, name)) {
            return this.variableText(scope_, name);
        }
        int field = jstring_indexOf(expression, cast(wchar) '.');
        if (field > 0 && Character.isJavaIdentifierStart(jstring_charAt(expression, 0))) {
            return this.objectText(jstring_substring(expression, 0, field), jstring_substring(expression, field + 1));
        }
        return expression;
    }
    

    double numericVariable(JObject scope_, string path)
    {
        if (scope_ is this.scene && this.state.sliderNumbers.containsKey(jbox(path))) {
            return (jcast!(Double)(this.state.sliderNumbers.get(jbox(path)))).doubleValue();
        }
        if (!this.variables.has(scope_, path)) {
            return 0.0;
        }
        JObject value = jboxAny(this.variables.get(scope_, path));
        if ((jcast!(Number)(value) !is null)) {
            return (jcast!(Number)(value)).doubleValue();
        }
        if ((jcast!(Boolean)(value) !is null)) {
            return cast(double) ((Boolean.TRUE.equals(value) ? 1 : 0));
        }
        string literal = jstring_trim(jstr(value));
        if (jstring_isEmpty(literal)) {
            return 0.0;
        }
        return Double.parseDouble(literal);
    }
    

    double behaviorValue(GDGameLayer layer, string function_, string argument)
    {
        string method = jstring_replace(function_, "::this.gdUtil.", "::");
        if (jstring_contains(method, ".PlayingCard::")) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), jstring_substring(method, jstring_lastIndexOf(method, "::") + 2));
        }
        if (jstring_endsWith(method, "::AimingAngle")) {
            return layer.gdObject.turret(jstring_substring(method, jstring_indexOf(method, cast(wchar) '.') + 1, jstring_indexOf(method, "::"))).angle();
        }
        if (jstring_endsWith(method, ".PathPainter::IntersectionX") || jstring_endsWith(method, ".PathPainter::IntersectionY")) {
            if (this.state.fieldPaths.containsKey(layer)) {
                GDFieldPath path = jcast!(GDFieldPath)(this.state.fieldPaths.get(layer));
                return (jstring_endsWith(method, "IntersectionX") ? path.hitX : path.hitY);
            }
            string field = "__behavior.PathPainter.MarchingSquare" ~ jstr(jstring_substring(method, jstring_indexOf(method, "::") + 2));
            if (this.variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field);
            }
        }
        throw jthrowable(new JIllegalArgumentException("Unknown behavior expression " ~ jstr(function_)));
    }
    

    private double groupCenter(string group, bool horizontal)
    {
        ArrayList layers = new ArrayList();
        this.collect(jstring_trim(group), layers);
        double min = Double.POSITIVE_INFINITY;
        double max = Double.NEGATIVE_INFINITY;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(layers)) {
            if (layer.isDestroyed()) {
                continue;
            }
            min = Math.min(min, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
            max = Math.max(max, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
        }
        return (min <= max ? (min + max) * 0.5 : 0);
    }
    

    private double betweenPositions(string coordinates, bool distance)
    {
        int third = GDInstructionOperands.operator(coordinates, ",");
        int second = GDInstructionOperands.operator(jstring_substring(coordinates, 0, third), ",");
        int first = GDInstructionOperands.operator(jstring_substring(coordinates, 0, second), ",");
        double x1 = this.number(jstring_substring(coordinates, 0, first));
        double y1 = this.number(jstring_substring(coordinates, first + 1, second));
        double x2 = this.number(jstring_substring(coordinates, second + 1, third));
        double y2 = this.number(jstring_substring(coordinates, third + 1));
        if (distance) {
            return Math.hypot(x2 - x1, y2 - y1);
        }
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1));
    }
    

    double number(string value)
    {
        string expression = GDInstructionOperands.term(value);
        if (jstring_isEmpty(expression)) {
            return 0.0;
        }
        if (jstring_equals(expression, "gameTickTimeDelayHelper.startTime") || jstring_equals(expression, "this.gameTickTimeDelayHelper.startTime")) {
            return cast(double) (this.util.globalsGameTickTimeDelayHelper.startTime);
        }
        try {
            return Double.parseDouble(expression);
        } catch (JNumberFormatException notLiteral) {
        }
        int split = GDInstructionOperands.operator(expression, "+-");
        if (split < 0) {
            split = GDInstructionOperands.operator(expression, "*/");
        }
        if (split > 0) {
            double left = this.number(jstring_substring(expression, 0, split));
            double right = this.number(jstring_substring(expression, split + 1));
            switch (jstring_charAt(expression, split)) {
            case cast(wchar) '+': {
                    return left + right;
            }
            case cast(wchar) '-': {
                    return left - right;
            }
            case cast(wchar) '*': {
                    return left * right;
            }
            default: {
                    return left / right;
            }
            }
        }
        if (jstring_startsWith(expression, "-")) {
            return -this.number(jstring_substring(expression, 1));
        }
        int open = jstring_indexOf(expression, cast(wchar) '(');
        if (open >= 0 && jstring_endsWith(expression, ")")) {
            string function_ = jstring_substring(expression, 0, open);
            string arg = jstring_substring(expression, open + 1, jlength(expression) - 1);
            if (jstring_contains(function_, ".Swipe::")) {
                return this.state.objectSwipe.measure(function_);
            }
            if (jstring_startsWith(function_, "SwipeGesture::")) {
                return this.state.swipe.value(function_, this.state.sceneTime());
            }
            switch (function_) {
            case "Gamepads::GamepadCount":
            case "Gamepads::this.gdUtil.GamepadCount": {
                    return cast(double) (this.state.gamepadCount());
            }
            case "SpriteMultitouchJoystick::StickAngle":
            case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
            case "SpriteMultitouchJoystick::StickForce":
            case "SpriteMultitouchJoystick::this.gdUtil.StickForce": {
                    {
                        int separator = GDInstructionOperands.operator(arg, ",");
                        if (separator < 0) {
                            return 0.0;
                        }
                        return this.state.touchStick(jdoubleToInt(this.number(jstring_substring(arg, 0, separator))), this.text(jstring_substring(arg, separator + 1)), jstring_endsWith(function_, "StickAngle"));
                    }
            }
            case "Gamepads::StickAngle":
            case "Gamepads::this.gdUtil.StickAngle":
            case "Gamepads::StickForce":
            case "Gamepads::this.gdUtil.StickForce": {
                    {
                        int stickComma = GDInstructionOperands.operator(arg, ",");
                        return this.state.stick(jdoubleToInt(this.number(jstring_substring(arg, 0, stickComma))), this.text(jstring_substring(arg, stickComma + 1)), jstring_endsWith(function_, "StickAngle"));
                    }
            }
            case "Gamepads::LastButtonID":
            case "Gamepads::this.gdUtil.LastButtonID": {
                    return cast(double) (this.state.lastButtonId(jdoubleToInt(this.number(arg))));
            }
            case "Gamepads::AxisValue":
            case "Gamepads::this.gdUtil.AxisValue": {
                    {
                        int lastComma = GDInstructionOperands.operator(arg, ",");
                        int firstComma = GDInstructionOperands.operator(jstring_substring(arg, 0, lastComma), ",");
                        return cast(double) (this.state.axisValue(jdoubleToInt(this.number(jstring_substring(arg, 0, firstComma))), this.text(jstring_substring(arg, firstComma + 1, lastComma)), this.text(jstring_substring(arg, lastComma + 1))));
                    }
            }
            case "SettingsDialog::NumberValue":
            case "SettingsDialog::this.gdUtil.NumberValue": {
                    return this.state.dialogs.number(this.text(arg));
            }
            case "StrFind": {
                    {
                        int separator = GDInstructionOperands.operator(arg, ",");
                        if (separator < 0) {
                            return cast(double) (-1);
                        }
                        string searched = this.text(jstring_substring(arg, 0, separator));
                        return cast(double) (jstring_indexOf(searched, this.text(jstring_substring(arg, separator + 1))));
                    }
            }
            case "StrLength": {
                    return cast(double) (jlength(this.text(arg)));
            }
            case "DistanceBetweenPositions": {
                    return this.betweenPositions(arg, true);
            }
            case "DeviceSensors::OrientationAlpha":
            case "DeviceSensors::this.gdUtil.OrientationAlpha": {
                    return this.state.orientationAlpha();
            }
            case "DeviceSensors::OrientationBeta":
            case "DeviceSensors::this.gdUtil.OrientationBeta": {
                    return this.state.orientationBeta();
            }
            case "DeviceSensors::OrientationGamma":
            case "DeviceSensors::this.gdUtil.OrientationGamma": {
                    return this.state.orientationGamma();
            }
            case "SaveState::TimeSinceLastSave":
            case "SaveState::this.gdUtil.TimeSinceLastSave": {
                    return this.state.saves.elapsed(true, this.state.sceneTime());
            }
            case "SaveState::TimeSinceLastLoad":
            case "SaveState::this.gdUtil.TimeSinceLastLoad": {
                    return this.state.saves.elapsed(false, this.state.sceneTime());
            }
            case "ToRad": {
                    return Math.toRadians(this.number(arg));
            }
            case "ToDeg": {
                    return Math.toDegrees(this.number(arg));
            }
            case "cos": {
                    return Math.cos(this.number(arg));
            }
            case "sign": {
                    return Math.signum(this.number(arg));
            }
            case "sin": {
                    return Math.sin(this.number(arg));
            }
            case "atan2": {
                    int axes = GDInstructionOperands.operator(arg, ",");
                    return Math.atan2(this.number(jstring_substring(arg, 0, axes)), this.number(jstring_substring(arg, axes + 1)));
            }
            case "AngleBetweenPositions": {
                    return this.betweenPositions(arg, false);
            }
            case "FindCenterOfObjects::CenterOfObjectsX":
            case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
            case "FindCenterOfObjects::CenterOfObjectsY":
            case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY": {
                    {
                        this.collect(GDInstructionOperands.path(arg), this.other);
                        bool horizontal = jstring_endsWith(function_, "X");
                        int min = Integer.MAX_VALUE;
                        int max = Integer.MIN_VALUE;
                        foreach (GDGameLayer item; jiterableOf!(GDGameLayer)(this.other)) {
                            if (!item.isDestroyed()) {
                                min = Math.min(min, (horizontal ? item.getXP() : item.getYP()));
                                max = Math.max(max, (horizontal ? item.getX2() : item.getY2()));
                            }
                        }
                        if (max < min) {
                            return cast(double) (((horizontal ? this.state.cameraLeft("") + this.util.SceneWindowWidth() / 2 : this.state.cameraTop("") + this.util.SceneWindowHeight() / 2)));
                        }
                        return (cast(double) (max) + cast(double) (min)) / 2.0;
                    }
            }
            case "DungeonGenerator::RoomID":
            case "DungeonGenerator::this.gdUtil.RoomID":
            case "DungeonGenerator::NeighborCount":
            case "DungeonGenerator::this.gdUtil.NeighborCount": {
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).gdObject, (jstring_endsWith(function_, "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
            }
            case "MinesweeperFunctions::NeighborCount":
            case "MinesweeperFunctions::this.gdUtil.NeighborCount": {
                    this.collect(GDInstructionOperands.path(arg), this.other);
                    return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS));
            }
            case "Count": {
                    return cast(double) (this.countInstances(GDInstructionOperands.path(arg), true));
            }
            case "":
            case "Variable":
            case "VariableNumber": {
                    if (jstring_contains(arg, "][") || jstring_contains(arg, "].") || jstring_contains(arg, ".VariableString(") || jstring_contains(arg, "[\"")) {
                        return this.numericVariable(this.scope_(arg), this.structurePath(arg));
                    }
                    return this.number(arg);
            }
            case "GlobalVariable": {
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg));
            }
            case "GetArgumentAsNumber": {
                    {
                        string argument = jstring_trim(jstr(this.arguments.getOrDefault(jbox(GDInstructionOperands.unquote(arg)), Integer.valueOf(0))));
                        return (jstring_isEmpty(argument) ? 0.0 : Double.parseDouble(argument));
                    }
            }
            case "SceneWindowWidth":
            case "CameraWidth": {
                    return cast(double) (this.util.SceneWindowWidth());
            }
            case "ScreenHeight":
            case "SceneWindowHeight":
            case "CameraHeight": {
                    return cast(double) (this.util.SceneWindowHeight());
            }
            case "MouseX":
            case "CursorX": {
                    double centerX = cast(double) (this.util.SceneWindowWidth()) / 2.0;
                    string mouseLayerX = this.cameraLayer(arg);
                    return cast(double) (this.state.projectedOrigin(mouseLayerX, true)) + centerX + (cast(double) (this.util.MouseX()) - centerX) / this.state.cameraZoom(mouseLayerX);
            }
            case "MouseY":
            case "CursorY": {
                    double centerY = cast(double) (this.util.SceneWindowHeight()) / 2.0;
                    string mouseLayerY = this.cameraLayer(arg);
                    return cast(double) (this.state.projectedOrigin(mouseLayerY, false)) + centerY + (cast(double) (this.util.MouseY()) - centerY) / this.state.cameraZoom(mouseLayerY);
            }
            case "min":
            case "max": {
                    int divider = GDInstructionOperands.operator(arg, ",");
                    double lhs = this.number(jstring_substring(arg, 0, divider));
                    double rhs = this.number(jstring_substring(arg, divider + 1));
                    return (jstring_equals("min", function_) ? Math.min(lhs, rhs) : Math.max(lhs, rhs));
            }
            case "lerp": {
                    int weight = GDInstructionOperands.operator(arg, ",");
                    int boundary = GDInstructionOperands.operator(jstring_substring(arg, 0, weight), ",");
                    double from = this.number(jstring_substring(arg, 0, boundary));
                    return from + (this.number(jstring_substring(arg, boundary + 1, weight)) - from) * this.number(jstring_substring(arg, weight + 1));
            }
            case "clamp": {
                    int last = GDInstructionOperands.operator(arg, ",");
                    int first = GDInstructionOperands.operator(jstring_substring(arg, 0, last), ",");
                    return Math.max(this.number(jstring_substring(arg, first + 1, last)), Math.min(this.number(jstring_substring(arg, last + 1)), this.number(jstring_substring(arg, 0, first))));
            }
            case "PinchGesture::CurrentCenterX":
            case "PinchGesture::this.gdUtil.CurrentCenterX": {
                    return this.state.pinchCenter(true, this.text(arg));
            }
            case "PinchGesture::CurrentCenterY":
            case "PinchGesture::this.gdUtil.CurrentCenterY": {
                    return this.state.pinchCenter(false, this.text(arg));
            }
            case "StartedTouchOrMouseCount":
            case "StartedTouchCount": {
                    return cast(double) (this.state.startedTouches());
            }
            case "StartedTouchOrMouseId":
            case "StartedTouchId": {
                    return cast(double) (this.state.startedId(jdoubleToInt(this.number(arg))));
            }
            case "TouchX":
            case "TouchY": {
                    string idExpression = arg;
                    int touchSeparator = GDInstructionOperands.operator(idExpression, ",");
                    while (touchSeparator >= 0) {
                        idExpression = jstring_substring(idExpression, 0, touchSeparator);
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",");
                    }
                    int touchId = jdoubleToInt(this.number(idExpression));
                    return cast(double) (this.state.touchCoordinate(touchId, jstring_equals("TouchX", function_)));
            }
            case "ToNumber": {
                    try {
                        return Double.parseDouble(this.text(arg));
                    } catch (JNumberFormatException invalid) {
                        return 0.0;
                    }
                goto case;
            }
            case "sqrt": {
                    return Math.sqrt(this.number(arg));
            }
            case "mod": {
                    int moduloComma = GDInstructionOperands.operator(arg, ",");
                    double divisor = this.number(jstring_substring(arg, moduloComma + 1));
                    return (divisor == 0.0 ? 0 : this.number(jstring_substring(arg, 0, moduloComma)) % divisor);
            }
            case "pow": {
                    int powerComma = GDInstructionOperands.operator(arg, ",");
                    return Math.pow(this.number(jstring_substring(arg, 0, powerComma)), this.number(jstring_substring(arg, powerComma + 1)));
            }
            case "floor": {
                    return Math.floor(this.number(arg));
            }
            case "ReadPixels::this.gdUtil.ReadPixelRed":
            case "ReadPixels::this.gdUtil.ReadPixelGreen":
            case "ReadPixels::this.gdUtil.ReadPixelBlue":
            case "ReadPixels::this.gdUtil.ReadPixelAlpha":
            case "ReadPixels::ReadPixelRed":
            case "ReadPixels::ReadPixelGreen":
            case "ReadPixels::ReadPixelBlue":
            case "ReadPixels::ReadPixelAlpha": {
                    int pixelComma = GDInstructionOperands.operator(arg, ",");
                    int px = jdoubleToInt(this.number(jstring_substring(arg, 0, pixelComma)));
                    int py = jdoubleToInt(this.number(jstring_substring(arg, pixelComma + 1)));
                    return this.state.channel(function_, px, py);
            }
            case "roundTo": {
                    int roundSeparator = GDInstructionOperands.operator(arg, ",");
                    double precision = Math.pow(10, this.number(jstring_substring(arg, roundSeparator + 1)));
                    return Math.floor(this.number(jstring_substring(arg, 0, roundSeparator)) * precision + 0.5) / precision;
            }
            case "round": {
                    return Math.floor(this.number(arg) + 0.5);
            }
            case "ceil": {
                    return Math.ceil(this.number(arg));
            }
            case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
            case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
            case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
            case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY": {
                    return this.groupCenter(arg, jstring_endsWith(function_, "X"));
            }
            case "PlayingCard::Value":
            case "PlayingCard::this.gdUtil.Value":
            case "PlayingCard::SuiteId":
            case "PlayingCard::this.gdUtil.SuiteId": {
                    return GDInstructionOperands.cardNumber(this.number(arg), jstring_replace(jstring_substring(function_, jstring_lastIndexOf(function_, "::") + 2), "this.gdUtil.", ""));
            }
            case "PlayingCard::Count":
            case "PlayingCard::this.gdUtil.Count": {
                    return cast(double) (GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS);
            }
            case "RectangleMovement::DistanceToClosestEdge":
            case "RectangleMovement::this.gdUtil.DistanceToClosestEdge": {
                    {
                        int edgeSeparator = GDInstructionOperands.operator(arg, ",");
                        if (edgeSeparator < 0) {
                            return 0.0;
                        }
                        this.rectangleObjects(jstring_trim(jstring_substring(arg, 0, edgeSeparator)));
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        GDGameLayer center = this.sourceLayer(this.other);
                        this.rectangleObjects(jstring_trim(jstring_substring(arg, edgeSeparator + 1)));
                        if (this.other.isEmpty()) {
                            return 0.0;
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other));
                    }
            }
            case "PlayingCard::MaxValue":
            case "PlayingCard::this.gdUtil.MaxValue": {
                    return cast(double) (GDInstructionOperands.RANKS_PER_SUIT - 1);
            }
            case "CurvedMovement::PathEndX":
            case "CurvedMovement::PathEndY":
            case "CurvedMovement::this.gdUtil.PathEndX":
            case "CurvedMovement::this.gdUtil.PathEndY": {
                    return this.state.curves.endpoint(this.text(arg), jstring_endsWith(function_, "X"));
            }
            case "XFromAngleAndDistance":
            case "YFromAngleAndDistance": {
                    {
                        int splitAt = GDInstructionOperands.operator(arg, ",");
                        if (splitAt < 0) {
                            throw jthrowable(new JIllegalArgumentException("Expected angle and distance"));
                        }
                        double radians = Math.toRadians(this.number(jstring_substring(arg, 0, splitAt)));
                        double distance = this.number(jstring_substring(arg, splitAt + 1));
                        return distance * ((jstring_startsWith(function_, "X") ? Math.cos(radians) : Math.sin(radians)));
                    }
            }
            case "Choose::RandomNumber":
            case "Choose::this.gdUtil.RandomNumber": {
                    return GDInstructionOperands.parseChoice(this.choose(arg));
            }
            case "RandomWithStep": {
                    int stepSeparator = GDInstructionOperands.operator(arg, ",");
                    int limitSeparator = GDInstructionOperands.operator(jstring_substring(arg, 0, stepSeparator), ",");
                    return this.util.RandomWithStep(jdoubleToInt(this.number(jstring_substring(arg, 0, limitSeparator))), jdoubleToInt(this.number(jstring_substring(arg, limitSeparator + 1, stepSeparator))), jdoubleToInt(this.number(jstring_substring(arg, stepSeparator + 1))));
            }
            case "Noise::Seed":
            case "Noise::this.gdUtil.Seed": {
                    return cast(double) (this.state.noise.seed());
            }
            case "Noise::Simplex2":
            case "Noise::this.gdUtil.Simplex2": {
                    {
                        int noiseSeparator = GDInstructionOperands.operator(arg, ",");
                        return this.state.noise2d("", this.number(jstring_substring(arg, 0, noiseSeparator)), this.number(jstring_substring(arg, noiseSeparator + 1)));
                    }
            }
            case "Noise::Noise2d":
            case "Noise::this.gdUtil.Noise2d": {
                    {
                        int noiseSecondComma = GDInstructionOperands.operator(arg, ",");
                        int noiseFirstComma = GDInstructionOperands.operator(jstring_substring(arg, 0, noiseSecondComma), ",");
                        string generator = this.text(jstring_substring(arg, 0, noiseFirstComma));
                        return this.state.noise2d(generator, this.number(jstring_substring(arg, noiseFirstComma + 1, noiseSecondComma)), this.number(jstring_substring(arg, noiseSecondComma + 1)));
                    }
            }
            case "ExtendedMath::Map":
            case "ExtendedMath::this.gdUtil.Map": {
                    {
                        double[] numbers = jnewArray!(double[])(5);
                        int end = jlength(arg);
                        for (int index = 4; index >= 0; index--) {
                            int start = GDInstructionOperands.operator(jstring_substring(arg, 0, end), ",");
                            numbers[index] = this.number(jstring_substring(arg, start + 1, end));
                            end = start;
                        }
                        if (numbers[2] == numbers[1]) {
                            return numbers[3];
                        }
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1]);
                    }
            }
            case "RandomFloat": {
                    return cast(double) (this.util.RandomFloat(this.number(arg)));
            }
            case "RandomFloatInRange": {
                    int floatComma = GDInstructionOperands.operator(arg, ",");
                    return cast(double) (this.util.RandomFloatInRange(this.number(jstring_substring(arg, 0, floatComma)), this.number(jstring_substring(arg, floatComma + 1))));
            }
            case "RandomInRange": {
                    int comma = GDInstructionOperands.operator(arg, ",");
                    return cast(double) (this.util.RandomInRange(jdoubleToInt(this.number(jstring_substring(arg, 0, comma))), jdoubleToInt(this.number(jstring_substring(arg, comma + 1)))));
            }
            case "Random": {
                    return this.util.Random(jdoubleToInt(this.number(arg)));
            }
            case "DialogueTree::OptionsCount":
            case "DialogueTree::this.gdUtil.OptionsCount": {
                    return cast(double) (this.state.dialogue.optionCount());
            }
            case "AngleDifference": {
                    int angleSeparator = GDInstructionOperands.operator(arg, ",");
                    return Math.IEEEremainder(this.number(jstring_substring(arg, 0, angleSeparator)) - this.number(jstring_substring(arg, angleSeparator + 1)), 360.0);
            }
            case "exp": {
                    return Math.exp(this.number(arg));
            }
            case "abs": {
                    return Math.abs(this.number(arg));
            }
            case "MousePointerLock::MovementX":
            case "MousePointerLock::this.gdUtil.MovementX":
            case "MousePointerLock::MovementY":
            case "MousePointerLock::this.gdUtil.MovementY": {
                    this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                    return (jstring_endsWith(function_, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy);
            }
            case "MousePointerLock::TouchSpeedFactor":
            case "MousePointerLock::this.gdUtil.TouchSpeedFactor": {
                    return this.state.relativePointer.touchSpeed;
            }
            case "MousePointerLock::TouchX":
            case "MousePointerLock::this.gdUtil.TouchX":
            case "MousePointerLock::TouchY":
            case "MousePointerLock::this.gdUtil.TouchY": {
                    return cast(double) (this.state.touchCoordinate(jdoubleToInt(this.number(arg)), jstring_endsWith(function_, "TouchX")));
            }
            case "WithThreeJS::this.gdUtil.CameraAngle": {
                    string axis = this.text(arg);
                    if (jstring_equals("X", axis)) {
                        return -Math.IEEEremainder(this.state.cameraPitch, 360);
                    }
                    if (jstring_equals("Y", axis)) {
                        return Math.IEEEremainder(this.state.cameraYaw, 360);
                    }
                    throw jthrowable(new JUnsupportedOperationException("Camera axis " ~ jstr(axis)));
            }
            case "TimerElapsedTime": {
                    return this.state.timerSeconds(this.text(arg));
            }
            case "Raycaster3D::IntersectionX":
            case "Raycaster3D::this.gdUtil.IntersectionX": {
                    return this.state.intersectionX;
            }
            case "Raycaster3D::IntersectionY":
            case "Raycaster3D::this.gdUtil.IntersectionY": {
                    return this.state.intersectionY;
            }
            case "ColorConversion::Hue":
            case "ColorConversion::this.gdUtil.Hue": {
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).hue * 360.0;
            }
            case "ColorConversion::Saturation":
            case "ColorConversion::this.gdUtil.Saturation": {
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).saturation * 100.0;
            }
            case "ColorConversion::Lightness":
            case "ColorConversion::this.gdUtil.Lightness": {
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).lightness * 100.0;
            }
            case "LinkTools::CostSum":
            case "LinkTools::this.gdUtil.CostSum": {
                    this.collect(jstring_trim(arg), this.other);
                    if (this.other.isEmpty()) {
                        return 0.0;
                    }
                    return this.numericVariable(this.sourceLayer(this.other).gdObject, GDLinkedGrid.DISTANCE);
            }
            case "FPS::FPS":
            case "FPS::PreciseFPS": {
                    return this.state.frameRate();
            }
            case "TimeDelta": {
                    return this.util.TimeDelta();
            }
            case "SoundChannelVolume":
            case "MusicChannelVolume": {
                    {
                        GDGlobals.Channel volumeChannel = jcast!(GDGlobals.Channel)(((jstring_equals("SoundChannelVolume", function_) ? this.game.soundChannels : this.game.musicChannels)).get(Integer.valueOf(jdoubleToInt(this.number(arg)))));
                        return (volumeChannel is null ? 0 : cast(double) (volumeChannel.volume_jfield) + volumeChannel.volumeFraction);
                    }
            }
            case "MusicChannelPlayingOffset": {
                    GDGlobals.Channel music = jcast!(GDGlobals.Channel)(this.game.musicChannels.get(Integer.valueOf(jdoubleToInt(this.number(arg)))));
                    return (music is null ? 0 : cast(double) (music.player.getMediaTime()) / 1000000.0);
            }
            case "TimeFromStart": {
                    return cast(double) (this.state.sceneTime()) * 0.001;
            }
            case "TimeScale": {
                    return this.state.timeScale;
            }
            case "LayerTimeScale": {
                    return (jcast!(Double)(this.state.layerTimeScale.getOrDefault(jbox(this.text(arg)), Double.valueOf(1.0)))).doubleValue();
            }
            case "Time": {
                    return cast(double) (this.util.Time(this.text(arg)));
            }
            case "CameraZoom": {
                    return this.state.cameraZoom(this.cameraLayer(arg));
            }
            case "CameraX":
            case "CameraCenterX": {
                    return cast(double) (this.state.cameraLeft(this.cameraLayer(arg))) + cast(double) (this.util.SceneWindowWidth()) / 2.0;
            }
            case "CameraY":
            case "CameraCenterY": {
                    return cast(double) (this.state.cameraTop(this.cameraLayer(arg))) + cast(double) (this.util.SceneWindowHeight()) / 2.0;
            }
            case "CameraRotation":
            case "VueRotation":
            case "CameraAngle": {
                    return (jcast!(Double)(this.state.cameraAngles.getOrDefault(jbox(this.cameraLayer(arg)), Double.valueOf(0.0)))).doubleValue();
            }
            case "CameraBorderLeft": {
                    return cast(double) (this.state.cameraLeft(this.cameraLayer(arg)));
            }
            case "CameraBorderTop": {
                    return cast(double) (this.state.cameraTop(this.cameraLayer(arg)));
            }
            case "CameraBorderRight": {
                    return cast(double) (this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth());
            }
            case "CameraBorderBottom": {
                    return cast(double) (this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight());
            }
            case "ArrayTools::IndexOf":
            case "ArrayTools::this.gdUtil.IndexOf": {
                    int splitAt = GDInstructionOperands.operator(arg, ",");
                    if (splitAt < 0) {
                        return cast(double) (-1);
                    }
                    string sourceName = GDInstructionOperands.path(jstring_trim(jstring_substring(arg, 0, splitAt)));
                    JObject items = jboxAny(this.variables.get(this.scope_(sourceName), sourceName));
                    if (!jclassName(items).isArray()) {
                        return cast(double) (-1);
                    }
                    double sought = this.number(jstring_substring(arg, splitAt + 1));
                    for (int at = 0; at < Array.getLength(items); at++) {
                        JObject item = jboxAny(Array.get(items, at));
                        if ((jcast!(Number)(item) !is null) && (jcast!(Number)(item)).doubleValue() == sought) {
                            return cast(double) (at);
                        }
                    }
                    return cast(double) (-1);
            }
            case "Inventory::Count":
            case "Inventories::ItemCount":
            case "Inventories::this.gdUtil.ItemCount":
            case "Inventories::ItemCapacity":
            case "Inventories::this.gdUtil.ItemCapacity": {
                    int separator = GDInstructionOperands.operator(arg, ",");
                    if (separator < 0) {
                        return 0.0;
                    }
                    string inventoryName = this.text(jstring_substring(arg, 0, separator));
                    string itemName = this.text(jstring_substring(arg, separator + 1));
                    if (jstring_isEmpty(itemName)) {
                        return 0.0;
                    }
                    return this.numericVariable(this.scene, "Inventories." ~ jstr(inventoryName) ~ "." ~ jstr(itemName) ~ jstr(((jstring_endsWith(function_, "ItemCapacity") ? ".Capacity" : ".Count"))));
            }
            case "SceneInstancesCount": {
                    return cast(double) (this.countInstances(GDInstructionOperands.path(arg), false));
            }
            case "PickedInstancesCount": {
                    return cast(double) (this.countInstances(GDInstructionOperands.path(arg), true));
            }
            case "VariableChildCount": {
                    return cast(double) (this.variables.count(this.scope_(arg), (jstring_contains(arg, "][") ? this.structurePath(arg) : GDInstructionOperands.path(arg))));
            }
            case "GlobalVariableChildCount": {
                    return cast(double) (this.variables.count(this.game, GDInstructionOperands.path(arg)));
            }
            default: {
                    int dot = jstring_indexOf(function_, cast(wchar) '.');
                    if (dot > 0) {
                        string name = jstring_substring(function_, 0, dot);
                        string method = jstring_substring(function_, dot + 1);
                        GDGameLayer layer;
                        if (this.selected_jfield < this.selection.size() && jstring_equals(name, (jcast!(GDGameLayer)(this.selection.get(this.selected_jfield))).gdObject.name)) {
                            layer = jcast!(GDGameLayer)(this.selection.get(this.selected_jfield));
                        } else {
                            this.collect(name, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            layer = this.sourceLayer(this.other);
                        }
                        int behaviorSeparator = jstring_indexOf(method, "::");
                        if (layer.dialogueBox !is GDDialogueBox.EMPTY) {
                            if (jstring_equals(method, "LineCount")) {
                                return cast(double) (layer.dialogueBox.lineCount());
                            }
                            if (jstring_equals(method, "CurrentLineIndex")) {
                                return cast(double) (layer.dialogueBox.lineIndex());
                            }
                        }
                        if (layer.weaponHud !is GDWeaponHud.EMPTY && jstring_equals(method, "ActiveSlot")) {
                            return layer.weaponHud.selected();
                        }
                        if (jstring_startsWith(method, "FireBullet::")) {
                            string stat = GDInstructionOperands.term(jstring_substring(method, jlength("FireBullet::")));
                            if (jstring_equals(stat, "ReloadTimeLeft")) {
                                return Math.max(0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"));
                            }
                            if (jstring_equals(stat, "ShotsPerReload") || jstring_equals(stat, "ShotsBeforeNextReload") || jstring_equals(stat, "AmmoQuantity") || jstring_equals(stat, "ReloadDuration")) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." ~ jstr(stat));
                            }
                        }
                        if (layer.upgradePicker !is GDUpgradePicker.EMPTY) {
                            if (jstring_equals(method, "RerollCount") || jstring_equals(method, "this.gdUtil.RerollCount")) {
                                return cast(double) (layer.upgradePicker.rerolls);
                            }
                            if (jstring_equals(method, "CardCount") || jstring_equals(method, "this.gdUtil.CardCount")) {
                                return cast(double) (layer.upgradePicker.count());
                            }
                        }
                        if (jstring_startsWith(method, "PlayingCard::")) {
                            return this.behaviorValue(layer, function_, arg);
                        }
                        if (behaviorSeparator > 0 && jstring_endsWith(method, "Id") && jstring_isEmpty(arg)) {
                            string behavior = jstring_substring(method, 0, behaviorSeparator + 2);
                            string property = GDInstructionOperands.term(jstring_substring(method, behaviorSeparator + 2));
                            return this.numericVariable(layer.gdObject, jnonNull(jstr(behavior) ~ jstr(property)));
                        }
                        if (jstring_equals(method, "TweenBehavior::Progress") || jstring_equals(method, "TweenBehavior::this.gdUtil.Progress")) {
                            return this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime());
                        }
                        if (jstring_equals("JoystickAngle", method) || jstring_equals("JoystickForce", method) || jstring_equals("StickAngle", method)) {
                            return this.state.joystick(layer, !jstring_equals("JoystickForce", method));
                        }
                        if (jstring_equals("StickForce", method) && (jcast!(SoftJoystickInterface)(layer.gdObject) !is null)) {
                            return this.state.joystick(layer, false);
                        }
                        if (jstring_equals(method, "PlatformerObject::MaxSpeed") || jstring_equals(method, "PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return this.state.platforms.maximumSpeed(layer);
                        }
                        if (jstring_startsWith(method, "PlatformerObject::")) {
                            string setting = jstring_replace(jstring_substring(method, behaviorSeparator + 2), "this.gdUtil.", "");
                            switch (setting) {
                            case "Gravity": {
                                    return this.state.platforms.gravity(layer);
                            }
                            case "MaxFallingSpeed": {
                                    return this.state.platforms.maxFall(layer);
                            }
                            case "JumpSustainTime": {
                                    return this.state.platforms.sustain(layer);
                            }
                            case "JumpSpeed": {
                                    return this.state.platforms.jumpSpeed(layer);
                            }
                            default: break;
                            }
                        }
                        if (jstring_startsWith(method, "PlatformerEvaluator::")) {
                            string measurement = jstring_replace(jstring_substring(method, behaviorSeparator + 2), "this.gdUtil.", "");
                            int jumpSeparator = GDInstructionOperands.operator(arg, ",");
                            if (jstring_equals(measurement, "JumpPeakY") || jstring_equals(measurement, "JumpPeakTime")) {
                                return this.state.platforms.evaluateJump(layer, measurement, 0, this.number(arg));
                            }
                            if (jumpSeparator >= 0 && (jstring_equals(measurement, "JumpY") || jstring_equals(measurement, "JumpUpTime") || jstring_equals(measurement, "JumpDownTime"))) {
                                return this.state.platforms.evaluateJump(layer, measurement, this.number(jstring_substring(arg, 0, jumpSeparator)), this.number(jstring_substring(arg, jumpSeparator + 1)));
                            }
                        }
                        if (jstring_endsWith(method, "::CurrentSpeed") || jstring_endsWith(method, "::this.gdUtil.CurrentSpeed")) {
                            return this.state.platforms.horizontalSpeed(layer);
                        }
                        if (jstring_startsWith(method, "Physics2::") || jstring_startsWith(method, "Physics2Behavior::")) {
                            string property = jstring_replace(jstring_substring(method, jstring_indexOf(method, "::") + 2), "this.gdUtil.", "");
                            if (jstring_equals(property, "TimeScale")) {
                                return this.state.physics().timeScale();
                            }
                            if (jstring_contains(property, "Joint") && !jstring_equals(property, "JointReactionForce")) {
                                return this.state.physics().jointValue(property, jdoubleToInt(this.number(arg)));
                            }
                            if (jstring_equals(property, "Mass")) {
                                return this.state.physics().mass(layer);
                            }
                            if (jstring_equals(property, "MassCenterX")) {
                                return this.state.physics().massCenter(layer, true);
                            }
                            if (jstring_equals(property, "MassCenterY")) {
                                return this.state.physics().massCenter(layer, false);
                            }
                            if (jstring_equals(property, "LinearVelocityAngle")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return Math.toDegrees(Math.atan2(this.state.physics().velocity(layer, false), this.state.physics().velocity(layer, true)));
                            }
                            if (jstring_equals(property, "LinearVelocity") || jstring_equals(property, "LinearVelocityLength")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                return Math.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false));
                            }
                            if (jstring_equals(property, "LinearVelocityX") || jstring_equals(property, "LinearVelocityY")) {
                                if (this.state.physics().ready()) {
                                    return this.state.physics().velocity(layer, jstring_endsWith(property, "X"));
                                }
                            }
                        }
                        if (jstring_endsWith(method, "::JointReactionForce") || jstring_endsWith(method, "::this.gdUtil.JointReactionForce")) {
                            return this.state.physics().reactionForce(jdoubleToInt(this.number(arg)));
                        }
                        if (jstring_startsWith(method, "RectangleMovement::")) {
                            return layer.rectanglePath.value(jstring_replace(jstring_substring(method, jstring_lastIndexOf(method, cast(wchar) ':') + 1), "this.gdUtil.", ""));
                        }
                        if (jstring_startsWith(method, "SpeedPathMovement::") && jstring_endsWith(method, "MovementAngle")) {
                            return this.state.curves.angle(layer);
                        }
                        if (jstring_startsWith(method, "SpeedPathMovement::") && jstring_endsWith(method, "Speed")) {
                            return this.state.curves.speed(layer);
                        }
                        if (jstring_equals("TopDownMovement::Angle", method) || jstring_equals("TopDownMovement::this.gdUtil.Angle", method)) {
                            return this.state.topDown.angle(layer);
                        }
                        if (jstring_equals(method, "Territory::Completion") || jstring_equals(method, "Territory::this.gdUtil.Completion")) {
                            return cast(double) (layer.field.completion());
                        }
                        if (jstring_startsWith(method, "MarchingSquaresBehavior::")) {
                            string fieldMethod = GDInstructionOperands.term(jstring_substring(method, jstring_indexOf(method, "::") + 2));
                            if (jstring_equals("CellWidth", fieldMethod)) {
                                return layer.field.cellWidth();
                            }
                            if (jstring_equals("CellHeight", fieldMethod)) {
                                return layer.field.cellHeight();
                            }
                            if (jstring_equals("ContourThreshold", fieldMethod)) {
                                return layer.field.threshold();
                            }
                            if (jstring_equals("DimensionX", fieldMethod)) {
                                return cast(double) (layer.field.columns());
                            }
                            if (jstring_equals("DimensionY", fieldMethod)) {
                                return cast(double) (layer.field.rows());
                            }
                            if (jstring_equals("AreaLeft", fieldMethod) || jstring_equals("AreaTop", fieldMethod)) {
                                return 0.0;
                            }
                            if (jstring_equals("AreaRight", fieldMethod)) {
                                return cast(double) (layer.field.width());
                            }
                            if (jstring_equals("AreaBottom", fieldMethod)) {
                                return cast(double) (layer.field.height());
                            }
                            if (jstring_equals("NormalX", fieldMethod) || jstring_equals("NormalY", fieldMethod) || jstring_equals("NormalZ", fieldMethod)) {
                                int normalSeparator = GDInstructionOperands.operator(arg, ",");
                                return layer.field.normal(this.number(jstring_substring(arg, 0, normalSeparator)), this.number(jstring_substring(arg, normalSeparator + 1)), jstring_charAt(fieldMethod, 6) - cast(wchar) 'X');
                            }
                            if (jstring_equals("FieldValue", fieldMethod)) {
                                int pointComma = GDInstructionOperands.operator(arg, ",");
                                return layer.field.valueAt(this.number(jstring_substring(arg, 0, pointComma)), this.number(jstring_substring(arg, pointComma + 1)));
                            }
                        }
                        if (jstring_contains(method, "::") && !jstring_startsWith(method, "DraggableSliderControl::") && !jstring_startsWith(method, "Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function_, arg);
                        }
                        if (jstring_equals(method, "Charges") || jstring_equals(method, "this.gdUtil.Charges")) {
                            return cast(double) (layer.abilities.charges(this.text(arg)));
                        }
                        if (jstring_equals(method, "ForceLength")) {
                            return this.state.eventForces.speed(layer);
                        }
                        if (jstring_equals(method, "ForceX") || jstring_equals(method, "ForceY")) {
                            return this.state.eventForces.component(layer, jstring_equals(method, "ForceX"), this.state.frameIndex());
                        }
                        if (jstring_equals(method, "ForceAngle")) {
                            return this.state.eventForces.angle(layer);
                        }
                        if (jstring_equals(method, "ObjectTimerElapsedTime")) {
                            return this.state.readObjectTimer(layer, this.text(arg));
                        }
                        if (jstring_equals(method, "AngleToObject")) {
                            this.collect(jstring_trim(arg), this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            GDObject center = this.sourceLayer(this.other).gdObject;
                            return Math.toDegrees(Math.atan2(center.CenterY() - layer.gdObject.CenterY(), center.CenterX() - layer.gdObject.CenterX()));
                        }
                        if (jstring_equals(method, "AngleToPosition")) {
                            int angleSeparatorForPoint = GDInstructionOperands.operator(arg, ",");
                            return Math.toDegrees(Math.atan2(this.number(jstring_substring(arg, angleSeparatorForPoint + 1)) - cast(double) (layer.gdObject.CenterY()), this.number(jstring_substring(arg, 0, angleSeparatorForPoint)) - cast(double) (layer.gdObject.CenterX())));
                        }
                        if (jstring_equals(method, "VariableChildCount")) {
                            return cast(double) (this.variables.count(layer.gdObject, GDInstructionOperands.path(arg)));
                        }
                        if (jstring_equals(method, "Sprite")) {
                            return layer.getIndexedAnimationInterface().getFrame();
                        }
                        if (jstring_equals(method, "XOffset")) {
                            return layer.textureOffsetX;
                        }
                        if (jstring_equals(method, "YOffset")) {
                            return layer.textureOffsetY;
                        }
                        if (jstring_equals(method, "ClaimedReward")) {
                            return this.numericVariable(layer.gdObject, "ClaimedAmount");
                        }
                        if (jstring_equals(method, "ActiveSlot")) {
                            return this.numericVariable(layer.gdObject, "ActiveSlotNum");
                        }
                        if (jstring_equals(method, "Variable")) {
                            return this.numericVariable(layer.gdObject, arg);
                        }
                        if (jstring_equals("Physics2::this.gdUtil.LinearVelocityX", method)) {
                            return cast(double) (layer.isMovingX());
                        }
                        if (jstring_equals("Physics2::this.gdUtil.LinearVelocityY", method)) {
                            return cast(double) (layer.isMovingY());
                        }
                        if (jstring_equals("DistanceToPosition", method)) {
                            int distanceComma = GDInstructionOperands.operator(arg, ",");
                            return Math.hypot(this.number(jstring_substring(arg, 0, distanceComma)) - cast(double) (layer.gdObject.CenterX()), this.number(jstring_substring(arg, distanceComma + 1)) - cast(double) (layer.gdObject.CenterY()));
                        }
                        if (jstring_equals("Distance", method)) {
                            this.collect(arg, this.other);
                            if (this.other.isEmpty()) {
                                return 0.0;
                            }
                            GDObject target = (jcast!(GDGameLayer)(this.other.get(0))).gdObject;
                            return Math.hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY());
                        }
                        if (jstring_equals("ChosenLevel", method)) {
                            return cast(double) (layer.selector.chosen);
                        }
                        if (jstring_equals("ItemLevel", method)) {
                            return cast(double) (layer.shop.level(this.text(arg)));
                        }
                        if (jstring_equals("Money", method)) {
                            return cast(double) (layer.shop.money(this.text(arg)));
                        }
                        if (jstring_equals("Scale::Value", method) || jstring_equals("Scale::this.gdUtil.Value", method)) {
                            return layer.gdObject.scaleX;
                        }
                        if (jstring_equals("Value", method) || jstring_equals("this.gdUtil.Value", method)) {
                            return this.state.panelControls.get(layer);
                        }
                        if (jstring_equals("DraggableSliderControl::this.gdUtil.Value", method) || jstring_equals("DraggableSliderControl::Value", method)) {
                            return (jcast!(Double)(this.state.sliderValues.getOrDefault(layer, Double.valueOf(0.0)))).doubleValue();
                        }
                        if ((jstring_equals("PointX", method) || jstring_equals("PointY", method)) && this.state.hasPhysics() && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), jstring_equals("PointX", method));
                        }
                        if (jstring_equals("PointX", method) || jstring_equals("PointY", method)) {
                            bool horizontal = jstring_equals("PointX", method);
                            string point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg));
                            if (this.state.hasOffsetOrigin(layer.gdObject, point) && !this.state.platforms.usesLayerBounds(layer)) {
                                return cast(double) (this.state.spriteWorldPoint(layer.gdObject, point, horizontal));
                            }
                            int coordinate = this.state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY));
                            float scale = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY);
                            int offset = Math.round(Math.abs(scale) * coordinate);
                            int dimension = (horizontal ? layer.gdObject.width_jfield : layer.gdObject.height_jfield);
                            return cast(double) (((horizontal ? layer.getXP() : layer.getYP())) + ((scale < 0.0f ? dimension - offset : offset)));
                        }
                        return this.expressionProperty(layer.gdObject, method);
                    }
                break;
            }
            }
            throw jthrowable(new JIllegalArgumentException("Unsupported numeric expression " ~ jstr(expression)));
        }
        if (this.arguments.containsKey(jbox(expression))) {
            return Double.parseDouble(jstr(this.arguments.get(jbox(expression))));
        }
        if (this.state.eventNumbers.containsKey(jbox(expression))) {
            return (jcast!(Double)(this.state.eventNumbers.get(jbox(expression)))).doubleValue();
        }
        int arrayStart = jstring_indexOf(expression, cast(wchar) '[');
        int arrayEnd = jstring_indexOf(expression, "].", arrayStart + 1);
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state.structureStrings.isEmpty()) {
            string arrayName = GDInstructionOperands.path(jstring_substring(expression, 0, arrayStart));
            int item = jdoubleToInt(this.number(jstring_substring(expression, arrayStart + 1, arrayEnd)));
            string key = jstr(arrayName) ~ jstr(cast(wchar) '[') ~ jstr(item) ~ jstr(jstring_substring(expression, arrayEnd));
            if (this.state.structureStrings.containsKey(jbox(key))) {
                string valueText = jstringOf(this.state.structureStrings.get(jbox(key)));
                return (jstring_isEmpty(valueText) ? 0 : Double.parseDouble(valueText));
            }
        }
        int dot = jstring_indexOf(expression, cast(wchar) '.');
        if (dot > 0 && !jstring_startsWith(expression, "this.")) {
            this.collect(jstring_substring(expression, 0, dot), this.other);
            if (!this.other.isEmpty()) {
                GDObject owner = this.sourceLayer(this.other).gdObject;
                string path = jstring_substring(expression, dot + 1);
                int bracket = jstring_indexOf(path, cast(wchar) '[');
                if (bracket > 0 && jstring_endsWith(path, "]")) {
                    string fieldName = jstring_substring(path, 0, bracket);
                    if (!this.variables.has(owner, fieldName)) {
                        return 0.0;
                    }
                    JObject array = jboxAny(this.variables.get(owner, fieldName));
                    int index = jdoubleToInt(this.number(jstring_substring(path, bracket + 1, jlength(path) - 1)));
                    if (!jclassName(array).isArray() || index < 0 || index >= Array.getLength(array)) {
                        return 0.0;
                    }
                    return Double.parseDouble(jstr(Array.get(array, index)));
                }
                return this.numericVariable(owner, path);
            }
        }
        int bracketStart = jstring_indexOf(expression, cast(wchar) '[');
        if (bracketStart > 0 && jstring_endsWith(expression, "]")) {
            string container = jstring_substring(expression, 0, bracketStart);
            JObject parent = jboxAny(this.scope_(container));
            string field = GDInstructionOperands.path(container);
            if (!this.variables.has(parent, field)) {
                return 0.0;
            }
            JObject values = jboxAny(this.variables.get(parent, field));
            if (!jclassName(values).isArray() && jstring_contains(jstring_substring(expression, bracketStart), ".")) {
                return this.numericVariable(parent, this.structurePath(expression));
            }
            int nested = jstring_indexOf(expression, "][", bracketStart + 1);
            if (nested > 0 && (jcast!(string[][])(values) !is null)) {
                int row = jdoubleToInt(this.number(jstring_substring(expression, bracketStart + 1, nested)));
                int col = jdoubleToInt(this.number(jstring_substring(expression, nested + 2, jlength(expression) - 1)));
                string[][] rows = jarrayOf!(string[][])(values);
                if (row < 0 || row >= cast(int) rows.length || col < 0 || col >= cast(int) rows[row].length) {
                    return 0.0;
                }
                return Double.parseDouble(rows[row][col]);
            }
            int index = jdoubleToInt(this.number(jstring_substring(expression, bracketStart + 1, jlength(expression) - 1)));
            if (!jclassName(values).isArray() || index < 0 || index >= Array.getLength(values)) {
                return 0.0;
            }
            JObject entry = jboxAny(Array.get(values, index));
            if (entry is null) {
                return 0.0;
            }
            if ((jcast!(Number)(entry) !is null)) {
                return (jcast!(Number)(entry)).doubleValue();
            }
            return Double.parseDouble(jstr(entry));
        }
        return this.numericVariable(this.scope_(expression), GDInstructionOperands.path(expression));
    }

    static final class PositionFilter : JObjectBase
    {
        string target; alias target_jfield = target;
        bool horizontal; alias horizontal_jfield = horizontal;
        string op; alias op_jfield = op;
        string threshold; alias threshold_jfield = threshold;
        bool inverted; alias inverted_jfield = inverted;
        

        this(string target, bool horizontal, string op, string threshold, bool inverted)
        {
            this.target_jfield = target;
            this.horizontal = horizontal;
            this.op = op;
            this.threshold_jfield = threshold;
            this.inverted = inverted;
        }
    }
}


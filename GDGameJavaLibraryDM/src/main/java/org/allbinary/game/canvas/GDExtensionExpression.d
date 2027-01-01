// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDExtensionExpression;

import jall;
static import java_lang_reflect_Array;
static import java_util_ArrayList;
static import java_util_Arrays;
static import java_util_HashMap;
static import java_util_Map;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_GDPrimitiveDrawing;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDGlobals;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDExtensionObjectList;
static import org_allbinary_game_canvas_GDInstructionVariables;
static import org_allbinary_game_canvas_GDInstructionOperands;
static import org_allbinary_game_canvas_GDShadowClones;

//Event-based extension wrapper with a fresh parameter and object scope on every invocation.
class GDExtensionExpression : org_allbinary_game_layout_GDNode.GDNode
{
    alias Array = java_lang_reflect_Array.Array;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Arrays = java_util_Arrays.Arrays;
    alias HashMap = java_util_HashMap.HashMap;
    alias Map = java_util_Map.Map;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias GDPrimitiveDrawing = org_allbinary_game_layer_GDPrimitiveDrawing.GDPrimitiveDrawing;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDGlobals = org_allbinary_game_canvas_GDGlobals.GDGlobals;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    alias GDInstructionVariables = org_allbinary_game_canvas_GDInstructionVariables.GDInstructionVariables;
    alias GDInstructionOperands = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands;
    alias GDShadowClones = org_allbinary_game_canvas_GDShadowClones.GDShadowClones;
    private GDGlobals game; alias game_jfield = game;
    private JObject registry; alias registry_jfield = registry;
    private string[] names; alias names_jfield = names;
    private JObject result; alias result_jfield = result;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDExtensionExpression()
{
    this.result = jboxAny(Integer.valueOf(0));
}
    static if (__traits(hasMember, org_allbinary_game_layout_GDNode.GDNode, "processExtensionParams") && __traits(getOverloads, org_allbinary_game_layout_GDNode.GDNode, "processExtensionParams").length > 0) alias processExtensionParams = org_allbinary_game_layout_GDNode.GDNode.processExtensionParams;
    static if (__traits(hasMember, org_allbinary_game_layout_GDNode.GDNode, "getReturnValue") && __traits(getOverloads, org_allbinary_game_layout_GDNode.GDNode, "getReturnValue").length > 0) alias getReturnValue = org_allbinary_game_layout_GDNode.GDNode.getReturnValue;
    

    this(int id, GDGlobals game, JObject registry, string[] names)
    {
        super(id);
        this.jfields_GDExtensionExpression();
        this.game = game;
        this.names = names;
        this.registry = registry;
    }
    

    override bool processExtensionParams(JObject[] objects, int[] ints, long[] longs, float[] floats)
    {
        GDExtensionExpression.Frame frame = new GDExtensionExpression.Frame(GDSceneGlobals.current(), this.game, this.registry);
        if (objects !is null && cast(int) objects.length > 0 && (jcast!(HashMap)(objects[0]) !is null)) {
            foreach (Map.Entry entry; jiterableOf!(Map.Entry)((jcast!(HashMap)(objects[0])).entrySet())) {
                if ((jcast!(GDGameLayer)(entry.getValue()) !is null)) {
                    frame.bind(jstr(entry.getKey()), entry.getValue());
                }
            }
        }
        for (int i = 1; i < cast(int) this.names.length; i++) {
            if (objects !is null && i < cast(int) objects.length && objects[i] !is null) {
                frame.bind(this.names[i], objects[i]);
            } else if (ints !is null && i < cast(int) ints.length) {
                frame.bind(this.names[i], Integer.valueOf(ints[i]));
            }
        }
        try { try {
            if (objects !is null && cast(int) objects.length > 0 && (jcast!(string[][])(objects[0]) !is null)) {
                foreach (string[] entry; jarrayOf!(string[][])(objects[0])) {
                    frame.defaultValue(entry[0], entry[1], entry[2]);
                }
            }
            this.evaluate(frame);
            this.result = (frame.hasReturn ? frame.returned : (Double.valueOf(frame.result)));
            return true;
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException problem) {
            throw jthrowable(new JIllegalStateException(problem));
        }
        return false;
    }
    

    void applyTo(GDInstruction caller, GDGameLayer layer, string[][] defaults)
    {
        JObject[] args = jnewArray!(JObject[])(cast(int) this.names.length);
        args[0] = jboxAny(defaults);
        args[1] = layer;
        args[2] = jbox(caller.p(1));
        for (int i = 3; i < cast(int) args.length; i++) {
            string argument = caller.p(i - 1);
            if (this.numericParameter(i)) {
                args[i] = Double.valueOf(caller.n(i - 1));
            } else {
                args[i] = jbox(argument);
            }
        }
        this.processExtensionParams(args, jnewArray!(int[])(cast(int) args.length), jnewArray!(long[])(cast(int) args.length), jnewArray!(float[])(cast(int) args.length));
    }
    

    bool processBehavior(GDSceneGlobals scene, string[] params, string[] types, int index, GDGameLayer[] picks, GDExtensionObjectList[] factories...)
    {
        GDExtensionExpression.Frame frame = new GDExtensionExpression.Frame(scene, this.game, this.registry);
        ArrayList layers = new ArrayList();
        frame.context = picks;
        frame.collect(params[0], layers);
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (index >= 0 && i != index) {
                continue;
            }
            if (cast(int) picks.length > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) {
                continue;
            }
            JObject[] args = jnewArray!(JObject[])(cast(int) this.names.length);
            args[1] = layer;
            for (int p = 1; p < cast(int) types.length && p < cast(int) params.length; p++) {
                if ((jstring_equals("objectListOrEmptyIfJustDeclared", types[p]) || jstring_equals("objectList", types[p])) && cast(int) factories.length > 0) {
                    args[p + 1] = factories[0];
                } else if (jstring_equals("expression", types[p])) {
                    args[p + 1] = Double.valueOf(frame.number(params[p]));
                } else {
                    args[p + 1] = jbox(frame.text(params[p]));
                }
            }
            if (cast(int) args.length == cast(int) types.length + 2 && jstring_equals("Value", this.names[cast(int) this.names.length - 1]) && cast(int) params.length > cast(int) types.length) {
                int valueIndex = (jstring_equals("=", params[cast(int) types.length - 1]) ? cast(int) types.length : cast(int) types.length + 1);
                if (valueIndex < cast(int) params.length) {
                    args[cast(int) args.length - 1] = Double.valueOf(frame.number(params[valueIndex]));
                }
            }
            this.processExtensionParams(args, jnewArray!(int[])(cast(int) args.length), jnewArray!(long[])(cast(int) args.length), jnewArray!(float[])(cast(int) args.length));
        }
        return true;
    }
    

    static bool contains(GDGameLayer[] picks, GDGameLayer layer)
    {
        foreach (GDGameLayer picked; picks) {
            if (picked is layer) {
                return true;
            }
        }
        return false;
    }
    

    static bool hasSelection(GDGameLayer[] picks, ArrayList layers)
    {
        foreach (GDGameLayer picked; picks) {
            if (layers.contains(picked)) {
                return true;
            }
        }
        return false;
    }
    

    void initializeBehavior(BasicArrayList layers, string behavior, string[][] defaults)
    {
        GDInstructionVariables variables = GDSceneGlobals.current().instructions.variables;
        string initialized = "__behavior." ~ jstr(behavior) ~ ".__initialized";
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (variables.has(layer.gdObject, initialized)) {
                continue;
            }
            JObject[] parameters = jobjects(jboxAny(defaults), layer, behavior);
            this.processExtensionParams(parameters, new int[](3), new long[](3), jnewArray!(float[])(3));
            variables.set(layer.gdObject, initialized, Boolean.valueOf(true));
        }
    }
    

    void stepBehavior(BasicArrayList layers, string behavior, string[][] defaults)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (!GDSceneGlobals.current().instructions.enabled(layer, behavior)) {
                continue;
            }
            JObject[] parameters = jobjects(jboxAny(defaults), layer, behavior);
            this.processExtensionParams(parameters, new int[](3), new long[](3), jnewArray!(float[])(3));
        }
    }
    

    string operatorGetter()
    {
        return "";
    }
    

    bool numericParameter(int position)
    {
        return false;
    }
    

    void evaluate(GDExtensionExpression.Frame frame)
    {
        throw jthrowable(new JUnsupportedOperationException("Missing expression body"));
    }
    

    override JObject getReturnValue()
    {
        return jboxAny(this.result);
    }

    static final class Frame : org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands
    {
        private HashMap groups; alias groups_jfield = groups;
        private HashMap factories; alias factories_jfield = factories;
        private int iterationCount; alias iterationCount_jfield = iterationCount;
        private double result = 0; alias result_jfield = result;
        private JObject returned; alias returned_jfield = returned;
        private bool hasReturn; alias hasReturn_jfield = hasReturn;
        private bool receiverDeleted; alias receiverDeleted_jfield = receiverDeleted;
        private JObject registry; alias registry_jfield = registry;
        string extension = ""; alias extension_jfield = extension;
        string behaviorType = ""; alias behaviorType_jfield = behaviorType;
        private int opacity = 255; alias opacity_jfield = opacity;
        private int outlineOpacity = 255; alias outlineOpacity_jfield = outlineOpacity;
        private int outlineWidth; alias outlineWidth_jfield = outlineWidth;
        private string fillColor = "255;255;255"; alias fillColor_jfield = fillColor;
        private string outlineColor = "0;0;0"; alias outlineColor_jfield = outlineColor;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Frame()
    {
        this.groups = new HashMap();
        this.factories = new HashMap();
        this.returned = jboxAny(Integer.valueOf(0));
    }
        static if (__traits(hasMember, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "collect") && __traits(getOverloads, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "collect").length > 0) alias collect = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands.collect;
        static if (__traits(hasMember, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "countInstances") && __traits(getOverloads, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "countInstances").length > 0) alias countInstances = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands.countInstances;
        static if (__traits(hasMember, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "text") && __traits(getOverloads, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "text").length > 0) alias text = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands.text;
        static if (__traits(hasMember, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "number") && __traits(getOverloads, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "number").length > 0) alias number = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands.number;
        

        bool canContinue()
        {
            if (++this.iterationCount > 1000000) {
                throw jthrowable(new JIllegalStateException("Extension loop did not finish"));
            }
            return true;
        }
        

        int repetitions(string expression)
        {
            return Math.max(0, jdoubleToInt(this.number(expression)));
        }
        

        private string indexedPath(string path)
        {
            int start = jstring_indexOf(path, cast(wchar) '[');
            if (start < 0) {
                return path;
            }
            StringBuilder result = new StringBuilder(jstring_substring(path, 0, start));
            while (start >= 0) {
                int end = jstring_indexOf(path, cast(wchar) ']', start + 1);
                if (end < 0) {
                    throw jthrowable(new JIllegalArgumentException(path));
                }
                string key = jstring_substring(path, start + 1, end);
                if (jstring_contains(key, "GetArgumentAsString(")) {
                    result.append(cast(wchar) '.').append(this.text(key));
                } else if ((jcast!(JString)(this.arguments.get(jbox(key))) !is null)) {
                    result.append(cast(wchar) '.').append(this.arguments.get(jbox(key)));
                } else {
                    result.append(cast(wchar) '.').append(jdoubleToInt(this.number(key)));
                }
                start = jstring_indexOf(path, cast(wchar) '[', end + 1);
                result.append(path, end + 1, (start < 0 ? jlength(path) : start));
            }
            return jstr(result);
        }
        

        this(GDSceneGlobals scene, GDGlobals game, JObject registry)
        {
            super(scene, game);
            this.jfields_Frame();
            this.registry = registry;
        }
        

        void bind(string name, JObject value)
        {
            ArrayList layers = new ArrayList();
            if ((jcast!(GDExtensionObjectList)(value) !is null)) {
                GDExtensionObjectList factory = jcast!(GDExtensionObjectList)(value);
                this.factories.put(jbox(name), factory);
                this.bind(name, factory.instances);
                return;
            }
            if ((jcast!(BasicArrayList)(value) !is null)) {
                BasicArrayList group = jcast!(BasicArrayList)(value);
                for (int i = 0; i < group.size(); i++) {
                    layers.add(jcast!(GDGameLayer)(group.get(i)));
                }
            } else if ((jcast!(GDGameLayer[])(value) !is null)) {
                foreach (GDGameLayer layer; jarrayOf!(GDGameLayer[])(value)) {
                    if (layer !is null) {
                        layers.add(layer);
                    }
                }
            } else if ((jcast!(GDGameLayer)(value) !is null)) {
                layers.add(jcast!(GDGameLayer)(value));
            } else {
                this.arguments.put(jbox(name), value);
                return;
            }
            this.groups.put(jbox(name), layers);
            if (!layers.isEmpty()) {
                this.select(name, jcast!(GDGameLayer)(layers.get(0)));
            }
        }
        

        ArrayList layers(string name)
        {
            if (!this.groups.containsKey(jbox(name))) {
                throw jthrowable(new JIllegalArgumentException("No object argument " ~ jstr(name)));
            }
            return (jcast!(ArrayList)(this.groups.get(jbox(name))));
        }
        

        ArrayList snapshot(string name)
        {
            return new ArrayList(this.layers(name));
        }
        

        void select(string name, GDGameLayer layer)
        {
            this.arguments.put(jbox(name), layer);
        }
        

        override void collect(string name, ArrayList list)
        {
            if (this.groups.containsKey(jbox(name))) {
                list.clear();
                if ((jcast!(GDGameLayer)(this.arguments.get(jbox(name))) !is null)) {
                    list.add(jcast!(GDGameLayer)(this.arguments.get(jbox(name))));
                }
            } else {
                super.collect(name, list);
            }
        }
        

        override int countInstances(string name, bool picked)
        {
            if (this.groups.containsKey(jbox(name))) {
                return (jcast!(ArrayList)(this.groups.get(jbox(name)))).size();
            }
            return super.countInstances(name, picked);
        }
        

        ArrayList childKeys(string source)
        {
            ArrayList keys = new ArrayList();
            JObject container = jboxAny(this.variables.get(this.scene, source));
            if ((jcast!(Map)(container) !is null)) {
                foreach (JObject key; jiterableOf!(JObject)((jcast!(Map)(container)).keySet())) {
                    keys.add(jbox(jstr(key)));
                }
            } else if (jclassName(container).isArray()) {
                for (int i = 0; i < Array.getLength(container); i++) {
                    keys.add(jbox(Integer.toString(i)));
                }
            }
            return keys;
        }
        

        void bindChild(string source, string key, string keyName, string valueName)
        {
            JObject container = jboxAny(this.variables.get(this.scene, source));
            JObject child = jboxAny(((jcast!(Map)(container) !is null) ? (jcast!(Map)(container)).get(jbox(key)) : Array.get(container, Integer.parseInt(key))));
            if (!jstring_isEmpty(keyName)) {
                this.arguments.put(jbox(keyName), jbox(key));
            }
            if (!jstring_isEmpty(valueName)) {
                this.arguments.put(jbox(valueName), child);
            }
        }
        

        void animateClones()
        {
            GDGameLayer source = this.target("Object");
            if (source.isDestroyed()) {
                return;
            }
            GDShadowClones shadows = jcast!(GDShadowClones)(this.state.shadows.get(source));
            if (shadows is null) {
                shadows = new GDShadowClones(source);
                this.state.shadows.put(source, shadows);
            }
            shadows.animate(this.state, jcast!(GDExtensionObjectList)(this.factories.get(jbox("Clone"))), jdoubleToInt(this.number("ClonesCount")), jdoubleToInt(this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), Boolean.TRUE.equals(this.behaviorField("MatchScaleX")), Boolean.TRUE.equals(this.behaviorField("MatchScaleY")), Boolean.TRUE.equals(this.behaviorField("MatchAngle")), Boolean.TRUE.equals(this.behaviorField("MatchAnimation")), Boolean.TRUE.equals(this.behaviorField("MatchAnimationFrame")), Boolean.TRUE.equals(this.behaviorField("MatchHorizontalFlip")), Boolean.TRUE.equals(this.behaviorField("MatchVerticalFlip")));
        }
        

        void snapPointyGrid()
        {
            double width = this.number("CellWidth");
            double height = this.number("CellHeight");
            if (width <= 0.0 || height <= 0.0) {
                return;
            }
            double offsetX = this.number("OffsetX");
            double offsetY = this.number("OffsetY");
            foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.layers("Object"))) {
                double z = (cast(double) (layer.gdObject.Y()) - offsetY) * 4.0 / (3.0 * height);
                double x = (cast(double) (layer.gdObject.X()) - offsetX) / width - 0.5 * z;
                double y = -x - z;
                double column = Math.floor(x + 0.5);
                double row = Math.floor(z + 0.5);
                double diagonal = Math.floor(y + 0.5);
                double dx = Math.abs(column - x);
                double dy = Math.abs(diagonal - y);
                double dz = Math.abs(row - z);
                if (dx > dy && dx > dz) {
                    column = -diagonal - row;
                } else if (dy <= dz) {
                    row = -column - diagonal;
                }
                int px = jprim!(int)(Math.round((column + row * 0.5) * width + offsetX));
                int py = jprim!(int)(Math.round(row * 0.75 * height + offsetY));
                layer.setPosition(px, py, layer.getZP());
                layer.updateGDObject(0);
            }
        }
        

        void setNoiseFrequency()
        {
            string name = jstr(this.extension) ~ "/" ~ jstr(this.arguments.get(jbox("Name")));
            this.state.noiseFrequencies.put(jbox(name), Double.valueOf(Double.parseDouble(jstr(this.arguments.get(jbox("Frequency"))))));
        }
        

        void readNoiseFrequency()
        {
            string name = jstr(this.extension) ~ "/" ~ jstr(this.arguments.get(jbox("Name")));
            this.result = (jcast!(Double)(this.state.noiseFrequencies.getOrDefault(jbox(name), Double.valueOf(0.0)))).doubleValue();
        }
        

        void assign(string path, string op, string source)
        {
            this.assign(this.scene, this.indexedPath(path), op, source);
        }
        

        private void assign(JObject owner, string path, string op, string source)
        {
            double right = this.number(source);
            if (jstring_equals("=", op)) {
                this.variables.set(owner, path, Double.valueOf(right));
                return;
            }
            double left = (this.variables.has(owner, path) ? (jcast!(Number)(this.variables.get(owner, path))).doubleValue() : 0);
            switch (op) {
            case "+": {
                    this.variables.set(owner, path, Double.valueOf(left + right));
                    break;
            }
            case "-": {
                    this.variables.set(owner, path, Double.valueOf(left - right));
                    break;
            }
            case "*": {
                    this.variables.set(owner, path, Double.valueOf(left * right));
                    break;
            }
            case "/": {
                    this.variables.set(owner, path, Double.valueOf(left / right));
                    break;
            }
            default: {
                    throw jthrowable(new JIllegalArgumentException("Assignment " ~ jstr(op)));
            }
            }
        }
        

        bool firstStep(string event)
        {
            GDGameLayer layer = this.target("Object");
            string key = this.propertyPath(jstr(this.arguments.get(jbox("Behavior"))), "firstStep" ~ jstr(event));
            if (this.variables.has(layer.gdObject, key)) {
                return false;
            }
            this.variables.set(layer.gdObject, key, Boolean.TRUE);
            return true;
        }
        

        private double timerSeconds(string[] params)
        {
            return this.state.objectSeconds(this.target(params[0]), this.text(params[1]));
        }
        

        private JObject dispatch(string type, string[] parameters)
        {
            GDNode function_ = this.game.extensionNode(jstr(jstring_replace(type, "::", "__")) ~ "GDNode", this.registry);
            bool callerSlot = (jcast!(GDExtensionExpression)(function_) !is null) && jstring_indexOf(type, "::") == jstring_lastIndexOf(type, "::") && cast(int) parameters.length > cast(int) (jcast!(GDExtensionExpression)(function_)).names.length && (jcast!(GDGameLayer)(this.arguments.get(jbox(parameters[0]))) !is null);
            int start = (cast(int) parameters.length > 0 && (jstring_isEmpty(parameters[0]) || callerSlot) ? 1 : 0);
            JObject[] args = jnewArray!(JObject[])(cast(int) parameters.length + 1);
            for (int i = start; i < cast(int) parameters.length; i++) {
                string token = parameters[i];
                int dot = jstring_indexOf(token, cast(wchar) '.');
                if (this.factories.containsKey(jbox(token))) {
                    args[i - start + 1] = jcast!(GDExtensionObjectList)(this.factories.get(jbox(token)));
                } else if (dot > 0 && (jcast!(Map)(this.arguments.get(jbox(jstring_substring(token, 0, dot)))) !is null)) {
                    args[i - start + 1] = this.variables.get(this.arguments.get(jbox(jstring_substring(token, 0, dot))), jstring_substring(token, dot + 1));
                } else if (this.arguments.containsKey(jbox(token))) {
                    args[i - start + 1] = this.arguments.get(jbox(token));
                } else if ((jcast!(GDExtensionExpression)(function_) !is null) && (jcast!(GDExtensionExpression)(function_)).numericParameter(i - start + 1) && !jstring_isEmpty(token)) {
                    args[i - start + 1] = Double.valueOf(this.number(token));
                } else if (jstring_contains(token, "::")) {
                    args[i - start + 1] = this.property(jstring_replace(token, "::this.gdUtil.", "::"));
                } else {
                    args[i - start + 1] = jbox(this.text(token));
                }
            }
            if ((jcast!(GDExtensionExpression)(function_) !is null)) {
                GDExtensionExpression action = jcast!(GDExtensionExpression)(function_);
                string getterName = action.operatorGetter();
                if (!jstring_isEmpty(getterName) && cast(int) args.length > 2 && cast(int) parameters.length >= start + 2) {
                    string operator = parameters[start];
                    double operand = this.number(parameters[start + 1]);
                    int target = cast(int) action.names.length - 1;
                    System.arraycopy(args, 3, args, 1, target - 1);
                    double value = operand;
                    if (!jstring_equals("=", operator)) {
                        GDNode getter = this.game.extensionNode(getterName, this.registry);
                        getter.processExtensionParams(args, jnewArray!(int[])(cast(int) args.length), jnewArray!(long[])(cast(int) args.length), jnewArray!(float[])(cast(int) args.length));
                        double previous = (jcast!(Number)(getter.getReturnValue())).doubleValue();
                        switch (operator) {
                        case "+": {
                                value = previous + operand;
                                break;
                        }
                        case "-": {
                                value = previous - operand;
                                break;
                        }
                        case "*": {
                                value = previous * operand;
                                break;
                        }
                        case "/": {
                                value = previous / operand;
                                break;
                        }
                        default: {
                                throw jthrowable(new JIllegalArgumentException("Unsupported operator " ~ jstr(operator)));
                        }
                        }
                    }
                    args[target] = Double.valueOf(value);
                }
            }
            function_.processExtensionParams(args, jnewArray!(int[])(cast(int) args.length), jnewArray!(long[])(cast(int) args.length), jnewArray!(float[])(cast(int) args.length));
            return jbox(function_.getReturnValue());
        }
        

        bool condition(string type, bool inverted, string[] parameters)
        {
            if (this.receiverDeleted) {
                return false;
            }
            if (jstring_startsWith(type, "PlayingCard::PlayingCard::Check")) {
                return inverted != this.checkCard(this.target(parameters[0]), type, jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1]))), parameters[2]);
            }
            if (jstring_equals("GlobalVolume", type)) {
                return inverted != GDInstructionOperands.compare(this.game.masterVolume(), parameters[1], this.number(parameters[2]));
            }
            if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type) || jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type)) {
                return inverted != this.state.justSwitched(this.target(parameters[0]), jstring_endsWith(type, "BeenChecked"));
            }
            if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type)) {
                GDGameLayer button = this.target(parameters[0]);
                return inverted != (button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()));
            }
            if (jstring_equals("ObjectTimer", type)) {
                return inverted != (this.timerSeconds(parameters) > this.number(parameters[2]));
            }
            if (jstring_equals("CompareObjectTimer", type)) {
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters[2], this.number(parameters[3]));
            }
            switch (type) {
            case "VarGlobal": {
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters[0])), parameters[1], this.number(parameters[2]));
            }
            case "NumberVariable":
            case "BuiltinCommonInstructions::CompareNumbers": {
                    return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
            }
            case "BehaviorActivated": {
                    return inverted != this.state.enabled(this.target(parameters[0]), jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1]))));
            }
            case "Speed":
            case "Vitesse": {
                    return inverted != GDInstructionOperands.compare(this.state.eventForces.speed(this.target(parameters[0])), parameters[1], this.number(parameters[2]));
            }
            case "MouseButtonPressed": {
                    return inverted != this.state.pointerDown();
            }
            case "IsCursorOnObject": {
                    return inverted != this.state.hovered(this.target(parameters[0]), this.util.MouseX(), this.util.MouseY());
            }
            case "CompareObjectText":
            case "TextObject::String": {
                    return inverted != GDInstructionOperands.compare(jstring_compareTo(this.target(parameters[0]).Text(), this.text(parameters[2])), parameters[1], 0);
            }
            case "VarObjet": {
                    GDGameLayer layer = this.target(parameters[0]);
                    string path = this.indexedPath(parameters[1]);
                    JObject current = jboxAny((this.variables.has(layer.gdObject, path) ? this.variables.get(layer.gdObject, path) : Integer.valueOf(0)));
                    string numericText = jstring_trim(jstr(current));
                    double number = (jstring_isEmpty(numericText) ? 0 : Double.parseDouble(numericText));
                    return inverted != GDInstructionOperands.compare(number, parameters[2], this.number(parameters[3]));
            }
            case "VariableChildExists2": {
                    if (this.arguments.containsKey(jbox(parameters[0]))) {
                        return inverted != this.variables.has(this.arguments.get(jbox(parameters[0])), this.text(parameters[1]));
                    }
                    break;
            }
            case "BooleanVariable": {
                    if (jstring_contains(parameters[0], "[")) {
                        return inverted != (Boolean.TRUE.equals(this.variables.get(this.scene, this.indexedPath(parameters[0]))) == this.truth(parameters[1]));
                    }
                    if (this.arguments.containsKey(jbox(parameters[0]))) {
                        return inverted != (this.truth(jstr(this.arguments.get(jbox(parameters[0])))) == this.truth(parameters[1]));
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        return inverted != (Boolean.TRUE.equals(this.behaviorField(parameters[0])) == this.truth(parameters[1]));
                    }
                    break;
            }
            case "StringVariable": {
                    if (this.arguments.containsKey(jbox(parameters[0])) || this.hasBehaviorField(parameters[0])) {
                        JObject source = jboxAny((this.arguments.containsKey(jbox(parameters[0])) ? this.arguments.get(jbox(parameters[0])) : this.behaviorField(parameters[0])));
                        return inverted != GDInstructionOperands.compare(jstring_compareTo(jstr(source), this.text(parameters[2])), parameters[1], 0);
                    }
                    break;
            }
            case "CompareArgumentAsString": {
                    string argument = jstr(this.arguments.getOrDefault(jbox(this.text(parameters[0])), jbox("")));
                    return inverted != GDInstructionOperands.compare(jstring_compareTo(argument, this.text(parameters[2])), parameters[1], 0);
            }
            case "TiledSpriteObject::Opacity": {
                    return inverted != GDInstructionOperands.compare(this.target(parameters[0]).gdObject.opacity, parameters[1], this.number(parameters[2]));
            }
            case "SceneVariableAsBoolean": {
                    return inverted != (Boolean.TRUE.equals(this.variables.get(this.scene, parameters[0])) == this.truth(parameters[1]));
            }
            case "DepartScene": {
                    return inverted != this.state.sceneStarted;
            }
            case "KeyFromTextPressed": {
                    return inverted != this.state.held(this.text(parameters[1]));
            }
            case "KeyFromTextReleased": {
                    return inverted != this.state.justReleased(this.text(parameters[1]));
            }
            case "CollisionNP": {
                    return inverted != this.collides(parameters[0], parameters[1]);
            }
            case "FlippableCapability::FlippableBehavior::FlippedY":
            case "FlippedY": {
                    return inverted != (this.target(parameters[0]).gdObject.scaleY < 0);
            }
            case "FlippableCapability::FlippableBehavior::FlippedX":
            case "FlippedX": {
                    return inverted != (this.target(parameters[0]).gdObject.scaleX < 0);
            }
            case "Distance": {
                    double dx = this.number(jstr(parameters[0]) ~ ".CenterX()") - this.number(jstr(parameters[1]) ~ ".CenterX()");
                    double dy = this.number(jstr(parameters[0]) ~ ".CenterY()") - this.number(jstr(parameters[1]) ~ ".CenterY()");
                    return inverted != (Math.hypot(dx, dy) <= this.number(parameters[2]));
            }
            case "ObjectVariableAsBoolean": {
                    JObject flag = jboxAny(this.variables.get(this.target(parameters[0]).gdObject, parameters[1]));
                    return inverted != (Boolean.TRUE.equals(flag) == this.truth(parameters[2]));
            }
            case "PosX":
            case "PosY": {
                    double position = this.number(jstr(parameters[0]) ~ "." ~ jstr(jstring_substring(type, 3)) ~ "()");
                    return inverted != GDInstructionOperands.compare(position, parameters[1], this.number(parameters[2]));
            }
            case "BoundingBoxCenterX":
            case "BoundingBoxLeft":
            case "BoundingBoxRight":
            case "BoundingBoxCenterY":
            case "BoundingBoxTop":
            case "BoundingBoxBottom": {
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters[0]).gdObject, type), parameters[1], this.number(parameters[2]));
            }
            case "PickedInstancesCount": {
                    return inverted != GDInstructionOperands.compare(this.layers(parameters[0]).size(), parameters[1], this.number(parameters[2]));
            }
            case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle": {
                    return inverted != this.scene.instructions.platforms.moving(this.target(parameters[0]));
            }
            case "PlatformBehavior::CanJump": {
                    return inverted != this.state.platforms.canJump(this.target(parameters[0]));
            }
            case "PlatformBehavior::IsJumping": {
                    return inverted != this.state.platforms.jumping(this.target(parameters[0]));
            }
            case "GetArgumentAsBoolean": {
                    return inverted != this.truth(jstr(this.arguments.get(jbox(GDInstructionOperands.unquote(parameters[0])))));
            }
            default: {
                    break;
            }
            }
            if (jstring_equals(type, "LayerVisible")) {
                GDGameLayer layer = this.target("Object");
                return inverted != (layer.isVisible() && jstring_equals(layer.gdObject.gdLayerName, this.text(parameters[1])));
            }
            if (jstring_equals(type, "Visible")) {
                return inverted != this.target(parameters[0]).isVisible();
            }
            if (jstring_equals(type, "SourisX") || jstring_equals(type, "SourisY")) {
                string layer = this.text(parameters[3]);
                double coordinate = cast(double) ((jstring_equals(type, "SourisX") ? this.util.MouseX() + this.state.cameraLeft(layer) : this.util.MouseY() + this.state.cameraTop(layer)));
                return inverted != GDInstructionOperands.compare(coordinate, parameters[1], this.number(parameters[2]));
            }
            if (jstring_equals(type, "SourisBouton")) {
                return inverted != this.state.touchStarted;
            }
            if (jstring_equals(type, "Egal")) {
                return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
            }
            int property = jstring_lastIndexOf(type, "::Property");
            if (property > 0) {
                string name = this.propertyPath(jstr(this.arguments.get(jbox(parameters[1]))), jstring_substring(type, property + 10));
                JObject value = jboxAny(this.variables.get(this.target(parameters[0]).gdObject, name));
                if (cast(int) parameters.length == 2) {
                    return inverted != Boolean.TRUE.equals(value);
                }
                if ((jcast!(JString)(value) !is null)) {
                    return inverted != GDInstructionOperands.compare(jstring_compareTo((jstringOf(value)), this.text(parameters[3])), parameters[2], 0);
                }
                return inverted != GDInstructionOperands.compare((jcast!(Number)(value)).doubleValue(), parameters[2], this.number(parameters[3]));
            }
            if (jstring_startsWith(type, jstr(this.extension) ~ "::")) {
                return inverted != Boolean.TRUE.equals(this.dispatch(type, parameters));
            }
            if (jstring_equals("VarScene", type)) {
                if (jstring_endsWith(parameters[0], "]")) {
                    return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
                }
                string path = this.indexedPath(parameters[0]);
                JObject left = jboxAny((this.variables.has(this.scene, path) ? this.variables.get(this.scene, path) : Integer.valueOf(0)));
                return inverted != GDInstructionOperands.compare((jcast!(Number)(left)).doubleValue(), parameters[1], this.number(parameters[2]));
            }
            if (jstring_equals("Angle", type)) {
                GDGameLayer layer = jcast!(GDGameLayer)(this.arguments.get(jbox(parameters[0])));
                return inverted != GDInstructionOperands.compare(layer.gdObject.Angle(), parameters[1], this.number(parameters[2]));
            }
            GDInstruction instruction = new GDInstruction(this.scene, this.game, jnewArray!(BasicArrayList[])(0), type, inverted, parameters);
            instruction.arguments.putAll(this.arguments);
            return instruction.execute();
        }
        

        private bool truth(string value)
        {
            return jstring_equalsIgnoreCase("true", value) || jstring_equalsIgnoreCase("yes", value) || jstring_equals("1", value);
        }
        

        private bool overlap(GDGameLayer a, GDGameLayer b)
        {
            return a !is b && a.gdObject.X() < b.gdObject.X2() && a.gdObject.X2() > b.gdObject.X() && a.gdObject.Y() < b.gdObject.Y2() && a.gdObject.Y2() > b.gdObject.Y();
        }
        

        private bool collides(string first, string second)
        {
            if (!this.arguments.containsKey(jbox(first))) {
                return false;
            }
            GDGameLayer a = this.target(first);
            foreach (GDGameLayer b; jiterableOf!(GDGameLayer)(this.layers(second))) {
                if (this.overlap(a, b)) {
                    return true;
                }
            }
            return false;
        }
        

        private void separate(GDGameLayer a, GDGameLayer b)
        {
            if (!this.overlap(a, b)) {
                return;
            }
            int left = b.gdObject.X() - a.gdObject.X2();
            int right = b.gdObject.X2() - a.gdObject.X();
            int top = b.gdObject.Y() - a.gdObject.Y2();
            int bottom = b.gdObject.Y2() - a.gdObject.Y();
            int dx = (Math.abs(left) < Math.abs(right) ? left : right);
            int dy = (Math.abs(top) < Math.abs(bottom) ? top : bottom);
            bool horizontal = Math.abs(dx) < Math.abs(dy);
            a.setPosition(a.gdObject.X() + ((horizontal ? dx : 0)), a.gdObject.Y() + ((horizontal ? 0 : dy)), a.getZP());
            a.updateGDObject(0);
        }
        

        private GDGameLayer target(string name)
        {
            JObject value = jboxAny(this.arguments.get(jbox(name)));
            if (!((jcast!(GDGameLayer)(value) !is null))) {
                throw jthrowable(new JIllegalArgumentException("Missing object " ~ jstr(name)));
            }
            return jcast!(GDGameLayer)(value);
        }
        

        private string propertyPath(string behavior, string property)
        {
            return "__behavior." ~ jstr(behavior) ~ "." ~ jstr(property);
        }
        

        void defaultValue(string key, string type, string value)
        {
            string path = this.propertyPath(jstr(this.arguments.get(jbox("Behavior"))), key);
            GDGameLayer owner = this.target("Object");
            if (!this.variables.has(owner.gdObject, path)) {
                JObject initial;
                if (jstring_equals(type, "Number")) {
                    initial = Double.valueOf((jstring_isEmpty(value) ? 0.0 : Double.parseDouble(jstring_replace(value, cast(wchar) ',', cast(wchar) '.'))));
                } else if (jstring_equals(type, "Boolean")) {
                    initial = Boolean.valueOf(value);
                } else {
                    initial = jbox(value);
                }
                this.variables.set(owner.gdObject, path, initial);
            }
        }
        

        private string fieldPath(string key)
        {
            return this.propertyPath(jstr(this.arguments.get(jbox("Behavior"))), key);
        }
        

        private bool hasBehaviorField(string key)
        {
            return this.arguments.containsKey(jbox("Behavior")) && (jcast!(GDGameLayer)(this.arguments.get(jbox("Object"))) !is null) && this.variables.has(this.target("Object").gdObject, this.fieldPath(key));
        }
        

        private JObject behaviorField(string key)
        {
            return jbox(this.variables.get(this.target("Object").gdObject, this.fieldPath(key)));
        }
        

        override string text(string value)
        {
            string expression = jstring_trim(value);
            if (!this.arguments.containsKey(jbox(expression)) && this.hasBehaviorField(expression)) {
                JObject field = jboxAny(this.behaviorField(expression));
                if ((jcast!(JString)(field) !is null)) {
                    return jstringOf(field);
                }
            }
            int dot = jstring_indexOf(expression, cast(wchar) '.');
            int separator = jstring_indexOf(expression, "::");
            if (dot > 0 && separator > dot && jstring_endsWith(expression, "()") && jstring_indexOf(expression, cast(wchar) '(') == jlength(expression) - 2 && (jcast!(GDGameLayer)(this.arguments.get(jbox(jstring_substring(expression, 0, dot)))) !is null) && jstring_indexOf(expression, cast(wchar) ' ') < 0 && jstring_indexOf(expression, cast(wchar) '+') < 0) {
                return jstr(this.property(jstring_replace(expression, "::this.gdUtil.", "::")));
            }
            return super.text(value);
        }
        

        private JObject property(string expression)
        {
            int dot = jstring_indexOf(expression, cast(wchar) '.');
            int marker = jstring_indexOf(expression, "::");
            string name = jstring_substring(expression, dot + 1, marker);
            string behavior = jstr(this.arguments.getOrDefault(jbox(name), jbox(name)));
            GDGameLayer owner = this.target(jstring_substring(expression, 0, dot));
            string member = jstring_substring(expression, marker + 2, jlength(expression) - 2);
            if (jstring_equals("PlayingCard", behavior) || (jstring_equals("Behavior", name) && jstring_equals("PlayingCard", this.behaviorType))) {
                if (jstring_equals("Value", member) || jstring_equals("SuiteId", member) || jstring_equals("Id", member)) {
                    return jbox(Double.valueOf(GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member)));
                }
            }
            if (jstring_equals(member, "MaxSpeed")) {
                return jbox(Double.valueOf(this.state.platforms.maximumSpeed(owner)));
            }
            if (jstring_startsWith(member, "Property")) {
                return jbox(this.variables.get(owner.gdObject, this.propertyPath(behavior, jstring_substring(member, 8))));
            }
            string type = (jstring_equals("Behavior", name) && !jstring_isEmpty(this.behaviorType) ? this.behaviorType : behavior);
            GDNode node = this.game.extensionNode(jstr(this.extension) ~ "__" ~ jstr(type) ~ "__" ~ jstr(member) ~ "GDNode", this.registry);
            node.processExtensionParams(jobjects(this, owner, behavior), new int[](3), new long[](3), jnewArray!(float[])(3));
            return jbox(node.getReturnValue());
        }
        

        override double number(string source)
        {
            string expression = jstring_replace(jstring_replace(jstring_trim(source), "::this.gdUtil.", "::"), "this.gdUtil.", "");
            if (jstring_startsWith(expression, "PlayingCard::")) {
                return super.number(expression);
            }
            if (this.hasBehaviorField(expression) && (jcast!(Number)(this.behaviorField(expression)) !is null)) {
                return (jcast!(Number)(this.behaviorField(expression))).doubleValue();
            }
            if (jstring_startsWith(expression, "Inventories[")) {
                return super.number(this.structurePath(expression));
            }
            if (jstring_startsWith(expression, "round(") && jstring_endsWith(expression, ")")) {
                return Math.round(this.number(jstring_substring(expression, 6, jlength(expression) - 1)));
            }
            if (jstring_startsWith(expression, "RandomFloatInRange(") && jstring_endsWith(expression, ")")) {
                string args = jstring_substring(expression, 19, jlength(expression) - 1);
                int split = GDInstructionOperands.operator(args, ",");
                return cast(double) (this.util.RandomFloatInRange(this.number(jstring_substring(args, 0, split)), this.number(jstring_substring(args, split + 1))));
            }
            if (jstring_startsWith(expression, "max(") && jstring_endsWith(expression, ")")) {
                string args = jstring_substring(expression, 4, jlength(expression) - 1);
                int split = GDInstructionOperands.operator(args, ",");
                return Math.max(this.number(jstring_substring(args, 0, split)), this.number(jstring_substring(args, split + 1)));
            }
            int dot = jstring_indexOf(expression, cast(wchar) '.');
            if (dot > 0 && jstring_indexOf(expression, "::") > dot && (jcast!(GDGameLayer)(this.arguments.get(jbox(jstring_substring(expression, 0, dot)))) !is null) && jstring_endsWith(expression, "()") && jstring_indexOf(expression, cast(wchar) '(') == jlength(expression) - 2 && jstring_indexOf(expression, cast(wchar) '*') < 0 && jstring_indexOf(expression, cast(wchar) '/') < 0 && jstring_indexOf(expression, cast(wchar) '+') < 0 && jstring_indexOf(expression, cast(wchar) '-') < 0) {
                return (jcast!(Number)(this.property(expression))).doubleValue();
            }
            return super.number(expression);
        }
        

        private void paintColor(GDPrimitiveDrawing drawing, string color, int alpha)
        {
            int first = jstring_indexOf(color, cast(wchar) ';');
            int last = jstring_lastIndexOf(color, cast(wchar) ';');
            int rgb = Integer.parseInt(jstring_substring(color, 0, first)) * 65536 + Integer.parseInt(jstring_substring(color, first + 1, last)) * 256 + Integer.parseInt(jstring_substring(color, last + 1));
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(alpha << 24, rgb));
        }
        

        private void draw(string kind, string[] args)
        {
            GDPrimitiveDrawing drawing = jcast!(GDPrimitiveDrawing)(this.target(args[0]).primitiveDrawing);
            switch (kind) {
            case "FillOpacity": {
                    this.opacity = jdoubleToInt(this.number(args[2]));
                    return;
            }
            case "OutlineOpacity": {
                    this.outlineOpacity = jdoubleToInt(this.number(args[2]));
                    return;
            }
            case "OutlineSize": {
                    this.outlineWidth = jdoubleToInt(this.number(args[2]));
                    return;
            }
            case "FillColor": {
                    this.fillColor = this.color(args[1]);
                    return;
            }
            case "OutlineColor": {
                    this.outlineColor = this.color(args[1]);
                    return;
            }
            case "Rectangle": {
                    int x = jdoubleToInt(this.number(args[1]));
                    int y = jdoubleToInt(this.number(args[2]));
                    int right = jdoubleToInt(this.number(args[3]));
                    int bottom = jdoubleToInt(this.number(args[4]));
                    int border = this.outlineWidth;
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor, this.outlineOpacity);
                        drawing.addFillRectangle(x, y, right, bottom);
                    }
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    drawing.addFillRectangle(x + border, y + border, right - border, bottom - border);
                    return;
            }
            case "Circle": {
                    int cx = jdoubleToInt(this.number(args[1]));
                    int cy = jdoubleToInt(this.number(args[2]));
                    int radius = jdoubleToInt(this.number(args[3]));
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    for (int row = -radius; row <= radius; row++) {
                        int chord = jdoubleToInt(Math.sqrt(cast(double) (radius) * cast(double) (radius) - cast(double) (row) * cast(double) (row)));
                        drawing.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1);
                    }
                    return;
            }
            default: {
                    throw jthrowable(new JUnsupportedOperationException("Primitive drawing " ~ jstr(kind)));
            }
            }
        }
        

        private string color(string arg)
        {
            return (jstring_contains(arg, "::") ? jstr(this.property(jstring_replace(arg, "::this.gdUtil.", "::"))) : this.text(arg));
        }
        

        void action(string type, bool inverted, string[] parameters)
        {
            if (this.receiverDeleted) {
                return;
            }
            switch (type) {
            case "PlayingCard::PlayingCard::SetCardId": {
                    this.setCardId(this.target(parameters[0]), jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1]))), this.number(parameters[2]));
                    return;
            }
            case "Tween::TweenBehavior::AddObjectWidthTween2":
            case "Tween::TweenBehavior::AddObjectHeightTween2": {
                    this.state.tweens.startSize(this.target(parameters[0]), this.text(parameters[2]), jstring_endsWith(type, "WidthTween2"), this.number(parameters[3]), this.text(parameters[4]), this.state.sceneTime(), jdoubleToLong((1000.0 * this.number(parameters[5]))), this.truth(parameters[6]));
                    return;
            }
            case "TextObject::ChangeColor": {
                    this.target(parameters[0]).textStyle().color_jfield = GDRichText.rgb(this.text(parameters[1]));
                    return;
            }
            case "TextObject::ShowShadow": {
                    this.target(parameters[0]).textStyle().shadow = jstring_equals("yes", parameters[1]) || Boolean.parseBoolean(parameters[1]);
                    return;
            }
            case "TextObject::SetOutline": {
                    GDRichText outline = this.target(parameters[0]).textStyle();
                    outline.outline = GDRichText.rgb(this.text(parameters[1]));
                    outline.outlineWidth = jdoubleToInt(this.number(parameters[2]));
                    return;
            }
            case "TextObject::SetShadow": {
                    GDRichText shadow = this.target(parameters[0]).textStyle();
                    shadow.shadowColor = GDRichText.rgb(this.text(parameters[1]));
                    shadow.distance = jdoubleToInt(this.number(parameters[3]));
                    shadow.direction = this.number(parameters[4]);
                    return;
            }
            case "TextObject::Text::SetFontSize": {
                    this.target(parameters[0]).textStyle().size = Math.max(1, jdoubleToInt(this.number(parameters[2])));
                    return;
            }
            case "TextObject::String": {
                    GDGameLayer label = this.target(parameters[0]);
                    string content = this.text(parameters[2]);
                    label.setText((jstring_equals("+", parameters[1]) ? jnonNull(jstr(label.Text()) ~ jstr(content)) : content));
                    return;
            }
            case "TiledSpriteObject::Opacity":
            case "SetX":
            case "SetY": {
                    string eventAction = (jstring_equals(type, "SetX") ? "MettreX" : (jstring_equals(type, "SetY") ? "MettreY" : (jstring_equals(type, "TiledSpriteObject::Opacity") ? "Opacity" : type)));
                    string[] actionArgs = jarrayOf!(string[])(Arrays.copyOf(parameters, cast(int) parameters.length));
                    if (jstring_equals(type, "SetX") || jstring_equals(type, "SetY")) {
                        actionArgs[2] = Double.toString(this.number(parameters[2]));
                    }
                    GDInstruction action = new GDInstruction(this.scene, this.game, jnewArray!(BasicArrayList[])(0), eventAction, false, actionArgs);
                    action.arguments.putAll(this.arguments);
                    action.execute();
                    return;
            }
            case "RotateTowardAngle": {
                    GDGameLayer turning = this.target(parameters[0]);
                    double difference = Math.IEEEremainder(this.number(parameters[1]) - cast(double) (turning.gdObject.Angle()), 360.0);
                    double speedLimit = Math.abs(this.number(parameters[2]));
                    double maxTurn = (speedLimit == 0.0 ? 180 : speedLimit * this.util.TimeDelta());
                    this.state.eventForces.rotate(turning, Math.max(-maxTurn, Math.min(maxTurn, difference)));
                    return;
            }
            case "SetAngle": {
                    GDGameLayer rotated = this.target(parameters[0]);
                    rotated.gdObject.setAngle(jprim!(short)(Math.round(this.number(parameters[2]))), rotated);
                    return;
            }
            case "AddForceTowardPosition":
            case "RotateTowardPosition": {
                    GDGameLayer aimed = this.target(parameters[0]);
                    double dx = this.number(parameters[1]) - cast(double) (aimed.gdObject.CenterX());
                    double dy = this.number(parameters[2]) - cast(double) (aimed.gdObject.CenterY());
                    if (dx == 0.0 && dy == 0.0) {
                        return;
                    }
                    double direction = Math.toDegrees(Math.atan2(dy, dx));
                    if (jstring_equals("AddForceTowardPosition", type)) {
                        this.state.eventForces.add(aimed, direction, this.number(parameters[3]));
                    } else {
                        double current = cast(double) (aimed.gdObject.Angle());
                        double speed = Math.abs(this.number(parameters[3]));
                        double limit = (speed == 0.0 ? 180 : speed * this.util.TimeDelta());
                        double turn = Math.IEEEremainder(direction - current, 360);
                        aimed.gdObject.setAngle(jprim!(short)(Math.round(current + Math.max(-limit, Math.min(limit, turn)))), aimed);
                    }
                    return;
            }
            case "AddForceAL": {
                    this.state.eventForces.add(this.target(parameters[0]), this.number(parameters[1]), this.number(parameters[2]));
                    return;
            }
            case "ClearForces":
            case "Arreter": {
                    this.state.eventForces.stop(this.target(parameters[0]));
                    return;
            }
            case "SetNumberVariable": {
                    if (this.hasBehaviorField(parameters[0])) {
                        this.assign(this.target("Object").gdObject, this.fieldPath(parameters[0]), parameters[1], parameters[2]);
                        return;
                    }
                    this.assign(parameters[0], parameters[1], parameters[2]);
                    return;
            }
            case "SetBooleanVariable": {
                    if (this.hasBehaviorField(parameters[0])) {
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), Boolean.valueOf(this.truth(parameters[1])));
                        return;
                    }
                    break;
            }
            case "SetStringVariable": {
                    if (!this.hasBehaviorField(parameters[0]) && jstring_equals("=", parameters[1])) {
                        this.variables.set(this.scene, this.indexedPath(parameters[0]), jbox(this.text(parameters[2])));
                        return;
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        string prefix = (jstring_equals("+", parameters[1]) ? jstr(this.behaviorField(parameters[0])) : "");
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), jbox(jnonNull(jstr(prefix) ~ jstr(this.text(parameters[2])))));
                        return;
                    }
                    break;
            }
            case "PlaySound": {
                    this.game.playExtensionSound(parameters[1]);
                    return;
            }
            case "SceneVariablePushNumber":
            case "SceneVariableRemoveAt":
            case "GlobalVariableRemoveAt":
            case "GlobalVariablePushString":
            case "PushStringToObjectVariable":
            case "CopyVariableToArgument":
            case "CopyVariableToArgument2":
            case "CopyArgumentToVariable":
            case "CopyArgumentToVariable2":
            case "SetZOrder":
            case "VariableRemoveChild": {
                    string operation = (jstring_equals("CopyArgumentToVariable", type) ? "CopyArgumentToVariable2" : type);
                    bool copyOut = jstring_equals(type, "CopyVariableToArgument") || jstring_equals(type, "CopyVariableToArgument2");
                    string[] operands = (copyOut ? jtyped(cast(string[])[parameters[0], this.indexedPath(parameters[1])]) : parameters);
                    GDInstruction instruction = new GDInstruction(this.scene, this.game, jnewArray!(BasicArrayList[])(0), operation, false, operands);
                    instruction.arguments.putAll(this.arguments);
                    instruction.execute();
                    return;
            }
            case "ResetTimer": {
                    this.state.resetTimer(this.text(parameters[1]));
                    return;
            }
            case "RemoveTimer": {
                    this.state.removeTimer(this.text(parameters[1]));
                    return;
            }
            case "ModVarGlobal": {
                    this.assign(this.game, this.indexedPath(parameters[0]), parameters[1], parameters[2]);
                    return;
            }
            case "ModVarGlobalTxt": {
                    {
                        string path = this.indexedPath(parameters[0]);
                        string before = (jstring_equals("+", parameters[1]) && this.variables.has(this.game, path) ? jstr(this.variables.get(this.game, path)) : "");
                        this.variables.set(this.game, path, jbox(jnonNull(jstr(before) ~ jstr(this.text(parameters[2])))));
                        return;
                    }
            }
            case "SetGlobalVariableAsBoolean": {
                    this.variables.set(this.game, this.indexedPath(parameters[0]), Boolean.valueOf(this.truth(parameters[1])));
                    return;
            }
            case "ResetObjectTimer": {
                    this.state.resetObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                    return;
            }
            case "RemoveObjectTimer": {
                    this.state.removeObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                    return;
            }
            case "SetReturnBoolean": {
                    this.returned = Boolean.valueOf(this.truth(parameters[0]));
                    this.hasReturn = true;
                    return;
            }
            case "SetReturnString": {
                    this.returned = jbox(this.text(parameters[0]));
                    this.hasReturn = true;
                    return;
            }
            case "EnableEffect":
            case "SetEffectStringParameter": {
                    GDInstruction effect = new GDInstruction(this.scene, this.game, jnewArray!(BasicArrayList[])(0), type, false, parameters);
                    effect.arguments.putAll(this.arguments);
                    effect.execute();
                    return;
            }
            case "SetSceneVariableAsBoolean": {
                    this.variables.set(this.scene, this.indexedPath(parameters[0]), Boolean.valueOf(this.truth(parameters[1])));
                    return;
            }
            case "Create": {
                    string name = parameters[1];
                    if (!this.factories.containsKey(jbox(name))) {
                        throw jthrowable(new JIllegalArgumentException("No creation binding for " ~ jstr(name)));
                    }
                    GDGameLayer created = (jcast!(GDExtensionObjectList)(this.factories.get(jbox(name)))).create(this.state, jdoubleToInt(this.number(parameters[2])), jdoubleToInt(this.number(parameters[3])), this.text(parameters[4]));
                    this.layers(name).add(created);
                    this.select(name, created);
                    return;
            }
            case "ChangeWidth":
            case "ChangeHeight": {
                    GDGameLayer target = this.target(parameters[0]);
                    int size = jdoubleToInt(this.number(parameters[2]));
                    if (!jstring_equals("=", parameters[1])) {
                        throw jthrowable(new JUnsupportedOperationException(jstr(type) ~ " " ~ jstr(parameters[1])));
                    }
                    target.gdObject.updateSize((jstring_equals(type, "ChangeWidth") ? size : target.gdObject.width_jfield), (jstring_equals(type, "ChangeHeight") ? size : target.gdObject.height_jfield));
                    target.updateSize();
                    return;
            }
            case "Delete": {
                    foreach (GDGameLayer anyType; jiterableOf!(GDGameLayer)(this.layers(parameters[0]))) {
                        if (!anyType.isDestroyed()) {
                            anyType.setDestroyed(true);
                        }
                    }
                    this.layers(parameters[0]).clear();
                    if (jstring_equals("Object", parameters[0]) && this.arguments.containsKey(jbox("Behavior"))) {
                        this.receiverDeleted = true;
                    }
                    this.arguments.remove(jbox(parameters[0]));
                    return;
            }
            case "TopDownMovementBehavior::SimulateLeftKey":
            case "TopDownMovementBehavior::SimulateRightKey":
            case "TopDownMovementBehavior::SimulateUpKey":
            case "TopDownMovementBehavior::SimulateDownKey": {
                    this.state.topDown.control(this.target(parameters[0]), jstring_substring(type, jstring_indexOf(type, "::Simulate") + 10, jlength(type) - 3));
                    return;
            }
            case "PlatformBehavior::SimulateRightKey":
            case "PlatformBehavior::SimulateLeftKey": {
                    this.state.platforms.control(this.target(parameters[0]), (jstring_endsWith(type, "RightKey") ? "Right" : "Left"));
                    return;
            }
            case "PlatformBehavior::MaxSpeed": {
                    this.state.platforms.setMaximumSpeed(this.target(parameters[0]), this.number(parameters[3]));
                    return;
            }
            case "PlatformBehavior::IgnoreDefaultControls": {
                    this.state.platforms.ignoreControls(this.target(parameters[0]), this.truth(parameters[2]));
                    return;
            }
            case "PlatformBehavior::ChangePlatformType": {
                    this.state.platforms.jumpThrough(this.target(parameters[0]), jstring_equals("Jumpthru", this.text(parameters[2])));
                    return;
            }
            case "SetBooleanObjectVariable":
            case "SetObjectVariableAsBoolean": {
                    this.variables.set(this.target(parameters[0]).gdObject, parameters[1], Boolean.valueOf(this.truth(parameters[2])));
                    return;
            }
            case "SeparateFromObjects": {
                    foreach (GDGameLayer other; jiterableOf!(GDGameLayer)(this.layers(parameters[1]))) {
                        this.separate(this.target(parameters[0]), other);
                    }
                    return;
            }
            case "SetStringObjectVariable": {
                    GDGameLayer ownerLayer = this.target(parameters[0]);
                    string fieldName = this.indexedPath(parameters[1]);
                    string prefix = (jstring_equals("+", parameters[2]) && this.variables.has(ownerLayer.gdObject, fieldName) ? jstr(this.variables.get(ownerLayer.gdObject, fieldName)) : "");
                    this.variables.set(ownerLayer.gdObject, fieldName, jbox(jnonNull(jstr(prefix) ~ jstr(this.text(parameters[3])))));
                    return;
            }
            case "SetNumberObjectVariable":
            case "ModVarObjet": {
                    this.assign(this.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3]);
                    return;
            }
            default: {
                    break;
            }
            }
            if (jstring_startsWith(type, "PrimitiveDrawing::")) {
                this.draw(jstring_substring(type, jlength("PrimitiveDrawing::")), parameters);
                return;
            }
            if (jstring_equals(type, "Montre") || jstring_equals(type, "Cache") || jstring_equals(type, "Show") || jstring_equals(type, "Hide")) {
                this.target(parameters[0]).setVisible(jstring_equals(type, "Montre") || jstring_equals(type, "Show"));
                return;
            }
            int separator = jstring_lastIndexOf(type, "::");
            if (separator > 0) {
                string member = jstring_substring(type, separator + 2);
                if (jstring_startsWith(member, "SetProperty") && cast(int) parameters.length == 3) {
                    string behavior = jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1])));
                    string path = this.propertyPath(behavior, jstring_substring(member, jlength("SetProperty")));
                    this.variables.set(this.target(parameters[0]).gdObject, path, Boolean.valueOf(this.truth(parameters[2])));
                    return;
                }
                if (jstring_startsWith(member, "SetProperty") && cast(int) parameters.length == 4) {
                    string behavior = jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1])));
                    string path = this.propertyPath(behavior, jstring_substring(member, jlength("SetProperty")));
                    JObject owner = jboxAny(this.target(parameters[0]).gdObject);
                    if ((jcast!(JString)(this.variables.get(owner, path)) !is null)) {
                        this.variables.set(owner, path, jbox(this.text(parameters[3])));
                    } else {
                        this.assign(owner, path, parameters[2], parameters[3]);
                    }
                    return;
                }
                if (cast(int) parameters.length >= 4 && jstring_equals(parameters[2], "=")) {
                    GDNode node = this.game.extensionNode(jstr(jstring_replace(type, "::", "__")) ~ "GDNode", this.registry);
                    JObject[] objects = jobjects(this, this.target(parameters[0]), parameters[1], Double.valueOf(this.number(parameters[3])));
                    node.processExtensionParams(objects, new int[](4), new long[](4), jnewArray!(float[])(4));
                    return;
                }
            }
            if (jstring_startsWith(type, jstr(this.extension) ~ "::")) {
                this.dispatch(type, parameters);
                return;
            }
            throw jthrowable(new JUnsupportedOperationException("Extension action " ~ jstr(type)));
        }
        

        void setResult(string expression)
        {
            this.result = this.number(expression);
        }
    }
}


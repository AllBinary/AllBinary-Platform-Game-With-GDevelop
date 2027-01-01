// Generated Code Do Not Modify

using System;
using System.Linq;
//using Array = java.lang.reflect.Array;
using java.util;
using Arrays = java.util.Arrays;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDRichText = org.allbinary.game.layer.GDRichText;
using GDPrimitiveDrawing = org.allbinary.game.layer.GDPrimitiveDrawing;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using GDNode = org.allbinary.game.layout.GDNode;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
public class GDExtensionExpression : GDNode
{
    private readonly GDGlobals game;
    private readonly object registry;
    private readonly string[] names;
    private object result;
    public GDExtensionExpression(int id, GDGlobals game, object registry, string[] names) : base(id)
    {
        this.result = 0;
        // Constructor invocation emitted in the initializer.
        this.game = game;
        this.names = names;
        this.registry = registry;
    }

    public override bool processExtensionParams(object[] objects, int[] ints, long[] longs, float[] floats)
    {
        Frame frame = new Frame(GDSceneGlobals.current(), this.game, this.registry);
        if (objects != null && objects.Length > 0 && objects[0] is HashMap<object, object>) {
            foreach (Map.Entry<object, object> entry_swtLocal0 in (((HashMap<object, object>) objects[0])).entrySet()) {
                if (entry_swtLocal0.getValue() is GDGameLayer) {
                    frame.bind(JavaText.valueOf(entry_swtLocal0.getKey()), entry_swtLocal0.getValue());
                }
            }
        }
        for (int i = 1; i < this.names.Length; i++) {
            if (objects != null && i < objects.Length && objects[i] != null) {
                frame.bind(this.names[i], objects[i]);
            } else if (ints != null && i < ints.Length) {
                frame.bind(this.names[i], ints[i]);
            }
        }
        try {
            if (objects != null && objects.Length > 0 && objects[0] is string[][]) {
                foreach (string[] entry_swtLocal1 in ((string[][]) objects[0])) {
                    frame.defaultValue(entry_swtLocal1[0], entry_swtLocal1[1], entry_swtLocal1[2]);
                }
            }
            this.evaluate(frame);
            this.result = (frame.hasReturn ? frame.returned : JavaOps.doubleValueOf(frame.result));
            return true;
        } catch (Exception problem) when (problem.isException()) {
            throw new InvalidOperationException(JavaText.of(problem), problem);
        }
    }

    // throws Exception
    public virtual void applyTo(GDInstruction caller, GDGameLayer layer, string[][] defaults)
    {
        object[] args = new object[this.names.Length];
        args[0] = defaults;
        args[1] = layer;
        args[2] = caller.p(1);
        for (int i = 3; i < args.Length; i++) {
            string argument = caller.p(i - 1);
            if (this.numericParameter(i)) {
                args[i] = JavaOps.doubleValueOf(caller.n(i - 1));
            } else {
                args[i] = argument;
            }
        }
        this.processExtensionParams(args, new int[args.Length], new long[args.Length], new float[args.Length]);
    }

    // throws Exception
    public virtual bool processBehavior(GDSceneGlobals scene, string[] @params, string[] types, int index, GDGameLayer[] picks, params GDExtensionObjectList[] factories)
    {
        Frame frame = new Frame(scene, this.game, this.registry);
        ArrayList<GDGameLayer> layers = new ArrayList<GDGameLayer>();
        frame.context = picks;
        frame.collect(@params[0], layers);
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = layers.get(i);
            if (index >= 0 && i != index) {
                continue;
            }
            if (picks.Length > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) {
                continue;
            }
            object[] args = new object[this.names.Length];
            args[1] = layer;
            for (int p = 1; p < types.Length && p < @params.Length; p++) {
                if (("objectListOrEmptyIfJustDeclared".Equals(types[p]) || "objectList".Equals(types[p])) && factories.Length > 0) {
                    args[p + 1] = factories[0];
                } else if ("expression".Equals(types[p])) {
                    args[p + 1] = JavaOps.doubleValueOf(frame.number(@params[p]));
                } else {
                    args[p + 1] = frame.text(@params[p]);
                }
            }
            if (args.Length == types.Length + 2 && "Value".Equals(this.names[this.names.Length - 1]) && @params.Length > types.Length) {
                int valueIndex = ("=".Equals(@params[types.Length - 1]) ? types.Length : types.Length + 1);
                if (valueIndex < @params.Length) {
                    args[args.Length - 1] = frame.number(@params[valueIndex]);
                }
            }
            this.processExtensionParams(args, new int[args.Length], new long[args.Length], new float[args.Length]);
        }
        return true;
    }

    private static bool contains(GDGameLayer[] picks, GDGameLayer layer)
    {
        foreach (GDGameLayer picked in picks) {
            if (picked == layer) {
                return true;
            }
        }
        return false;
    }

    private static bool hasSelection(GDGameLayer[] picks, ArrayList<GDGameLayer> layers)
    {
        foreach (GDGameLayer picked in picks) {
            if (layers.contains(picked)) {
                return true;
            }
        }
        return false;
    }

    // throws Exception
    public virtual void initializeBehavior(BasicArrayList layers, string behavior, string[][] defaults)
    {
        GDInstructionVariables variables = GDSceneGlobals.current().instructions.variables;
        string initialized = "__behavior." + JavaText.of(behavior) + ".__initialized";
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (variables.has(layer.gdObject, initialized)) {
                continue;
            }
            object[] parameters = new object[] { defaults, layer, behavior };
            this.processExtensionParams(parameters, new int[3], new long[3], new float[3]);
            variables.set(layer.gdObject, initialized, true);
        }
    }

    public virtual void stepBehavior(BasicArrayList layers, string behavior, string[][] defaults)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (!GDSceneGlobals.current().instructions.enabled(layer, behavior)) {
                continue;
            }
            object[] parameters = new object[] { defaults, layer, behavior };
            this.processExtensionParams(parameters, new int[3], new long[3], new float[3]);
        }
    }

    public virtual string operatorGetter()
    {
        return "";
    }

    public virtual bool numericParameter(int position)
    {
        return false;
    }

    // throws Exception
    public virtual void evaluate(Frame frame)
    {
        throw new NotSupportedException("Missing expression body");
    }

    public override object getReturnValue()
    {
        return this.result;
    }

    public class Frame : GDInstructionOperands
    {
        internal readonly HashMap<string, ArrayList<GDGameLayer>> groups = new HashMap<string, ArrayList<GDGameLayer>>();
        internal readonly HashMap<string, GDExtensionObjectList> factories = new HashMap<string, GDExtensionObjectList>();
        internal int iterationCount = 0;
        public virtual bool canContinue()
        {
            if (++this.iterationCount > 1000000) {
                throw new InvalidOperationException("Extension loop did not finish");
            }
            return true;
        }

        // throws Exception
        public virtual int repetitions(string expression)
        {
            return Math.Max(0, ((int) this.number(expression)));
        }

        // throws Exception
        internal string indexedPath(string path)
        {
            int start = path.indexOf('[');
            if (start < 0) {
                return path;
            }
            System.Text.StringBuilder result = new System.Text.StringBuilder(path.Substring(0, (start) - (0)));
            while (start >= 0) {
                int end = path.indexOf(']', start + 1);
                if (end < 0) {
                    throw new ArgumentException(path);
                }
                string key = path.Substring(start + 1, (end) - (start + 1));
                if (key.Contains("GetArgumentAsString(")) {
                    result.Append('.').append(this.text(key));
                } else if (this.arguments.get(key) is string) {
                    result.Append('.').append(this.arguments.get(key));
                } else {
                    result.Append('.').append(((int) this.number(key)));
                }
                start = path.indexOf('[', end + 1);
                result.append(path, end + 1, (start < 0 ? path.Length : start));
            }
            return result.ToString();
        }

        internal double result = 0.0;
        internal object returned = 0;
        internal bool hasReturn = false;
        internal bool receiverDeleted = false;
        internal readonly object registry;
        public Frame(GDSceneGlobals scene, GDGlobals game, object registry) : base(scene, game)
        {
            // Constructor invocation emitted in the initializer.
            this.registry = registry;
        }

        public virtual void bind(string name, object value)
        {
            ArrayList<GDGameLayer> layers = new ArrayList<GDGameLayer>();
            if (value is GDExtensionObjectList) {
                GDExtensionObjectList factory = ((GDExtensionObjectList) value);
                this.factories.put(name, factory);
                this.bind(name, factory.instances);
                return;
            }
            if (value is BasicArrayList) {
                BasicArrayList group = ((BasicArrayList) value);
                for (int i = 0; i < group.size(); i++) {
                    layers.add(((GDGameLayer) group.get(i)));
                }
            } else if (value is GDGameLayer[]) {
                foreach (GDGameLayer layer in ((GDGameLayer[]) value)) {
                    if (layer != null) {
                        layers.add(layer);
                    }
                }
            } else if (value is GDGameLayer) {
                layers.add(((GDGameLayer) value));
            } else {
                this.arguments.put(name, value);
                return;
            }
            this.groups.put(name, layers);
            if (!layers.isEmpty()) {
                this.select(name, layers.get(0));
            }
        }

        public virtual ArrayList<GDGameLayer> layers(string name)
        {
            if (!this.groups.containsKey(name)) {
                throw new ArgumentException("No object argument " + JavaText.of(name));
            }
            return this.groups.get(name);
        }

        public virtual ArrayList<GDGameLayer> snapshot(string name)
        {
            return new ArrayList<GDGameLayer>(this.layers(name));
        }

        public virtual void select(string name, GDGameLayer layer)
        {
            this.arguments.put(name, layer);
        }

        // throws Exception
        public override void collect(string name, ArrayList<GDGameLayer> list)
        {
            if (this.groups.containsKey(name)) {
                list.clear();
                if (this.arguments.get(name) is GDGameLayer) {
                    list.add(((GDGameLayer) this.arguments.get(name)));
                }
            } else {
                base.collect(name, list);
            }
        }

        // throws Exception
        public override int countInstances(string name, bool picked)
        {
            if (this.groups.containsKey(name)) {
                return this.groups.get(name).size();
            }
            return base.countInstances(name, picked);
        }

        // throws Exception
        public virtual ArrayList<string> childKeys(string source)
        {
            ArrayList<string> keys = new ArrayList<string>();
            object container = this.variables.get(this.scene, source);
            if (container is Map<object, object>) {
                foreach (object key in (((Map<object, object>) container)).keySet()) {
                    keys.add(JavaText.valueOf(key));
                }
            } else if (container.GetType().isArray()) {
                for (int i = 0; i < global::java.lang.reflect.JavaArray.getLength(container); i++) {
                    keys.add((i).ToString());
                }
            }
            return keys;
        }

        // throws Exception
        public virtual void bindChild(string source, string key, string keyName, string valueName)
        {
            object container = this.variables.get(this.scene, source);
            object child = (container is Map<object, object> ? (((Map<object, object>) container)).get(key) : global::java.lang.reflect.JavaArray.get(container, JavaOps.parseInt(key)));
            if (!(keyName.Length == 0)) {
                this.arguments.put(keyName, key);
            }
            if (!(valueName.Length == 0)) {
                this.arguments.put(valueName, child);
            }
        }

        // throws Exception
        public virtual void animateClones()
        {
            GDGameLayer source = this.target("Object");
            if (source.isDestroyed()) {
                return;
            }
            GDShadowClones shadows = this.state.shadows.get(source);
            if (shadows == null) {
                shadows = new GDShadowClones(source);
                this.state.shadows.put(source, shadows);
            }
            shadows.animate(this.state, this.factories.get("Clone"), ((int) this.number("ClonesCount")), ((int) this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), true.Equals(this.behaviorField("MatchScaleX")), true.Equals(this.behaviorField("MatchScaleY")), true.Equals(this.behaviorField("MatchAngle")), true.Equals(this.behaviorField("MatchAnimation")), true.Equals(this.behaviorField("MatchAnimationFrame")), true.Equals(this.behaviorField("MatchHorizontalFlip")), true.Equals(this.behaviorField("MatchVerticalFlip")));
        }

        // throws Exception
        public virtual void snapPointyGrid()
        {
            double width = this.number("CellWidth");
            double height = this.number("CellHeight");
            if (width <= 0.0 || height <= 0.0) {
                return;
            }
            double offsetX = this.number("OffsetX");
            double offsetY = this.number("OffsetY");
            foreach (GDGameLayer layer in this.layers("Object")) {
                double z = (layer.gdObject.Y() - offsetY) * 4 / (3.0 * height);
                double x = (layer.gdObject.X() - offsetX) / width - 0.5 * z;
                double y = -x - z;
                double column = Math.Floor(x + 0.5);
                double row = Math.Floor(z + 0.5);
                double diagonal = Math.Floor(y + 0.5);
                double dx = JavaOps.abs(column - x);
                double dy = JavaOps.abs(diagonal - y);
                double dz = JavaOps.abs(row - z);
                if (dx > dy && dx > dz) {
                    column = -diagonal - row;
                } else if (dy <= dz) {
                    row = -column - diagonal;
                }
                int px = ((int) global::java.lang.JavaMath.round((column + row * 0.5) * width + offsetX));
                int py = ((int) global::java.lang.JavaMath.round(row * 0.75 * height + offsetY));
                layer.setPosition(px, py, layer.getZP());
                layer.updateGDObject(0);
            }
        }

        public virtual void setNoiseFrequency()
        {
            string name = JavaText.of(this.extension) + "/" + JavaText.of(this.arguments.get("Name"));
            this.state.noiseFrequencies.put(name, JavaOps.parseDouble(JavaText.valueOf(this.arguments.get("Frequency"))));
        }

        public virtual void readNoiseFrequency()
        {
            string name = JavaText.of(this.extension) + "/" + JavaText.of(this.arguments.get("Name"));
            this.result = ((double) this.state.noiseFrequencies.getOrDefault(name, 0.0));
        }

        // throws Exception
        public virtual void assign(string path, string op, string source)
        {
            this.assign(this.scene, this.indexedPath(path), op, source);
        }

        // throws Exception
        internal void assign(object owner, string path, string op, string source)
        {
            double right = this.number(source);
            if ("=".Equals(op)) {
                this.variables.set(owner, path, right);
                return;
            }
            double left = (this.variables.has(owner, path) ? global::java.lang.JavaNumber.doubleValue((((object) this.variables.get(owner, path)))) : 0);
            switch (op) {
                case "+":
                    this.variables.set(owner, path, left + right);
                    break;
                case "-":
                    this.variables.set(owner, path, left - right);
                    break;
                case "*":
                    this.variables.set(owner, path, left * right);
                    break;
                case "/":
                    this.variables.set(owner, path, left / right);
                    break;
                default:
                    throw new ArgumentException("Assignment " + JavaText.of(op));
            }
        }

        // throws Exception
        public virtual bool firstStep(string @event)
        {
            GDGameLayer layer = this.target("Object");
            string key = this.propertyPath(JavaText.valueOf(this.arguments.get("Behavior")), "firstStep" + JavaText.of(@event));
            if (this.variables.has(layer.gdObject, key)) {
                return false;
            }
            this.variables.set(layer.gdObject, key, true);
            return true;
        }

        // throws Exception
        internal double timerSeconds(string[] @params)
        {
            return this.state.objectSeconds(this.target(@params[0]), this.text(@params[1]));
        }

        // throws Exception
        internal object dispatch(string type, string[] parameters)
        {
            GDNode function = this.game.extensionNode(type.Replace("::", "__") + "GDNode", this.registry);
            bool callerSlot = function is GDExtensionExpression && type.indexOf("::") == type.lastIndexOf("::") && parameters.Length > (((GDExtensionExpression) function)).names.Length && this.arguments.get(parameters[0]) is GDGameLayer;
            int start = (parameters.Length > 0 && (parameters[0].isEmpty() || callerSlot) ? 1 : 0);
            object[] args = new object[parameters.Length + 1];
            for (int i = start; i < parameters.Length; i++) {
                string token = parameters[i];
                int dot = token.indexOf('.');
                if (this.factories.containsKey(token)) {
                    args[i - start + 1] = this.factories.get(token);
                } else if (dot > 0 && this.arguments.get(token.Substring(0, (dot) - (0))) is Map<object, object>) {
                    args[i - start + 1] = this.variables.get(this.arguments.get(token.Substring(0, (dot) - (0))), token.Substring(dot + 1));
                } else if (this.arguments.containsKey(token)) {
                    args[i - start + 1] = this.arguments.get(token);
                } else if (function is GDExtensionExpression && (((GDExtensionExpression) function)).numericParameter(i - start + 1) && !(token.Length == 0)) {
                    args[i - start + 1] = this.number(token);
                } else if (token.Contains("::")) {
                    args[i - start + 1] = this.property(token.Replace("::this.gdUtil.", "::"));
                } else {
                    args[i - start + 1] = this.text(token);
                }
            }
            if (function is GDExtensionExpression) {
                GDExtensionExpression action = ((GDExtensionExpression) function);
                string getterName = action.operatorGetter();
                if (!(getterName.Length == 0) && args.Length > 2 && parameters.Length >= start + 2) {
                    string @operator = parameters[start];
                    double operand = this.number(parameters[start + 1]);
                    int target = action.names.Length - 1;
                    Array.Copy((Array) args, 3, (Array) args, 1, target - 1);
                    double value = operand;
                    if (!"=".Equals(@operator)) {
                        GDNode getter = this.game.extensionNode(getterName, this.registry);
                        getter.processExtensionParams(args, new int[args.Length], new long[args.Length], new float[args.Length]);
                        double previous = global::java.lang.JavaNumber.doubleValue((((object) getter.getReturnValue())));
                        switch (@operator) {
                            case "+":
                                value = previous + operand;
                                break;
                            case "-":
                                value = previous - operand;
                                break;
                            case "*":
                                value = previous * operand;
                                break;
                            case "/":
                                value = previous / operand;
                                break;
                            default:
                                throw new ArgumentException("Unsupported operator " + JavaText.of(@operator));
                        }
                    }
                    args[target] = value;
                }
            }
            function.processExtensionParams(args, new int[args.Length], new long[args.Length], new float[args.Length]);
            return function.getReturnValue();
        }

        // throws Exception
        public virtual bool condition(string type, bool inverted, string[] parameters)
        {
            if (this.receiverDeleted) {
                return false;
            }
            if (type.startsWith("PlayingCard::PlayingCard::Check")) {
                return inverted != this.checkCard(this.target(parameters[0]), type, JavaText.valueOf(this.arguments.getOrDefault(parameters[1], parameters[1])), parameters[2]);
            }
            if ("GlobalVolume".Equals(type)) {
                return inverted != GDInstructionOperands.compare(this.game.masterVolume(), parameters[1], this.number(parameters[2]));
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked".Equals(type) || "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked".Equals(type)) {
                return inverted != this.state.justSwitched(this.target(parameters[0]), type.endsWith("BeenChecked"));
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered".Equals(type)) {
                GDGameLayer button = this.target(parameters[0]);
                return inverted != (button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()));
            }
            if ("ObjectTimer".Equals(type)) {
                return inverted != (this.timerSeconds(parameters) > this.number(parameters[2]));
            }
            if ("CompareObjectTimer".Equals(type)) {
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters[2], this.number(parameters[3]));
            }
            switch (type) {
                case "VarGlobal":
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters[0])), parameters[1], this.number(parameters[2]));
                case "NumberVariable":
                case "BuiltinCommonInstructions::CompareNumbers":
                    return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
                case "BehaviorActivated":
                    return inverted != this.state.enabled(this.target(parameters[0]), JavaText.valueOf(this.arguments.getOrDefault(parameters[1], parameters[1])));
                case "Speed":
                case "Vitesse":
                    return inverted != GDInstructionOperands.compare(this.state.eventForces.speed(this.target(parameters[0])), parameters[1], this.number(parameters[2]));
                case "MouseButtonPressed":
                    return inverted != this.state.pointerDown();
                case "IsCursorOnObject":
                    return inverted != this.state.hovered(this.target(parameters[0]), this.util.MouseX(), this.util.MouseY());
                case "CompareObjectText":
                case "TextObject::String":
                    return inverted != GDInstructionOperands.compare(this.target(parameters[0]).Text().compareTo(this.text(parameters[2])), parameters[1], 0);
                case "VarObjet": {
                    GDGameLayer layer_swtLocal2 = this.target(parameters[0]);
                    string path_swtLocal6 = this.indexedPath(parameters[1]);
                    object current = (this.variables.has(layer_swtLocal2.gdObject, path_swtLocal6) ? this.variables.get(layer_swtLocal2.gdObject, path_swtLocal6) : 0);
                    string numericText = JavaText.valueOf(current).trim();
                    double number = ((numericText.Length == 0) ? 0 : JavaOps.parseDouble(numericText));
                    return inverted != GDInstructionOperands.compare(number, parameters[2], this.number(parameters[3]));
                }
                case "VariableChildExists2":
                    if (this.arguments.containsKey(parameters[0])) {
                        return inverted != this.variables.has(this.arguments.get(parameters[0]), this.text(parameters[1]));
                    }
                    break;
                case "BooleanVariable":
                    if (parameters[0].contains("[")) {
                        return inverted != (true.Equals(this.variables.get(this.scene, this.indexedPath(parameters[0]))) == this.truth(parameters[1]));
                    }
                    if (this.arguments.containsKey(parameters[0])) {
                        return inverted != (this.truth(JavaText.valueOf(this.arguments.get(parameters[0]))) == this.truth(parameters[1]));
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        return inverted != (true.Equals(this.behaviorField(parameters[0])) == this.truth(parameters[1]));
                    }
                    break;
                case "StringVariable":
                    if (this.arguments.containsKey(parameters[0]) || this.hasBehaviorField(parameters[0])) {
                        object source = (this.arguments.containsKey(parameters[0]) ? this.arguments.get(parameters[0]) : this.behaviorField(parameters[0]));
                        return inverted != GDInstructionOperands.compare(JavaText.valueOf(source).compareTo(this.text(parameters[2])), parameters[1], 0);
                    }
                    break;
                case "CompareArgumentAsString": {
                    string argument = JavaText.valueOf(this.arguments.getOrDefault(this.text(parameters[0]), ""));
                    return inverted != GDInstructionOperands.compare(argument.compareTo(this.text(parameters[2])), parameters[1], 0);
                }
                case "TiledSpriteObject::Opacity":
                    return inverted != GDInstructionOperands.compare(this.target(parameters[0]).gdObject.opacity, parameters[1], this.number(parameters[2]));
                case "SceneVariableAsBoolean":
                    return inverted != (true.Equals(this.variables.get(this.scene, parameters[0])) == this.truth(parameters[1]));
                case "DepartScene":
                    return inverted != this.state.sceneStarted;
                case "KeyFromTextPressed":
                    return inverted != this.state.held(this.text(parameters[1]));
                case "KeyFromTextReleased":
                    return inverted != this.state.justReleased(this.text(parameters[1]));
                case "CollisionNP":
                    return inverted != this.collides(parameters[0], parameters[1]);
                case "FlippableCapability::FlippableBehavior::FlippedY":
                case "FlippedY":
                    return inverted != (this.target(parameters[0]).gdObject.scaleY < 0);
                case "FlippableCapability::FlippableBehavior::FlippedX":
                case "FlippedX":
                    return inverted != (this.target(parameters[0]).gdObject.scaleX < 0);
                case "Distance": {
                    double dx = this.number(JavaText.of(parameters[0]) + ".CenterX()") - this.number(JavaText.of(parameters[1]) + ".CenterX()");
                    double dy = this.number(JavaText.of(parameters[0]) + ".CenterY()") - this.number(JavaText.of(parameters[1]) + ".CenterY()");
                    return inverted != (global::java.lang.JavaMath.hypot(dx, dy) <= this.number(parameters[2]));
                }
                case "ObjectVariableAsBoolean": {
                    object flag = this.variables.get(this.target(parameters[0]).gdObject, parameters[1]);
                    return inverted != (true.Equals(flag) == this.truth(parameters[2]));
                }
                case "PosX":
                case "PosY": {
                    double position = this.number(JavaText.of(parameters[0]) + "." + type.Substring(3) + "()");
                    return inverted != GDInstructionOperands.compare(position, parameters[1], this.number(parameters[2]));
                }
                case "BoundingBoxCenterX":
                case "BoundingBoxLeft":
                case "BoundingBoxRight":
                case "BoundingBoxCenterY":
                case "BoundingBoxTop":
                case "BoundingBoxBottom":
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters[0]).gdObject, type), parameters[1], this.number(parameters[2]));
                case "PickedInstancesCount":
                    return inverted != GDInstructionOperands.compare(this.layers(parameters[0]).size(), parameters[1], this.number(parameters[2]));
                case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
                    return inverted != this.scene.instructions.platforms.moving(this.target(parameters[0]));
                case "PlatformBehavior::CanJump":
                    return inverted != this.state.platforms.canJump(this.target(parameters[0]));
                case "PlatformBehavior::IsJumping":
                    return inverted != this.state.platforms.jumping(this.target(parameters[0]));
                case "GetArgumentAsBoolean":
                    return inverted != this.truth(JavaText.valueOf(this.arguments.get(GDInstructionOperands.unquote(parameters[0]))));
                default:
                    break;
            }
            if (type.Equals("LayerVisible")) {
                GDGameLayer layer_swtLocal3 = this.target("Object");
                return inverted != (layer_swtLocal3.isVisible() && layer_swtLocal3.gdObject.gdLayerName.Equals(this.text(parameters[1])));
            }
            if (type.Equals("Visible")) {
                return inverted != this.target(parameters[0]).isVisible();
            }
            if (type.Equals("SourisX") || type.Equals("SourisY")) {
                string layer_swtLocal4 = this.text(parameters[3]);
                double coordinate = (type.Equals("SourisX") ? JavaOps.plus(this.util.MouseX(), this.state.cameraLeft(layer_swtLocal4)) : JavaOps.plus(this.util.MouseY(), this.state.cameraTop(layer_swtLocal4)));
                return inverted != GDInstructionOperands.compare(coordinate, parameters[1], this.number(parameters[2]));
            }
            if (type.Equals("SourisBouton")) {
                return inverted != this.state.touchStarted;
            }
            if (type.Equals("Egal")) {
                return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
            }
            int property = type.lastIndexOf("::Property");
            if (property > 0) {
                string name = this.propertyPath(JavaText.valueOf(this.arguments.get(parameters[1])), type.Substring(property + 10));
                object value = this.variables.get(this.target(parameters[0]).gdObject, name);
                if (parameters.Length == 2) {
                    return inverted != true.Equals(value);
                }
                if (value is string) {
                    return inverted != GDInstructionOperands.compare((((string) value)).compareTo(this.text(parameters[3])), parameters[2], 0);
                }
                return inverted != GDInstructionOperands.compare(global::java.lang.JavaNumber.doubleValue((((object) value))), parameters[2], this.number(parameters[3]));
            }
            if (type.startsWith(JavaText.of(this.extension) + "::")) {
                return inverted != true.Equals(this.dispatch(type, parameters));
            }
            if ("VarScene".Equals(type)) {
                if (parameters[0].endsWith("]")) {
                    return inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2]));
                }
                string path_swtLocal7 = this.indexedPath(parameters[0]);
                object left = (this.variables.has(this.scene, path_swtLocal7) ? this.variables.get(this.scene, path_swtLocal7) : 0);
                return inverted != GDInstructionOperands.compare(global::java.lang.JavaNumber.doubleValue((((object) left))), parameters[1], this.number(parameters[2]));
            }
            if ("Angle".Equals(type)) {
                GDGameLayer layer_swtLocal5 = ((GDGameLayer) this.arguments.get(parameters[0]));
                return inverted != GDInstructionOperands.compare(layer_swtLocal5.gdObject.Angle(), parameters[1], this.number(parameters[2]));
            }
            GDInstruction instruction = new GDInstruction(this.scene, this.game, new BasicArrayList[0], type, inverted, parameters);
            instruction.arguments.putAll(this.arguments);
            return instruction.execute();
        }

        internal bool truth(string value)
        {
            return string.Equals("true", value, StringComparison.OrdinalIgnoreCase) || string.Equals("yes", value, StringComparison.OrdinalIgnoreCase) || "1".Equals(value);
        }

        internal bool overlap(GDGameLayer a, GDGameLayer b)
        {
            return a != b && a.gdObject.X() < b.gdObject.X2() && a.gdObject.X2() > b.gdObject.X() && a.gdObject.Y() < b.gdObject.Y2() && a.gdObject.Y2() > b.gdObject.Y();
        }

        internal bool collides(string first, string second)
        {
            if (!this.arguments.containsKey(first)) {
                return false;
            }
            GDGameLayer a = this.target(first);
            foreach (GDGameLayer b in this.layers(second)) {
                if (this.overlap(a, b)) {
                    return true;
                }
            }
            return false;
        }

        internal void separate(GDGameLayer a, GDGameLayer b)
        {
            if (!this.overlap(a, b)) {
                return;
            }
            int left = b.gdObject.X() - a.gdObject.X2();
            int right = b.gdObject.X2() - a.gdObject.X();
            int top = b.gdObject.Y() - a.gdObject.Y2();
            int bottom = b.gdObject.Y2() - a.gdObject.Y();
            int dx = (JavaOps.abs(left) < JavaOps.abs(right) ? left : right);
            int dy = (JavaOps.abs(top) < JavaOps.abs(bottom) ? top : bottom);
            bool horizontal = JavaOps.abs(dx) < JavaOps.abs(dy);
            a.setPosition(a.gdObject.X() + ((horizontal ? dx : 0)), a.gdObject.Y() + ((horizontal ? 0 : dy)), a.getZP());
            a.updateGDObject(0);
        }

        internal GDGameLayer target(string name)
        {
            object value = this.arguments.get(name);
            if (!(value is GDGameLayer)) {
                throw new ArgumentException("Missing object " + JavaText.of(name));
            }
            return ((GDGameLayer) value);
        }

        internal string propertyPath(string behavior, string property)
        {
            return "__behavior." + JavaText.of(behavior) + "." + JavaText.of(property);
        }

        public string extension = "";
        public string behaviorType = "";
        internal int opacity = 255;
        internal int outlineOpacity = 255;
        internal int outlineWidth = 0;
        internal string fillColor = "255;255;255";
        internal string outlineColor = "0;0;0";
        // throws Exception
        public virtual void defaultValue(string key, string type, string value)
        {
            string path = this.propertyPath(JavaText.valueOf(this.arguments.get("Behavior")), key);
            GDGameLayer owner = this.target("Object");
            if (!this.variables.has(owner.gdObject, path)) {
                object initial = null;
                if (type.Equals("Number")) {
                    initial = ((value.Length == 0) ? 0.0 : JavaOps.parseDouble(value.Replace(',', '.')));
                } else if (type.Equals("Boolean")) {
                    initial = JavaOps.booleanValueOf(value);
                } else {
                    initial = value;
                }
                this.variables.set(owner.gdObject, path, initial);
            }
        }

        internal string fieldPath(string key)
        {
            return this.propertyPath(JavaText.valueOf(this.arguments.get("Behavior")), key);
        }

        // throws Exception
        internal bool hasBehaviorField(string key)
        {
            return this.arguments.containsKey("Behavior") && this.arguments.get("Object") is GDGameLayer && this.variables.has(this.target("Object").gdObject, this.fieldPath(key));
        }

        // throws Exception
        internal object behaviorField(string key)
        {
            return this.variables.get(this.target("Object").gdObject, this.fieldPath(key));
        }

        // throws Exception
        public override string text(string value)
        {
            string expression = value.trim();
            if (!this.arguments.containsKey(expression) && this.hasBehaviorField(expression)) {
                object field = this.behaviorField(expression);
                if (field is string) {
                    return ((string) field);
                }
            }
            int dot = expression.indexOf('.');
            int separator = expression.indexOf("::");
            if (dot > 0 && separator > dot && expression.endsWith("()") && expression.indexOf('(') == expression.Length - 2 && this.arguments.get(expression.Substring(0, (dot) - (0))) is GDGameLayer && expression.indexOf(' ') < 0 && expression.indexOf('+') < 0) {
                return JavaText.valueOf(this.property(expression.Replace("::this.gdUtil.", "::")));
            }
            return base.text(value);
        }

        // throws Exception
        internal object property(string expression)
        {
            int dot = expression.indexOf('.');
            int marker = expression.indexOf("::");
            string name = expression.Substring(dot + 1, (marker) - (dot + 1));
            string behavior = JavaText.valueOf(this.arguments.getOrDefault(name, name));
            GDGameLayer owner = this.target(expression.Substring(0, (dot) - (0)));
            string member = expression.Substring(marker + 2, (expression.Length - 2) - (marker + 2));
            if ("PlayingCard".Equals(behavior) || ("Behavior".Equals(name) && "PlayingCard".Equals(this.behaviorType))) {
                if ("Value".Equals(member) || "SuiteId".Equals(member) || "Id".Equals(member)) {
                    return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member);
                }
            }
            if (member.Equals("MaxSpeed")) {
                return this.state.platforms.maximumSpeed(owner);
            }
            if (member.startsWith("Property")) {
                return this.variables.get(owner.gdObject, this.propertyPath(behavior, member.Substring(8)));
            }
            string type = ("Behavior".Equals(name) && !(this.behaviorType.Length == 0) ? this.behaviorType : behavior);
            GDNode node = this.game.extensionNode(JavaText.of(this.extension) + "__" + JavaText.of(type) + "__" + JavaText.of(member) + "GDNode", this.registry);
            node.processExtensionParams(new object[] { this, owner, behavior }, new int[3], new long[3], new float[3]);
            return node.getReturnValue();
        }

        // throws Exception
        public override double number(string source)
        {
            string expression = source.trim().Replace("::this.gdUtil.", "::").Replace("this.gdUtil.", "");
            if (expression.startsWith("PlayingCard::")) {
                return base.number(expression);
            }
            if (this.hasBehaviorField(expression) && this.behaviorField(expression) is sbyte or byte or short or ushort or int or uint or long or ulong or float or double or decimal) {
                return global::java.lang.JavaNumber.doubleValue((((object) this.behaviorField(expression))));
            }
            if (expression.startsWith("Inventories[")) {
                return base.number(this.structurePath(expression));
            }
            if (expression.startsWith("round(") && expression.endsWith(")")) {
                return global::java.lang.JavaMath.round(this.number(expression.Substring(6, (expression.Length - 1) - (6))));
            }
            if (expression.startsWith("RandomFloatInRange(") && expression.endsWith(")")) {
                string args_swtLocal8 = expression.Substring(19, (expression.Length - 1) - (19));
                int split_swtLocal10 = GDInstructionOperands.@operator(args_swtLocal8, ",");
                return this.util.RandomFloatInRange(this.number(args_swtLocal8.Substring(0, (split_swtLocal10) - (0))), this.number(args_swtLocal8.Substring(split_swtLocal10 + 1)));
            }
            if (expression.startsWith("max(") && expression.endsWith(")")) {
                string args_swtLocal9 = expression.Substring(4, (expression.Length - 1) - (4));
                int split_swtLocal11 = GDInstructionOperands.@operator(args_swtLocal9, ",");
                return Math.Max(this.number(args_swtLocal9.Substring(0, (split_swtLocal11) - (0))), this.number(args_swtLocal9.Substring(split_swtLocal11 + 1)));
            }
            int dot = expression.indexOf('.');
            if (dot > 0 && expression.indexOf("::") > dot && this.arguments.get(expression.Substring(0, (dot) - (0))) is GDGameLayer && expression.endsWith("()") && expression.indexOf('(') == expression.Length - 2 && expression.indexOf('*') < 0 && expression.indexOf('/') < 0 && expression.indexOf('+') < 0 && expression.indexOf('-') < 0) {
                return global::java.lang.JavaNumber.doubleValue((((object) this.property(expression))));
            }
            return base.number(expression);
        }

        internal void paintColor(GDPrimitiveDrawing drawing, string color, int alpha)
        {
            int first = color.indexOf(';');
            int last = color.lastIndexOf(';');
            int rgb = JavaOps.parseInt(color.Substring(0, (first) - (0))) * 65536 + JavaOps.parseInt(color.Substring(first + 1, (last) - (first + 1))) * 256 + JavaOps.parseInt(color.Substring(last + 1));
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(alpha << 24, rgb));
        }

        // throws Exception
        internal void draw(string kind, string[] args)
        {
            GDPrimitiveDrawing drawing = ((GDPrimitiveDrawing) this.target(args[0]).primitiveDrawing);
            switch (kind) {
                case "FillOpacity":
                    this.opacity = ((int) this.number(args[2]));
                    return;
                case "OutlineOpacity":
                    this.outlineOpacity = ((int) this.number(args[2]));
                    return;
                case "OutlineSize":
                    this.outlineWidth = ((int) this.number(args[2]));
                    return;
                case "FillColor":
                    this.fillColor = this.color(args[1]);
                    return;
                case "OutlineColor":
                    this.outlineColor = this.color(args[1]);
                    return;
                case "Rectangle": {
                    int x = ((int) this.number(args[1]));
                    int y = ((int) this.number(args[2]));
                    int right = ((int) this.number(args[3]));
                    int bottom = ((int) this.number(args[4]));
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
                    int cx = ((int) this.number(args[1]));
                    int cy = ((int) this.number(args[2]));
                    int radius = ((int) this.number(args[3]));
                    this.paintColor(drawing, this.fillColor, this.opacity);
                    for (int row = -radius; row <= radius; row++) {
                        int chord = ((int) Math.Sqrt(((double) radius) * ((double) radius) - ((double) row) * ((double) row)));
                        drawing.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1);
                    }
                    return;
                }
                default:
                    throw new NotSupportedException("Primitive drawing " + JavaText.of(kind));
            }
        }

        // throws Exception
        internal string color(string arg)
        {
            return (arg.Contains("::") ? JavaText.valueOf(this.property(arg.Replace("::this.gdUtil.", "::"))) : this.text(arg));
        }

        // throws Exception
        public virtual void action(string type, bool inverted, string[] parameters)
        {
            if (this.receiverDeleted) {
                return;
            }
            switch (type) {
                case "PlayingCard::PlayingCard::SetCardId":
                    this.setCardId(this.target(parameters[0]), JavaText.valueOf(this.arguments.getOrDefault(parameters[1], parameters[1])), this.number(parameters[2]));
                    return;
                case "Tween::TweenBehavior::AddObjectWidthTween2":
                case "Tween::TweenBehavior::AddObjectHeightTween2":
                    this.state.tweens.startSize(this.target(parameters[0]), this.text(parameters[2]), type.endsWith("WidthTween2"), this.number(parameters[3]), this.text(parameters[4]), this.state.sceneTime(), ((long) (1000.0 * this.number(parameters[5]))), this.truth(parameters[6]));
                    return;
                case "TextObject::ChangeColor":
                    this.target(parameters[0]).textStyle().color = GDRichText.rgb(this.text(parameters[1]));
                    return;
                case "TextObject::ShowShadow":
                    this.target(parameters[0]).textStyle().shadow = "yes".Equals(parameters[1]) || JavaOps.parseBoolean(parameters[1]);
                    return;
                case "TextObject::SetOutline": {
                    GDRichText outline = this.target(parameters[0]).textStyle();
                    outline.outline = GDRichText.rgb(this.text(parameters[1]));
                    outline.outlineWidth = ((int) this.number(parameters[2]));
                    return;
                }
                case "TextObject::SetShadow": {
                    GDRichText shadow = this.target(parameters[0]).textStyle();
                    shadow.shadowColor = GDRichText.rgb(this.text(parameters[1]));
                    shadow.distance = ((int) this.number(parameters[3]));
                    shadow.direction = this.number(parameters[4]);
                    return;
                }
                case "TextObject::Text::SetFontSize":
                    this.target(parameters[0]).textStyle().size = Math.Max(1, ((int) this.number(parameters[2])));
                    return;
                case "TextObject::String": {
                    GDGameLayer label = this.target(parameters[0]);
                    string content = this.text(parameters[2]);
                    label.setText(("+".Equals(parameters[1]) ? JavaText.of(label.Text()) + JavaText.of(content) : content));
                    return;
                }
                case "TiledSpriteObject::Opacity":
                case "SetX":
                case "SetY": {
                    string eventAction = (type.Equals("SetX") ? "MettreX" : (type.Equals("SetY") ? "MettreY" : (type.Equals("TiledSpriteObject::Opacity") ? "Opacity" : type)));
                    string[] actionArgs = Arrays.copyOf(parameters, parameters.Length);
                    if (type.Equals("SetX") || type.Equals("SetY")) {
                        actionArgs[2] = JavaText.valueOf(this.number(parameters[2]));
                    }
                    GDInstruction action = new GDInstruction(this.scene, this.game, new BasicArrayList[0], eventAction, false, actionArgs);
                    action.arguments.putAll(this.arguments);
                    action.execute();
                    return;
                }
                case "RotateTowardAngle": {
                    GDGameLayer turning = this.target(parameters[0]);
                    double difference = global::java.lang.JavaMath.IEEEremainder(this.number(parameters[1]) - turning.gdObject.Angle(), 360.0);
                    double speedLimit = JavaOps.abs(this.number(parameters[2]));
                    double maxTurn = (speedLimit == 0.0 ? 180 : speedLimit * this.util.TimeDelta());
                    this.state.eventForces.rotate(turning, Math.Max(-maxTurn, Math.Min(maxTurn, difference)));
                    return;
                }
                case "SetAngle": {
                    GDGameLayer rotated = this.target(parameters[0]);
                    rotated.gdObject.setAngle(((short) global::java.lang.JavaMath.round(this.number(parameters[2]))), rotated);
                    return;
                }
                case "AddForceTowardPosition":
                case "RotateTowardPosition": {
                    GDGameLayer aimed = this.target(parameters[0]);
                    double dx = this.number(parameters[1]) - aimed.gdObject.CenterX();
                    double dy = this.number(parameters[2]) - aimed.gdObject.CenterY();
                    if (dx == 0.0 && dy == 0.0) {
                        return;
                    }
                    double direction = ((Math.Atan2(dy, dx)) * 57.29577951308232);
                    if ("AddForceTowardPosition".Equals(type)) {
                        this.state.eventForces.add(aimed, direction, this.number(parameters[3]));
                    } else {
                        double current = aimed.gdObject.Angle();
                        double speed = JavaOps.abs(this.number(parameters[3]));
                        double limit = (speed == 0.0 ? 180 : speed * this.util.TimeDelta());
                        double turn = global::java.lang.JavaMath.IEEEremainder(direction - current, 360);
                        aimed.gdObject.setAngle(((short) global::java.lang.JavaMath.round(current + Math.Max(-limit, Math.Min(limit, turn)))), aimed);
                    }
                    return;
                }
                case "AddForceAL":
                    this.state.eventForces.add(this.target(parameters[0]), this.number(parameters[1]), this.number(parameters[2]));
                    return;
                case "ClearForces":
                case "Arreter":
                    this.state.eventForces.stop(this.target(parameters[0]));
                    return;
                case "SetNumberVariable":
                    if (this.hasBehaviorField(parameters[0])) {
                        this.assign(this.target("Object").gdObject, this.fieldPath(parameters[0]), parameters[1], parameters[2]);
                        return;
                    }
                    this.assign(parameters[0], parameters[1], parameters[2]);
                    return;
                case "SetBooleanVariable":
                    if (this.hasBehaviorField(parameters[0])) {
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), this.truth(parameters[1]));
                        return;
                    }
                    break;
                case "SetStringVariable":
                    if (!this.hasBehaviorField(parameters[0]) && "=".Equals(parameters[1])) {
                        this.variables.set(this.scene, this.indexedPath(parameters[0]), this.text(parameters[2]));
                        return;
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        string prefix_swtLocal12 = ("+".Equals(parameters[1]) ? JavaText.valueOf(this.behaviorField(parameters[0])) : "");
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), JavaText.of(prefix_swtLocal12) + this.text(parameters[2]));
                        return;
                    }
                    break;
                case "PlaySound":
                    this.game.playExtensionSound(parameters[1]);
                    return;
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
                    string operation = ("CopyArgumentToVariable".Equals(type) ? "CopyArgumentToVariable2" : type);
                    bool copyOut = type.Equals("CopyVariableToArgument") || type.Equals("CopyVariableToArgument2");
                    string[] operands = (copyOut ? new string[] { parameters[0], this.indexedPath(parameters[1]) } : parameters);
                    GDInstruction instruction = new GDInstruction(this.scene, this.game, new BasicArrayList[0], operation, false, operands);
                    instruction.arguments.putAll(this.arguments);
                    instruction.execute();
                    return;
                }
                case "ResetTimer":
                    this.state.resetTimer(this.text(parameters[1]));
                    return;
                case "RemoveTimer":
                    this.state.removeTimer(this.text(parameters[1]));
                    return;
                case "ModVarGlobal":
                    this.assign(this.game, this.indexedPath(parameters[0]), parameters[1], parameters[2]);
                    return;
                case "ModVarGlobalTxt":
                    {
                        string path_swtLocal14 = this.indexedPath(parameters[0]);
                        string before = ("+".Equals(parameters[1]) && this.variables.has(this.game, path_swtLocal14) ? JavaText.toString(this.variables.get(this.game, path_swtLocal14)) : "");
                        this.variables.set(this.game, path_swtLocal14, JavaText.of(before) + this.text(parameters[2]));
                        return;
                    }
                case "SetGlobalVariableAsBoolean":
                    this.variables.set(this.game, this.indexedPath(parameters[0]), this.truth(parameters[1]));
                    return;
                case "ResetObjectTimer":
                    this.state.resetObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                    return;
                case "RemoveObjectTimer":
                    this.state.removeObjectTimer(this.target(parameters[0]), this.text(parameters[1]));
                    return;
                case "SetReturnBoolean":
                    this.returned = this.truth(parameters[0]);
                    this.hasReturn = true;
                    return;
                case "SetReturnString":
                    this.returned = this.text(parameters[0]);
                    this.hasReturn = true;
                    return;
                case "EnableEffect":
                case "SetEffectStringParameter": {
                    GDInstruction effect = new GDInstruction(this.scene, this.game, new BasicArrayList[0], type, false, parameters);
                    effect.arguments.putAll(this.arguments);
                    effect.execute();
                    return;
                }
                case "SetSceneVariableAsBoolean":
                    this.variables.set(this.scene, this.indexedPath(parameters[0]), this.truth(parameters[1]));
                    return;
                case "Create": {
                    string name = parameters[1];
                    if (!this.factories.containsKey(name)) {
                        throw new ArgumentException("No creation binding for " + JavaText.of(name));
                    }
                    GDGameLayer created = this.factories.get(name).create(this.state, ((int) this.number(parameters[2])), ((int) this.number(parameters[3])), this.text(parameters[4]));
                    this.layers(name).add(created);
                    this.select(name, created);
                    return;
                }
                case "ChangeWidth":
                case "ChangeHeight": {
                    GDGameLayer target = this.target(parameters[0]);
                    int size = ((int) this.number(parameters[2]));
                    if (!"=".Equals(parameters[1])) {
                        throw new NotSupportedException(JavaText.of(type) + " " + JavaText.of(parameters[1]));
                    }
                    target.gdObject.updateSize((type.Equals("ChangeWidth") ? size : target.gdObject.width), (type.Equals("ChangeHeight") ? size : target.gdObject.height));
                    target.updateSize();
                    return;
                }
                case "Delete":
                    foreach (GDGameLayer anyType in this.layers(parameters[0])) {
                        if (!anyType.isDestroyed()) {
                            anyType.setDestroyed(true);
                        }
                    }
                    this.layers(parameters[0]).clear();
                    if ("Object".Equals(parameters[0]) && this.arguments.containsKey("Behavior")) {
                        this.receiverDeleted = true;
                    }
                    this.arguments.remove(parameters[0]);
                    return;
                case "TopDownMovementBehavior::SimulateLeftKey":
                case "TopDownMovementBehavior::SimulateRightKey":
                case "TopDownMovementBehavior::SimulateUpKey":
                case "TopDownMovementBehavior::SimulateDownKey":
                    this.state.topDown.control(this.target(parameters[0]), type.substring(type.indexOf("::Simulate") + 10, type.Length - 3));
                    return;
                case "PlatformBehavior::SimulateRightKey":
                case "PlatformBehavior::SimulateLeftKey":
                    this.state.platforms.control(this.target(parameters[0]), (type.endsWith("RightKey") ? "Right" : "Left"));
                    return;
                case "PlatformBehavior::MaxSpeed":
                    this.state.platforms.setMaximumSpeed(this.target(parameters[0]), this.number(parameters[3]));
                    return;
                case "PlatformBehavior::IgnoreDefaultControls":
                    this.state.platforms.ignoreControls(this.target(parameters[0]), this.truth(parameters[2]));
                    return;
                case "PlatformBehavior::ChangePlatformType":
                    this.state.platforms.jumpThrough(this.target(parameters[0]), "Jumpthru".Equals(this.text(parameters[2])));
                    return;
                case "SetBooleanObjectVariable":
                case "SetObjectVariableAsBoolean":
                    this.variables.set(this.target(parameters[0]).gdObject, parameters[1], this.truth(parameters[2]));
                    return;
                case "SeparateFromObjects":
                    foreach (GDGameLayer other in this.layers(parameters[1])) {
                        this.separate(this.target(parameters[0]), other);
                    }
                    return;
                case "SetStringObjectVariable": {
                    GDGameLayer ownerLayer = this.target(parameters[0]);
                    string fieldName = this.indexedPath(parameters[1]);
                    string prefix_swtLocal13 = ("+".Equals(parameters[2]) && this.variables.has(ownerLayer.gdObject, fieldName) ? JavaText.valueOf(this.variables.get(ownerLayer.gdObject, fieldName)) : "");
                    this.variables.set(ownerLayer.gdObject, fieldName, JavaText.of(prefix_swtLocal13) + this.text(parameters[3]));
                    return;
                }
                case "SetNumberObjectVariable":
                case "ModVarObjet":
                    this.assign(this.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3]);
                    return;
                default:
                    break;
            }
            if (type.startsWith("PrimitiveDrawing::")) {
                this.draw(type.Substring("PrimitiveDrawing::".Length), parameters);
                return;
            }
            if (type.Equals("Montre") || type.Equals("Cache") || type.Equals("Show") || type.Equals("Hide")) {
                this.target(parameters[0]).setVisible(type.Equals("Montre") || type.Equals("Show"));
                return;
            }
            int separator = type.lastIndexOf("::");
            if (separator > 0) {
                string member = type.Substring(separator + 2);
                if (member.startsWith("SetProperty") && parameters.Length == 3) {
                    string behavior_swtLocal17 = JavaText.valueOf(this.arguments.getOrDefault(parameters[1], parameters[1]));
                    string path_swtLocal15 = this.propertyPath(behavior_swtLocal17, member.Substring("SetProperty".Length));
                    this.variables.set(this.target(parameters[0]).gdObject, path_swtLocal15, this.truth(parameters[2]));
                    return;
                }
                if (member.startsWith("SetProperty") && parameters.Length == 4) {
                    string behavior_swtLocal18 = JavaText.valueOf(this.arguments.getOrDefault(parameters[1], parameters[1]));
                    string path_swtLocal16 = this.propertyPath(behavior_swtLocal18, member.Substring("SetProperty".Length));
                    object owner = this.target(parameters[0]).gdObject;
                    if (this.variables.get(owner, path_swtLocal16) is string) {
                        this.variables.set(owner, path_swtLocal16, this.text(parameters[3]));
                    } else {
                        this.assign(owner, path_swtLocal16, parameters[2], parameters[3]);
                    }
                    return;
                }
                if (parameters.Length >= 4 && parameters[2].Equals("=")) {
                    GDNode node = this.game.extensionNode(type.Replace("::", "__") + "GDNode", this.registry);
                    object[] objects = new object[] { this, this.target(parameters[0]), parameters[1], JavaOps.doubleValueOf(this.number(parameters[3])) };
                    node.processExtensionParams(objects, new int[4], new long[4], new float[4]);
                    return;
                }
            }
            if (type.startsWith(JavaText.of(this.extension) + "::")) {
                this.dispatch(type, parameters);
                return;
            }
            throw new NotSupportedException("Extension action " + JavaText.of(type));
        }

        // throws Exception
        public virtual void setResult(string expression)
        {
            this.result = this.number(expression);
        }

    }
}


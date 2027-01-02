// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
class GDExtensionExpression : GDNode
{
    GDGlobals@ game_GDExtensionExpression;
    JObject@ registry_GDExtensionExpression;
    string[]@ names_GDExtensionExpression;
    JObject@ result_GDExtensionExpression;

    // Java field initializers run after the super constructor
    void jfields_GDExtensionExpression()
    {
    
    
    
    @this.result_GDExtensionExpression = Integer::valueOf(0);
    }
    

    GDExtensionExpression@ jinit_GDExtensionExpression(int id, GDGlobals@ game, JObject@ registry, string[]@ names)
    {
        this.jinit_GDNode(id);
        this.jfields_GDExtensionExpression();
        @this.game_GDExtensionExpression = game;
        @this.names_GDExtensionExpression = names;
        @this.registry_GDExtensionExpression = registry;
        return this;
    }
    

    bool processExtensionParams(JObject@[]@ objects, int[]@ ints, int64[]@ longs, float[]@ floats)
    {
        GDExtensionExpression_Frame@ frame = GDExtensionExpression_Frame().jinit_GDExtensionExpression_Frame(GDSceneGlobals::current(), this.game_GDExtensionExpression, this.registry_GDExtensionExpression);
        if (objects !is null && int(objects.length()) > 0 && (cast<HashMap>(objects[0]) !is null)) {
            { Iterator@ jeach0 = (cast<HashMap>(objects[0])).entrySet().iterator(); while (jeach0.hasNext()) {
                Map_Entry@ entry = cast<Map_Entry>(jeach0.next());
                if ((cast<GDGameLayer>(entry.getValue()) !is null)) {
                    auto jo1 = jstr(entry.getKey()); frame.bind(jo1, entry.getValue());
                }
            } }
        }
        for (int i = 1; i < int(this.names_GDExtensionExpression.length()); i++) {
            if (objects !is null && i < int(objects.length()) && objects[i] !is null) {
                frame.bind(this.names_GDExtensionExpression[i], objects[i]);
            } else if (ints !is null && i < int(ints.length())) {
                frame.bind(this.names_GDExtensionExpression[i], Integer::valueOf(ints[i]));
            }
        }
        try {
            if (objects !is null && int(objects.length()) > 0 && (cast<JArrayRef>(objects[0]) !is null)) {
                { auto@ jeach1 = cast<array<string[]@>>(jrefOf(objects[0])); for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
                    string[]@ entry = jeach1[jindex1];
                    frame.defaultValue(entry[0], entry[1], entry[2]);
                } }
            }
            this.evaluate(frame);
            @this.result_GDExtensionExpression = (frame.hasReturn_Frame ? frame.returned_Frame : (Double::valueOf(frame.result_GDExtensionExpression)));
            return true;
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ problem = cast<Exception>(jex0);
            jthrow(IllegalStateException().jinit_IllegalStateException(problem));
            }
            else { jthrow(jex0); }
        }
        return false;
    }
    

    void applyTo(GDInstruction@ caller, GDGameLayer@ layer, string[]@[]@ defaults)
    {
        JObject@[]@ args = array<JObject@>(int(this.names_GDExtensionExpression.length()));
        @args[0] = jboxRef(ref(@defaults));
        @args[1] = layer;
        @args[2] = jbox(caller.p(1));
        for (int i = 3; i < int(args.length()); i++) {
            string argument = caller.p(i - 1);
            if (this.numericParameter(i)) {
                @args[i] = Double::valueOf(caller.n(i - 1));
            } else {
                @args[i] = jbox(argument);
            }
        }
        this.processExtensionParams(args, array<int>(int(args.length())), array<int64>(int(args.length())), array<float>(int(args.length())));
    }
    

    bool processBehavior(GDSceneGlobals@ scene, string[]@ params, string[]@ types, int index, GDGameLayer@[]@ picks, GDExtensionObjectList@[]@ factories)
    {
        GDExtensionExpression_Frame@ frame = GDExtensionExpression_Frame().jinit_GDExtensionExpression_Frame(scene, this.game_GDExtensionExpression, this.registry_GDExtensionExpression);
        ArrayList@ layers = ArrayList().jinit_ArrayList();
        @frame.context = picks;
        frame.collect(params[0], layers);
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (index >= 0 && i != index) {
                continue;
            }
            if (int(picks.length()) > 0 && !GDExtensionExpression::contains(picks, layer) && GDExtensionExpression::hasSelection(picks, layers)) {
                continue;
            }
            JObject@[]@ args = array<JObject@>(int(this.names_GDExtensionExpression.length()));
            @args[1] = layer;
            for (int p = 1; p < int(types.length()) && p < int(params.length()); p++) {
                if ((("objectListOrEmptyIfJustDeclared" == types[p]) || ("objectList" == types[p])) && int(factories.length()) > 0) {
                    @args[p + 1] = factories[0];
                } else if (("expression" == types[p])) {
                    @args[p + 1] = Double::valueOf(frame.number(params[p]));
                } else {
                    @args[p + 1] = jbox(frame.text(params[p]));
                }
            }
            if (int(args.length()) == int(types.length()) + 2 && ("Value" == this.names_GDExtensionExpression[int(this.names_GDExtensionExpression.length()) - 1]) && int(params.length()) > int(types.length())) {
                int valueIndex = (("=" == params[int(types.length()) - 1]) ? int(types.length()) : int(types.length()) + 1);
                if (valueIndex < int(params.length())) {
                    auto jo2 = int(args.length()) - 1; @args[jo2] = Double::valueOf(frame.number(params[valueIndex]));
                }
            }
            this.processExtensionParams(args, array<int>(int(args.length())), array<int64>(int(args.length())), array<float>(int(args.length())));
        }
        return true;
    }
    

    void initializeBehavior(BasicArrayList@ layers, string behavior, string[]@[]@ defaults)
    {
        GDInstructionVariables@ variables = GDSceneGlobals::current().instructions.variables;
        string initialized = "__behavior." + behavior + ".__initialized";
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (variables.has(layer.gdObject, initialized)) {
                continue;
            }
            JObject@[]@ parameters = array<JObject@> = {jboxRef(ref(@defaults)), layer, jbox(behavior)};
            this.processExtensionParams(parameters, array<int>(3), array<int64>(3), array<float>(3));
            auto jo3 = layer.gdObject; variables.set(jo3, initialized, Boolean::valueOf(true));
        }
    }
    

    void stepBehavior(BasicArrayList@ layers, string behavior, string[]@[]@ defaults)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (!GDSceneGlobals::current().instructions.enabled(layer, behavior)) {
                continue;
            }
            JObject@[]@ parameters = array<JObject@> = {jboxRef(ref(@defaults)), layer, jbox(behavior)};
            this.processExtensionParams(parameters, array<int>(3), array<int64>(3), array<float>(3));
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
    

    void evaluate(GDExtensionExpression_Frame@ frame)
    {
        jthrow(UnsupportedOperationException().jinit_UnsupportedOperationException("Missing expression body"));
    }
    

    JObject@ getReturnValue()
    {
        return this.result_GDExtensionExpression;
    }
}

namespace GDExtensionExpression
{
    

    bool contains(GDGameLayer@[]@ picks, GDGameLayer@ layer)
    {
        { auto@ jeach2 = picks; for (uint jindex2 = 0; jindex2 < jeach2.length(); jindex2++) {
            GDGameLayer@ picked = jeach2[jindex2];
            if (picked is layer) {
                return true;
            }
        } }
        return false;
    }
    

    bool hasSelection(GDGameLayer@[]@ picks, ArrayList@ layers)
    {
        { auto@ jeach3 = picks; for (uint jindex3 = 0; jindex3 < jeach3.length(); jindex3++) {
            GDGameLayer@ picked = jeach3[jindex3];
            if (layers.contains(picked)) {
                return true;
            }
        } }
        return false;
    }
}

class GDExtensionExpression_Frame : GDInstructionOperands
{
    HashMap@ groups_Frame;
    HashMap@ factories_Frame;
    int iterationCount_Frame;
    double result_GDExtensionExpression;
    JObject@ returned_Frame;
    bool hasReturn_Frame;
    bool receiverDeleted_Frame;
    JObject@ registry_GDExtensionExpression;
    string extension;
    string behaviorType;
    int opacity_Frame;
    int outlineOpacity_Frame;
    int outlineWidth_Frame;
    string fillColor_Frame;
    string outlineColor_Frame;

    // Java field initializers run after the super constructor
    void jfields_GDExtensionExpression_Frame()
    {
        @this.groups_Frame = HashMap().jinit_HashMap();
        @this.factories_Frame = HashMap().jinit_HashMap();
        
        
        @this.returned_Frame = Integer::valueOf(0);
        
        
        
        this.extension = "";
        this.behaviorType = "";
        this.opacity_Frame = 255;
        this.outlineOpacity_Frame = 255;
        
        this.fillColor_Frame = "255;255;255";
        this.outlineColor_Frame = "0;0;0";
    }
        

        bool canContinue()
        {
            if (++this.iterationCount_Frame > 1000000) {
                jthrow(IllegalStateException().jinit_IllegalStateException("Extension loop did not finish"));
            }
            return true;
        }
        

        int repetitions(string expression)
        {
            return Math::max(0, int(jdoubleToInt(this.number(expression))));
        }
        

        string indexedPath(string path)
        {
            int start = String::indexOf(path, uint16('['));
            if (start < 0) {
                return path;
            }
            StringBuilder@ result = StringBuilder().jinit_StringBuilder(String::substring(path, 0, start));
            while (start >= 0) {
                int end = String::indexOf(path, uint16(']'), start + 1);
                if (end < 0) {
                    jthrow(IllegalArgumentException().jinit_IllegalArgumentException(path));
                }
                string key = String::substring(path, start + 1, end);
                if (String::contains(key, "GetArgumentAsString(")) {
                    auto jo4 = result.append(uint16('.')); jo4.append(this.text(key));
                } else if ((cast<JString>(this.arguments.get(jbox(key))) !is null)) {
                    auto jo5 = result.append(uint16('.')); jo5.append(this.arguments.get(jbox(key)));
                } else {
                    auto jo6 = result.append(uint16('.')); jo6.append(int(jdoubleToInt(this.number(key))));
                }
                start = String::indexOf(path, uint16('['), end + 1);
                result.append(path, end + 1, (start < 0 ? int(path.length()) : start));
            }
            return result.toString();
        }
        

        GDExtensionExpression_Frame@ jinit_GDExtensionExpression_Frame(GDSceneGlobals@ scene, GDGlobals@ game, JObject@ registry)
        {
            this.jinit_GDInstructionOperands(scene, game);
            this.jfields_GDExtensionExpression_Frame();
            @this.registry_GDExtensionExpression = registry;
            return this;
        }
        

        void bind(string name, JObject@ value)
        {
            ArrayList@ layers = ArrayList().jinit_ArrayList();
            if ((cast<GDExtensionObjectList>(value) !is null)) {
                GDExtensionObjectList@ factory = cast<GDExtensionObjectList>(value);
                this.factories_Frame.put(jbox(name), factory);
                this.bind(name, factory.instances);
                return;
            }
            if ((cast<BasicArrayList>(value) !is null)) {
                BasicArrayList@ group = cast<BasicArrayList>(value);
                for (int i = 0; i < group.size(); i++) {
                    layers.add(cast<GDGameLayer>(group.get(i)));
                }
            } else if ((cast<JArrayRef>(value) !is null)) {
                { auto@ jeach4 = cast<array<GDGameLayer@>>(jrefOf(value)); for (uint jindex4 = 0; jindex4 < jeach4.length(); jindex4++) {
                    GDGameLayer@ layer = jeach4[jindex4];
                    if (layer !is null) {
                        layers.add(layer);
                    }
                } }
            } else if ((cast<GDGameLayer>(value) !is null)) {
                layers.add(cast<GDGameLayer>(value));
            } else {
                this.arguments.put(jbox(name), value);
                return;
            }
            this.groups_Frame.put(jbox(name), layers);
            if (!layers.isEmpty()) {
                this.select(name, cast<GDGameLayer>(layers.get(0)));
            }
        }
        

        ArrayList@ layers(string name)
        {
            if (!this.groups_Frame.containsKey(jbox(name))) {
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("No object argument " + name));
            }
            return (cast<ArrayList>(this.groups_Frame.get(jbox(name))));
        }
        

        ArrayList@ snapshot(string name)
        {
            return ArrayList().jinit_ArrayList(this.layers(name));
        }
        

        void select(string name, GDGameLayer@ layer)
        {
            this.arguments.put(jbox(name), layer);
        }
        

        void collect(string name, ArrayList@ list)
        {
            if (this.groups_Frame.containsKey(jbox(name))) {
                list.clear();
                if ((cast<GDGameLayer>(this.arguments.get(jbox(name))) !is null)) {
                    list.add(cast<GDGameLayer>(this.arguments.get(jbox(name))));
                }
            } else {
                GDInstructionOperands::collect(name, list);
            }
        }
        

        int countInstances(string name, bool picked)
        {
            if (this.groups_Frame.containsKey(jbox(name))) {
                return (cast<ArrayList>(this.groups_Frame.get(jbox(name)))).size();
            }
            return GDInstructionOperands::countInstances(name, picked);
        }
        

        ArrayList@ childKeys(string source)
        {
            ArrayList@ keys = ArrayList().jinit_ArrayList();
            JObject@ container = this.variables.get(this.scene, source);
            if ((cast<Map>(container) !is null)) {
                { Iterator@ jeach5 = (cast<Map>(container)).keySet().iterator(); while (jeach5.hasNext()) {
                    JObject@ key = jeach5.next();
                    keys.add(jbox(jstr(key)));
                } }
            } else if (jclass_isArray(jClassName(container))) {
                for (int i = 0; i < Array::getLength(container); i++) {
                    keys.add(jbox(Integer::toString(i)));
                }
            }
            return keys;
        }
        

        void bindChild(string source, string key, string keyName, string valueName)
        {
            JObject@ container = this.variables.get(this.scene, source);
            JObject@ child = ((cast<Map>(container) !is null) ? (cast<Map>(container)).get(jbox(key)) : Array::get(container, Integer::parseInt(key)));
            if (!keyName.isEmpty()) {
                this.arguments.put(jbox(keyName), jbox(key));
            }
            if (!valueName.isEmpty()) {
                this.arguments.put(jbox(valueName), child);
            }
        }
        

        void animateClones()
        {
            GDGameLayer@ source = this.target("Object");
            if (source.isDestroyed()) {
                return;
            }
            GDShadowClones@ shadows = cast<GDShadowClones>(this.state.shadows.get(source));
            if (shadows is null) {
                @shadows = GDShadowClones().jinit_GDShadowClones(source);
                this.state.shadows.put(source, shadows);
            }
            auto jo7 = this.state; auto jo8 = cast<GDExtensionObjectList>(this.factories_Frame.get(jbox("Clone"))); auto jo9 = int(jdoubleToInt(this.number("ClonesCount"))); auto jo10 = int(jdoubleToInt(this.number("FramesGap"))); auto jo11 = this.number("OpacityStart"); auto jo12 = this.number("OpacityEnd"); auto jo13 = this.number("ScaleEnd"); auto jo14 = Boolean::TRUE.equals(this.behaviorField("MatchScaleX")); auto jo15 = Boolean::TRUE.equals(this.behaviorField("MatchScaleY")); auto jo16 = Boolean::TRUE.equals(this.behaviorField("MatchAngle")); auto jo17 = Boolean::TRUE.equals(this.behaviorField("MatchAnimation")); auto jo18 = Boolean::TRUE.equals(this.behaviorField("MatchAnimationFrame")); auto jo19 = Boolean::TRUE.equals(this.behaviorField("MatchHorizontalFlip")); shadows.animate(jo7, jo8, jo9, jo10, jo11, jo12, jo13, jo14, jo15, jo16, jo17, jo18, jo19, Boolean::TRUE.equals(this.behaviorField("MatchVerticalFlip")));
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
            { Iterator@ jeach6 = this.layers("Object").iterator(); while (jeach6.hasNext()) {
                GDGameLayer@ layer = cast<GDGameLayer>(jeach6.next());
                double z = jdiv((3.0 * height), (double(layer.gdObject.Y()) - offsetY) * 4.0);
                double x = (width == 0 ? jdiv(width, (double(layer.gdObject.X()) - offsetX)) : (double(layer.gdObject.X()) - offsetX) / width) - 0.5 * z;
                double y = -x - z;
                double column = Math::floor(x + 0.5);
                double row = Math::floor(z + 0.5);
                double diagonal = Math::floor(y + 0.5);
                double dx = Math::abs(column - x);
                double dy = Math::abs(diagonal - y);
                double dz = Math::abs(row - z);
                if (dx > dy && dz < dx) {
                    column = -diagonal - row;
                } else if (dy <= dz) {
                    row = -column - diagonal;
                }
                int px = int(Math::round((column + row * 0.5) * width + offsetX));
                int py = int(Math::round(row * (6755399441055744.0 / 1125899906842624.0 / 8.0) * height + offsetY));
                layer.setPosition(px, py, layer.getZP());
                layer.updateGDObject(0);
            } }
        }
        

        void setNoiseFrequency()
        {
            string name = this.extension + "/" + jstr(this.arguments.get(jbox("Name")));
            this.state.noiseFrequencies.put(jbox(name), Double::valueOf(Double::parseDouble(jstr(this.arguments.get(jbox("Frequency"))))));
        }
        

        void readNoiseFrequency()
        {
            string name = this.extension + "/" + jstr(this.arguments.get(jbox("Name")));
            this.result_GDExtensionExpression = (cast<JDouble>(this.state.noiseFrequencies.getOrDefault(jbox(name), Double::valueOf(0.0)))).doubleValue();
        }
        

        void assign(string path, string op, string source)
        {
            auto jo20 = this.scene; this.assign(jo20, this.indexedPath(path), op, source);
        }
        

        void assign(JObject@ owner, string path, string op, string source)
        {
            double right = this.number(source);
            if (("=" == op)) {
                this.variables.set(owner, path, Double::valueOf(right));
                return;
            }
            double left = (this.variables.has(owner, path) ? (cast<Number>(this.variables.get(owner, path))).doubleValue() : 0);
            { string jswitch0 = op; int jcase0 = -1;
            if (jswitch0 == "+") { jcase0 = 0; } else if (jswitch0 == "-") { jcase0 = 1; } else if (jswitch0 == "*") { jcase0 = 2; } else if (jswitch0 == "/") { jcase0 = 3; }
            switch (jcase0) {
            case 0:
                    this.variables.set(owner, path, Double::valueOf(left + right));
                    break;
            case 1:
                    this.variables.set(owner, path, Double::valueOf(left - right));
                    break;
            case 2:
                    this.variables.set(owner, path, Double::valueOf(left * right));
                    break;
            case 3:
                    this.variables.set(owner, path, Double::valueOf((right == 0 ? jdiv(right, left) : left / right)));
                    break;
            default:
                    jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Assignment " + op));
            } }
        }
        

        bool firstStep(string event)
        {
            GDGameLayer@ layer = this.target("Object");
            string key = this.propertyPath(jstr(this.arguments.get(jbox("Behavior"))), "firstStep" + event);
            if (this.variables.has(layer.gdObject, key)) {
                return false;
            }
            this.variables.set(layer.gdObject, key, Boolean::TRUE);
            return true;
        }
        

        double timerSeconds(string[]@ params)
        {
            auto jo21 = this.state; auto jo22 = this.target(params[0]); return jo21.objectSeconds(jo22, this.text(params[1]));
        }
        

        JObject@ dispatch(string type, string[]@ parameters)
        {
            GDNode@ function = this.game.extensionNode(String::replace(type, "::", "__") + "GDNode", this.registry_GDExtensionExpression);
            bool callerSlot = (cast<GDExtensionExpression>(function) !is null) && String::indexOf(type, "::") == String::lastIndexOf(type, "::") && int(parameters.length()) > int((cast<GDExtensionExpression>(function)).names_GDExtensionExpression.length()) && (cast<GDGameLayer>(this.arguments.get(jbox(parameters[0]))) !is null);
            int start = (int(parameters.length()) > 0 && (parameters[0].isEmpty() || callerSlot) ? 1 : 0);
            JObject@[]@ args = array<JObject@>(int(parameters.length()) + 1);
            for (int i = start; i < int(parameters.length()); i++) {
                string token = parameters[i];
                int dot = String::indexOf(token, uint16('.'));
                if (this.factories_Frame.containsKey(jbox(token))) {
                    @args[i - start + 1] = cast<GDExtensionObjectList>(this.factories_Frame.get(jbox(token)));
                } else if (dot > 0 && (cast<Map>(this.arguments.get(jbox(String::substring(token, 0, dot)))) !is null)) {
                    auto jo23 = this.arguments.get(jbox(String::substring(token, 0, dot))); @args[i - start + 1] = this.variables.get(jo23, String::substring(token, dot + 1));
                } else if (this.arguments.containsKey(jbox(token))) {
                    @args[i - start + 1] = this.arguments.get(jbox(token));
                } else if ((cast<GDExtensionExpression>(function) !is null) && (cast<GDExtensionExpression>(function)).numericParameter(i - start + 1) && !token.isEmpty()) {
                    @args[i - start + 1] = Double::valueOf(this.number(token));
                } else if (String::contains(token, "::")) {
                    @args[i - start + 1] = this.property(String::replace(token, "::this.gdUtil.", "::"));
                } else {
                    @args[i - start + 1] = jbox(this.text(token));
                }
            }
            if ((cast<GDExtensionExpression>(function) !is null)) {
                GDExtensionExpression@ action = cast<GDExtensionExpression>(function);
                string getterName = action.operatorGetter();
                if (!getterName.isEmpty() && int(args.length()) > 2 && int(parameters.length()) >= start + 2) {
                    string operator = parameters[start];
                    double operand = this.number(parameters[start + 1]);
                    int target = int(action.names_GDExtensionExpression.length()) - 1;
                    System::arraycopy(@args, 3, @args, 1, target - 1);
                    double value = operand;
                    if (!("=" == operator)) {
                        GDNode@ getter = this.game.extensionNode(getterName, this.registry_GDExtensionExpression);
                        getter.processExtensionParams(args, array<int>(int(args.length())), array<int64>(int(args.length())), array<float>(int(args.length())));
                        double previous = (cast<Number>(getter.getReturnValue())).doubleValue();
                        { string jswitch1 = operator; int jcase1 = -1;
                        if (jswitch1 == "+") { jcase1 = 0; } else if (jswitch1 == "-") { jcase1 = 1; } else if (jswitch1 == "*") { jcase1 = 2; } else if (jswitch1 == "/") { jcase1 = 3; }
                        switch (jcase1) {
                        case 0:
                                value = previous + operand;
                                break;
                        case 1:
                                value = previous - operand;
                                break;
                        case 2:
                                value = previous * operand;
                                break;
                        case 3:
                                value = (operand == 0 ? jdiv(operand, previous) : previous / operand);
                                break;
                        default:
                                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unsupported operator " + operator));
                        } }
                    }
                    @args[target] = Double::valueOf(value);
                }
            }
            function.processExtensionParams(args, array<int>(int(args.length())), array<int64>(int(args.length())), array<float>(int(args.length())));
            return function.getReturnValue();
        }
        

        bool condition(string type, bool inverted, string[]@ parameters)
        {
            if (this.receiverDeleted_Frame) {
                return false;
            }
            if (String::startsWith(type, "PlayingCard::PlayingCard::Check")) {
                auto jo24 = this.target(parameters[0]); return inverted != this.checkCard(jo24, type, jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1]))), parameters[2]);
            }
            if (("GlobalVolume" == type)) {
                auto jo25 = this.game.masterVolume(); auto jo26 = parameters[1]; return inverted != GDInstructionOperands::compare(jo25, jo26, this.number(parameters[2]));
            }
            if (("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type)) {
                auto jo27 = this.target(parameters[0]); return inverted != this.state.justSwitched(jo27, String::endsWith(type, "BeenChecked"));
            }
            if (("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type)) {
                GDGameLayer@ button = this.target(parameters[0]);
                int jo28; return inverted != (button.isVisible() && (((jo28 = this.util.MouseX()) == jo28 || true) && this.state.hovered(button, jo28, this.util.MouseY())));
            }
            if (("ObjectTimer" == type)) {
                return inverted != (this.timerSeconds(parameters) > this.number(parameters[2]));
            }
            if (("CompareObjectTimer" == type)) {
                auto jo29 = this.timerSeconds(parameters); auto jo30 = parameters[2]; return inverted != GDInstructionOperands::compare(jo29, jo30, this.number(parameters[3]));
            }
            { string jswitch2 = type; int jcase2 = -1;
            switch (int(jswitch2.length())) {
            case 9: if (jswitch2 == "VarGlobal") { jcase2 = 0; } break;
            case 14: if (jswitch2 == "NumberVariable") { jcase2 = 1; } else if (jswitch2 == "StringVariable") { jcase2 = 13; } else if (jswitch2 == "BoundingBoxTop") { jcase2 = 33; } break;
            case 41: if (jswitch2 == "BuiltinCommonInstructions::CompareNumbers") { jcase2 = 2; } break;
            case 17: if (jswitch2 == "BehaviorActivated") { jcase2 = 3; } else if (jswitch2 == "CompareObjectText") { jcase2 = 8; } else if (jswitch2 == "BoundingBoxBottom") { jcase2 = 34; } break;
            case 5: if (jswitch2 == "Speed") { jcase2 = 4; } break;
            case 7: if (jswitch2 == "Vitesse") { jcase2 = 5; } break;
            case 18: if (jswitch2 == "MouseButtonPressed") { jcase2 = 6; } else if (jswitch2 == "TextObject::String") { jcase2 = 9; } else if (jswitch2 == "KeyFromTextPressed") { jcase2 = 18; } else if (jswitch2 == "BoundingBoxCenterX") { jcase2 = 29; } else if (jswitch2 == "BoundingBoxCenterY") { jcase2 = 32; } break;
            case 16: if (jswitch2 == "IsCursorOnObject") { jcase2 = 7; } else if (jswitch2 == "BoundingBoxRight") { jcase2 = 31; } break;
            case 8: if (jswitch2 == "VarObjet") { jcase2 = 10; } else if (jswitch2 == "FlippedY") { jcase2 = 22; } else if (jswitch2 == "FlippedX") { jcase2 = 24; } else if (jswitch2 == "Distance") { jcase2 = 25; } break;
            case 20: if (jswitch2 == "VariableChildExists2") { jcase2 = 11; } else if (jswitch2 == "PickedInstancesCount") { jcase2 = 35; } else if (jswitch2 == "GetArgumentAsBoolean") { jcase2 = 39; } break;
            case 15: if (jswitch2 == "BooleanVariable") { jcase2 = 12; } else if (jswitch2 == "BoundingBoxLeft") { jcase2 = 30; } break;
            case 23: if (jswitch2 == "CompareArgumentAsString") { jcase2 = 14; } else if (jswitch2 == "ObjectVariableAsBoolean") { jcase2 = 26; } break;
            case 26: if (jswitch2 == "TiledSpriteObject::Opacity") { jcase2 = 15; } break;
            case 22: if (jswitch2 == "SceneVariableAsBoolean") { jcase2 = 16; } break;
            case 11: if (jswitch2 == "DepartScene") { jcase2 = 17; } else if (jswitch2 == "CollisionNP") { jcase2 = 20; } break;
            case 19: if (jswitch2 == "KeyFromTextReleased") { jcase2 = 19; } break;
            case 48: if (jswitch2 == "FlippableCapability::FlippableBehavior::FlippedY") { jcase2 = 21; } else if (jswitch2 == "FlippableCapability::FlippableBehavior::FlippedX") { jcase2 = 23; } break;
            case 4: if (jswitch2 == "PosX") { jcase2 = 27; } else if (jswitch2 == "PosY") { jcase2 = 28; } break;
            case 63: if (jswitch2 == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") { jcase2 = 36; } break;
            case 25: if (jswitch2 == "PlatformBehavior::CanJump") { jcase2 = 37; } break;
            case 27: if (jswitch2 == "PlatformBehavior::IsJumping") { jcase2 = 38; } break; }
            switch (jcase2) {
            case 0: {
                    auto jo31 = this.numericVariable(this.game, this.indexedPath(parameters[0])); auto jo32 = parameters[1]; return inverted != GDInstructionOperands::compare(jo31, jo32, this.number(parameters[2]));
                }
            case 1:
            case 2: {
                    auto jo33 = this.number(parameters[0]); auto jo34 = parameters[1]; return inverted != GDInstructionOperands::compare(jo33, jo34, this.number(parameters[2]));
                }
            case 3: {
                    auto jo35 = this.target(parameters[0]); return inverted != this.state.enabled(jo35, jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1]))));
                }
            case 4:
            case 5: {
                    auto jo36 = this.state.eventForces.speed(this.target(parameters[0])); auto jo37 = parameters[1]; return inverted != GDInstructionOperands::compare(jo36, jo37, this.number(parameters[2]));
                }
            case 6:
                    return inverted != this.state.pointerDown();
            case 7: {
                    auto jo38 = this.target(parameters[0]); auto jo39 = this.util.MouseX(); return inverted != this.state.hovered(jo38, jo39, this.util.MouseY());
                }
            case 8:
            case 9: {
                    auto jo40 = this.target(parameters[0]).Text(); auto jo41 = String::compareTo(jo40, this.text(parameters[2])); return inverted != GDInstructionOperands::compare(jo41, parameters[1], 0);
                }
            case 10: {
                    GDGameLayer@ layer = this.target(parameters[0]);
                    string path = this.indexedPath(parameters[1]);
                    JObject@ current = (this.variables.has(layer.gdObject, path) ? this.variables.get(layer.gdObject, path) : Integer::valueOf(0));
                    string numericText = String::trim(jstr(current));
                    double number = (numericText.isEmpty() ? 0 : Double::parseDouble(numericText));
                    auto jo42 = parameters[2]; return inverted != GDInstructionOperands::compare(number, jo42, this.number(parameters[3]));
                }
            case 11:
                    if (this.arguments.containsKey(jbox(parameters[0]))) {
                        auto jo43 = this.arguments.get(jbox(parameters[0])); return inverted != this.variables.has(jo43, this.text(parameters[1]));
                    }
                    break;
            case 12:
                    if (String::contains(parameters[0], "[")) {
                        auto jo44 = this.scene; return inverted != (Boolean::TRUE.equals(this.variables.get(jo44, this.indexedPath(parameters[0]))) == this.truth(parameters[1]));
                    }
                    if (this.arguments.containsKey(jbox(parameters[0]))) {
                        return inverted != (this.truth(jstr(this.arguments.get(jbox(parameters[0])))) == this.truth(parameters[1]));
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        return inverted != (Boolean::TRUE.equals(this.behaviorField(parameters[0])) == this.truth(parameters[1]));
                    }
                    break;
            case 13: {
                    if (this.arguments.containsKey(jbox(parameters[0])) || this.hasBehaviorField(parameters[0])) {
                        JObject@ source = (this.arguments.containsKey(jbox(parameters[0])) ? this.arguments.get(jbox(parameters[0])) : this.behaviorField(parameters[0]));
                        auto jo45 = jstr(source); auto jo46 = String::compareTo(jo45, this.text(parameters[2])); return inverted != GDInstructionOperands::compare(jo46, parameters[1], 0);
                    }
                    break;
                }
            case 14: {
                    string argument = jstr(this.arguments.getOrDefault(jbox(this.text(parameters[0])), jbox("")));
                    auto jo47 = String::compareTo(argument, this.text(parameters[2])); return inverted != GDInstructionOperands::compare(jo47, parameters[1], 0);
                }
            case 15: {
                    auto jo48 = this.target(parameters[0]).gdObject.opacity; auto jo49 = parameters[1]; return inverted != GDInstructionOperands::compare(jo48, jo49, this.number(parameters[2]));
                }
            case 16:
                    return inverted != (Boolean::TRUE.equals(this.variables.get(this.scene, parameters[0])) == this.truth(parameters[1]));
            case 17:
                    return inverted != this.state.sceneStarted;
            case 18: {
                    auto jo50 = this.state; return inverted != jo50.held(this.text(parameters[1]));
                }
            case 19: {
                    auto jo51 = this.state; return inverted != jo51.justReleased(this.text(parameters[1]));
                }
            case 20:
                    return inverted != this.collides(parameters[0], parameters[1]);
            case 21:
            case 22:
                    return inverted != (this.target(parameters[0]).gdObject.scaleY < 0);
            case 23:
            case 24:
                    return inverted != (this.target(parameters[0]).gdObject.scaleX < 0);
            case 25: {
                    double dx = this.number(parameters[0] + ".CenterX()") - this.number(parameters[1] + ".CenterX()");
                    double dy = this.number(parameters[0] + ".CenterY()") - this.number(parameters[1] + ".CenterY()");
                    return inverted != (Math::hypot(dx, dy) <= this.number(parameters[2]));
                }
            case 26: {
                    JObject@ flag = this.variables.get(this.target(parameters[0]).gdObject, parameters[1]);
                    return inverted != (Boolean::TRUE.equals(flag) == this.truth(parameters[2]));
                }
            case 27:
            case 28: {
                    double position = this.number(parameters[0] + "." + String::substring(type, 3) + "()");
                    auto jo52 = parameters[1]; return inverted != GDInstructionOperands::compare(position, jo52, this.number(parameters[2]));
                }
            case 29:
            case 30:
            case 31:
            case 32:
            case 33:
            case 34: {
                    auto jo53 = GDInstructionOperands::property(this.target(parameters[0]).gdObject, type); auto jo54 = parameters[1]; return inverted != GDInstructionOperands::compare(jo53, jo54, this.number(parameters[2]));
                }
            case 35: {
                    auto jo55 = this.layers(parameters[0]).size(); auto jo56 = parameters[1]; return inverted != GDInstructionOperands::compare(jo55, jo56, this.number(parameters[2]));
                }
            case 36:
                    return inverted != this.scene.instructions.platforms.moving(this.target(parameters[0]));
            case 37:
                    return inverted != this.state.platforms.canJump(this.target(parameters[0]));
            case 38:
                    return inverted != this.state.platforms.jumping(this.target(parameters[0]));
            case 39:
                    return inverted != this.truth(jstr(this.arguments.get(jbox(GDInstructionOperands::unquote(parameters[0])))));
            default:
                    break;
            } }
            if ((type == "LayerVisible")) {
                GDGameLayer@ layer = this.target("Object");
                string jo57; return inverted != (layer.isVisible() && (((jo57 = layer.gdObject.gdLayerName) == jo57 || true) && (jo57 == this.text(parameters[1]))));
            }
            if ((type == "Visible")) {
                return inverted != this.target(parameters[0]).isVisible();
            }
            if ((type == "SourisX") || (type == "SourisY")) {
                string layer = this.text(parameters[3]);
                double coordinate = double(((type == "SourisX") ? this.util.MouseX() + this.state.cameraLeft(layer) : this.util.MouseY() + this.state.cameraTop(layer)));
                auto jo58 = parameters[1]; return inverted != GDInstructionOperands::compare(coordinate, jo58, this.number(parameters[2]));
            }
            if ((type == "SourisBouton")) {
                return inverted != this.state.touchStarted;
            }
            if ((type == "Egal")) {
                auto jo59 = this.number(parameters[0]); auto jo60 = parameters[1]; return inverted != GDInstructionOperands::compare(jo59, jo60, this.number(parameters[2]));
            }
            int property = String::lastIndexOf(type, "::Property");
            if (property > 0) {
                auto jo61 = jstr(this.arguments.get(jbox(parameters[1]))); string name = this.propertyPath(jo61, String::substring(type, property + 10));
                JObject@ value = this.variables.get(this.target(parameters[0]).gdObject, name);
                if (int(parameters.length()) == 2) {
                    return inverted != Boolean::TRUE.equals(value);
                }
                if ((cast<JString>(value) !is null)) {
                    auto jo62 = String::compareTo((jstringOf(value)), this.text(parameters[3])); return inverted != GDInstructionOperands::compare(jo62, parameters[2], 0);
                }
                auto jo63 = parameters[2]; return inverted != GDInstructionOperands::compare((cast<Number>(value)).doubleValue(), jo63, this.number(parameters[3]));
            }
            if (String::startsWith(type, this.extension + "::")) {
                return inverted != Boolean::TRUE.equals(this.dispatch(type, parameters));
            }
            if (("VarScene" == type)) {
                if (String::endsWith(parameters[0], "]")) {
                    auto jo64 = this.number(parameters[0]); auto jo65 = parameters[1]; return inverted != GDInstructionOperands::compare(jo64, jo65, this.number(parameters[2]));
                }
                string path = this.indexedPath(parameters[0]);
                JObject@ left = (this.variables.has(this.scene, path) ? this.variables.get(this.scene, path) : Integer::valueOf(0));
                auto jo66 = parameters[1]; return inverted != GDInstructionOperands::compare((cast<Number>(left)).doubleValue(), jo66, this.number(parameters[2]));
            }
            if (("Angle" == type)) {
                GDGameLayer@ layer = cast<GDGameLayer>(this.arguments.get(jbox(parameters[0])));
                auto jo67 = layer.gdObject.Angle(); auto jo68 = parameters[1]; return inverted != GDInstructionOperands::compare(jo67, jo68, this.number(parameters[2]));
            }
            GDInstruction@ instruction = GDInstruction().jinit_GDInstruction(this.scene, this.game, array<BasicArrayList@>(0), type, inverted, parameters);
            instruction.arguments.putAll(this.arguments);
            return instruction.execute();
        }
        

        bool truth(string value)
        {
            return String::equalsIgnoreCase("true", value) || String::equalsIgnoreCase("yes", value) || ("1" == value);
        }
        

        bool overlap(GDGameLayer@ a, GDGameLayer@ b)
        {
            return a !is b && a.gdObject.X() < b.gdObject.X2() && a.gdObject.X2() > b.gdObject.X() && a.gdObject.Y() < b.gdObject.Y2() && a.gdObject.Y2() > b.gdObject.Y();
        }
        

        bool collides(string first, string second)
        {
            if (!this.arguments.containsKey(jbox(first))) {
                return false;
            }
            GDGameLayer@ a = this.target(first);
            { Iterator@ jeach7 = this.layers(second).iterator(); while (jeach7.hasNext()) {
                GDGameLayer@ b = cast<GDGameLayer>(jeach7.next());
                if (this.overlap(a, b)) {
                    return true;
                }
            } }
            return false;
        }
        

        void separate(GDGameLayer@ a, GDGameLayer@ b)
        {
            if (!this.overlap(a, b)) {
                return;
            }
            int left = b.gdObject.X() - a.gdObject.X2();
            int right = b.gdObject.X2() - a.gdObject.X();
            int top = b.gdObject.Y() - a.gdObject.Y2();
            int bottom = b.gdObject.Y2() - a.gdObject.Y();
            int dx = (Math::abs(left) < Math::abs(right) ? left : right);
            int dy = (Math::abs(top) < Math::abs(bottom) ? top : bottom);
            bool horizontal = Math::abs(dx) < Math::abs(dy);
            a.setPosition(a.gdObject.X() + ((horizontal ? dx : 0)), a.gdObject.Y() + ((horizontal ? 0 : dy)), a.getZP());
            a.updateGDObject(0);
        }
        

        GDGameLayer@ target(string name)
        {
            JObject@ value = this.arguments.get(jbox(name));
            if (!((cast<GDGameLayer>(value) !is null))) {
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Missing object " + name));
            }
            return cast<GDGameLayer>(value);
        }
        

        string propertyPath(string behavior, string property)
        {
            return "__behavior." + behavior + "." + property;
        }
        

        void defaultValue(string key, string type, string value)
        {
            string path = this.propertyPath(jstr(this.arguments.get(jbox("Behavior"))), key);
            GDGameLayer@ owner = this.target("Object");
            if (!this.variables.has(owner.gdObject, path)) {
                JObject@ initial;
                if ((type == "Number")) {
                    @initial = Double::valueOf((value.isEmpty() ? 0.0 : Double::parseDouble(String::replace(value, uint16(','), uint16('.')))));
                } else if ((type == "Boolean")) {
                    @initial = Boolean::valueOf(value);
                } else {
                    @initial = jbox(value);
                }
                this.variables.set(owner.gdObject, path, initial);
            }
        }
        

        string fieldPath(string key)
        {
            return this.propertyPath(jstr(this.arguments.get(jbox("Behavior"))), key);
        }
        

        bool hasBehaviorField(string key)
        {
            GDObject@ jo69; return this.arguments.containsKey(jbox("Behavior")) && (cast<GDGameLayer>(this.arguments.get(jbox("Object"))) !is null) && (((@jo69 = this.target("Object").gdObject) is null || true) && this.variables.has(jo69, this.fieldPath(key)));
        }
        

        JObject@ behaviorField(string key)
        {
            auto jo70 = this.target("Object").gdObject; return this.variables.get(jo70, this.fieldPath(key));
        }
        

        string text(string value)
        {
            string expression = String::trim(value);
            if (!this.arguments.containsKey(jbox(expression)) && this.hasBehaviorField(expression)) {
                JObject@ field = this.behaviorField(expression);
                if ((cast<JString>(field) !is null)) {
                    return jstringOf(field);
                }
            }
            int dot = String::indexOf(expression, uint16('.'));
            int separator = String::indexOf(expression, "::");
            if (dot > 0 && separator > dot && String::endsWith(expression, "()") && String::indexOf(expression, uint16('(')) == int(expression.length()) - 2 && (cast<GDGameLayer>(this.arguments.get(jbox(String::substring(expression, 0, dot)))) !is null) && String::indexOf(expression, uint16(' ')) < 0 && String::indexOf(expression, uint16('+')) < 0) {
                return jstr(this.property(String::replace(expression, "::this.gdUtil.", "::")));
            }
            return GDInstructionOperands::text(value);
        }
        

        JObject@ property(string expression)
        {
            int dot = String::indexOf(expression, uint16('.'));
            int marker = String::indexOf(expression, "::");
            string name = String::substring(expression, dot + 1, marker);
            string behavior = jstr(this.arguments.getOrDefault(jbox(name), jbox(name)));
            GDGameLayer@ owner = this.target(String::substring(expression, 0, dot));
            string member = String::substring(expression, marker + 2, int(expression.length()) - 2);
            if (("PlayingCard" == behavior) || (("Behavior" == name) && ("PlayingCard" == this.behaviorType))) {
                if (("Value" == member) || ("SuiteId" == member) || ("Id" == member)) {
                    return Double::valueOf(GDInstructionOperands::cardNumber(this.cardId(owner, behavior), member));
                }
            }
            if ((member == "MaxSpeed")) {
                return Double::valueOf(this.state.platforms.maximumSpeed(owner));
            }
            if (String::startsWith(member, "Property")) {
                return this.variables.get(owner.gdObject, this.propertyPath(behavior, String::substring(member, 8)));
            }
            string type = (("Behavior" == name) && !this.behaviorType.isEmpty() ? this.behaviorType : behavior);
            GDNode@ node = this.game.extensionNode(this.extension + "__" + type + "__" + member + "GDNode", this.registry_GDExtensionExpression);
            node.processExtensionParams(array<JObject@> = {this, owner, jbox(behavior)}, array<int>(3), array<int64>(3), array<float>(3));
            return node.getReturnValue();
        }
        

        double number(string source)
        {
            string expression = String::replace(String::replace(String::trim(source), "::this.gdUtil.", "::"), "this.gdUtil.", "");
            if (String::startsWith(expression, "PlayingCard::")) {
                return GDInstructionOperands::number(expression);
            }
            if (this.hasBehaviorField(expression) && (cast<Number>(this.behaviorField(expression)) !is null)) {
                return (cast<Number>(this.behaviorField(expression))).doubleValue();
            }
            if (String::startsWith(expression, "Inventories[")) {
                return GDInstructionOperands::number(this.structurePath(expression));
            }
            if (String::startsWith(expression, "round(") && String::endsWith(expression, ")")) {
                return Math::round(this.number(String::substring(expression, 6, int(expression.length()) - 1)));
            }
            if (String::startsWith(expression, "RandomFloatInRange(") && String::endsWith(expression, ")")) {
                string args = String::substring(expression, 19, int(expression.length()) - 1);
                int split = GDInstructionOperands::operator(args, ",");
                auto jo71 = this.number(String::substring(args, 0, split)); return double(this.util.RandomFloatInRange(jo71, this.number(String::substring(args, split + 1))));
            }
            if (String::startsWith(expression, "max(") && String::endsWith(expression, ")")) {
                string args = String::substring(expression, 4, int(expression.length()) - 1);
                int split = GDInstructionOperands::operator(args, ",");
                auto jo72 = this.number(String::substring(args, 0, split)); return Math::max(jo72, this.number(String::substring(args, split + 1)));
            }
            int dot = String::indexOf(expression, uint16('.'));
            if (dot > 0 && String::indexOf(expression, "::") > dot && (cast<GDGameLayer>(this.arguments.get(jbox(String::substring(expression, 0, dot)))) !is null) && String::endsWith(expression, "()") && String::indexOf(expression, uint16('(')) == int(expression.length()) - 2 && String::indexOf(expression, uint16('*')) < 0 && String::indexOf(expression, uint16('/')) < 0 && String::indexOf(expression, uint16('+')) < 0 && String::indexOf(expression, uint16('-')) < 0) {
                return (cast<Number>(this.property(expression))).doubleValue();
            }
            return GDInstructionOperands::number(expression);
        }
        

        void paintColor(GDPrimitiveDrawing@ drawing, string color, int alpha)
        {
            int first = String::indexOf(color, uint16(';'));
            int last = String::lastIndexOf(color, uint16(';'));
            int rgb = Integer::parseInt(String::substring(color, 0, first)) * 65536 + Integer::parseInt(String::substring(color, first + 1, last)) * 256 + Integer::parseInt(String::substring(color, last + 1));
            drawing.addFillColor(BasicColorFactory::getInstance().createInstanceA(alpha << 24, rgb));
        }
        

        void draw(string kind, string[]@ args)
        {
            GDPrimitiveDrawing@ drawing = cast<GDPrimitiveDrawing>(this.target(args[0]).primitiveDrawing);
            { string jswitch3 = kind; int jcase3 = -1;
            switch (int(jswitch3.length())) {
            case 11: if (jswitch3 == "FillOpacity") { jcase3 = 0; } else if (jswitch3 == "OutlineSize") { jcase3 = 2; } break;
            case 14: if (jswitch3 == "OutlineOpacity") { jcase3 = 1; } break;
            case 9: if (jswitch3 == "FillColor") { jcase3 = 3; } else if (jswitch3 == "Rectangle") { jcase3 = 5; } break;
            case 12: if (jswitch3 == "OutlineColor") { jcase3 = 4; } break;
            case 6: if (jswitch3 == "Circle") { jcase3 = 6; } break; }
            switch (jcase3) {
            case 0:
                    this.opacity_Frame = int(jdoubleToInt(this.number(args[2])));
                    return;
            case 1:
                    this.outlineOpacity_Frame = int(jdoubleToInt(this.number(args[2])));
                    return;
            case 2:
                    this.outlineWidth_Frame = int(jdoubleToInt(this.number(args[2])));
                    return;
            case 3:
                    this.fillColor_Frame = this.color(args[1]);
                    return;
            case 4:
                    this.outlineColor_Frame = this.color(args[1]);
                    return;
            case 5: {
                    int x = int(jdoubleToInt(this.number(args[1])));
                    int y = int(jdoubleToInt(this.number(args[2])));
                    int right = int(jdoubleToInt(this.number(args[3])));
                    int bottom = int(jdoubleToInt(this.number(args[4])));
                    int border = this.outlineWidth_Frame;
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor_Frame, this.outlineOpacity_Frame);
                        drawing.addFillRectangle(x, y, right, bottom);
                    }
                    this.paintColor(drawing, this.fillColor_Frame, this.opacity_Frame);
                    drawing.addFillRectangle(x + border, y + border, right - border, bottom - border);
                    return;
                }
            case 6: {
                    int cx = int(jdoubleToInt(this.number(args[1])));
                    int cy = int(jdoubleToInt(this.number(args[2])));
                    int radius = int(jdoubleToInt(this.number(args[3])));
                    this.paintColor(drawing, this.fillColor_Frame, this.opacity_Frame);
                    for (int row = -radius; row <= radius; row++) {
                        int chord = int(jdoubleToInt(Math::sqrt(double(radius) * double(radius) - double(row) * double(row))));
                        drawing.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1);
                    }
                    return;
                }
            default:
                    jthrow(UnsupportedOperationException().jinit_UnsupportedOperationException("Primitive drawing " + kind));
            } }
        }
        

        string color(string arg)
        {
            return (String::contains(arg, "::") ? jstr(this.property(String::replace(arg, "::this.gdUtil.", "::"))) : this.text(arg));
        }
        

        void action(string type, bool inverted, string[]@ parameters)
        {
            if (this.receiverDeleted_Frame) {
                return;
            }
            { string jswitch4 = type; int jcase4 = -1;
            switch (int(jswitch4.length())) {
            case 35: if (jswitch4 == "PlayingCard::PlayingCard::SetCardId") { jcase4 = 0; } break;
            case 42: if (jswitch4 == "Tween::TweenBehavior::AddObjectWidthTween2") { jcase4 = 1; } break;
            case 43: if (jswitch4 == "Tween::TweenBehavior::AddObjectHeightTween2") { jcase4 = 2; } break;
            case 23: if (jswitch4 == "TextObject::ChangeColor") { jcase4 = 3; } else if (jswitch4 == "SceneVariablePushNumber") { jcase4 = 23; } else if (jswitch4 == "CopyVariableToArgument2") { jcase4 = 29; } else if (jswitch4 == "CopyArgumentToVariable2") { jcase4 = 31; } else if (jswitch4 == "SetStringObjectVariable") { jcase4 = 62; } else if (jswitch4 == "SetNumberObjectVariable") { jcase4 = 63; } break;
            case 22: if (jswitch4 == "TextObject::ShowShadow") { jcase4 = 4; } else if (jswitch4 == "TextObject::SetOutline") { jcase4 = 5; } else if (jswitch4 == "AddForceTowardPosition") { jcase4 = 14; } else if (jswitch4 == "GlobalVariableRemoveAt") { jcase4 = 25; } else if (jswitch4 == "CopyVariableToArgument") { jcase4 = 28; } else if (jswitch4 == "CopyArgumentToVariable") { jcase4 = 30; } break;
            case 21: if (jswitch4 == "TextObject::SetShadow") { jcase4 = 6; } else if (jswitch4 == "SceneVariableRemoveAt") { jcase4 = 24; } break;
            case 29: if (jswitch4 == "TextObject::Text::SetFontSize") { jcase4 = 7; } break;
            case 18: if (jswitch4 == "TextObject::String") { jcase4 = 8; } else if (jswitch4 == "SetBooleanVariable") { jcase4 = 20; } break;
            case 26: if (jswitch4 == "TiledSpriteObject::Opacity") { jcase4 = 9; } else if (jswitch4 == "PushStringToObjectVariable") { jcase4 = 27; } else if (jswitch4 == "SetGlobalVariableAsBoolean") { jcase4 = 38; } else if (jswitch4 == "PlatformBehavior::MaxSpeed") { jcase4 = 56; } else if (jswitch4 == "SetObjectVariableAsBoolean") { jcase4 = 60; } break;
            case 4: if (jswitch4 == "SetX") { jcase4 = 10; } else if (jswitch4 == "SetY") { jcase4 = 11; } break;
            case 17: if (jswitch4 == "RotateTowardAngle") { jcase4 = 12; } else if (jswitch4 == "SetNumberVariable") { jcase4 = 19; } else if (jswitch4 == "SetStringVariable") { jcase4 = 21; } else if (jswitch4 == "RemoveObjectTimer") { jcase4 = 40; } break;
            case 8: if (jswitch4 == "SetAngle") { jcase4 = 13; } break;
            case 20: if (jswitch4 == "RotateTowardPosition") { jcase4 = 15; } break;
            case 10: if (jswitch4 == "AddForceAL") { jcase4 = 16; } else if (jswitch4 == "ResetTimer") { jcase4 = 34; } break;
            case 11: if (jswitch4 == "ClearForces") { jcase4 = 17; } else if (jswitch4 == "RemoveTimer") { jcase4 = 35; } else if (jswitch4 == "ChangeWidth") { jcase4 = 47; } else if (jswitch4 == "ModVarObjet") { jcase4 = 64; } break;
            case 7: if (jswitch4 == "Arreter") { jcase4 = 18; } break;
            case 9: if (jswitch4 == "PlaySound") { jcase4 = 22; } else if (jswitch4 == "SetZOrder") { jcase4 = 32; } break;
            case 24: if (jswitch4 == "GlobalVariablePushString") { jcase4 = 26; } else if (jswitch4 == "SetEffectStringParameter") { jcase4 = 44; } else if (jswitch4 == "SetBooleanObjectVariable") { jcase4 = 59; } break;
            case 19: if (jswitch4 == "VariableRemoveChild") { jcase4 = 33; } else if (jswitch4 == "SeparateFromObjects") { jcase4 = 61; } break;
            case 12: if (jswitch4 == "ModVarGlobal") { jcase4 = 36; } else if (jswitch4 == "EnableEffect") { jcase4 = 43; } else if (jswitch4 == "ChangeHeight") { jcase4 = 48; } break;
            case 15: if (jswitch4 == "ModVarGlobalTxt") { jcase4 = 37; } else if (jswitch4 == "SetReturnString") { jcase4 = 42; } break;
            case 16: if (jswitch4 == "ResetObjectTimer") { jcase4 = 39; } else if (jswitch4 == "SetReturnBoolean") { jcase4 = 41; } break;
            case 25: if (jswitch4 == "SetSceneVariableAsBoolean") { jcase4 = 45; } break;
            case 6: if (jswitch4 == "Create") { jcase4 = 46; } else if (jswitch4 == "Delete") { jcase4 = 49; } break;
            case 40: if (jswitch4 == "TopDownMovementBehavior::SimulateLeftKey") { jcase4 = 50; } else if (jswitch4 == "TopDownMovementBehavior::SimulateDownKey") { jcase4 = 53; } break;
            case 41: if (jswitch4 == "TopDownMovementBehavior::SimulateRightKey") { jcase4 = 51; } break;
            case 38: if (jswitch4 == "TopDownMovementBehavior::SimulateUpKey") { jcase4 = 52; } break;
            case 34: if (jswitch4 == "PlatformBehavior::SimulateRightKey") { jcase4 = 54; } break;
            case 33: if (jswitch4 == "PlatformBehavior::SimulateLeftKey") { jcase4 = 55; } break;
            case 39: if (jswitch4 == "PlatformBehavior::IgnoreDefaultControls") { jcase4 = 57; } break;
            case 36: if (jswitch4 == "PlatformBehavior::ChangePlatformType") { jcase4 = 58; } break; }
            switch (jcase4) {
            case 0: {
                    auto jo73 = this.target(parameters[0]); auto jo74 = jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1]))); this.setCardId(jo73, jo74, this.number(parameters[2]));
                    return;
                }
            case 1:
            case 2: {
                    auto jo75 = this.state.tweens; auto jo76 = this.target(parameters[0]); auto jo77 = this.text(parameters[2]); auto jo78 = String::endsWith(type, "WidthTween2"); auto jo79 = this.number(parameters[3]); auto jo80 = this.text(parameters[4]); auto jo81 = this.state.sceneTime(); auto jo82 = jdoubleToLong((1000.0 * this.number(parameters[5]))); jo75.startSize(jo76, jo77, jo78, jo79, jo80, jo81, jo82, this.truth(parameters[6]));
                    return;
                }
            case 3: {
                    auto jo83 = this.target(parameters[0]).textStyle(); jo83.color = GDRichText::rgb(this.text(parameters[1]));
                    return;
                }
            case 4: {
                    auto jo84 = this.target(parameters[0]).textStyle(); jo84.shadow = ("yes" == parameters[1]) || Boolean::parseBoolean(parameters[1]);
                    return;
                }
            case 5: {
                    GDRichText@ outline = this.target(parameters[0]).textStyle();
                    outline.outline = GDRichText::rgb(this.text(parameters[1]));
                    outline.outlineWidth = int(jdoubleToInt(this.number(parameters[2])));
                    return;
                }
            case 6: {
                    GDRichText@ shadow = this.target(parameters[0]).textStyle();
                    shadow.shadowColor = GDRichText::rgb(this.text(parameters[1]));
                    shadow.distance = int(jdoubleToInt(this.number(parameters[3])));
                    shadow.direction = this.number(parameters[4]);
                    return;
                }
            case 7: {
                    auto jo85 = this.target(parameters[0]).textStyle(); jo85.size = Math::max(1, int(jdoubleToInt(this.number(parameters[2]))));
                    return;
                }
            case 8: {
                    GDGameLayer@ label = this.target(parameters[0]);
                    string content = this.text(parameters[2]);
                    label.setText((("+" == parameters[1]) ? label.Text() + content : content));
                    return;
                }
            case 9:
            case 10:
            case 11: {
                    string eventAction = ((type == "SetX") ? "MettreX" : ((type == "SetY") ? "MettreY" : ((type == "TiledSpriteObject::Opacity") ? "Opacity" : type)));
                    string[]@ actionArgs = jarrayOf_String(Arrays::copyOf(parameters, int(parameters.length())));
                    if ((type == "SetX") || (type == "SetY")) {
                        actionArgs[2] = Double::toString(this.number(parameters[2]));
                    }
                    GDInstruction@ action = GDInstruction().jinit_GDInstruction(this.scene, this.game, array<BasicArrayList@>(0), eventAction, false, actionArgs);
                    action.arguments.putAll(this.arguments);
                    action.execute();
                    return;
                }
            case 12: {
                    GDGameLayer@ turning = this.target(parameters[0]);
                    double difference = Math::IEEEremainder(this.number(parameters[1]) - double(turning.gdObject.Angle()), 360.0);
                    double speedLimit = Math::abs(this.number(parameters[2]));
                    double maxTurn = (speedLimit == 0.0 ? 180 : speedLimit * this.util.TimeDelta());
                    this.state.eventForces.rotate(turning, Math::max(-maxTurn, Math::min(maxTurn, difference)));
                    return;
                }
            case 13: {
                    GDGameLayer@ rotated = this.target(parameters[0]);
                    auto jo86 = rotated.gdObject; jo86.setAngle(int16(Math::round(this.number(parameters[2]))), rotated);
                    return;
                }
            case 14:
            case 15: {
                    GDGameLayer@ aimed = this.target(parameters[0]);
                    double dx = this.number(parameters[1]) - double(aimed.gdObject.CenterX());
                    double dy = this.number(parameters[2]) - double(aimed.gdObject.CenterY());
                    if (dx == 0.0 && dy == 0.0) {
                        return;
                    }
                    double direction = Math::toDegrees(Math::atan2(dy, dx));
                    if (("AddForceTowardPosition" == type)) {
                        auto jo87 = this.state.eventForces; jo87.add(aimed, direction, this.number(parameters[3]));
                    } else {
                        double current = double(aimed.gdObject.Angle());
                        double speed = Math::abs(this.number(parameters[3]));
                        double limit = (speed == 0.0 ? 180 : speed * this.util.TimeDelta());
                        double turn = Math::IEEEremainder(direction - current, 360);
                        aimed.gdObject.setAngle(int16(Math::round(current + Math::max(-limit, Math::min(limit, turn)))), aimed);
                    }
                    return;
                }
            case 16: {
                    auto jo88 = this.state.eventForces; auto jo89 = this.target(parameters[0]); auto jo90 = this.number(parameters[1]); jo88.add(jo89, jo90, this.number(parameters[2]));
                    return;
                }
            case 17:
            case 18:
                    this.state.eventForces.stop(this.target(parameters[0]));
                    return;
            case 19:
                    if (this.hasBehaviorField(parameters[0])) {
                        auto jo91 = this.target("Object").gdObject; this.assign(jo91, this.fieldPath(parameters[0]), parameters[1], parameters[2]);
                        return;
                    }
                    this.assign(parameters[0], parameters[1], parameters[2]);
                    return;
            case 20:
                    if (this.hasBehaviorField(parameters[0])) {
                        auto jo92 = this.target("Object").gdObject; auto jo93 = this.fieldPath(parameters[0]); this.variables.set(jo92, jo93, Boolean::valueOf(this.truth(parameters[1])));
                        return;
                    }
                    break;
            case 21: {
                    if (!this.hasBehaviorField(parameters[0]) && ("=" == parameters[1])) {
                        auto jo94 = this.scene; auto jo95 = this.indexedPath(parameters[0]); this.variables.set(jo94, jo95, jbox(this.text(parameters[2])));
                        return;
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        string prefix = (("+" == parameters[1]) ? jstr(this.behaviorField(parameters[0])) : "");
                        auto jo96 = this.target("Object").gdObject; auto jo97 = this.fieldPath(parameters[0]); this.variables.set(jo96, jo97, jbox(prefix + this.text(parameters[2])));
                        return;
                    }
                    break;
                }
            case 22:
                    this.game.playExtensionSound(parameters[1]);
                    return;
            case 23:
            case 24:
            case 25:
            case 26:
            case 27:
            case 28:
            case 29:
            case 30:
            case 31:
            case 32:
            case 33: {
                    string operation = (("CopyArgumentToVariable" == type) ? "CopyArgumentToVariable2" : type);
                    bool copyOut = (type == "CopyVariableToArgument") || (type == "CopyVariableToArgument2");
                    string[]@ operands = (copyOut ? array<string> = {parameters[0], this.indexedPath(parameters[1])} : parameters);
                    GDInstruction@ instruction = GDInstruction().jinit_GDInstruction(this.scene, this.game, array<BasicArrayList@>(0), operation, false, operands);
                    instruction.arguments.putAll(this.arguments);
                    instruction.execute();
                    return;
                }
            case 34: {
                    auto jo98 = this.state; jo98.resetTimer(this.text(parameters[1]));
                    return;
                }
            case 35: {
                    auto jo99 = this.state; jo99.removeTimer(this.text(parameters[1]));
                    return;
                }
            case 36: {
                    auto jo100 = this.indexedPath(parameters[0]); this.assign(this.game, jo100, parameters[1], parameters[2]);
                    return;
                }
            case 37: {
                    {
                        string path = this.indexedPath(parameters[0]);
                        string before = (("+" == parameters[1]) && this.variables.has(this.game, path) ? this.variables.get(this.game, path).toString() : "");
                        this.variables.set(this.game, path, jbox(before + this.text(parameters[2])));
                        return;
                    }
                }
            case 38: {
                    auto jo101 = this.indexedPath(parameters[0]); this.variables.set(this.game, jo101, Boolean::valueOf(this.truth(parameters[1])));
                    return;
                }
            case 39: {
                    auto jo102 = this.state; auto jo103 = this.target(parameters[0]); jo102.resetObjectTimer(jo103, this.text(parameters[1]));
                    return;
                }
            case 40: {
                    auto jo104 = this.state; auto jo105 = this.target(parameters[0]); jo104.removeObjectTimer(jo105, this.text(parameters[1]));
                    return;
                }
            case 41:
                    @this.returned_Frame = Boolean::valueOf(this.truth(parameters[0]));
                    this.hasReturn_Frame = true;
                    return;
            case 42:
                    @this.returned_Frame = jbox(this.text(parameters[0]));
                    this.hasReturn_Frame = true;
                    return;
            case 43:
            case 44: {
                    GDInstruction@ effect = GDInstruction().jinit_GDInstruction(this.scene, this.game, array<BasicArrayList@>(0), type, false, parameters);
                    effect.arguments.putAll(this.arguments);
                    effect.execute();
                    return;
                }
            case 45: {
                    auto jo106 = this.scene; auto jo107 = this.indexedPath(parameters[0]); this.variables.set(jo106, jo107, Boolean::valueOf(this.truth(parameters[1])));
                    return;
                }
            case 46: {
                    string name = parameters[1];
                    if (!this.factories_Frame.containsKey(jbox(name))) {
                        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("No creation binding for " + name));
                    }
                    auto jo108 = (cast<GDExtensionObjectList>(this.factories_Frame.get(jbox(name)))); auto jo109 = this.state; auto jo110 = int(jdoubleToInt(this.number(parameters[2]))); auto jo111 = int(jdoubleToInt(this.number(parameters[3]))); GDGameLayer@ created = jo108.create(jo109, jo110, jo111, this.text(parameters[4]));
                    this.layers(name).add(created);
                    this.select(name, created);
                    return;
                }
            case 47:
            case 48: {
                    GDGameLayer@ target = this.target(parameters[0]);
                    int size = int(jdoubleToInt(this.number(parameters[2])));
                    if (!("=" == parameters[1])) {
                        jthrow(UnsupportedOperationException().jinit_UnsupportedOperationException(type + " " + parameters[1]));
                    }
                    auto jo112 = ((type == "ChangeWidth") ? size : target.gdObject.width); target.gdObject.updateSize(jo112, ((type == "ChangeHeight") ? size : target.gdObject.height));
                    target.updateSize();
                    return;
                }
            case 49: {
                    { Iterator@ jeach8 = this.layers(parameters[0]).iterator(); while (jeach8.hasNext()) {
                        GDGameLayer@ anyType = cast<GDGameLayer>(jeach8.next());
                        if (!anyType.isDestroyed()) {
                            anyType.setDestroyed(true);
                        }
                    } }
                    this.layers(parameters[0]).clear();
                    if (("Object" == parameters[0]) && this.arguments.containsKey(jbox("Behavior"))) {
                        this.receiverDeleted_Frame = true;
                    }
                    this.arguments.remove(jbox(parameters[0]));
                    return;
                }
            case 50:
            case 51:
            case 52:
            case 53: {
                    auto jo113 = this.target(parameters[0]); auto jo114 = String::indexOf(type, "::Simulate") + 10; this.state.topDown.control(jo113, String::substring(type, jo114, int(type.length()) - 3));
                    return;
                }
            case 54:
            case 55: {
                    auto jo115 = this.target(parameters[0]); this.state.platforms.control(jo115, (String::endsWith(type, "RightKey") ? "Right" : "Left"));
                    return;
                }
            case 56: {
                    auto jo116 = this.state.platforms; auto jo117 = this.target(parameters[0]); jo116.setMaximumSpeed(jo117, this.number(parameters[3]));
                    return;
                }
            case 57: {
                    auto jo118 = this.target(parameters[0]); this.state.platforms.ignoreControls(jo118, this.truth(parameters[2]));
                    return;
                }
            case 58: {
                    auto jo119 = this.state.platforms; auto jo120 = this.target(parameters[0]); jo119.jumpThrough(jo120, ("Jumpthru" == this.text(parameters[2])));
                    return;
                }
            case 59:
            case 60: {
                    auto jo121 = this.target(parameters[0]).gdObject; auto jo122 = parameters[1]; this.variables.set(jo121, jo122, Boolean::valueOf(this.truth(parameters[2])));
                    return;
                }
            case 61: {
                    { Iterator@ jeach9 = this.layers(parameters[1]).iterator(); while (jeach9.hasNext()) {
                        GDGameLayer@ other = cast<GDGameLayer>(jeach9.next());
                        this.separate(this.target(parameters[0]), other);
                    } }
                    return;
                }
            case 62: {
                    GDGameLayer@ ownerLayer = this.target(parameters[0]);
                    string fieldName = this.indexedPath(parameters[1]);
                    string prefix = (("+" == parameters[2]) && this.variables.has(ownerLayer.gdObject, fieldName) ? jstr(this.variables.get(ownerLayer.gdObject, fieldName)) : "");
                    auto jo123 = ownerLayer.gdObject; this.variables.set(jo123, fieldName, jbox(prefix + this.text(parameters[3])));
                    return;
                }
            case 63:
            case 64:
                    this.assign(this.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3]);
                    return;
            default:
                    break;
            } }
            if (String::startsWith(type, "PrimitiveDrawing::")) {
                this.draw(String::substring(type, int("PrimitiveDrawing::".length())), parameters);
                return;
            }
            if ((type == "Montre") || (type == "Cache") || (type == "Show") || (type == "Hide")) {
                auto jo124 = this.target(parameters[0]); jo124.setVisible((type == "Montre") || (type == "Show"));
                return;
            }
            int separator = String::lastIndexOf(type, "::");
            if (separator > 0) {
                string member = String::substring(type, separator + 2);
                if (String::startsWith(member, "SetProperty") && int(parameters.length()) == 3) {
                    string behavior = jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1])));
                    string path = this.propertyPath(behavior, String::substring(member, int("SetProperty".length())));
                    auto jo125 = this.target(parameters[0]).gdObject; this.variables.set(jo125, path, Boolean::valueOf(this.truth(parameters[2])));
                    return;
                }
                if (String::startsWith(member, "SetProperty") && int(parameters.length()) == 4) {
                    string behavior = jstr(this.arguments.getOrDefault(jbox(parameters[1]), jbox(parameters[1])));
                    string path = this.propertyPath(behavior, String::substring(member, int("SetProperty".length())));
                    JObject@ owner = this.target(parameters[0]).gdObject;
                    if ((cast<JString>(this.variables.get(owner, path)) !is null)) {
                        this.variables.set(owner, path, jbox(this.text(parameters[3])));
                    } else {
                        this.assign(owner, path, parameters[2], parameters[3]);
                    }
                    return;
                }
                if (int(parameters.length()) >= 4 && (parameters[2] == "=")) {
                    GDNode@ node = this.game.extensionNode(String::replace(type, "::", "__") + "GDNode", this.registry_GDExtensionExpression);
                    JObject@[]@ objects = array<JObject@> = {this, this.target(parameters[0]), jbox(parameters[1]), Double::valueOf(this.number(parameters[3]))};
                    node.processExtensionParams(objects, array<int>(4), array<int64>(4), array<float>(4));
                    return;
                }
            }
            if (String::startsWith(type, this.extension + "::")) {
                this.dispatch(type, parameters);
                return;
            }
            jthrow(UnsupportedOperationException().jinit_UnsupportedOperationException("Extension action " + type));
        }
        

        void setResult(string expression)
        {
            this.result_GDExtensionExpression = Double::valueOf(this.number(expression));
        }
}


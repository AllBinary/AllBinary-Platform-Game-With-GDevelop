// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands : JObjectBase
{
    GDSceneGlobals@ scene;
    GDGlobals@ game;
    GDInstructionState@ state;
    GDInstructionVariables@ variables;
    GDUtil@ util;
    HashMap@ arguments;
    ArrayList@ selection;
    ArrayList@ other_GDInstructionOperands;
    GDGameLayer@[]@ context;
    int selected;
    int nearestNode;
    int[]@ instanceFilters;
    bool pointerSource;
    string pointerSelection;
    ArrayList@ countLayers_GDInstructionOperands;
    ArrayList@ positionFilters_GDInstructionOperands;
    int pointOffsetX;
    int pointOffsetY;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionOperands()
    {
    
    
    
    
    @this.util = GDUtil::getInstance();
    @this.arguments = HashMap().jinit_HashMap();
    @this.selection = ArrayList().jinit_ArrayList();
    @this.other_GDInstructionOperands = ArrayList().jinit_ArrayList();
    @this.context = array<GDGameLayer@>(0);
    
    this.nearestNode = -1;
    @this.instanceFilters = GDInstructionOperands::NO_FILTERS;
    
    this.pointerSelection = "";
    @this.countLayers_GDInstructionOperands = ArrayList().jinit_ArrayList();
    @this.positionFilters_GDInstructionOperands = ArrayList().jinit_ArrayList();
    
    
    }
    

    double cardId(GDGameLayer@ layer, string behavior)
    {
        string path = "__behavior." + behavior + ".CardId";
        if (!this.variables.has(layer.gdObject, path)) {
            return 0.0;
        }
        return this.numericVariable(layer.gdObject, path);
    }
    

    void setCardId(GDGameLayer@ layer, string behavior, double id)
    {
        this.variables.set(layer.gdObject, "__behavior." + behavior + ".CardId", Double::valueOf(id));
    }
    

    bool checkCard(GDGameLayer@ layer, string type, string behavior, string expression)
    {
        double id = this.cardId(layer, behavior);
        if (String::endsWith(type, "::CheckColor")) {
            return (GDInstructionOperands::cardColor(id) == this.text(expression));
        }
        return GDInstructionOperands::cardNumber(id, String::substring(type, String::lastIndexOf(type, "::Check") + 7)) == this.number(expression);
    }
    

    GDGameLayer@ sourceLayer(ArrayList@ candidates)
    {
        if (this.pointerSource) {
            { Iterator@ jeach0 = candidates.iterator(); while (jeach0.hasNext()) {
                GDGameLayer@ candidate = cast<GDGameLayer>(jeach0.next());
                auto jo1 = this.util.MouseX(); if (this.state.overPointer(candidate, jo1, this.util.MouseY())) {
                    return candidate;
                }
            } }
        }
        if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(Integer::valueOf(this.nearestNode))) {
            GDGameLayer@ nearest = cast<GDGameLayer>(this.state.nearestByNode.get(Integer::valueOf(this.nearestNode)));
            if (candidates.contains(nearest)) {
                return nearest;
            }
        }
        if (this.selected < this.selection.size() && candidates.contains(cast<GDGameLayer>(this.selection.get(this.selected)))) {
            return (cast<GDGameLayer>(this.selection.get(this.selected)));
        }
        { auto@ jeach1 = this.context; for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
            GDGameLayer@ candidate = jeach1[jindex1];
            if (candidate !is null && candidates.contains(candidate)) {
                return candidate;
            }
        } }
        return (cast<GDGameLayer>(candidates.get(0)));
    }
    

    void addPositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
    {
        this.positionFilters_GDInstructionOperands.add(GDInstructionOperands_PositionFilter().jinit_GDInstructionOperands_PositionFilter(target, horizontal, op, threshold, inverted));
    }
    

    int pickedCount(string target, ArrayList@ candidates)
    {
        if (this.positionFilters_GDInstructionOperands.isEmpty()) {
            return candidates.size();
        }
        int count = 0;
        { Iterator@ jeach2 = candidates.iterator(); while (jeach2.hasNext()) {
            GDGameLayer@ candidate = cast<GDGameLayer>(jeach2.next());
            bool picked = true;
            { Iterator@ jeach3 = this.positionFilters_GDInstructionOperands.iterator(); while (jeach3.hasNext()) {
                GDInstructionOperands_PositionFilter@ filter = cast<GDInstructionOperands_PositionFilter>(jeach3.next());
                if ((filter.target == target)) {
                    double position = double((filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y()));
                    auto jo2 = filter.op; if (filter.inverted == GDInstructionOperands::compare(position, jo2, this.number(filter.threshold))) {
                        picked = false;
                        break;
                    }
                }
            } }
            if (picked) {
                count++;
            }
        } }
        return count;
    }
    

    int countInstances(string target, bool picked)
    {
        if (picked) {
            this.collect(target, this.countLayers_GDInstructionOperands);
        } else {
            this.collectScene(target, this.countLayers_GDInstructionOperands);
        }
        return (picked ? this.pickedCount(target, this.countLayers_GDInstructionOperands) : this.countLayers_GDInstructionOperands.size());
    }
    

    GDInstructionOperands@ jinit_GDInstructionOperands(GDSceneGlobals@ scene, GDGlobals@ game)
    {
        this.jfields_GDInstructionOperands();
        @this.scene = scene;
        @this.game = game;
        @this.state = scene.instructions;
        @this.variables = this.state.variables;
        return this;
    }
    

    void collect(string name, ArrayList@ list)
    {
        this.collectScene(name, list);
        if (!this.pointerSelection.isEmpty() && (this.pointerSelection == name)) {
            for (int n = list.size() - 1; n >= 0; n--) {
                auto jo3 = cast<GDGameLayer>(list.get(n)); auto jo4 = this.util.MouseX(); if (!this.state.overPointer(jo3, jo4, this.util.MouseY())) {
                    list.remove(n);
                }
            }
        }
        { auto@ jeach4 = this.instanceFilters; for (uint jindex4 = 0; jindex4 < jeach4.length(); jindex4++) {
            int node = jeach4[jindex4];
            this.state.picks(node).restrict(list);
        } }
    }
    

    bool copyGridFields(GDGameLayer@ source, GDGameLayer@ target, string[]@[]@ fields)
    {
        if (source is null || target is null || source.isDestroyed() || target.isDestroyed()) {
            return false;
        }
        { auto@ jeach5 = fields; for (uint jindex5 = 0; jindex5 < jeach5.length(); jindex5++) {
            string[]@ field = jeach5[jindex5];
            if (!(source.gdObject.name == field[0])) {
                continue;
            }
            string path = field[1];
            JObject@ value = (this.variables.has(source.gdObject, path) ? this.variables.get(source.gdObject, path) : (jbox(field[2])));
            this.variables.set(target.gdObject, path, value);
        } }
        return true;
    }
    

    void collectScene(string name, ArrayList@ list)
    {
        list.clear();
        if (this.state.releasedGroups.containsKey(jbox(name))) {
            GDGameLayer@ picked = cast<GDGameLayer>(this.state.releasedGroups.get(jbox(name)));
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
    

    JObject@ owner(string path)
    {
        int dot = String::indexOf(path, uint16('.'));
        int bracket = String::indexOf(path, uint16('['));
        int end = (bracket < 0 ? dot : (dot < 0 ? bracket : Math::min(dot, bracket)));
        string root = (end < 0 ? path : String::substring(path, 0, end));
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return this.game;
        }
        return this.scene;
    }
    

    double expressionProperty(GDObject@ anyType, string name)
    {
        return GDInstructionOperands::property(anyType, name);
    }
    

    void rectangleObjects(string name)
    {
        if ((cast<GDGameLayer>(this.arguments.get(jbox(name))) !is null)) {
            this.other_GDInstructionOperands.clear();
            this.other_GDInstructionOperands.add(cast<GDGameLayer>(this.arguments.get(jbox(name))));
        } else {
            this.collect(name, this.other_GDInstructionOperands);
        }
    }
    

    JObject@ scope(string expression)
    {
        if (String::startsWith(expression, "this.gameGlobals.") || String::startsWith(expression, "gameGlobals.")) {
            return this.game;
        }
        if (String::startsWith(expression, "this.") || String::startsWith(expression, "globals.")) {
            return this.scene;
        }
        return this.owner(expression);
    }
    

    string variableText(JObject@ owner, string path)
    {
        int open = String::indexOf(path, uint16('['));
        if (open > 0 && String::endsWith(path, "]") && !String::contains(path, "][")) {
            string base = String::substring(path, 0, open);
            if (this.variables.has(owner, base)) {
                JObject@ array_ = this.variables.get(owner, base);
                if (jclass_isArray(jClassName(array_))) {
                    int index = int(jdoubleToInt(this.number(String::substring(path, open + 1, int(path.length()) - 1))));
                    if (index < 0 || index >= Array::getLength(array_)) {
                        return "";
                    }
                    return GDInstructionOperands::stringValue(Array::get(array_, index));
                }
            }
        }
        if (!this.variables.has(owner, path)) {
            return "";
        }
        return GDInstructionOperands::stringValue(this.variables.get(owner, path));
    }
    

    string rgbMean(string arguments)
    {
        int last = GDInstructionOperands::operator(arguments, ",");
        int first = GDInstructionOperands::operator(String::substring(arguments, 0, last), ",");
        int low = GDRichText::rgb(this.text(String::substring(arguments, 0, first)));
        int high = GDRichText::rgb(this.text(String::substring(arguments, first + 1, last)));
        double ratio = this.number(String::substring(arguments, last + 1));
        StringBuilder@ color = StringBuilder().jinit_StringBuilder();
        for (int shift = 16; shift >= 0; shift -= 8) {
            if (shift < 16) {
                color.append(uint16(';'));
            }
            int a = (low >> shift) & 255;
            int b = (high >> shift) & 255;
            color.append(Math::max(0, Math::min(255, int(Math::round(double(a) + ratio * double((b - a)))))));
        }
        return color.toString();
    }
    

    string hslToRgb(string arguments)
    {
        int last = GDInstructionOperands::operator(arguments, ",");
        if (last <= 0) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Expected HSL components"));
        }
        int first = GDInstructionOperands::operator(String::substring(arguments, 0, last), ",");
        if (first <= 0 || GDInstructionOperands::operator(String::substring(arguments, 0, first), ",") >= 0) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Expected three HSL components"));
        }
        double hue = (this.number(String::substring(arguments, 0, first)) % 360.0 + 360.0) % 360.0;
        double saturation = Math::max(0, Math::min(100, this.number(String::substring(arguments, first + 1, last)))) / 100;
        double lightness = Math::max(0, Math::min(100, this.number(String::substring(arguments, last + 1)))) / 100;
        return jstr(GDInstructionOperands::channel(hue, saturation, lightness, 0)) + ";" + jstr(GDInstructionOperands::channel(hue, saturation, lightness, 8)) + ";" + jstr(GDInstructionOperands::channel(hue, saturation, lightness, 4));
    }
    

    string cameraLayer(string arguments)
    {
        int comma = GDInstructionOperands::operator(arguments, ",");
        return this.text((comma < 0 ? arguments : String::substring(arguments, 0, comma)));
    }
    

    string structurePath(string raw)
    {
        string path = GDInstructionOperands::path(raw);
        StringBuilder@ result = StringBuilder().jinit_StringBuilder();
        int start = 0;
        int open = String::indexOf(path, uint16('['));
        while (open >= 0) {
            int end = String::indexOf(path, uint16(']'), open);
            if (end == -1) {
                return path;
            }
            string identifier = String::substring(path, open + 1, end);
            string base = String::substring(path, 0, open);
            JObject@ arrayOwner = this.owner(base);
            if (start == 0 && this.variables.has(arrayOwner, base) && jclass_isArray(jClassName(this.variables.get(arrayOwner, base)))) {
                auto jo7 = result.append(base).append(uint16('.')); jo7.append(int(jdoubleToInt(this.number(identifier))));
            } else if (String::indexOf(identifier, uint16('.')) > 0 && !String::startsWith(identifier, "\"")) {
                auto jo8 = result.append(path, start, open).append(uint16('.')); jo8.append(this.text(identifier));
            } else if (this.arguments.containsKey(jbox(identifier))) {
                auto jo9 = result.append(path, start, open).append(uint16('.')); jo9.append(this.arguments.get(jbox(identifier)));
            } else if (String::startsWith(identifier, "\"") || String::endsWith(identifier, ")")) {
                auto jo10 = result.append(path, start, open).append(uint16('.')); jo10.append(this.text(identifier));
            } else {
                result.append(path, start, open).append(uint16('.')).append(identifier);
            }
            start = end + 1;
            open = String::indexOf(path, uint16('['), start);
        }
        return result.append(String::substring(path, start)).toString();
    }
    

    string objectText(string name, string field)
    {
        this.collect(name, this.other_GDInstructionOperands);
        if (this.other_GDInstructionOperands.isEmpty()) {
            return "";
        }
        GDObject@ owner = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
        return (this.variables.has(owner, field) ? this.variableText(owner, field) : "");
    }
    

    string choose(string argument)
    {
        string[]@ choices = String::split(this.text(argument), ",", -1);
        return choices[this.util.Random(int(choices.length()) - 1)];
    }
    

    string digits(int64 value, int size)
    {
        string text = Long::toString(value);
        return (int(text.length()) < size ? String::substring("000", 0, size - int(text.length())) + text : text);
    }
    

    string text(string value)
    {
        string expression = GDInstructionOperands::term(value);
        if (expression.isEmpty() || (expression == "EMPTY_STRING")) {
            return "";
        }
        int plus = GDInstructionOperands::operator(expression, "+");
        if (plus > 0) {
            return this.text(String::substring(expression, 0, plus)) + this.text(String::substring(expression, plus + 1));
        }
        if (String::startsWith(expression, "\"")) {
            return GDInstructionOperands::unquote(expression);
        }
        if (String::endsWith(expression, ".ClickedButtonId()")) {
            string objectName = GDInstructionOperands::path(String::substring(expression, 0, String::indexOf(expression, ".ClickedButtonId()")));
            return (jstringOf(this.state.titleClicks.getOrDefault(jbox(objectName), jbox(""))));
        }
        int open = String::indexOf(expression, uint16('('));
        if (open >= 0 && String::endsWith(expression, ")")) {
            string function = String::substring(expression, 0, open);
            string arg = String::trim(String::substring(expression, open + 1, int(expression.length()) - 1));
            if (String::startsWith(function, "DialogueTree::")) {
                string operation = GDInstructionOperands::term(String::substring(function, int("DialogueTree::".length())));
                if (("Option" == operation)) {
                    auto jo11 = this.state.dialogue; return jo11.option(int(jdoubleToInt(this.number(arg))));
                }
                if (("OptionsCount" == operation)) {
                    return Integer::toString(this.state.dialogue.optionCount());
                }
                return this.state.dialogue.expression(operation, GDInstructionOperands::unquote(arg));
            }
            if (String::endsWith(function, ".PickedChoice") || String::endsWith(function, ".FocusedChoice") || String::endsWith(function, ".Speaker") || String::endsWith(function, ".Portrait")) {
                this.collect(String::substring(function, 0, String::indexOf(function, uint16('.'))), this.other_GDInstructionOperands);
                if (!this.other_GDInstructionOperands.isEmpty()) {
                    GDDialogueBox@ box = this.sourceLayer(this.other_GDInstructionOperands).dialogueBox;
                    if (box !is GDDialogueBox::EMPTY) {
                        if (String::endsWith(function, ".PickedChoice")) {
                            return box.picked(this.state.frameIndex());
                        }
                        if (String::endsWith(function, ".FocusedChoice")) {
                            return box.focusedChoice();
                        }
                        if (String::endsWith(function, ".Speaker")) {
                            return box.speaker();
                        }
                        return box.portrait();
                    }
                }
            }
            if (String::endsWith(function, ".SelectedItem") || String::endsWith(function, ".LockedItemChoice") || String::endsWith(function, ".FocusedItem")) {
                this.collect(String::substring(function, 0, String::indexOf(function, uint16('.'))), this.other_GDInstructionOperands);
                if (this.other_GDInstructionOperands.isEmpty()) {
                    return "";
                }
                GDGameLayer@ owner = this.sourceLayer(this.other_GDInstructionOperands);
                if (owner.characterSelector !is GDCharacterSelector::EMPTY) {
                    if (String::endsWith(function, ".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice();
                    }
                    if (String::endsWith(function, ".FocusedItem")) {
                        return owner.characterSelector.focused();
                    }
                    return owner.characterSelector.selected();
                }
                return this.variableText(owner.gdObject, "SelectedItemId");
            }
            if (String::endsWith(function, ".ItemIcon") || String::endsWith(function, ".EquippedItem") || String::endsWith(function, ".FailureReason")) {
                this.collect(String::substring(function, 0, String::indexOf(function, uint16('.'))), this.other_GDInstructionOperands);
                if (this.other_GDInstructionOperands.isEmpty()) {
                    return "";
                }
                GDShopDialog@ shop = (cast<GDGameLayer>(this.other_GDInstructionOperands.get(0))).shop;
                if (String::endsWith(function, ".FailureReason")) {
                    return shop.failure();
                }
                return (String::endsWith(function, ".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)));
            }
            if ((function == "SettingsDialog::ChoiceValue") || (function == "SettingsDialog::this.gdUtil.ChoiceValue")) {
                auto jo12 = this.state.dialogs; return jo12.label(this.text(arg));
            }
            if (String::contains(function, ".Swipe::") && String::endsWith(function, "Average4Direction")) {
                return this.state.objectSwipe.average(false);
            }
            if (String::contains(function, ".Swipe::") && String::endsWith(function, "Average8Direction")) {
                return this.state.objectSwipe.average(true);
            }
            switch (function) {
            case "":
                    return this.text(arg);
            case "FileSystem.DesktopPath":
            case "FileSystem::DesktopPath":
            case "FileSystem::this.gdUtil.DesktopPath":
                    return GDDirectories::getInstance().desktopPath();
            case "FileSystem.DocumentsPath":
            case "FileSystem::DocumentsPath":
            case "FileSystem::this.gdUtil.DocumentsPath":
                    return GDDirectories::getInstance().documentsPath();
            case "FileSystem.PathDelimiter":
            case "FileSystem::PathDelimiter":
            case "FileSystem::this.gdUtil.PathDelimiter":
                    return jcharToString(FileSystem::PathDelimiter());
            case "FileSystem.UserHomePath":
            case "FileSystem::UserHomePath":
            case "FileSystem::this.gdUtil.UserHomePath":
                    return FileSystem::UserHomePath();
            case "FileSystem.DirectoryName":
            case "FileSystem::DirectoryName":
            case "FileSystem::this.gdUtil.DirectoryName":
                    return FileSystem::DirectoryName(this.text(arg));
            case "FileSystem.ExtensionName":
            case "FileSystem::ExtensionName":
            case "FileSystem::this.gdUtil.ExtensionName":
                    return FileSystem::ExtensionName(this.text(arg));
            case "LastPressedKey":
                    return this.state.lastPressedKey();
            case "Toolbar::SelectedTool":
            case "Toolbar::this.gdUtil.SelectedTool":
                    return this.state.selectedTool;
            case "NewLine":
                    return "\n";
            case "GetArgumentAsString":
                    return GDInstructionOperands::stringValue(this.arguments.getOrDefault(jbox(GDInstructionOperands::unquote(arg)), jbox("")));
            case "VariableString": {
                    auto jo13 = this.scope(arg); return this.variableText(jo13, (String::contains(arg, "[") ? this.structurePath(arg) : GDInstructionOperands::path(arg)));
                }
            case "GlobalVariableString": {
                    string globalTextPath = (String::contains(arg, "][") || String::contains(arg, ".") ? this.structurePath(arg) : GDInstructionOperands::path(arg));
                    if (this.game.implicitStructureStrings.containsKey(jbox(globalTextPath))) {
                        return (jstringOf(this.game.implicitStructureStrings.get(jbox(globalTextPath))));
                    }
                    return this.variableText(this.game, globalTextPath);
                }
            case "Choose::RandomString":
            case "Choose::this.gdUtil.RandomString":
                    return this.choose(arg);
            case "ArrayTools::Join":
            case "ArrayTools::this.gdUtil.Join": {
                    int comma = GDInstructionOperands::operator(arg, ",");
                    string source = String::trim(String::substring(arg, 0, comma));
                    auto jo14 = this.scope(source); JObject@ values = this.variables.get(jo14, GDInstructionOperands::path(source));
                    if (!((cast<JArray_String>(values) !is null))) {
                        return "";
                    }
                    return string::join(this.text(String::substring(arg, comma + 1)), jarrayOf_String(values));
                }
            case "StrReplaceAll":
            case "StrReplaceOne": {
                    int last = GDInstructionOperands::operator(arg, ",");
                    int first = GDInstructionOperands::operator(String::substring(arg, 0, last), ",");
                    string whole = this.text(String::substring(arg, 0, first));
                    string find = this.text(String::substring(arg, first + 1, last));
                    string replacement = this.text(String::substring(arg, last + 1));
                    if ((function == "StrReplaceAll")) {
                        return String::replace(whole, find, replacement);
                    }
                    int found = String::indexOf(whole, find);
                    return (found < 0 ? whole : String::substring(whole, 0, found) + replacement + String::substring(whole, found + int(find.length())));
                }
            case "SubStr": {
                    int end = GDInstructionOperands::operator(arg, ",");
                    int split = GDInstructionOperands::operator(String::substring(arg, 0, end), ",");
                    string original = this.text(String::substring(arg, 0, split));
                    auto jo15 = int(original.length()); int begin = Math::min(jo15, Math::max(0, int(jdoubleToInt(this.number(String::substring(arg, split + 1, end))))));
                    int length = Math::max(0, int(jdoubleToInt(this.number(String::substring(arg, end + 1)))));
                    return String::substring(original, begin, begin + Math::min(length, int(original.length()) - begin));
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
            case "Gamepads::this.gdUtil.GamepadType": {
                    auto jo16 = this.state; return jo16.gamepadType(int(jdoubleToInt(this.number(arg))));
                }
            case "Gamepads::this.gdUtil.LastButtonString": {
                    int layoutComma = GDInstructionOperands::operator(arg, ",");
                    auto jo17 = this.state; auto jo18 = int(jdoubleToInt(this.number(String::substring(arg, 0, layoutComma)))); return jo17.lastGamepadButton(jo18, this.text(String::substring(arg, layoutComma + 1)));
                }
            case "CommonUtils::this.gdUtil.ToLocaleString": {
                    auto jo19 = NumberFormat::getNumberInstance(); return jo19.format(this.number(arg));
                }
            case "TimeFormatter::ClipTime":
            case "TimeFormatter::this.gdUtil.ClipTime": {
                    {
                        int64 seconds = Math::max(int64(0), Math::round(this.number(arg)));
                        string partial = this.digits(seconds / 60 % 60, 2) + ":" + this.digits(seconds % 60, 2);
                        return (seconds < 3600 ? partial : this.digits(seconds / 3600, 2) + ":" + partial);
                    }
                }
            case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000": {
                    int64 millis = Math::floorMod(jdoubleToLong((this.number(arg) * 1000.0)), int64(86400000));
                    string clock = this.digits(millis / 3600000, 2) + ":" + this.digits(millis / 60000 % 60, 2) + ":" + this.digits(millis / 1000 % 60, 2) + "." + this.digits(millis % 1000, 3);
                    return (millis < 3600000 ? String::substring(clock, 3) : clock);
                }
            case "PlayerAuthentication::this.gdUtil.Username":
                    return "";
            case "SwipeGesture::Layer":
            case "SwipeGesture::this.gdUtil.Layer":
                    return this.state.swipe.layer;
            case "LargeNumberToString":
            case "ToString":
                    return GDInstructionOperands::stringValue(Double::valueOf(this.number(arg)));
            case "PlayingCard::Color":
            case "PlayingCard::this.gdUtil.Color":
                    return GDInstructionOperands::cardColor(this.number(arg));
            case "ColorConversion::HslToRgb":
            case "ColorConversion::this.gdUtil.HslToRgb":
                    return this.hslToRgb(arg);
            case "ColorConversion::RgbMean":
            case "ColorConversion::this.gdUtil.RgbMean":
                    return this.rgbMean(arg);
            default: {
                    if (String::endsWith(function, ".VariableString") && this.selected < this.selection.size()) {
                        GDObject@ anyType = (cast<GDGameLayer>(this.selection.get(this.selected))).gdObject;
                        if ((function == anyType.name + ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands::path(arg));
                        }
                    }
                    if (String::endsWith(function, ".AnimationName")) {
                        this.collect(String::substring(function, 0, int(function.length()) - int(".AnimationName".length())), this.other_GDInstructionOperands);
                        if (this.other_GDInstructionOperands.isEmpty()) {
                            return "";
                        }
                        GDObject@ anyType = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (String::endsWith(function, ".ObjectName")) {
                        this.collect(String::substring(function, 0, int(function.length()) - int(".ObjectName".length())), this.other_GDInstructionOperands);
                        return (this.other_GDInstructionOperands.isEmpty() ? "" : (cast<GDGameLayer>(this.other_GDInstructionOperands.get(0))).gdObject.name);
                    }
                    if (String::endsWith(function, ".String")) {
                        this.collect(String::substring(function, 0, int(function.length()) - int(".String".length())), this.other_GDInstructionOperands);
                        return (this.other_GDInstructionOperands.isEmpty() ? "" : (cast<GDGameLayer>(this.other_GDInstructionOperands.get(0))).Text());
                    }
                    if (String::endsWith(function, "GDGameLayer.Text")) {
                        this.collect(String::substring(function, 0, int(function.length()) - int("GDGameLayer.Text".length())), this.other_GDInstructionOperands);
                        return (this.other_GDInstructionOperands.isEmpty() ? "" : this.sourceLayer(this.other_GDInstructionOperands).Text());
                    }
                    if (String::endsWith(function, ".VariableString")) {
                        return this.objectText(String::substring(function, 0, String::indexOf(function, uint16('.'))), arg);
                    }
                    if (String::endsWith(function, ".Animation::Name") || String::endsWith(function, ".Animation::this.gdUtil.Name")) {
                        this.collect(String::substring(function, 0, String::indexOf(function, uint16('.'))), this.other_GDInstructionOperands);
                        if (this.other_GDInstructionOperands.isEmpty()) {
                            return "";
                        }
                        GDObject@ animated = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
                        return animated.getAnimationFromIndex(animated.animation);
                    }
                    if (String::endsWith(function, ".AnimationName")) {
                        this.collect(String::substring(function, 0, int(function.length()) - int(".AnimationName".length())), this.other_GDInstructionOperands);
                        if (this.other_GDInstructionOperands.isEmpty()) {
                            return "";
                        }
                        GDObject@ anyType = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
                        return anyType.getAnimationFromIndex(anyType.animation);
                    }
                    if (String::endsWith(function, ".ObjectName")) {
                        if (!this.state.clickedObject.isEmpty()) {
                            return this.state.clickedObject;
                        }
                        this.collect(String::substring(function, 0, int(function.length()) - 11), this.other_GDInstructionOperands);
                        return (this.other_GDInstructionOperands.isEmpty() ? "" : (cast<GDGameLayer>(this.other_GDInstructionOperands.get(0))).gdObject.name);
                    }
                    if (String::endsWith(function, ".Layer")) {
                        string name = String::substring(function, 0, int(function.length()) - 6);
                        if ((cast<GDGameLayer>(this.arguments.get(jbox(name))) !is null)) {
                            return (cast<GDGameLayer>(this.arguments.get(jbox(name)))).gdObject.gdLayerName;
                        }
                        if (this.selected < this.selection.size() && (name == (cast<GDGameLayer>(this.selection.get(this.selected))).gdObject.name)) {
                            return (cast<GDGameLayer>(this.selection.get(this.selected))).gdObject.gdLayerName;
                        }
                        this.collect(name, this.other_GDInstructionOperands);
                        return (this.other_GDInstructionOperands.isEmpty() ? "" : (cast<GDGameLayer>(this.other_GDInstructionOperands.get(0))).gdObject.gdLayerName);
                    }
                    return GDInstructionOperands::stringValue(Double::valueOf(this.number(expression)));
                }
            }
        }
        if (this.state.eventNumbers.containsKey(jbox(expression))) {
            return GDInstructionOperands::stringValue(cast<JDouble>(this.state.eventNumbers.get(jbox(expression))));
        }
        if (this.arguments.containsKey(jbox(expression))) {
            return GDInstructionOperands::stringValue(this.arguments.get(jbox(expression)));
        }
        string name = GDInstructionOperands::path(expression);
        int separator = String::indexOf(expression, uint16('.'));
        if (separator > 0 && !String::startsWith(expression, "this.") && !String::startsWith(expression, "globals.") && !String::startsWith(expression, "gameGlobals.")) {
            this.collect(String::substring(expression, 0, separator), this.other_GDInstructionOperands);
            if (!this.other_GDInstructionOperands.isEmpty()) {
                GDObject@ data = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
                string property = String::substring(expression, separator + 1);
                int arrayStart = String::indexOf(property, uint16('['));
                if (arrayStart > 0 && String::endsWith(property, "]") && this.variables.has(data, String::substring(property, 0, arrayStart))) {
                    return this.variableText(data, property);
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property);
                }
            }
        }
        int bracket = String::indexOf(name, uint16('['));
        JObject@ jo20; if (bracket > 0 && String::endsWith(name, "]") && (((@jo20 = this.owner(name)) is null || true) && this.variables.has(jo20, String::substring(name, 0, bracket)))) {
            return this.variableText(this.owner(name), name);
        }
        int close = String::indexOf(name, "].", bracket + 1);
        if (bracket > 0 && close > bracket) {
            int index = int(jdoubleToInt(this.number(String::substring(name, bracket + 1, close))));
            string field = String::substring(name, 0, bracket + 1) + jstr(index) + String::substring(name, close);
            if (this.state.structureStrings.containsKey(jbox(field))) {
                return (jstringOf(this.state.structureStrings.get(jbox(field))));
            }
            string childPath = this.structurePath(field);
            JObject@ childOwner = this.scope(expression);
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath);
            }
        }
        JObject@ scope = this.scope(expression);
        if (this.variables.has(scope, name)) {
            return this.variableText(scope, name);
        }
        int field = String::indexOf(expression, uint16('.'));
        if (field > 0 && Character::isJavaIdentifierStart(String::charAt(expression, 0))) {
            auto jo21 = String::substring(expression, 0, field); return this.objectText(jo21, String::substring(expression, field + 1));
        }
        return expression;
    }
    

    double numericVariable(JObject@ scope, string path)
    {
        if (scope is this.scene && this.state.sliderNumbers.containsKey(jbox(path))) {
            return (cast<JDouble>(this.state.sliderNumbers.get(jbox(path)))).doubleValue();
        }
        if (!this.variables.has(scope, path)) {
            return 0.0;
        }
        JObject@ value = this.variables.get(scope, path);
        if ((cast<Number>(value) !is null)) {
            return (cast<Number>(value)).doubleValue();
        }
        if ((cast<JBoolean>(value) !is null)) {
            return double((Boolean::TRUE.equals(value) ? 1 : 0));
        }
        string literal = String::trim(value.toString());
        if (literal.isEmpty()) {
            return 0.0;
        }
        return Double::parseDouble(literal);
    }
    

    double behaviorValue(GDGameLayer@ layer, string function, string argument)
    {
        string method = String::replace(function, "::this.gdUtil.", "::");
        if (String::contains(method, ".PlayingCard::")) {
            auto jo22 = this.cardId(layer, "PlayingCard"); return GDInstructionOperands::cardNumber(jo22, String::substring(method, String::lastIndexOf(method, "::") + 2));
        }
        if (String::endsWith(method, "::AimingAngle")) {
            auto jo23 = String::indexOf(method, uint16('.')) + 1; return layer.gdObject.turret(String::substring(method, jo23, String::indexOf(method, "::"))).angle();
        }
        if (String::endsWith(method, ".PathPainter::IntersectionX") || String::endsWith(method, ".PathPainter::IntersectionY")) {
            if (this.state.fieldPaths.containsKey(layer)) {
                GDFieldPath@ path = cast<GDFieldPath>(this.state.fieldPaths.get(layer));
                return (String::endsWith(method, "IntersectionX") ? path.hitX : path.hitY);
            }
            string field = "__behavior.PathPainter.MarchingSquare" + String::substring(method, String::indexOf(method, "::") + 2);
            if (this.variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field);
            }
        }
        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unknown behavior expression " + function));
        return 0.0;
    }
    

    double groupCenter(string group, bool horizontal)
    {
        ArrayList@ layers = ArrayList().jinit_ArrayList();
        this.collect(String::trim(group), layers);
        double min = Double::POSITIVE_INFINITY;
        double max = Double::NEGATIVE_INFINITY;
        { Iterator@ jeach6 = layers.iterator(); while (jeach6.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach6.next());
            if (layer.isDestroyed()) {
                continue;
            }
            min = Math::min(min, GDInstructionOperands::property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
            max = Math::max(max, GDInstructionOperands::property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
        } }
        return (min <= max ? (min + max) * 0.5 : 0);
    }
    

    double betweenPositions(string coordinates, bool distance)
    {
        int third = GDInstructionOperands::operator(coordinates, ",");
        int second = GDInstructionOperands::operator(String::substring(coordinates, 0, third), ",");
        int first = GDInstructionOperands::operator(String::substring(coordinates, 0, second), ",");
        double x1 = this.number(String::substring(coordinates, 0, first));
        double y1 = this.number(String::substring(coordinates, first + 1, second));
        double x2 = this.number(String::substring(coordinates, second + 1, third));
        double y2 = this.number(String::substring(coordinates, third + 1));
        if (distance) {
            return Math::hypot(x2 - x1, y2 - y1);
        }
        return Math::toDegrees(Math::atan2(y2 - y1, x2 - x1));
    }
    

    double number(string value)
    {
        string expression = GDInstructionOperands::term(value);
        if (expression.isEmpty()) {
            return 0.0;
        }
        if ((expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime")) {
            return double(this.util.globalsGameTickTimeDelayHelper.startTime);
        }
        try {
            return Double::parseDouble(expression);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<NumberFormatException>(jex0) !is null) {
                NumberFormatException@ notLiteral = cast<NumberFormatException>(jex0);
            }
            else { jthrow(jex0); }
        }
        int split = GDInstructionOperands::operator(expression, "+-");
        if (split < 0) {
            split = GDInstructionOperands::operator(expression, "*/");
        }
        if (split > 0) {
            double left = this.number(String::substring(expression, 0, split));
            double right = this.number(String::substring(expression, split + 1));
            switch (String::charAt(expression, split)) {
            case uint16('+'):
                    return left + right;
            case uint16('-'):
                    return left - right;
            case uint16('*'):
                    return left * right;
            default:
                    return (right == 0 ? jdiv(right, left) : left / right);
            }
        }
        if (String::startsWith(expression, "-")) {
            return -this.number(String::substring(expression, 1));
        }
        int open = String::indexOf(expression, uint16('('));
        if (open >= 0 && String::endsWith(expression, ")")) {
            string function = String::substring(expression, 0, open);
            string arg = String::substring(expression, open + 1, int(expression.length()) - 1);
            if (String::contains(function, ".Swipe::")) {
                return this.state.objectSwipe.measure(function);
            }
            if (String::startsWith(function, "SwipeGesture::")) {
                return this.state.swipe.value(function, this.state.sceneTime());
            }
            switch (function) {
            case "Gamepads::GamepadCount":
            case "Gamepads::this.gdUtil.GamepadCount":
                    return double(this.state.gamepadCount());
            case "SpriteMultitouchJoystick::StickAngle":
            case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
            case "SpriteMultitouchJoystick::StickForce":
            case "SpriteMultitouchJoystick::this.gdUtil.StickForce": {
                    {
                        int separator = GDInstructionOperands::operator(arg, ",");
                        if (separator < 0) {
                            return 0.0;
                        }
                        auto jo24 = this.state; auto jo25 = int(jdoubleToInt(this.number(String::substring(arg, 0, separator)))); auto jo26 = this.text(String::substring(arg, separator + 1)); return jo24.touchStick(jo25, jo26, String::endsWith(function, "StickAngle"));
                    }
                }
            case "Gamepads::StickAngle":
            case "Gamepads::this.gdUtil.StickAngle":
            case "Gamepads::StickForce":
            case "Gamepads::this.gdUtil.StickForce": {
                    {
                        int stickComma = GDInstructionOperands::operator(arg, ",");
                        auto jo27 = this.state; auto jo28 = int(jdoubleToInt(this.number(String::substring(arg, 0, stickComma)))); auto jo29 = this.text(String::substring(arg, stickComma + 1)); return jo27.stick(jo28, jo29, String::endsWith(function, "StickAngle"));
                    }
                }
            case "Gamepads::LastButtonID":
            case "Gamepads::this.gdUtil.LastButtonID": {
                    auto jo30 = this.state; return double(jo30.lastButtonId(int(jdoubleToInt(this.number(arg)))));
                }
            case "Gamepads::AxisValue":
            case "Gamepads::this.gdUtil.AxisValue": {
                    {
                        int lastComma = GDInstructionOperands::operator(arg, ",");
                        int firstComma = GDInstructionOperands::operator(String::substring(arg, 0, lastComma), ",");
                        auto jo31 = this.state; auto jo32 = int(jdoubleToInt(this.number(String::substring(arg, 0, firstComma)))); auto jo33 = this.text(String::substring(arg, firstComma + 1, lastComma)); return double(jo31.axisValue(jo32, jo33, this.text(String::substring(arg, lastComma + 1))));
                    }
                }
            case "SettingsDialog::NumberValue":
            case "SettingsDialog::this.gdUtil.NumberValue": {
                    auto jo34 = this.state.dialogs; return jo34.number(this.text(arg));
                }
            case "StrFind": {
                    {
                        int separator = GDInstructionOperands::operator(arg, ",");
                        if (separator < 0) {
                            return double(-1);
                        }
                        string searched = this.text(String::substring(arg, 0, separator));
                        return double(String::indexOf(searched, this.text(String::substring(arg, separator + 1))));
                    }
                }
            case "StrLength":
                    return double(int(this.text(arg).length()));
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
                    return Math::toRadians(this.number(arg));
            case "ToDeg":
                    return Math::toDegrees(this.number(arg));
            case "cos":
                    return Math::cos(this.number(arg));
            case "sign":
                    return Math::signum(this.number(arg));
            case "sin":
                    return Math::sin(this.number(arg));
            case "atan2": {
                    int axes = GDInstructionOperands::operator(arg, ",");
                    auto jo35 = this.number(String::substring(arg, 0, axes)); return Math::atan2(jo35, this.number(String::substring(arg, axes + 1)));
                }
            case "AngleBetweenPositions":
                    return this.betweenPositions(arg, false);
            case "FindCenterOfObjects::CenterOfObjectsX":
            case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
            case "FindCenterOfObjects::CenterOfObjectsY":
            case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY": {
                    {
                        this.collect(GDInstructionOperands::path(arg), this.other_GDInstructionOperands);
                        bool horizontal = String::endsWith(function, "X");
                        int min = Integer::MAX_VALUE;
                        int max = Integer::MIN_VALUE;
                        { Iterator@ jeach7 = this.other_GDInstructionOperands.iterator(); while (jeach7.hasNext()) {
                            GDGameLayer@ item = cast<GDGameLayer>(jeach7.next());
                            if (!item.isDestroyed()) {
                                min = Math::min(min, (horizontal ? item.getXP() : item.getYP()));
                                max = Math::max(max, (horizontal ? item.getX2() : item.getY2()));
                            }
                        } }
                        if (max < min) {
                            return double(((horizontal ? this.state.cameraLeft("") + this.util.SceneWindowWidth() / 2 : this.state.cameraTop("") + this.util.SceneWindowHeight() / 2)));
                        }
                        return (double(max) + double(min)) / 2.0;
                    }
                }
            case "DungeonGenerator::RoomID":
            case "DungeonGenerator::this.gdUtil.RoomID":
            case "DungeonGenerator::NeighborCount":
            case "DungeonGenerator::this.gdUtil.NeighborCount": {
                    this.collect(GDInstructionOperands::path(arg), this.other_GDInstructionOperands);
                    GDObject@ jo36; return (this.other_GDInstructionOperands.isEmpty() ? 0 : (((@jo36 = this.sourceLayer(this.other_GDInstructionOperands).gdObject) is null || true) ? this.numericVariable(jo36, (String::endsWith(function, "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")) : this.numericVariable(jo36, (String::endsWith(function, "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors"))));
                }
            case "MinesweeperFunctions::NeighborCount":
            case "MinesweeperFunctions::this.gdUtil.NeighborCount":
                    this.collect(GDInstructionOperands::path(arg), this.other_GDInstructionOperands);
                    return (this.other_GDInstructionOperands.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other_GDInstructionOperands).gdObject, GDInstructionOperands::GRID_NEIGHBORS));
            case "Count":
                    return double(this.countInstances(GDInstructionOperands::path(arg), true));
            case "":
            case "Variable":
            case "VariableNumber":
                    if (String::contains(arg, "][") || String::contains(arg, "].") || String::contains(arg, ".VariableString(") || String::contains(arg, "[\"")) {
                        auto jo37 = this.scope(arg); return this.numericVariable(jo37, this.structurePath(arg));
                    }
                    return this.number(arg);
            case "GlobalVariable":
                    return this.numericVariable(this.game, GDInstructionOperands::path(arg));
            case "GetArgumentAsNumber": {
                    {
                        auto jo38 = jbox(GDInstructionOperands::unquote(arg)); string argument = String::trim(this.arguments.getOrDefault(jo38, Integer::valueOf(0)).toString());
                        return (argument.isEmpty() ? 0.0 : Double::parseDouble(argument));
                    }
                }
            case "SceneWindowWidth":
            case "CameraWidth":
                    return double(this.util.SceneWindowWidth());
            case "ScreenHeight":
            case "SceneWindowHeight":
            case "CameraHeight":
                    return double(this.util.SceneWindowHeight());
            case "MouseX":
            case "CursorX": {
                    double centerX = double(this.util.SceneWindowWidth()) / 2.0;
                    string mouseLayerX = this.cameraLayer(arg);
                    return double(this.state.projectedOrigin(mouseLayerX, true)) + centerX + jdiv(this.state.cameraZoom(mouseLayerX), (double(this.util.MouseX()) - centerX));
                }
            case "MouseY":
            case "CursorY": {
                    double centerY = double(this.util.SceneWindowHeight()) / 2.0;
                    string mouseLayerY = this.cameraLayer(arg);
                    return double(this.state.projectedOrigin(mouseLayerY, false)) + centerY + jdiv(this.state.cameraZoom(mouseLayerY), (double(this.util.MouseY()) - centerY));
                }
            case "min":
            case "max": {
                    int divider = GDInstructionOperands::operator(arg, ",");
                    double lhs = this.number(String::substring(arg, 0, divider));
                    double rhs = this.number(String::substring(arg, divider + 1));
                    return (("min" == function) ? Math::min(lhs, rhs) : Math::max(lhs, rhs));
                }
            case "lerp": {
                    int weight = GDInstructionOperands::operator(arg, ",");
                    int boundary = GDInstructionOperands::operator(String::substring(arg, 0, weight), ",");
                    double from = this.number(String::substring(arg, 0, boundary));
                    return from + (this.number(String::substring(arg, boundary + 1, weight)) - from) * this.number(String::substring(arg, weight + 1));
                }
            case "clamp": {
                    int last = GDInstructionOperands::operator(arg, ",");
                    int first = GDInstructionOperands::operator(String::substring(arg, 0, last), ",");
                    auto jo39 = this.number(String::substring(arg, first + 1, last)); auto jo40 = this.number(String::substring(arg, last + 1)); return Math::max(jo39, Math::min(jo40, this.number(String::substring(arg, 0, first))));
                }
            case "PinchGesture::CurrentCenterX":
            case "PinchGesture::this.gdUtil.CurrentCenterX": {
                    auto jo41 = this.state; return jo41.pinchCenter(true, this.text(arg));
                }
            case "PinchGesture::CurrentCenterY":
            case "PinchGesture::this.gdUtil.CurrentCenterY": {
                    auto jo42 = this.state; return jo42.pinchCenter(false, this.text(arg));
                }
            case "StartedTouchOrMouseCount":
            case "StartedTouchCount":
                    return double(this.state.startedTouches());
            case "StartedTouchOrMouseId":
            case "StartedTouchId": {
                    auto jo43 = this.state; return double(jo43.startedId(int(jdoubleToInt(this.number(arg)))));
                }
            case "TouchX":
            case "TouchY": {
                    string idExpression = arg;
                    int touchSeparator = GDInstructionOperands::operator(idExpression, ",");
                    while (touchSeparator >= 0) {
                        idExpression = String::substring(idExpression, 0, touchSeparator);
                        touchSeparator = GDInstructionOperands::operator(idExpression, ",");
                    }
                    int touchId = int(jdoubleToInt(this.number(idExpression)));
                    return double(this.state.touchCoordinate(touchId, ("TouchX" == function)));
                }
            case "ToNumber":
                    try {
                        return Double::parseDouble(this.text(arg));
                    } catch {
                        Throwable@ jex1 = jcatch();
                        if (cast<NumberFormatException>(jex1) !is null) {
                            NumberFormatException@ invalid = cast<NumberFormatException>(jex1);
                        return 0.0;
                        }
                        else { jthrow(jex1); }
                    }
            case "sqrt":
                    return Math::sqrt(this.number(arg));
            case "mod": {
                    int moduloComma = GDInstructionOperands::operator(arg, ",");
                    double divisor = this.number(String::substring(arg, moduloComma + 1));
                    return (divisor == 0.0 ? 0 : (divisor == 0 ? jrem(divisor, this.number(String::substring(arg, 0, moduloComma))) : this.number(String::substring(arg, 0, moduloComma)) % divisor));
                }
            case "pow": {
                    int powerComma = GDInstructionOperands::operator(arg, ",");
                    auto jo44 = this.number(String::substring(arg, 0, powerComma)); return Math::pow(jo44, this.number(String::substring(arg, powerComma + 1)));
                }
            case "floor":
                    return Math::floor(this.number(arg));
            case "ReadPixels::this.gdUtil.ReadPixelRed":
            case "ReadPixels::this.gdUtil.ReadPixelGreen":
            case "ReadPixels::this.gdUtil.ReadPixelBlue":
            case "ReadPixels::this.gdUtil.ReadPixelAlpha":
            case "ReadPixels::ReadPixelRed":
            case "ReadPixels::ReadPixelGreen":
            case "ReadPixels::ReadPixelBlue":
            case "ReadPixels::ReadPixelAlpha": {
                    int pixelComma = GDInstructionOperands::operator(arg, ",");
                    int px = int(jdoubleToInt(this.number(String::substring(arg, 0, pixelComma))));
                    int py = int(jdoubleToInt(this.number(String::substring(arg, pixelComma + 1))));
                    return this.state.channel(function, px, py);
                }
            case "roundTo": {
                    int roundSeparator = GDInstructionOperands::operator(arg, ",");
                    double precision = Math::pow(10, this.number(String::substring(arg, roundSeparator + 1)));
                    return (precision == 0 ? jdiv(precision, Math::floor(this.number(String::substring(arg, 0, roundSeparator)) * precision + 0.5)) : Math::floor(this.number(String::substring(arg, 0, roundSeparator)) * precision + 0.5) / precision);
                }
            case "round":
                    return Math::floor(this.number(arg) + 0.5);
            case "ceil":
                    return Math::ceil(this.number(arg));
            case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
            case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
            case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
            case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                    return this.groupCenter(arg, String::endsWith(function, "X"));
            case "PlayingCard::Value":
            case "PlayingCard::this.gdUtil.Value":
            case "PlayingCard::SuiteId":
            case "PlayingCard::this.gdUtil.SuiteId": {
                    auto jo45 = this.number(arg); return GDInstructionOperands::cardNumber(jo45, String::replace(String::substring(function, String::lastIndexOf(function, "::") + 2), "this.gdUtil.", ""));
                }
            case "PlayingCard::Count":
            case "PlayingCard::this.gdUtil.Count":
                    return double(GDInstructionOperands::RANKS_PER_SUIT * GDInstructionOperands::SUITS);
            case "RectangleMovement::DistanceToClosestEdge":
            case "RectangleMovement::this.gdUtil.DistanceToClosestEdge": {
                    {
                        int edgeSeparator = GDInstructionOperands::operator(arg, ",");
                        if (edgeSeparator < 0) {
                            return 0.0;
                        }
                        this.rectangleObjects(String::trim(String::substring(arg, 0, edgeSeparator)));
                        if (this.other_GDInstructionOperands.isEmpty()) {
                            return 0.0;
                        }
                        GDGameLayer@ center = this.sourceLayer(this.other_GDInstructionOperands);
                        this.rectangleObjects(String::trim(String::substring(arg, edgeSeparator + 1)));
                        if (this.other_GDInstructionOperands.isEmpty()) {
                            return 0.0;
                        }
                        return GDInstructionOperands::distanceToClosestEdge(center, this.sourceLayer(this.other_GDInstructionOperands));
                    }
                }
            case "PlayingCard::MaxValue":
            case "PlayingCard::this.gdUtil.MaxValue":
                    return double(GDInstructionOperands::RANKS_PER_SUIT - 1);
            case "CurvedMovement::PathEndX":
            case "CurvedMovement::PathEndY":
            case "CurvedMovement::this.gdUtil.PathEndX":
            case "CurvedMovement::this.gdUtil.PathEndY": {
                    auto jo46 = this.state.curves; auto jo47 = this.text(arg); return jo46.endpoint(jo47, String::endsWith(function, "X"));
                }
            case "XFromAngleAndDistance":
            case "YFromAngleAndDistance": {
                    {
                        int splitAt = GDInstructionOperands::operator(arg, ",");
                        if (splitAt < 0) {
                            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Expected angle and distance"));
                        }
                        double radians = Math::toRadians(this.number(String::substring(arg, 0, splitAt)));
                        double distance = this.number(String::substring(arg, splitAt + 1));
                        return distance * ((String::startsWith(function, "X") ? Math::cos(radians) : Math::sin(radians)));
                    }
                }
            case "Choose::RandomNumber":
            case "Choose::this.gdUtil.RandomNumber":
                    return GDInstructionOperands::parseChoice(this.choose(arg));
            case "RandomWithStep": {
                    int stepSeparator = GDInstructionOperands::operator(arg, ",");
                    int limitSeparator = GDInstructionOperands::operator(String::substring(arg, 0, stepSeparator), ",");
                    auto jo48 = int(jdoubleToInt(this.number(String::substring(arg, 0, limitSeparator)))); auto jo49 = int(jdoubleToInt(this.number(String::substring(arg, limitSeparator + 1, stepSeparator)))); return this.util.RandomWithStep(jo48, jo49, int(jdoubleToInt(this.number(String::substring(arg, stepSeparator + 1)))));
                }
            case "Noise::Seed":
            case "Noise::this.gdUtil.Seed":
                    return double(this.state.noise.seed());
            case "Noise::Simplex2":
            case "Noise::this.gdUtil.Simplex2": {
                    {
                        int noiseSeparator = GDInstructionOperands::operator(arg, ",");
                        auto jo50 = this.state; auto jo51 = this.number(String::substring(arg, 0, noiseSeparator)); return jo50.noise2d("", jo51, this.number(String::substring(arg, noiseSeparator + 1)));
                    }
                }
            case "Noise::Noise2d":
            case "Noise::this.gdUtil.Noise2d": {
                    {
                        int noiseSecondComma = GDInstructionOperands::operator(arg, ",");
                        int noiseFirstComma = GDInstructionOperands::operator(String::substring(arg, 0, noiseSecondComma), ",");
                        string generator = this.text(String::substring(arg, 0, noiseFirstComma));
                        auto jo52 = this.state; auto jo53 = this.number(String::substring(arg, noiseFirstComma + 1, noiseSecondComma)); return jo52.noise2d(generator, jo53, this.number(String::substring(arg, noiseSecondComma + 1)));
                    }
                }
            case "ExtendedMath::Map":
            case "ExtendedMath::this.gdUtil.Map": {
                    {
                        double[]@ numbers = array<double>(5);
                        int end = int(arg.length());
                        for (int index = 4; index >= 0; index--) {
                            int start = GDInstructionOperands::operator(String::substring(arg, 0, end), ",");
                            numbers[index] = this.number(String::substring(arg, start + 1, end));
                            end = start;
                        }
                        if (numbers[2] == numbers[1]) {
                            return numbers[3];
                        }
                        return numbers[3] + jdiv((numbers[2] - numbers[1]), (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]));
                    }
                }
            case "RandomFloat":
                    return double(this.util.RandomFloat(this.number(arg)));
            case "RandomFloatInRange": {
                    int floatComma = GDInstructionOperands::operator(arg, ",");
                    auto jo54 = this.number(String::substring(arg, 0, floatComma)); return double(this.util.RandomFloatInRange(jo54, this.number(String::substring(arg, floatComma + 1))));
                }
            case "RandomInRange": {
                    int comma = GDInstructionOperands::operator(arg, ",");
                    auto jo55 = int(jdoubleToInt(this.number(String::substring(arg, 0, comma)))); return double(this.util.RandomInRange(jo55, int(jdoubleToInt(this.number(String::substring(arg, comma + 1))))));
                }
            case "Random":
                    return this.util.Random(int(jdoubleToInt(this.number(arg))));
            case "DialogueTree::OptionsCount":
            case "DialogueTree::this.gdUtil.OptionsCount":
                    return double(this.state.dialogue.optionCount());
            case "AngleDifference": {
                    int angleSeparator = GDInstructionOperands::operator(arg, ",");
                    return Math::IEEEremainder(this.number(String::substring(arg, 0, angleSeparator)) - this.number(String::substring(arg, angleSeparator + 1)), 360.0);
                }
            case "exp":
                    return Math::exp(this.number(arg));
            case "abs":
                    return Math::abs(this.number(arg));
            case "MousePointerLock::MovementX":
            case "MousePointerLock::this.gdUtil.MovementX":
            case "MousePointerLock::MovementY":
            case "MousePointerLock::this.gdUtil.MovementY": {
                    auto jo56 = this.util.MouseX(); this.state.relativePointer.hover(jo56, this.util.MouseY());
                    return (String::endsWith(function, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy);
                }
            case "MousePointerLock::TouchSpeedFactor":
            case "MousePointerLock::this.gdUtil.TouchSpeedFactor":
                    return this.state.relativePointer.touchSpeed;
            case "MousePointerLock::TouchX":
            case "MousePointerLock::this.gdUtil.TouchX":
            case "MousePointerLock::TouchY":
            case "MousePointerLock::this.gdUtil.TouchY": {
                    auto jo57 = this.state; auto jo58 = int(jdoubleToInt(this.number(arg))); return double(jo57.touchCoordinate(jo58, String::endsWith(function, "TouchX")));
                }
            case "WithThreeJS::this.gdUtil.CameraAngle": {
                    string axis = this.text(arg);
                    if (("X" == axis)) {
                        return -Math::IEEEremainder(this.state.cameraPitch, 360);
                    }
                    if (("Y" == axis)) {
                        return Math::IEEEremainder(this.state.cameraYaw, 360);
                    }
                    jthrow(UnsupportedOperationException().jinit_UnsupportedOperationException("Camera axis " + axis));
                }
            case "TimerElapsedTime": {
                    auto jo59 = this.state; return jo59.timerSeconds(this.text(arg));
                }
            case "Raycaster3D::IntersectionX":
            case "Raycaster3D::this.gdUtil.IntersectionX":
                    return this.state.intersectionX;
            case "Raycaster3D::IntersectionY":
            case "Raycaster3D::this.gdUtil.IntersectionY":
                    return this.state.intersectionY;
            case "ColorConversion::Hue":
            case "ColorConversion::this.gdUtil.Hue":
                    return GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl(GDInstruction::tintColor(this.text(arg))).hue * 360.0;
            case "ColorConversion::Saturation":
            case "ColorConversion::this.gdUtil.Saturation":
                    return GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl(GDInstruction::tintColor(this.text(arg))).saturation * 100.0;
            case "ColorConversion::Lightness":
            case "ColorConversion::this.gdUtil.Lightness":
                    return GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl(GDInstruction::tintColor(this.text(arg))).lightness * 100.0;
            case "LinkTools::CostSum":
            case "LinkTools::this.gdUtil.CostSum":
                    this.collect(String::trim(arg), this.other_GDInstructionOperands);
                    if (this.other_GDInstructionOperands.isEmpty()) {
                        return 0.0;
                    }
                    return this.numericVariable(this.sourceLayer(this.other_GDInstructionOperands).gdObject, GDLinkedGrid::DISTANCE);
            case "FPS::FPS":
            case "FPS::PreciseFPS":
                    return this.state.frameRate();
            case "TimeDelta":
                    return this.util.TimeDelta();
            case "SoundChannelVolume":
            case "MusicChannelVolume": {
                    {
                        auto jo60 = ((("SoundChannelVolume" == function) ? this.game.soundChannels : this.game.musicChannels)); GDGlobals_Channel@ volumeChannel = cast<GDGlobals_Channel>(jo60.get(Integer::valueOf(int(jdoubleToInt(this.number(arg))))));
                        return (volumeChannel is null ? 0 : double(volumeChannel.volume) + volumeChannel.volumeFraction);
                    }
                }
            case "MusicChannelPlayingOffset": {
                    GDGlobals_Channel@ music = cast<GDGlobals_Channel>(this.game.musicChannels.get(Integer::valueOf(int(jdoubleToInt(this.number(arg))))));
                    return (music is null ? 0 : double(music.player.getMediaTime()) / 1000000.0);
                }
            case "TimeFromStart":
                    return double(this.state.sceneTime()) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
            case "TimeScale":
                    return this.state.timeScale;
            case "LayerTimeScale": {
                    auto jo61 = this.state.layerTimeScale; auto jo62 = jbox(this.text(arg)); return (cast<JDouble>(jo61.getOrDefault(jo62, Double::valueOf(1.0)))).doubleValue();
                }
            case "Time":
                    return double(this.util.Time(this.text(arg)));
            case "CameraZoom": {
                    auto jo63 = this.state; return jo63.cameraZoom(this.cameraLayer(arg));
                }
            case "CameraX":
            case "CameraCenterX": {
                    auto jo64 = this.state; return double(jo64.cameraLeft(this.cameraLayer(arg))) + double(this.util.SceneWindowWidth()) / 2.0;
                }
            case "CameraY":
            case "CameraCenterY": {
                    auto jo65 = this.state; return double(jo65.cameraTop(this.cameraLayer(arg))) + double(this.util.SceneWindowHeight()) / 2.0;
                }
            case "CameraRotation":
            case "VueRotation":
            case "CameraAngle": {
                    auto jo66 = this.state.cameraAngles; auto jo67 = jbox(this.cameraLayer(arg)); return (cast<JDouble>(jo66.getOrDefault(jo67, Double::valueOf(0.0)))).doubleValue();
                }
            case "CameraBorderLeft": {
                    auto jo68 = this.state; return double(jo68.cameraLeft(this.cameraLayer(arg)));
                }
            case "CameraBorderTop": {
                    auto jo69 = this.state; return double(jo69.cameraTop(this.cameraLayer(arg)));
                }
            case "CameraBorderRight": {
                    auto jo70 = this.state; return double(jo70.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth());
                }
            case "CameraBorderBottom": {
                    auto jo71 = this.state; return double(jo71.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight());
                }
            case "ArrayTools::IndexOf":
            case "ArrayTools::this.gdUtil.IndexOf": {
                    int splitAt = GDInstructionOperands::operator(arg, ",");
                    if (splitAt < 0) {
                        return double(-1);
                    }
                    string sourceName = GDInstructionOperands::path(String::trim(String::substring(arg, 0, splitAt)));
                    JObject@ items = this.variables.get(this.scope(sourceName), sourceName);
                    if (!jclass_isArray(jClassName(items))) {
                        return double(-1);
                    }
                    double sought = this.number(String::substring(arg, splitAt + 1));
                    for (int at = 0; at < Array::getLength(items); at++) {
                        JObject@ item = Array::get(items, at);
                        if ((cast<Number>(item) !is null) && (cast<Number>(item)).doubleValue() == sought) {
                            return double(at);
                        }
                    }
                    return double(-1);
                }
            case "Inventory::Count":
            case "Inventories::ItemCount":
            case "Inventories::this.gdUtil.ItemCount":
            case "Inventories::ItemCapacity":
            case "Inventories::this.gdUtil.ItemCapacity": {
                    int separator = GDInstructionOperands::operator(arg, ",");
                    if (separator < 0) {
                        return 0.0;
                    }
                    string inventoryName = this.text(String::substring(arg, 0, separator));
                    string itemName = this.text(String::substring(arg, separator + 1));
                    if (itemName.isEmpty()) {
                        return 0.0;
                    }
                    return this.numericVariable(this.scene, "Inventories." + inventoryName + "." + itemName + ((String::endsWith(function, "ItemCapacity") ? ".Capacity" : ".Count")));
                }
            case "SceneInstancesCount":
                    return double(this.countInstances(GDInstructionOperands::path(arg), false));
            case "PickedInstancesCount":
                    return double(this.countInstances(GDInstructionOperands::path(arg), true));
            case "VariableChildCount": {
                    auto jo72 = this.scope(arg); return double(this.variables.count(jo72, (String::contains(arg, "][") ? this.structurePath(arg) : GDInstructionOperands::path(arg))));
                }
            case "GlobalVariableChildCount":
                    return double(this.variables.count(this.game, GDInstructionOperands::path(arg)));
            default: {
                    int dot = String::indexOf(function, uint16('.'));
                    if (dot > 0) {
                        string name = String::substring(function, 0, dot);
                        string method = String::substring(function, dot + 1);
                        GDGameLayer@ layer;
                        if (this.selected < this.selection.size() && (name == (cast<GDGameLayer>(this.selection.get(this.selected))).gdObject.name)) {
                            @layer = cast<GDGameLayer>(this.selection.get(this.selected));
                        } else {
                            this.collect(name, this.other_GDInstructionOperands);
                            if (this.other_GDInstructionOperands.isEmpty()) {
                                return 0.0;
                            }
                            @layer = this.sourceLayer(this.other_GDInstructionOperands);
                        }
                        int behaviorSeparator = String::indexOf(method, "::");
                        if (layer.dialogueBox !is GDDialogueBox::EMPTY) {
                            if ((method == "LineCount")) {
                                return double(layer.dialogueBox.lineCount());
                            }
                            if ((method == "CurrentLineIndex")) {
                                return double(layer.dialogueBox.lineIndex());
                            }
                        }
                        if (layer.weaponHud !is GDWeaponHud::EMPTY && (method == "ActiveSlot")) {
                            return layer.weaponHud.selected();
                        }
                        if (String::startsWith(method, "FireBullet::")) {
                            string stat = GDInstructionOperands::term(String::substring(method, int("FireBullet::".length())));
                            if ((stat == "ReloadTimeLeft")) {
                                return Math::max(0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"));
                            }
                            if ((stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload") || (stat == "AmmoQuantity") || (stat == "ReloadDuration")) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." + stat);
                            }
                        }
                        if (layer.upgradePicker !is GDUpgradePicker::EMPTY) {
                            if ((method == "RerollCount") || (method == "this.gdUtil.RerollCount")) {
                                return double(layer.upgradePicker.rerolls);
                            }
                            if ((method == "CardCount") || (method == "this.gdUtil.CardCount")) {
                                return double(layer.upgradePicker.count());
                            }
                        }
                        if (String::startsWith(method, "PlayingCard::")) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if (behaviorSeparator > 0 && String::endsWith(method, "Id") && arg.isEmpty()) {
                            string behavior = String::substring(method, 0, behaviorSeparator + 2);
                            string property = GDInstructionOperands::term(String::substring(method, behaviorSeparator + 2));
                            return this.numericVariable(layer.gdObject, behavior + property);
                        }
                        if ((method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress")) {
                            auto jo73 = this.state.tweens; auto jo74 = this.text(arg); return jo73.progress(layer, jo74, this.state.sceneTime());
                        }
                        if (("JoystickAngle" == method) || ("JoystickForce" == method) || ("StickAngle" == method)) {
                            return this.state.joystick(layer, !("JoystickForce" == method));
                        }
                        if (("StickForce" == method) && (cast<SoftJoystickInterface>(layer.gdObject) !is null)) {
                            return this.state.joystick(layer, false);
                        }
                        if ((method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return this.state.platforms.maximumSpeed(layer);
                        }
                        if (String::startsWith(method, "PlatformerObject::")) {
                            string setting = String::replace(String::substring(method, behaviorSeparator + 2), "this.gdUtil.", "");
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
                        if (String::startsWith(method, "PlatformerEvaluator::")) {
                            string measurement = String::replace(String::substring(method, behaviorSeparator + 2), "this.gdUtil.", "");
                            int jumpSeparator = GDInstructionOperands::operator(arg, ",");
                            if ((measurement == "JumpPeakY") || (measurement == "JumpPeakTime")) {
                                auto jo75 = this.state.platforms; return jo75.evaluateJump(layer, measurement, 0, this.number(arg));
                            }
                            if (jumpSeparator >= 0 && ((measurement == "JumpY") || (measurement == "JumpUpTime") || (measurement == "JumpDownTime"))) {
                                auto jo76 = this.state.platforms; auto jo77 = this.number(String::substring(arg, 0, jumpSeparator)); return jo76.evaluateJump(layer, measurement, jo77, this.number(String::substring(arg, jumpSeparator + 1)));
                            }
                        }
                        if (String::endsWith(method, "::CurrentSpeed") || String::endsWith(method, "::this.gdUtil.CurrentSpeed")) {
                            return this.state.platforms.horizontalSpeed(layer);
                        }
                        if (String::startsWith(method, "Physics2::") || String::startsWith(method, "Physics2Behavior::")) {
                            string property = String::replace(String::substring(method, String::indexOf(method, "::") + 2), "this.gdUtil.", "");
                            if ((property == "TimeScale")) {
                                return this.state.physics().timeScale();
                            }
                            if (String::contains(property, "Joint") && !(property == "JointReactionForce")) {
                                auto jo78 = this.state.physics(); return jo78.jointValue(property, int(jdoubleToInt(this.number(arg))));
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
                                auto jo79 = this.state.physics().velocity(layer, false); return Math::toDegrees(Math::atan2(jo79, this.state.physics().velocity(layer, true)));
                            }
                            if ((property == "LinearVelocity") || (property == "LinearVelocityLength")) {
                                if (!this.state.physics().ready()) {
                                    return 0.0;
                                }
                                auto jo80 = this.state.physics().velocity(layer, true); return Math::hypot(jo80, this.state.physics().velocity(layer, false));
                            }
                            if ((property == "LinearVelocityX") || (property == "LinearVelocityY")) {
                                if (this.state.physics().ready()) {
                                    auto jo81 = this.state.physics(); return jo81.velocity(layer, String::endsWith(property, "X"));
                                }
                            }
                        }
                        if (String::endsWith(method, "::JointReactionForce") || String::endsWith(method, "::this.gdUtil.JointReactionForce")) {
                            auto jo82 = this.state.physics(); return jo82.reactionForce(int(jdoubleToInt(this.number(arg))));
                        }
                        if (String::startsWith(method, "RectangleMovement::")) {
                            return layer.rectanglePath.value(String::replace(String::substring(method, String::lastIndexOf(method, uint16(':')) + 1), "this.gdUtil.", ""));
                        }
                        if (String::startsWith(method, "SpeedPathMovement::") && String::endsWith(method, "MovementAngle")) {
                            return this.state.curves.angle(layer);
                        }
                        if (String::startsWith(method, "SpeedPathMovement::") && String::endsWith(method, "Speed")) {
                            return this.state.curves.speed(layer);
                        }
                        if (("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method)) {
                            return this.state.topDown.angle(layer);
                        }
                        if ((method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion")) {
                            return double(layer.field.completion());
                        }
                        if (String::startsWith(method, "MarchingSquaresBehavior::")) {
                            string fieldMethod = GDInstructionOperands::term(String::substring(method, String::indexOf(method, "::") + 2));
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
                                return double(layer.field.columns());
                            }
                            if (("DimensionY" == fieldMethod)) {
                                return double(layer.field.rows());
                            }
                            if (("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod)) {
                                return 0.0;
                            }
                            if (("AreaRight" == fieldMethod)) {
                                return double(layer.field.width());
                            }
                            if (("AreaBottom" == fieldMethod)) {
                                return double(layer.field.height());
                            }
                            if (("NormalX" == fieldMethod) || ("NormalY" == fieldMethod) || ("NormalZ" == fieldMethod)) {
                                int normalSeparator = GDInstructionOperands::operator(arg, ",");
                                auto jo83 = layer.field; auto jo84 = this.number(String::substring(arg, 0, normalSeparator)); auto jo85 = this.number(String::substring(arg, normalSeparator + 1)); return jo83.normal(jo84, jo85, int(String::charAt(fieldMethod, 6)) - int(uint16('X')));
                            }
                            if (("FieldValue" == fieldMethod)) {
                                int pointComma = GDInstructionOperands::operator(arg, ",");
                                auto jo86 = layer.field; auto jo87 = this.number(String::substring(arg, 0, pointComma)); return jo86.valueAt(jo87, this.number(String::substring(arg, pointComma + 1)));
                            }
                        }
                        if (String::contains(method, "::") && !String::startsWith(method, "DraggableSliderControl::") && !String::startsWith(method, "Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function, arg);
                        }
                        if ((method == "Charges") || (method == "this.gdUtil.Charges")) {
                            return double(layer.abilities.charges(this.text(arg)));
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
                            auto jo88 = this.state; return jo88.readObjectTimer(layer, this.text(arg));
                        }
                        if ((method == "AngleToObject")) {
                            this.collect(String::trim(arg), this.other_GDInstructionOperands);
                            if (this.other_GDInstructionOperands.isEmpty()) {
                                return 0.0;
                            }
                            GDObject@ center = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
                            auto jo89 = center.CenterY() - layer.gdObject.CenterY(); return Math::toDegrees(Math::atan2(jo89, center.CenterX() - layer.gdObject.CenterX()));
                        }
                        if ((method == "AngleToPosition")) {
                            int angleSeparatorForPoint = GDInstructionOperands::operator(arg, ",");
                            auto jo90 = this.number(String::substring(arg, angleSeparatorForPoint + 1)) - double(layer.gdObject.CenterY()); return Math::toDegrees(Math::atan2(jo90, this.number(String::substring(arg, 0, angleSeparatorForPoint)) - double(layer.gdObject.CenterX())));
                        }
                        if ((method == "VariableChildCount")) {
                            return double(this.variables.count(layer.gdObject, GDInstructionOperands::path(arg)));
                        }
                        if ((method == "Sprite")) {
                            return layer.getIndexedAnimationInterface().getFrame();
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
                            return double(layer.isMovingX());
                        }
                        if (("Physics2::this.gdUtil.LinearVelocityY" == method)) {
                            return double(layer.isMovingY());
                        }
                        if (("DistanceToPosition" == method)) {
                            int distanceComma = GDInstructionOperands::operator(arg, ",");
                            auto jo91 = this.number(String::substring(arg, 0, distanceComma)) - double(layer.gdObject.CenterX()); return Math::hypot(jo91, this.number(String::substring(arg, distanceComma + 1)) - double(layer.gdObject.CenterY()));
                        }
                        if (("Distance" == method)) {
                            this.collect(arg, this.other_GDInstructionOperands);
                            if (this.other_GDInstructionOperands.isEmpty()) {
                                return 0.0;
                            }
                            GDObject@ target = (cast<GDGameLayer>(this.other_GDInstructionOperands.get(0))).gdObject;
                            return Math::hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY());
                        }
                        if (("ChosenLevel" == method)) {
                            return double(layer.selector.chosen);
                        }
                        if (("ItemLevel" == method)) {
                            return double(layer.shop.level(this.text(arg)));
                        }
                        if (("Money" == method)) {
                            return double(layer.shop.money(this.text(arg)));
                        }
                        if (("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method)) {
                            return layer.gdObject.scaleX;
                        }
                        if (("Value" == method) || ("this.gdUtil.Value" == method)) {
                            return this.state.panelControls.get(layer);
                        }
                        if (("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method)) {
                            return (cast<JDouble>(this.state.sliderValues.getOrDefault(layer, Double::valueOf(0.0)))).doubleValue();
                        }
                        GDPhysicsWorld@ jo92; if ((("PointX" == method) || ("PointY" == method)) && this.state.hasPhysics() && (((@jo92 = this.state.physics()) is null || true) && jo92.hasAnchor(layer, GDInstructionOperands::path(GDInstructionOperands::unquote(arg))))) {
                            auto jo93 = this.state.physics(); auto jo94 = GDInstructionOperands::path(GDInstructionOperands::unquote(arg)); return jo93.anchorValue(layer, jo94, ("PointX" == method));
                        }
                        if (("PointX" == method) || ("PointY" == method)) {
                            bool horizontal = ("PointX" == method);
                            string point = GDInstructionOperands::path(GDInstructionOperands::unquote(arg));
                            if (this.state.hasOffsetOrigin(layer.gdObject, point) && !this.state.platforms.usesLayerBounds(layer)) {
                                return double(this.state.spriteWorldPoint(layer.gdObject, point, horizontal));
                            }
                            int coordinate = this.state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY));
                            float scale = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY);
                            int offset = Math::round(Math::abs(scale) * coordinate);
                            int dimension = (horizontal ? layer.gdObject.width : layer.gdObject.height);
                            return double(((horizontal ? layer.getXP() : layer.getYP())) + ((scale < 0.0f ? dimension - offset : offset)));
                        }
                        return this.expressionProperty(layer.gdObject, method);
                    }
                }
            }
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unsupported numeric expression " + expression));
        }
        if (this.arguments.containsKey(jbox(expression))) {
            return Double::parseDouble(this.arguments.get(jbox(expression)).toString());
        }
        if (this.state.eventNumbers.containsKey(jbox(expression))) {
            return (cast<JDouble>(this.state.eventNumbers.get(jbox(expression)))).doubleValue();
        }
        int arrayStart = String::indexOf(expression, uint16('['));
        int arrayEnd = String::indexOf(expression, "].", arrayStart + 1);
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state.structureStrings.isEmpty()) {
            string arrayName = GDInstructionOperands::path(String::substring(expression, 0, arrayStart));
            int item = int(jdoubleToInt(this.number(String::substring(expression, arrayStart + 1, arrayEnd))));
            string key = arrayName + jcharToString(uint16('[')) + jstr(item) + String::substring(expression, arrayEnd);
            if (this.state.structureStrings.containsKey(jbox(key))) {
                string valueText = jstringOf(this.state.structureStrings.get(jbox(key)));
                return (valueText.isEmpty() ? 0 : Double::parseDouble(valueText));
            }
        }
        int dot = String::indexOf(expression, uint16('.'));
        if (dot > 0 && !String::startsWith(expression, "this.")) {
            this.collect(String::substring(expression, 0, dot), this.other_GDInstructionOperands);
            if (!this.other_GDInstructionOperands.isEmpty()) {
                GDObject@ owner = this.sourceLayer(this.other_GDInstructionOperands).gdObject;
                string path = String::substring(expression, dot + 1);
                int bracket = String::indexOf(path, uint16('['));
                if (bracket > 0 && String::endsWith(path, "]")) {
                    string fieldName = String::substring(path, 0, bracket);
                    if (!this.variables.has(owner, fieldName)) {
                        return 0.0;
                    }
                    JObject@ array_ = this.variables.get(owner, fieldName);
                    int index = int(jdoubleToInt(this.number(String::substring(path, bracket + 1, int(path.length()) - 1))));
                    if (!jclass_isArray(jClassName(array_)) || index < 0 || index >= Array::getLength(array_)) {
                        return 0.0;
                    }
                    return Double::parseDouble(Array::get(array_, index).toString());
                }
                return this.numericVariable(owner, path);
            }
        }
        int bracketStart = String::indexOf(expression, uint16('['));
        if (bracketStart > 0 && String::endsWith(expression, "]")) {
            string container = String::substring(expression, 0, bracketStart);
            JObject@ parent = this.scope(container);
            string field = GDInstructionOperands::path(container);
            if (!this.variables.has(parent, field)) {
                return 0.0;
            }
            JObject@ values = this.variables.get(parent, field);
            if (!jclass_isArray(jClassName(values)) && String::contains(String::substring(expression, bracketStart), ".")) {
                return this.numericVariable(parent, this.structurePath(expression));
            }
            int nested = String::indexOf(expression, "][", bracketStart + 1);
            if (nested > 0 && (cast<JArrayRef>(values) !is null)) {
                int row = int(jdoubleToInt(this.number(String::substring(expression, bracketStart + 1, nested))));
                int col = int(jdoubleToInt(this.number(String::substring(expression, nested + 2, int(expression.length()) - 1))));
                string[]@[]@ rows = cast<array<string[]@>>(jrefOf(values));
                if (row < 0 || row >= int(rows.length()) || col < 0 || col >= int(rows[row].length())) {
                    return 0.0;
                }
                return Double::parseDouble(rows[row][col]);
            }
            int index = int(jdoubleToInt(this.number(String::substring(expression, bracketStart + 1, int(expression.length()) - 1))));
            if (!jclass_isArray(jClassName(values)) || index < 0 || index >= Array::getLength(values)) {
                return 0.0;
            }
            JObject@ entry = Array::get(values, index);
            if (entry is null) {
                return 0.0;
            }
            if ((cast<Number>(entry) !is null)) {
                return (cast<Number>(entry)).doubleValue();
            }
            return Double::parseDouble(entry.toString());
        }
        auto jo95 = this.scope(expression); return this.numericVariable(jo95, GDInstructionOperands::path(expression));
    }
}

namespace GDInstructionOperands
{
    const int RANKS_PER_SUIT = 13;
    const int SUITS = 4;
    const string GRID_NEIGHBORS = "__Minesweeper.Neighbors";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        
        
        @jcell_NO_FILTERS = array<int>(0);
    }

    int[]@ jcell_NO_FILTERS;
    int[]@ get_NO_FILTERS() property { jclinit(); return jcell_NO_FILTERS; }
    void set_NO_FILTERS(int[]@ value) property { jclinit(); @jcell_NO_FILTERS = value; }
    

    string cardColor(double id)
    {
        return (id <= double(2 * GDInstructionOperands::RANKS_PER_SUIT - 1) ? "Red" : "Black");
    }
    

    double cardNumber(double id, string member)
    {
        if (("Value" == member)) {
            return id % double(GDInstructionOperands::RANKS_PER_SUIT);
        }
        if (("SuiteId" == member)) {
            return Math::floor(id / double(GDInstructionOperands::RANKS_PER_SUIT));
        }
        if (("Id" == member)) {
            return id;
        }
        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unknown card property " + member));
        return 0.0;
    }
    

    string unquote(string value)
    {
        if (int(value.length()) >= 2 && String::startsWith(value, "\"") && String::endsWith(value, "\"")) {
            string literal = String::substring(value, 1, int(value.length()) - 1);
            if (String::indexOf(literal, uint16('\\')) < 0) {
                return literal;
            }
            StringBuilder@ text = StringBuilder().jinit_StringBuilder();
            for (int i = 0; i < int(literal.length()); i++) {
                uint16 ch = String::charAt(literal, i);
                if (ch == uint16('\\') && i + 1 < int(literal.length())) {
                    uint16 escaped = String::charAt(literal, ++i);
                    if (escaped != uint16('\\') && escaped != uint16('"')) {
                        text.append(uint16('\\'));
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
    

    bool compare(double left, string op, double right)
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
                return right < left;
        case ">=":
                return right <= left;
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Comparison " + op));
        }
        return false;
    }
    

    double halfExtent(GDObject@ anyType, bool horizontal)
    {
        double width = double((horizontal ? anyType.width : anyType.height));
        double height = double((horizontal ? anyType.height : anyType.width));
        int angle = int(anyType.Angle()) % 180;
        if (angle == 0) {
            return width * 0.5;
        }
        if (Math::abs(angle) == 90) {
            return height * 0.5;
        }
        double radians = Math::toRadians(angle);
        return (Math::abs(Math::cos(radians)) * width + Math::abs(Math::sin(radians)) * height) * 0.5;
    }
    

    double edgeCoordinate(GDGameLayer@ layer, string side)
    {
        bool horizontal = ("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side);
        return GDInstructionOperands::property(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()));
    }
    

    double movingCenter(GDGameLayer@ layer, bool horizontal)
    {
        int origin = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());
        if (origin == 0) {
            return GDInstructionOperands::property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        }
        return ((horizontal ? layer.gdObject.X() + layer.gdObject.width * 0.5 : layer.gdObject.Y() + layer.gdObject.height * 0.5)) - origin;
    }
    

    double distanceToClosestEdge(GDGameLayer@ center, GDGameLayer@ moving)
    {
        double x = GDInstructionOperands::movingCenter(moving, true);
        double y = GDInstructionOperands::movingCenter(moving, false);
        double left = GDInstructionOperands::edgeCoordinate(center, "BoundingBoxLeft");
        double right = GDInstructionOperands::edgeCoordinate(center, "BoundingBoxRight");
        double top = GDInstructionOperands::edgeCoordinate(center, "BoundingBoxTop");
        double bottom = GDInstructionOperands::edgeCoordinate(center, "BoundingBoxBottom");
        if (left <= x && x <= right && top <= y && y <= bottom) {
            auto jo5 = Math::min(x - left, right - x); return Math::min(jo5, Math::min(y - top, bottom - y));
        }
        auto jo6 = x - Math::max(left, Math::min(right, x)); return Math::hypot(jo6, y - Math::max(top, Math::min(bottom, y)));
    }
    

    double property(GDObject@ anyType, string name)
    {
        switch (name) {
        case "Opacity":
                return double(anyType.opacity);
        case "CurrentTime":
                return anyType.video.time();
        case "Duration":
                return anyType.video.duration();
        case "Volume":
                return anyType.video.volume();
        case "PlaybackSpeed":
                return 1.0;
        case "Width":
                return double(anyType.width);
        case "Height":
                return double(anyType.height);
        case "X":
                return double(anyType.X());
        case "Y":
                return double(anyType.Y());
        case "BoundingBoxLeft":
                return double(anyType.X()) + double(anyType.width) * 0.5 - GDInstructionOperands::halfExtent(anyType, true);
        case "BoundingBoxTop":
                return double(anyType.Y()) + double(anyType.height) * 0.5 - GDInstructionOperands::halfExtent(anyType, false);
        case "CenterX":
        case "BoundingBoxCenterX":
                return double(anyType.X()) + double(anyType.width) * (0.5 - anyType.maskAnchorX);
        case "CenterY":
        case "BoundingBoxCenterY":
                return double(anyType.Y()) + double(anyType.height) * (0.5 - anyType.maskAnchorY);
        case "BoundingBoxRight":
                return double(anyType.X()) + double(anyType.width) * 0.5 + GDInstructionOperands::halfExtent(anyType, true);
        case "BoundingBoxBottom":
                return double(anyType.Y()) + double(anyType.height) * 0.5 + GDInstructionOperands::halfExtent(anyType, false);
        case "Animation":
                return double(anyType.animation);
        case "AnimationSpeedScale":
                return double(anyType.timeScale);
        case "SpineObject::Animation":
        case "SpineObject::SpineObject::Animation":
                return double(anyType.animationMixingDuration);
        case "ZOrder":
                return double(anyType.zOrder - anyType.placementDepthBase);
        case "Direction":
                return double(anyType.directionOrAngle());
        case "ScaleX":
                return double(anyType.scaleX);
        case "ScaleY":
                return double(anyType.scaleY);
        case "Angle":
                return double(anyType.Angle());
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Object property " + name));
        }
        return 0.0;
    }
    

    int operator(string expression, string operators)
    {
        int depth = 0;
        int last = -1;
        bool quoted = false;
        for (int i = 0; i < int(expression.length()); i++) {
            uint16 ch = String::charAt(expression, i);
            if (quoted && ch == uint16('\\')) {
                i++;
                continue;
            }
            if (ch == uint16('"')) {
                quoted = !quoted;
            }
            if (quoted) {
                continue;
            }
            if (ch == uint16('(') || ch == uint16('[')) {
                depth++;
            }
            if (ch == uint16(')') || ch == uint16(']')) {
                depth--;
            }
            if (depth < 0) {
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unbalanced expression " + expression));
            }
            if (depth == 0 && String::indexOf(operators, ch) >= 0) {
                int previous = i - 1;
                while (previous >= 0 && Character::isWhitespace(String::charAt(expression, previous))) {
                    previous--;
                }
                if (previous < 0 || String::indexOf("+-*/(", String::charAt(expression, previous)) >= 0) {
                    continue;
                }
                if (previous > 0 && String::indexOf("eE", String::charAt(expression, previous)) >= 0 && Character::isDigit(String::charAt(expression, previous - 1)) && (ch == uint16('+') || ch == uint16('-'))) {
                    continue;
                }
                last = i;
            }
        }
        if (depth != 0 || quoted) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unbalanced expression " + expression));
        }
        return last;
    }
    

    string term(string value)
    {
        string term = String::trim(value);
        if (String::startsWith(term, "this.gdUtil.")) {
            return String::substring(term, int("this.gdUtil.".length()));
        }
        if (String::startsWith(term, "gdUtil.")) {
            return String::substring(term, int("gdUtil.".length()));
        }
        return term;
    }
    

    string path(string value)
    {
        string name = String::trim(value);
        if (String::startsWith(name, "this.globals.")) {
            return String::substring(name, int("this.globals.".length()));
        }
        if (String::startsWith(name, "this.gameGlobals.")) {
            return String::substring(name, int("this.gameGlobals.".length()));
        }
        if (String::startsWith(name, "globals.")) {
            return String::substring(name, int("globals.".length()));
        }
        if (String::startsWith(name, "gameGlobals.")) {
            return String::substring(name, int("gameGlobals.".length()));
        }
        if (String::startsWith(name, "this.")) {
            return String::substring(name, int("this.".length()));
        }
        return name;
    }
    

    string stringValue(JObject@ value)
    {
        if ((cast<Number>(value) !is null)) {
            Number@ number = cast<Number>(value);
            if (number.doubleValue() == double(number.longValue())) {
                return Long::toString(number.longValue());
            }
        }
        return jstr(value);
    }
    

    int channel(double hue, double saturation, double lightness, int offset)
    {
        double k = (double(offset) + hue / 30.0) % 12.0;
        double amplitude = saturation * Math::min(lightness, 1.0 - lightness);
        double factor = Math::max(-1, Math::min(1, Math::min(k - 3.0, 9.0 - k)));
        return int(Math::round(255.0 * (lightness - amplitude * factor)));
    }
    

    double parseChoice(string raw)
    {
        string value = String::trim(raw);
        int index = (String::startsWith(value, "+") || String::startsWith(value, "-") ? 1 : 0);
        int start = index;
        while (index < int(value.length()) && String::charAt(value, index) >= uint16('0') && String::charAt(value, index) <= uint16('9')) {
            index++;
        }
        int digits = index - start;
        if (index < int(value.length()) && String::charAt(value, index) == uint16('.')) {
            index++;
            while (index < int(value.length()) && String::charAt(value, index) >= uint16('0') && String::charAt(value, index) <= uint16('9')) {
                index++;
                digits++;
            }
        }
        if (digits == 0) {
            return Double::NaN;
        }
        if (index < int(value.length()) && (String::charAt(value, index) == uint16('E') || String::charAt(value, index) == uint16('e'))) {
            int exp = index++;
            if (index < int(value.length()) && (String::charAt(value, index) == uint16('-') || String::charAt(value, index) == uint16('+'))) {
                index++;
            }
            int after = index;
            while (index < int(value.length()) && String::charAt(value, index) >= uint16('0') && String::charAt(value, index) <= uint16('9')) {
                index++;
            }
            if (index == after) {
                index = exp;
            }
        }
        return Double::parseDouble(String::substring(value, 0, index));
    }
}

class GDInstructionOperands_PositionFilter : JObjectBase
{
    string target;
    bool horizontal;
    string op;
    string threshold;
    bool inverted;
        

        GDInstructionOperands_PositionFilter@ jinit_GDInstructionOperands_PositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
        {
            this.target = target;
            this.horizontal = horizontal;
            this.op = op;
            this.threshold = threshold;
            this.inverted = inverted;
            return this;
        }
}


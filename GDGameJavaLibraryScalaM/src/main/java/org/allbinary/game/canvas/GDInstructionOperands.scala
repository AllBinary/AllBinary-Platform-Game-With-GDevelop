/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.logic.io.file.FileSystem
import _root_.java.text.NumberFormat
import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDRichText
import _root_.org.allbinary.game.layer.SoftJoystickInterface
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.layout.GDUtil

/** Resolve operands against the selected instance and the generated scene and game globals. */
class GDInstructionOperands(param_scene : GDSceneGlobals, param_game : GDGlobals) {
    import _root_.org.allbinary.game.canvas.GDInstructionOperands.{GRID_NEIGHBORS as _, *}
    def GRID_NEIGHBORS : String = _root_.org.allbinary.game.canvas.GDInstructionOperands.GRID_NEIGHBORS

    var scene : GDSceneGlobals = scala.compiletime.uninitialized

    var game : GDGlobals = scala.compiletime.uninitialized

    var state : GDInstructionState = scala.compiletime.uninitialized

    var variables : GDInstructionVariables = scala.compiletime.uninitialized

    val util : GDUtil = GDUtil.getInstance()

    val arguments : HashMap[String, Object] = new HashMap()

    val selection : ArrayList[GDGameLayer] = new ArrayList()

    private val other : ArrayList[GDGameLayer] = new ArrayList()

    var context : Array[GDGameLayer] = new Array[GDGameLayer](0)

    var selected : Int = scala.compiletime.uninitialized

    var nearestNode : Int = -1

    var instanceFilters : Array[Int] = GDInstructionOperands.NO_FILTERS

    var pointerSource : Boolean = scala.compiletime.uninitialized

    var pointerSelection : String = ""

    private val countLayers : ArrayList[GDGameLayer] = new ArrayList()

    private val positionFilters : ArrayList[PositionFilter] = new ArrayList()

    var pointOffsetX : Int = scala.compiletime.uninitialized

    var pointOffsetY : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val scene : GDSceneGlobals = param_scene
        val game : GDGlobals = param_game
        this.scene = scene
        this.game = game
        this.state = scene.instructions
        this.variables = this.state.variables
    }

    def cardId(layer : GDGameLayer, behavior : String) : Double = {
        val path : String = ("__behavior." + behavior) + ".CardId"
        if (!this.variables.has(layer.gdObject, path)) {
            return 0
        }
        return this.numericVariable(layer.gdObject, path)
    }

    def setCardId(layer : GDGameLayer, behavior : String, id : Double) : Unit = {
        this.variables.set(layer.gdObject, ("__behavior." + behavior) + ".CardId", _root_.java.lang.Double.valueOf(id))
    }

    def checkCard(layer : GDGameLayer, `type` : String, behavior : String, expression : String) : Boolean = {
        val id : Double = this.cardId(layer, behavior)
        if (`type`.endsWith("::CheckColor")) {
            return GDInstructionOperands.cardColor(id).equals(this.text(expression))
        }
        return GDInstructionOperands.cardNumber(id, `type`.substring(`type`.lastIndexOf("::Check") + 7)) == this.number(expression)
    }

    def sourceLayer(candidates : ArrayList[GDGameLayer]) : GDGameLayer = {
        if (this.pointerSource) {

            {
                val iterator_N99326 = candidates.iterator()
                while (iterator_N99326.hasNext()) {
                    val candidate : GDGameLayer = iterator_N99326.next().asInstanceOf[GDGameLayer]
                    if (this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                        return candidate
                    }
                }
            }
        }
        if ((this.nearestNode >= 0) && this.state.nearestByNode.containsKey(Integer.valueOf(this.nearestNode))) {
            val nearest : GDGameLayer = this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))
            if (candidates.contains(nearest)) {
                return nearest
            }
        }
        if ((this.selected < this.selection.size()) && candidates.contains(this.selection.get(this.selected))) {
            return this.selection.get(this.selected)
        }

        {
            val array_N99811 = this.context
            var index_N99811 : Int = 0
            while (index_N99811 < array_N99811.length) {
                val candidate : GDGameLayer = array_N99811(index_N99811)
                index_N99811 += 1
                if ((candidate != null) && candidates.contains(candidate)) {
                    return candidate
                }
            }
        }
        return candidates.get(0)
    }

    def addPositionFilter(target : String, horizontal : Boolean, op : String, threshold : String, inverted : Boolean) : Unit = {
        this.positionFilters.add(new PositionFilter(target, horizontal, op, threshold, inverted))
    }

    def pickedCount(target : String, candidates : ArrayList[GDGameLayer]) : Int = {
        if (this.positionFilters.isEmpty()) {
            return candidates.size()
        }
        var count : Int = 0

        {
            val iterator_N100870 = candidates.iterator()
            while (iterator_N100870.hasNext()) {
                val candidate : GDGameLayer = iterator_N100870.next().asInstanceOf[GDGameLayer]
                var picked : Boolean = true

                {
                    val iterator_N100905 = this.positionFilters.iterator()
                    scala.util.boundary { (break_N100905 : scala.util.boundary.Label[Unit]) ?=>
                        while (iterator_N100905.hasNext()) {
                            val filter : PositionFilter = iterator_N100905.next().asInstanceOf[PositionFilter]
                            if (filter.target.equals(target)) {
                                val position : Double = (if (filter.horizontal) candidate.gdObject.X() else candidate.gdObject.Y())
                                if (filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold))) {
                                    picked = false
                                    scala.util.boundary.break()(using break_N100905)
                                }
                            }
                        }
                    }
                }
                if (picked) {
                    count += 1
                }
            }
        }
        return count
    }

    def countInstances(target : String, picked : Boolean) : Int = {
        if (picked) {
            this.collect(target, this.countLayers)
        } else {
            this.collectScene(target, this.countLayers)
        }
        return (if (picked) this.pickedCount(target, this.countLayers) else this.countLayers.size())
    }

    def collect(name : String, list : ArrayList[GDGameLayer]) : Unit = {
        this.collectScene(name, list)
        if (!this.pointerSelection.isEmpty() && this.pointerSelection.equals(name)) {

            {
                var n : Int = list.size() - 1
                while (n >= 0) {
                    if (!this.state.overPointer(list.get(n), this.util.MouseX(), this.util.MouseY())) {
                        list.remove(n)
                    }
                    n -= 1
                }
            }
        }

        {
            val array_N102182 = this.instanceFilters
            var index_N102182 : Int = 0
            while (index_N102182 < array_N102182.length) {
                val node : Int = array_N102182(index_N102182)
                index_N102182 += 1
                this.state.picks(node).restrict(list)
            }
        }
    }

    /** Copy declared terrain scalars into the new tile, including the nested movement costs.      * The declaration values also cover fields unavailable to reflection in GWT. */
    def copyGridFields(source : GDGameLayer, target : GDGameLayer, fields : Array[Array[String]]) : Boolean = {
        if ((((source == null) || (target == null)) || source.isDestroyed()) || target.isDestroyed()) {
            return false
        }

        {
            val array_N102472 = fields
            var index_N102472 : Int = 0
            while (index_N102472 < array_N102472.length) {
                val field : Array[String] = array_N102472(index_N102472)
                index_N102472 += 1
                scala.util.boundary { (continue_N102472 : scala.util.boundary.Label[Unit]) ?=>
                    if (!source.gdObject.name.equals(field(0))) {
                        scala.util.boundary.break()(using continue_N102472)
                    }
                    val path : String = field(1)
                    val value : Object = (if (this.variables.has(source.gdObject, path)) this.variables.get(source.gdObject, path) else field(2))
                    this.variables.set(target.gdObject, path, value)
                }
            }
        }
        return true
    }

    def collectScene(name : String, list : ArrayList[GDGameLayer]) : Unit = {
        list.clear()
        if (this.state.releasedGroups.containsKey(name)) {
            val picked : GDGameLayer = this.state.releasedGroups.get(name)
            if (!picked.isDestroyed()) {
                list.add(picked)
            }
            return
        }
        this.variables.collect(this.scene, name, list)
        if (list.isEmpty()) {
            this.variables.collect(this.game, name, list)
        }
    }

    def owner(path : String) : Object = {
        val dot : Int = path.indexOf('.')
        val bracket : Int = path.indexOf('[')
        val end : Int = (if (bracket < 0) dot else (if (dot < 0) bracket else Math.min(dot, bracket)))
        val root : String = (if (end < 0) path else path.substring(0, end))
        if (!this.variables.has(this.scene, root) && this.variables.has(this.game, root)) {
            return this.game
        }
        return this.scene
    }

    def expressionProperty(anyType : GDObject, name : String) : Double = {
        return GDInstructionOperands.property(anyType, name)
    }

    private def rectangleObjects(name : String) : Unit = {
        if (this.arguments.get(name).isInstanceOf[GDGameLayer]) {
            this.other.clear()
            this.other.add(this.arguments.get(name).asInstanceOf[GDGameLayer])
        } else {
            this.collect(name, this.other)
        }
    }

    private def scope(expression : String) : Object = {
        if (expression.startsWith("this.gameGlobals.") || expression.startsWith("gameGlobals.")) {
            return this.game
        }
        if (expression.startsWith("this.") || expression.startsWith("globals.")) {
            return this.scene
        }
        return this.owner(expression)
    }

    private def variableText(owner : Object, path : String) : String = {
        val open : Int = path.indexOf('[')
        if (((open > 0) && path.endsWith("]")) && !path.contains("][")) {
            val base : String = path.substring(0, open)
            if (this.variables.has(owner, base)) {
                val array : Object = this.variables.get(owner, base)
                if (array.getClass().isArray()) {
                    val index : Int = this.number(path.substring(open + 1, path.length() - 1)).toInt
                    if ((index < 0) || (index >= _root_.java.lang.reflect.Array.getLength(array))) {
                        return ""
                    }
                    return GDInstructionOperands.stringValue(_root_.java.lang.reflect.Array.get(array, index))
                }
            }
        }
        if (!this.variables.has(owner, path)) {
            return ""
        }
        return GDInstructionOperands.stringValue(this.variables.get(owner, path))
    }

    private def rgbMean(arguments : String) : String = {
        val last : Int = GDInstructionOperands.operator(arguments, ",")
        val first : Int = GDInstructionOperands.operator(arguments.substring(0, last), ",")
        val low : Int = GDRichText.rgb(this.text(arguments.substring(0, first)))
        val high : Int = GDRichText.rgb(this.text(arguments.substring(first + 1, last)))
        val ratio : Double = this.number(arguments.substring(last + 1))
        val color : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()

        {
            var shift : Int = 16
            while (shift >= 0) {
                if (shift < 16) {
                    color.append(';')
                }
                val a : Int = (low >>> shift) & 255
                val b : Int = (high >>> shift) & 255
                color.append(Math.max(0, Math.min(255, Math.round(a + (ratio * (b - a))).toInt)))
                shift -= 8
            }
        }
        return color.toString()
    }

    private def hslToRgb(arguments : String) : String = {
        val last : Int = GDInstructionOperands.operator(arguments, ",")
        if (last <= 0) {
            throw new IllegalArgumentException("Expected HSL components")
        }
        val first : Int = GDInstructionOperands.operator(arguments.substring(0, last), ",")
        if ((first <= 0) || (GDInstructionOperands.operator(arguments.substring(0, first), ",") >= 0)) {
            throw new IllegalArgumentException("Expected three HSL components")
        }
        val hue : Double = ((this.number(arguments.substring(0, first)) % 360) + 360) % 360
        val saturation : Double = Math.max(0, Math.min(100, this.number(arguments.substring(first + 1, last)))) / 100
        val lightness : Double = Math.max(0, Math.min(100, this.number(arguments.substring(last + 1)))) / 100
        return (((String.valueOf(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + ";") + GDInstructionOperands.channel(hue, saturation, lightness, 8)) + ";") + GDInstructionOperands.channel(hue, saturation, lightness, 4)
    }

    private def cameraLayer(arguments : String) : String = {
        val comma : Int = GDInstructionOperands.operator(arguments, ",")
        return this.text((if (comma < 0) arguments else arguments.substring(0, comma)))
    }

    def structurePath(raw : String) : String = {
        val path : String = GDInstructionOperands.path(raw)
        val result : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
        var start : Int = 0
        var open : Int = path.indexOf('[')

        {
            while (open >= 0) {
                val end : Int = path.indexOf(']', open)
                if (end == -1) {
                    return path
                }
                val identifier : String = path.substring(open + 1, end)
                val base : String = path.substring(0, open)
                val arrayOwner : Object = this.owner(base)
                if (((start == 0) && this.variables.has(arrayOwner, base)) && this.variables.get(arrayOwner, base).getClass().isArray()) {
                    result.append(base).append('.').append(this.number(identifier).toInt)
                } else if ((identifier.indexOf('.') > 0) && !identifier.startsWith("\"")) {
                    result.append(path, start, open).append('.').append(this.text(identifier))
                } else if (this.arguments.containsKey(identifier)) {
                    result.append(path, start, open).append('.').append(this.arguments.get(identifier))
                } else if (identifier.startsWith("\"") || identifier.endsWith(")")) {
                    result.append(path, start, open).append('.').append(this.text(identifier))
                } else {
                    result.append(path, start, open).append('.').append(identifier)
                }
                start = end + 1
                open = path.indexOf('[', start)
            }
        }
        return result.append(path.substring(start)).toString()
    }

    private def objectText(name : String, field : String) : String = {
        this.collect(name, this.other)
        if (this.other.isEmpty()) {
            return ""
        }
        val owner : GDObject = this.sourceLayer(this.other).gdObject
        return (if (this.variables.has(owner, field)) this.variableText(owner, field) else "")
    }

    private def choose(argument : String) : String = {
        val choices : Array[String] = this.text(argument).split(",", -1)
        return choices(this.util.Random(choices.length - 1))
    }

    private def digits(value : Long, size : Int) : String = {
        val text : String = _root_.java.lang.Long.toString(value)
        return (if (text.length() < size) "000".substring(0, size - text.length()) + text else text)
    }

    def text(value : String) : String = {
        val expression : String = GDInstructionOperands.term(value)
        if (expression.isEmpty() || expression.equals("EMPTY_STRING")) {
            return ""
        }
        val plus : Int = GDInstructionOperands.operator(expression, "+")
        if (plus > 0) {
            return this.text(expression.substring(0, plus)) + this.text(expression.substring(plus + 1))
        }
        if (expression.startsWith("\"")) {
            return GDInstructionOperands.unquote(expression)
        }
        if (expression.endsWith(".ClickedButtonId()")) {
            val objectName : String = GDInstructionOperands.path(expression.substring(0, expression.indexOf(".ClickedButtonId()")))
            return this.state.titleClicks.getOrDefault(objectName, "")
        }
        val open : Int = expression.indexOf('(')
        if ((open >= 0) && expression.endsWith(")")) {
            val function : String = expression.substring(0, open)
            val arg : String = expression.substring(open + 1, expression.length() - 1).trim()
            if (function.startsWith("DialogueTree::")) {
                val operation : String = GDInstructionOperands.term(function.substring("DialogueTree::".length()))
                if ("Option".equals(operation)) {
                    return this.state.dialogue.option(this.number(arg).toInt)
                }
                if ("OptionsCount".equals(operation)) {
                    return Integer.toString(this.state.dialogue.optionCount())
                }
                return this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg))
            }
            if (((function.endsWith(".PickedChoice") || function.endsWith(".FocusedChoice")) || function.endsWith(".Speaker")) || function.endsWith(".Portrait")) {
                this.collect(function.substring(0, function.indexOf('.')), this.other)
                if (!this.other.isEmpty()) {
                    val box : GDDialogueBox = this.sourceLayer(this.other).dialogueBox
                    if (box ne GDDialogueBox.EMPTY) {
                        if (function.endsWith(".PickedChoice")) {
                            return box.picked(this.state.frameIndex())
                        }
                        if (function.endsWith(".FocusedChoice")) {
                            return box.focusedChoice()
                        }
                        if (function.endsWith(".Speaker")) {
                            return box.speaker()
                        }
                        return box.portrait()
                    }
                }
            }
            if ((function.endsWith(".SelectedItem") || function.endsWith(".LockedItemChoice")) || function.endsWith(".FocusedItem")) {
                this.collect(function.substring(0, function.indexOf('.')), this.other)
                if (this.other.isEmpty()) {
                    return ""
                }
                val owner : GDGameLayer = this.sourceLayer(this.other)
                if (owner.characterSelector ne GDCharacterSelector.EMPTY) {
                    if (function.endsWith(".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice()
                    }
                    if (function.endsWith(".FocusedItem")) {
                        return owner.characterSelector.focused()
                    }
                    return owner.characterSelector.selected()
                }
                return this.variableText(owner.gdObject, "SelectedItemId")
            }
            if ((function.endsWith(".ItemIcon") || function.endsWith(".EquippedItem")) || function.endsWith(".FailureReason")) {
                this.collect(function.substring(0, function.indexOf('.')), this.other)
                if (this.other.isEmpty()) {
                    return ""
                }
                val shop : GDShopDialog = this.other.get(0).shop
                if (function.endsWith(".FailureReason")) {
                    return shop.failure()
                }
                return (if (function.endsWith(".ItemIcon")) shop.image(this.text(arg)) else shop.equipped(this.text(arg)))
            }
            if (function.equals("SettingsDialog::ChoiceValue") || function.equals("SettingsDialog::this.gdUtil.ChoiceValue")) {
                return this.state.dialogs.label(this.text(arg))
            }
            if (function.contains(".Swipe::") && function.endsWith("Average4Direction")) {
                return this.state.objectSwipe.average(false)
            }
            if (function.contains(".Swipe::") && function.endsWith("Average8Direction")) {
                return this.state.objectSwipe.average(true)
            }
            function match {
                case "" => {
                    return this.text(arg)
                }
                case "FileSystem.DesktopPath" | "FileSystem::DesktopPath" | "FileSystem::this.gdUtil.DesktopPath" => {
                    return GDDirectories.getInstance().desktopPath()
                }
                case "FileSystem.DocumentsPath" | "FileSystem::DocumentsPath" | "FileSystem::this.gdUtil.DocumentsPath" => {
                    return GDDirectories.getInstance().documentsPath()
                }
                case "FileSystem.PathDelimiter" | "FileSystem::PathDelimiter" | "FileSystem::this.gdUtil.PathDelimiter" => {
                    return String.valueOf(Character.valueOf(FileSystem.PathDelimiter()))
                }
                case "FileSystem.UserHomePath" | "FileSystem::UserHomePath" | "FileSystem::this.gdUtil.UserHomePath" => {
                    return FileSystem.UserHomePath()
                }
                case "FileSystem.DirectoryName" | "FileSystem::DirectoryName" | "FileSystem::this.gdUtil.DirectoryName" => {
                    return FileSystem.DirectoryName(this.text(arg))
                }
                case "FileSystem.ExtensionName" | "FileSystem::ExtensionName" | "FileSystem::this.gdUtil.ExtensionName" => {
                    return FileSystem.ExtensionName(this.text(arg))
                }
                case "LastPressedKey" => {
                    return this.state.lastPressedKey()
                }
                case "Toolbar::SelectedTool" | "Toolbar::this.gdUtil.SelectedTool" => {
                    return this.state.selectedTool
                }
                case "NewLine" => {
                    return "\n"
                }
                case "GetArgumentAsString" => {
                    return GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""))
                }
                case "VariableString" => {
                    return this.variableText(this.scope(arg), (if (arg.contains("[")) this.structurePath(arg) else GDInstructionOperands.path(arg)))
                }
                case "GlobalVariableString" => {
                    val globalTextPath : String = (if (arg.contains("][") || arg.contains(".")) this.structurePath(arg) else GDInstructionOperands.path(arg))
                    if (this.game.implicitStructureStrings.containsKey(globalTextPath)) {
                        return this.game.implicitStructureStrings.get(globalTextPath)
                    }
                    return this.variableText(this.game, globalTextPath)
                }
                case "Choose::RandomString" | "Choose::this.gdUtil.RandomString" => {
                    return this.choose(arg)
                }
                case "ArrayTools::Join" | "ArrayTools::this.gdUtil.Join" => {
                    val comma : Int = GDInstructionOperands.operator(arg, ",")
                    val source : String = arg.substring(0, comma).trim()
                    val values : Object = this.variables.get(this.scope(source), GDInstructionOperands.path(source))
                    if (!(values.isInstanceOf[Array[String]])) {
                        return ""
                    }
                    return String.join(this.text(arg.substring(comma + 1)), values.asInstanceOf[Array[String]]*)
                }
                case "StrReplaceAll" | "StrReplaceOne" => {
                    val last : Int = GDInstructionOperands.operator(arg, ",")
                    val first : Int = GDInstructionOperands.operator(arg.substring(0, last), ",")
                    val whole : String = this.text(arg.substring(0, first))
                    val find : String = this.text(arg.substring(first + 1, last))
                    val replacement : String = this.text(arg.substring(last + 1))
                    if (function.equals("StrReplaceAll")) {
                        return whole.replace(find, replacement)
                    }
                    val found : Int = whole.indexOf(find)
                    return (if (found < 0) whole else (whole.substring(0, found) + replacement) + whole.substring(found + find.length()))
                }
                case "SubStr" => {
                    val end : Int = GDInstructionOperands.operator(arg, ",")
                    val split : Int = GDInstructionOperands.operator(arg.substring(0, end), ",")
                    val original : String = this.text(arg.substring(0, split))
                    val begin : Int = Math.min(original.length(), Math.max(0, this.number(arg.substring(split + 1, end)).toInt))
                    val length : Int = Math.max(0, this.number(arg.substring(end + 1)).toInt)
                    return original.substring(begin, begin + Math.min(length, original.length() - begin))
                }
                case "VoiceRecognition::RetrieveStatus" | "VoiceRecognition::this.gdUtil.RetrieveStatus" => {
                    return this.state.voiceRecognition.status()
                }
                case "VoiceRecognition::RetrieveError" | "VoiceRecognition::this.gdUtil.RetrieveError" => {
                    return this.state.voiceRecognition.error()
                }
                case "VoiceRecognition::RetrievetResultText" | "VoiceRecognition::this.gdUtil.RetrievetResultText" => {
                    return this.state.voiceRecognition.result()
                }
                case "Gamepads::this.gdUtil.GamepadType" => {
                    return this.state.gamepadType(this.number(arg).toInt)
                }
                case "Gamepads::this.gdUtil.LastButtonString" => {
                    val layoutComma : Int = GDInstructionOperands.operator(arg, ",")
                    return this.state.lastGamepadButton(this.number(arg.substring(0, layoutComma)).toInt, this.text(arg.substring(layoutComma + 1)))
                }
                case "CommonUtils::this.gdUtil.ToLocaleString" => {
                    return NumberFormat.getNumberInstance().format(this.number(arg))
                }
                case "TimeFormatter::ClipTime" | "TimeFormatter::this.gdUtil.ClipTime" => {

                    {
                        val seconds : Long = Math.max(0L, Math.round(this.number(arg)))
                        val partial : String = (this.digits((seconds / 60) % 60, 2) + ":") + this.digits(seconds % 60, 2)
                        return (if (seconds < 3600) partial else (this.digits(seconds / 3600, 2) + ":") + partial)
                    }
                    val millis : Long = Math.floorMod((this.number(arg) * 1000).toLong, 86400000L)
                    val clock : String = (((((this.digits(millis / 3600000, 2) + ":") + this.digits((millis / 60000) % 60, 2)) + ":") + this.digits((millis / 1000) % 60, 2)) + ".") + this.digits(millis % 1000, 3)
                    return (if (millis < 3600000) clock.substring(3) else clock)
                }
                case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000" => {
                    val millis : Long = Math.floorMod((this.number(arg) * 1000).toLong, 86400000L)
                    val clock : String = (((((this.digits(millis / 3600000, 2) + ":") + this.digits((millis / 60000) % 60, 2)) + ":") + this.digits((millis / 1000) % 60, 2)) + ".") + this.digits(millis % 1000, 3)
                    return (if (millis < 3600000) clock.substring(3) else clock)
                }
                case "PlayerAuthentication::this.gdUtil.Username" => {
                    // The offline desktop session has no authenticated GDevelop player.
                    return ""
                }
                case "SwipeGesture::Layer" | "SwipeGesture::this.gdUtil.Layer" => {
                    return this.state.swipe.layer
                }
                case "LargeNumberToString" | "ToString" => {
                    return GDInstructionOperands.stringValue(_root_.java.lang.Double.valueOf(this.number(arg)))
                }
                case "PlayingCard::Color" | "PlayingCard::this.gdUtil.Color" => {
                    return GDInstructionOperands.cardColor(this.number(arg))
                }
                case "ColorConversion::HslToRgb" | "ColorConversion::this.gdUtil.HslToRgb" => {
                    return this.hslToRgb(arg)
                }
                case "ColorConversion::RgbMean" | "ColorConversion::this.gdUtil.RgbMean" => {
                    return this.rgbMean(arg)
                }
                case _ => {
                    if (function.endsWith(".VariableString") && (this.selected < this.selection.size())) {
                        val anyType : GDObject = this.selection.get(this.selected).gdObject
                        if (function.equals(anyType.name + ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg))
                        }
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.substring(0, function.length() - ".AnimationName".length()), this.other)
                        if (this.other.isEmpty()) {
                            return ""
                        }
                        val anyType : GDObject = this.sourceLayer(this.other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    }
                    if (function.endsWith(".ObjectName")) {
                        this.collect(function.substring(0, function.length() - ".ObjectName".length()), this.other)
                        return (if (this.other.isEmpty()) "" else this.other.get(0).gdObject.name)
                    }
                    if (function.endsWith(".String")) {
                        this.collect(function.substring(0, function.length() - ".String".length()), this.other)
                        return (if (this.other.isEmpty()) "" else this.other.get(0).Text())
                    }
                    if (function.endsWith("GDGameLayer.Text")) {
                        this.collect(function.substring(0, function.length() - "GDGameLayer.Text".length()), this.other)
                        return (if (this.other.isEmpty()) "" else this.sourceLayer(this.other).Text())
                    }
                    if (function.endsWith(".VariableString")) {
                        return this.objectText(function.substring(0, function.indexOf('.')), arg)
                    }
                    if (function.endsWith(".Animation::Name") || function.endsWith(".Animation::this.gdUtil.Name")) {
                        this.collect(function.substring(0, function.indexOf('.')), this.other)
                        if (this.other.isEmpty()) {
                            return ""
                        }
                        val animated : GDObject = this.sourceLayer(this.other).gdObject
                        return animated.getAnimationFromIndex(animated.animation)
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.substring(0, function.length() - ".AnimationName".length()), this.other)
                        if (this.other.isEmpty()) {
                            return ""
                        }
                        val anyType : GDObject = this.sourceLayer(this.other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    }
                    if (function.endsWith(".ObjectName")) {
                        if (!this.state.clickedObject.isEmpty()) {
                            return this.state.clickedObject
                        }
                        this.collect(function.substring(0, function.length() - 11), this.other)
                        return (if (this.other.isEmpty()) "" else this.other.get(0).gdObject.name)
                    }
                    if (function.endsWith(".Layer")) {
                        val name : String = function.substring(0, function.length() - 6)
                        if (this.arguments.get(name).isInstanceOf[GDGameLayer]) {
                            return (this.arguments.get(name).asInstanceOf[GDGameLayer]).gdObject.gdLayerName
                        }
                        if ((this.selected < this.selection.size()) && name.equals(this.selection.get(this.selected).gdObject.name)) {
                            return this.selection.get(this.selected).gdObject.gdLayerName
                        }
                        this.collect(name, this.other)
                        return (if (this.other.isEmpty()) "" else this.other.get(0).gdObject.gdLayerName)
                    }
                    return GDInstructionOperands.stringValue(_root_.java.lang.Double.valueOf(this.number(expression)))
                }
            }
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.state.eventNumbers.get(expression))
        }
        if (this.arguments.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.arguments.get(expression))
        }
        val name : String = GDInstructionOperands.path(expression)
        val separator : Int = expression.indexOf('.')
        if ((((separator > 0) && !expression.startsWith("this.")) && !expression.startsWith("globals.")) && !expression.startsWith("gameGlobals.")) {
            this.collect(expression.substring(0, separator), this.other)
            if (!this.other.isEmpty()) {
                val data : GDObject = this.sourceLayer(this.other).gdObject
                val property : String = expression.substring(separator + 1)
                val arrayStart : Int = property.indexOf('[')
                if (((arrayStart > 0) && property.endsWith("]")) && this.variables.has(data, property.substring(0, arrayStart))) {
                    return this.variableText(data, property)
                }
                if (this.variables.has(data, property)) {
                    return this.variableText(data, property)
                }
            }
        }
        val bracket : Int = name.indexOf('[')
        if (((bracket > 0) && name.endsWith("]")) && this.variables.has(this.owner(name), name.substring(0, bracket))) {
            return this.variableText(this.owner(name), name)
        }
        val close : Int = name.indexOf("].", bracket + 1)
        if ((bracket > 0) && (close > bracket)) {
            val index : Int = this.number(name.substring(bracket + 1, close)).toInt
            val field : String = (name.substring(0, bracket + 1) + index) + name.substring(close)
            if (this.state.structureStrings.containsKey(field)) {
                return this.state.structureStrings.get(field)
            }
            val childPath : String = this.structurePath(field)
            val childOwner : Object = this.scope(expression)
            if (this.variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath)
            }
        }
        val scope : Object = this.scope(expression)
        if (this.variables.has(scope, name)) {
            return this.variableText(scope, name)
        }
        val field : Int = expression.indexOf('.')
        if ((field > 0) && Character.isJavaIdentifierStart(expression.charAt(0))) {
            return this.objectText(expression.substring(0, field), expression.substring(field + 1))
        }
        return expression
    }

    def numericVariable(scope : Object, path : String) : Double = {
        if ((scope eq this.scene) && this.state.sliderNumbers.containsKey(path)) {
            return this.state.sliderNumbers.get(path)
        }
        if (!this.variables.has(scope, path)) {
            return 0
        }
        val value : Object = this.variables.get(scope, path)
        if (value.isInstanceOf[Number]) {
            return (value.asInstanceOf[Number]).doubleValue()
        }
        if (value.isInstanceOf[_root_.java.lang.Boolean]) {
            return (if (_root_.java.lang.Boolean.TRUE.equals(value)) 1 else 0)
        }
        val literal : String = value.toString().trim()
        if (literal.isEmpty()) {
            return 0
        }
        return _root_.java.lang.Double.parseDouble(literal)
    }

    def behaviorValue(layer : GDGameLayer, function : String, argument : String) : Double = {
        val method : String = function.replace("::this.gdUtil.", "::")
        if (method.contains(".PlayingCard::")) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), method.substring(method.lastIndexOf("::") + 2))
        }
        if (method.endsWith("::AimingAngle")) {
            return layer.gdObject.turret(method.substring(method.indexOf('.') + 1, method.indexOf("::"))).angle()
        }
        if (method.endsWith(".PathPainter::IntersectionX") || method.endsWith(".PathPainter::IntersectionY")) {
            if (this.state.fieldPaths.containsKey(layer)) {
                val path : GDFieldPath = this.state.fieldPaths.get(layer)
                return (if (method.endsWith("IntersectionX")) path.hitX else path.hitY)
            }
            val field : String = "__behavior.PathPainter.MarchingSquare" + method.substring(method.indexOf("::") + 2)
            if (this.variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field)
            }
        }
        throw new IllegalArgumentException("Unknown behavior expression " + function)
    }

    private def groupCenter(group : String, horizontal : Boolean) : Double = {
        val layers : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(group.trim(), layers)
        var min : Double = _root_.java.lang.Double.POSITIVE_INFINITY
        var max : Double = _root_.java.lang.Double.NEGATIVE_INFINITY

        {
            val iterator_N132590 = layers.iterator()
            while (iterator_N132590.hasNext()) {
                val layer : GDGameLayer = iterator_N132590.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N132590 : scala.util.boundary.Label[Unit]) ?=>
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N132590)
                    }
                    min = Math.min(min, GDInstructionOperands.property(layer.gdObject, (if (horizontal) "BoundingBoxLeft" else "BoundingBoxTop")))
                    max = Math.max(max, GDInstructionOperands.property(layer.gdObject, (if (horizontal) "BoundingBoxRight" else "BoundingBoxBottom")))
                }
            }
        }
        return (if (min <= max) (min + max) * 0.5 else 0)
    }

    private def betweenPositions(coordinates : String, distance : Boolean) : Double = {
        val third : Int = GDInstructionOperands.operator(coordinates, ",")
        val second : Int = GDInstructionOperands.operator(coordinates.substring(0, third), ",")
        val first : Int = GDInstructionOperands.operator(coordinates.substring(0, second), ",")
        val x1 : Double = this.number(coordinates.substring(0, first))
        val y1 : Double = this.number(coordinates.substring(first + 1, second))
        val x2 : Double = this.number(coordinates.substring(second + 1, third))
        val y2 : Double = this.number(coordinates.substring(third + 1))
        if (distance) {
            return Math.hypot(x2 - x1, y2 - y1)
        }
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1))
    }

    def number(value : String) : Double = {
        val expression : String = GDInstructionOperands.term(value)
        if (expression.isEmpty()) {
            return 0
        }
        if (expression.equals("gameTickTimeDelayHelper.startTime") || expression.equals("this.gameTickTimeDelayHelper.startTime")) {
            return this.util.globalsGameTickTimeDelayHelper.startTime
        }
        try {
            return _root_.java.lang.Double.parseDouble(expression)
        } catch {
            case notLiteral : NumberFormatException => {
            }
        }
        var split : Int = GDInstructionOperands.operator(expression, "+-")
        if (split < 0) {
            split = GDInstructionOperands.operator(expression, "*/")
        }
        if (split > 0) {
            val left : Double = this.number(expression.substring(0, split))
            val right : Double = this.number(expression.substring(split + 1))
            expression.charAt(split) match {
                case jcase if (jcase == '+') => {
                    return left + right
                }
                case jcase if (jcase == '-') => {
                    return left - right
                }
                case jcase if (jcase == '*') => {
                    return left * right
                }
                case _ => {
                    return left / right
                }
            }
        }
        if (expression.startsWith("-")) {
            return -this.number(expression.substring(1))
        }
        val open : Int = expression.indexOf('(')
        if ((open >= 0) && expression.endsWith(")")) {
            val function : String = expression.substring(0, open)
            val arg : String = expression.substring(open + 1, expression.length() - 1)
            if (function.contains(".Swipe::")) {
                return this.state.objectSwipe.measure(function)
            }
            if (function.startsWith("SwipeGesture::")) {
                return this.state.swipe.value(function, this.state.sceneTime())
            }
            function match {
                case "Gamepads::GamepadCount" | "Gamepads::this.gdUtil.GamepadCount" => {
                    return this.state.gamepadCount()
                }
                case "SpriteMultitouchJoystick::StickAngle" | "SpriteMultitouchJoystick::this.gdUtil.StickAngle" | "SpriteMultitouchJoystick::StickForce" | "SpriteMultitouchJoystick::this.gdUtil.StickForce" => {

                    {
                        val separator : Int = GDInstructionOperands.operator(arg, ",")
                        if (separator < 0) {
                            return 0
                        }
                        return this.state.touchStick(this.number(arg.substring(0, separator)).toInt, this.text(arg.substring(separator + 1)), function.endsWith("StickAngle"))
                    }

                    {
                        val stickComma : Int = GDInstructionOperands.operator(arg, ",")
                        return this.state.stick(this.number(arg.substring(0, stickComma)).toInt, this.text(arg.substring(stickComma + 1)), function.endsWith("StickAngle"))
                    }
                    return this.state.lastButtonId(this.number(arg).toInt)
                }
                case "Gamepads::StickAngle" | "Gamepads::this.gdUtil.StickAngle" | "Gamepads::StickForce" | "Gamepads::this.gdUtil.StickForce" => {

                    {
                        val stickComma : Int = GDInstructionOperands.operator(arg, ",")
                        return this.state.stick(this.number(arg.substring(0, stickComma)).toInt, this.text(arg.substring(stickComma + 1)), function.endsWith("StickAngle"))
                    }
                    return this.state.lastButtonId(this.number(arg).toInt)
                }
                case "Gamepads::LastButtonID" | "Gamepads::this.gdUtil.LastButtonID" => {
                    return this.state.lastButtonId(this.number(arg).toInt)
                }
                case "Gamepads::AxisValue" | "Gamepads::this.gdUtil.AxisValue" => {

                    {
                        val lastComma : Int = GDInstructionOperands.operator(arg, ",")
                        val firstComma : Int = GDInstructionOperands.operator(arg.substring(0, lastComma), ",")
                        return this.state.axisValue(this.number(arg.substring(0, firstComma)).toInt, this.text(arg.substring(firstComma + 1, lastComma)), this.text(arg.substring(lastComma + 1)))
                    }
                    return this.state.dialogs.number(this.text(arg))
                }
                case "SettingsDialog::NumberValue" | "SettingsDialog::this.gdUtil.NumberValue" => {
                    return this.state.dialogs.number(this.text(arg))
                }
                case "StrFind" => {

                    {
                        val separator : Int = GDInstructionOperands.operator(arg, ",")
                        if (separator < 0) {
                            return -1
                        }
                        val searched : String = this.text(arg.substring(0, separator))
                        return searched.indexOf(this.text(arg.substring(separator + 1)))
                    }
                    return this.text(arg).length()
                }
                case "StrLength" => {
                    return this.text(arg).length()
                }
                case "DistanceBetweenPositions" => {
                    return this.betweenPositions(arg, true)
                }
                case "DeviceSensors::OrientationAlpha" | "DeviceSensors::this.gdUtil.OrientationAlpha" => {
                    return this.state.orientationAlpha()
                }
                case "DeviceSensors::OrientationBeta" | "DeviceSensors::this.gdUtil.OrientationBeta" => {
                    return this.state.orientationBeta()
                }
                case "DeviceSensors::OrientationGamma" | "DeviceSensors::this.gdUtil.OrientationGamma" => {
                    return this.state.orientationGamma()
                }
                case "SaveState::TimeSinceLastSave" | "SaveState::this.gdUtil.TimeSinceLastSave" => {
                    return this.state.saves.elapsed(true, this.state.sceneTime())
                }
                case "SaveState::TimeSinceLastLoad" | "SaveState::this.gdUtil.TimeSinceLastLoad" => {
                    return this.state.saves.elapsed(false, this.state.sceneTime())
                }
                case "ToRad" => {
                    return Math.toRadians(this.number(arg))
                }
                case "ToDeg" => {
                    return Math.toDegrees(this.number(arg))
                }
                case "cos" => {
                    return Math.cos(this.number(arg))
                }
                case "sign" => {
                    return Math.signum(this.number(arg))
                }
                case "sin" => {
                    return Math.sin(this.number(arg))
                }
                case "atan2" => {
                    val axes : Int = GDInstructionOperands.operator(arg, ",")
                    return Math.atan2(this.number(arg.substring(0, axes)), this.number(arg.substring(axes + 1)))
                }
                case "AngleBetweenPositions" => {
                    return this.betweenPositions(arg, false)
                }
                case "FindCenterOfObjects::CenterOfObjectsX" | "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" | "FindCenterOfObjects::CenterOfObjectsY" | "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY" => {

                    {
                        this.collect(GDInstructionOperands.path(arg), this.other)
                        val horizontal : Boolean = function.endsWith("X")
                        var min : Int = Integer.MAX_VALUE
                        var max : Int = Integer.MIN_VALUE

                        {
                            val iterator_N137797 = this.other.iterator()
                            while (iterator_N137797.hasNext()) {
                                val item : GDGameLayer = iterator_N137797.next().asInstanceOf[GDGameLayer]
                                if (!item.isDestroyed()) {
                                    min = Math.min(min, (if (horizontal) item.getXP() else item.getYP()))
                                    max = Math.max(max, (if (horizontal) item.getX2() else item.getY2()))
                                }
                            }
                        }
                        if (max < min) {
                            return ((if (horizontal) this.state.cameraLeft("") + (this.util.SceneWindowWidth() / 2) else this.state.cameraTop("") + (this.util.SceneWindowHeight() / 2)))
                        }
                        return (max + min.toDouble) / 2
                    }
                    this.collect(GDInstructionOperands.path(arg), this.other)
                    return (if (this.other.isEmpty()) 0 else this.numericVariable(this.sourceLayer(this.other).gdObject, (if (function.endsWith("RoomID")) "__DungeonGenerator.RoomID" else "__DungeonGenerator.Neighbors")))
                }
                case "DungeonGenerator::RoomID" | "DungeonGenerator::this.gdUtil.RoomID" | "DungeonGenerator::NeighborCount" | "DungeonGenerator::this.gdUtil.NeighborCount" => {
                    this.collect(GDInstructionOperands.path(arg), this.other)
                    return (if (this.other.isEmpty()) 0 else this.numericVariable(this.sourceLayer(this.other).gdObject, (if (function.endsWith("RoomID")) "__DungeonGenerator.RoomID" else "__DungeonGenerator.Neighbors")))
                }
                case "MinesweeperFunctions::NeighborCount" | "MinesweeperFunctions::this.gdUtil.NeighborCount" => {
                    this.collect(GDInstructionOperands.path(arg), this.other)
                    return (if (this.other.isEmpty()) 0 else this.numericVariable(this.sourceLayer(this.other).gdObject, GDInstructionOperands.GRID_NEIGHBORS))
                }
                case "Count" => {
                    return this.countInstances(GDInstructionOperands.path(arg), true)
                }
                case "" | "Variable" | "VariableNumber" => {
                    if (((arg.contains("][") || arg.contains("].")) || arg.contains(".VariableString(")) || arg.contains("[\"")) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg))
                    }
                    return this.number(arg)
                }
                case "GlobalVariable" => {
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg))
                }
                case "GetArgumentAsNumber" => {

                    {
                        val argument : String = this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), Integer.valueOf(0)).toString().trim()
                        return (if (argument.isEmpty()) 0.0 else _root_.java.lang.Double.parseDouble(argument))
                    }
                    return this.util.SceneWindowWidth()
                }
                case "SceneWindowWidth" | "CameraWidth" => {
                    return this.util.SceneWindowWidth()
                }
                case "ScreenHeight" | "SceneWindowHeight" | "CameraHeight" => {
                    return this.util.SceneWindowHeight()
                }
                case "MouseX" | "CursorX" => {
                    val centerX : Double = this.util.SceneWindowWidth() / 2.0
                    val mouseLayerX : String = this.cameraLayer(arg)
                    return (this.state.projectedOrigin(mouseLayerX, true) + centerX) + ((this.util.MouseX() - centerX) / this.state.cameraZoom(mouseLayerX))
                }
                case "MouseY" | "CursorY" => {
                    val centerY : Double = this.util.SceneWindowHeight() / 2.0
                    val mouseLayerY : String = this.cameraLayer(arg)
                    return (this.state.projectedOrigin(mouseLayerY, false) + centerY) + ((this.util.MouseY() - centerY) / this.state.cameraZoom(mouseLayerY))
                }
                case "min" | "max" => {
                    val divider : Int = GDInstructionOperands.operator(arg, ",")
                    val lhs : Double = this.number(arg.substring(0, divider))
                    val rhs : Double = this.number(arg.substring(divider + 1))
                    return (if ("min".equals(function)) Math.min(lhs, rhs) else Math.max(lhs, rhs))
                }
                case "lerp" => {
                    val weight : Int = GDInstructionOperands.operator(arg, ",")
                    val boundary : Int = GDInstructionOperands.operator(arg.substring(0, weight), ",")
                    val from : Double = this.number(arg.substring(0, boundary))
                    return from + ((this.number(arg.substring(boundary + 1, weight)) - from) * this.number(arg.substring(weight + 1)))
                }
                case "clamp" => {
                    val last : Int = GDInstructionOperands.operator(arg, ",")
                    val first : Int = GDInstructionOperands.operator(arg.substring(0, last), ",")
                    return Math.max(this.number(arg.substring(first + 1, last)), Math.min(this.number(arg.substring(last + 1)), this.number(arg.substring(0, first))))
                }
                case "PinchGesture::CurrentCenterX" | "PinchGesture::this.gdUtil.CurrentCenterX" => {
                    return this.state.pinchCenter(true, this.text(arg))
                }
                case "PinchGesture::CurrentCenterY" | "PinchGesture::this.gdUtil.CurrentCenterY" => {
                    return this.state.pinchCenter(false, this.text(arg))
                }
                case "StartedTouchOrMouseCount" | "StartedTouchCount" => {
                    return this.state.startedTouches()
                }
                case "StartedTouchOrMouseId" | "StartedTouchId" => {
                    return this.state.startedId(this.number(arg).toInt)
                }
                case "TouchX" | "TouchY" => {
                    // TouchX/Y may append layer and camera parameters. Keep nested calls intact.
                    var idExpression : String = arg
                    var touchSeparator : Int = GDInstructionOperands.operator(idExpression, ",")

                    {
                        while (touchSeparator >= 0) {
                            idExpression = idExpression.substring(0, touchSeparator)
                            touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                        }
                    }
                    val touchId : Int = this.number(idExpression).toInt
                    return this.state.touchCoordinate(touchId, "TouchX".equals(function))
                }
                case "ToNumber" => {
                    try {
                        return _root_.java.lang.Double.parseDouble(this.text(arg))
                    } catch {
                        case invalid : NumberFormatException => {
                            return 0
                        }
                    }
                    return Math.sqrt(this.number(arg))
                }
                case "sqrt" => {
                    return Math.sqrt(this.number(arg))
                }
                case "mod" => {
                    val moduloComma : Int = GDInstructionOperands.operator(arg, ",")
                    val divisor : Double = this.number(arg.substring(moduloComma + 1))
                    return (if (divisor == 0) 0 else this.number(arg.substring(0, moduloComma)) % divisor)
                }
                case "pow" => {
                    val powerComma : Int = GDInstructionOperands.operator(arg, ",")
                    return Math.pow(this.number(arg.substring(0, powerComma)), this.number(arg.substring(powerComma + 1)))
                }
                case "floor" => {
                    return Math.floor(this.number(arg))
                }
                case "ReadPixels::this.gdUtil.ReadPixelRed" | "ReadPixels::this.gdUtil.ReadPixelGreen" | "ReadPixels::this.gdUtil.ReadPixelBlue" | "ReadPixels::this.gdUtil.ReadPixelAlpha" | "ReadPixels::ReadPixelRed" | "ReadPixels::ReadPixelGreen" | "ReadPixels::ReadPixelBlue" | "ReadPixels::ReadPixelAlpha" => {
                    val pixelComma : Int = GDInstructionOperands.operator(arg, ",")
                    val px : Int = this.number(arg.substring(0, pixelComma)).toInt
                    val py : Int = this.number(arg.substring(pixelComma + 1)).toInt
                    return this.state.channel(function, px, py)
                }
                case "roundTo" => {
                    val roundSeparator : Int = GDInstructionOperands.operator(arg, ",")
                    val precision : Double = Math.pow(10, this.number(arg.substring(roundSeparator + 1)))
                    return Math.floor((this.number(arg.substring(0, roundSeparator)) * precision) + 0.5) / precision
                }
                case "round" => {
                    return Math.floor(this.number(arg) + 0.5)
                }
                case "ceil" => {
                    return Math.ceil(this.number(arg))
                }
                case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" | "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" | "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" | "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY" => {
                    return this.groupCenter(arg, function.endsWith("X"))
                }
                case "PlayingCard::Value" | "PlayingCard::this.gdUtil.Value" | "PlayingCard::SuiteId" | "PlayingCard::this.gdUtil.SuiteId" => {
                    return GDInstructionOperands.cardNumber(this.number(arg), function.substring(function.lastIndexOf("::") + 2).replace("this.gdUtil.", ""))
                }
                case "PlayingCard::Count" | "PlayingCard::this.gdUtil.Count" => {
                    return GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS
                }
                case "RectangleMovement::DistanceToClosestEdge" | "RectangleMovement::this.gdUtil.DistanceToClosestEdge" => {

                    {
                        val edgeSeparator : Int = GDInstructionOperands.operator(arg, ",")
                        if (edgeSeparator < 0) {
                            return 0
                        }
                        this.rectangleObjects(arg.substring(0, edgeSeparator).trim())
                        if (this.other.isEmpty()) {
                            return 0
                        }
                        val center : GDGameLayer = this.sourceLayer(this.other)
                        this.rectangleObjects(arg.substring(edgeSeparator + 1).trim())
                        if (this.other.isEmpty()) {
                            return 0
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other))
                    }
                    return GDInstructionOperands.RANKS_PER_SUIT - 1
                }
                case "PlayingCard::MaxValue" | "PlayingCard::this.gdUtil.MaxValue" => {
                    return GDInstructionOperands.RANKS_PER_SUIT - 1
                }
                case "CurvedMovement::PathEndX" | "CurvedMovement::PathEndY" | "CurvedMovement::this.gdUtil.PathEndX" | "CurvedMovement::this.gdUtil.PathEndY" => {
                    return this.state.curves.endpoint(this.text(arg), function.endsWith("X"))
                }
                case "XFromAngleAndDistance" | "YFromAngleAndDistance" => {

                    {
                        val splitAt : Int = GDInstructionOperands.operator(arg, ",")
                        if (splitAt < 0) {
                            throw new IllegalArgumentException("Expected angle and distance")
                        }
                        val radians : Double = Math.toRadians(this.number(arg.substring(0, splitAt)))
                        val distance : Double = this.number(arg.substring(splitAt + 1))
                        return distance * ((if (function.startsWith("X")) Math.cos(radians) else Math.sin(radians)))
                    }
                    return GDInstructionOperands.parseChoice(this.choose(arg))
                }
                case "Choose::RandomNumber" | "Choose::this.gdUtil.RandomNumber" => {
                    return GDInstructionOperands.parseChoice(this.choose(arg))
                }
                case "RandomWithStep" => {
                    val stepSeparator : Int = GDInstructionOperands.operator(arg, ",")
                    val limitSeparator : Int = GDInstructionOperands.operator(arg.substring(0, stepSeparator), ",")
                    return this.util.RandomWithStep(this.number(arg.substring(0, limitSeparator)).toInt, this.number(arg.substring(limitSeparator + 1, stepSeparator)).toInt, this.number(arg.substring(stepSeparator + 1)).toInt)
                }
                case "Noise::Seed" | "Noise::this.gdUtil.Seed" => {
                    return this.state.noise.seed()
                }
                case "Noise::Simplex2" | "Noise::this.gdUtil.Simplex2" => {

                    {
                        val noiseSeparator : Int = GDInstructionOperands.operator(arg, ",")
                        return this.state.noise2d("", this.number(arg.substring(0, noiseSeparator)), this.number(arg.substring(noiseSeparator + 1)))
                    }

                    {
                        val noiseSecondComma : Int = GDInstructionOperands.operator(arg, ",")
                        val noiseFirstComma : Int = GDInstructionOperands.operator(arg.substring(0, noiseSecondComma), ",")
                        val generator : String = this.text(arg.substring(0, noiseFirstComma))
                        return this.state.noise2d(generator, this.number(arg.substring(noiseFirstComma + 1, noiseSecondComma)), this.number(arg.substring(noiseSecondComma + 1)))
                    }

                    {
                        val numbers : Array[Double] = new Array[Double](5)
                        var end : Int = arg.length()

                        {
                            var index : Int = 4
                            while (index >= 0) {
                                val start : Int = GDInstructionOperands.operator(arg.substring(0, end), ",")
                                numbers(index) = this.number(arg.substring(start + 1, end))
                                end = start
                                index -= 1
                            }
                        }
                        if (numbers(2) == numbers(1)) {
                            return numbers(3)
                        }
                        return numbers(3) + (((numbers(0) - numbers(1)) * (numbers(4) - numbers(3))) / (numbers(2) - numbers(1)))
                    }
                    return this.util.RandomFloat(this.number(arg))
                }
                case "Noise::Noise2d" | "Noise::this.gdUtil.Noise2d" => {

                    {
                        val noiseSecondComma : Int = GDInstructionOperands.operator(arg, ",")
                        val noiseFirstComma : Int = GDInstructionOperands.operator(arg.substring(0, noiseSecondComma), ",")
                        val generator : String = this.text(arg.substring(0, noiseFirstComma))
                        return this.state.noise2d(generator, this.number(arg.substring(noiseFirstComma + 1, noiseSecondComma)), this.number(arg.substring(noiseSecondComma + 1)))
                    }

                    {
                        val numbers : Array[Double] = new Array[Double](5)
                        var end : Int = arg.length()

                        {
                            var index : Int = 4
                            while (index >= 0) {
                                val start : Int = GDInstructionOperands.operator(arg.substring(0, end), ",")
                                numbers(index) = this.number(arg.substring(start + 1, end))
                                end = start
                                index -= 1
                            }
                        }
                        if (numbers(2) == numbers(1)) {
                            return numbers(3)
                        }
                        return numbers(3) + (((numbers(0) - numbers(1)) * (numbers(4) - numbers(3))) / (numbers(2) - numbers(1)))
                    }
                    return this.util.RandomFloat(this.number(arg))
                }
                case "ExtendedMath::Map" | "ExtendedMath::this.gdUtil.Map" => {

                    {
                        val numbers : Array[Double] = new Array[Double](5)
                        var end : Int = arg.length()

                        {
                            var index : Int = 4
                            while (index >= 0) {
                                val start : Int = GDInstructionOperands.operator(arg.substring(0, end), ",")
                                numbers(index) = this.number(arg.substring(start + 1, end))
                                end = start
                                index -= 1
                            }
                        }
                        if (numbers(2) == numbers(1)) {
                            return numbers(3)
                        }
                        return numbers(3) + (((numbers(0) - numbers(1)) * (numbers(4) - numbers(3))) / (numbers(2) - numbers(1)))
                    }
                    return this.util.RandomFloat(this.number(arg))
                }
                case "RandomFloat" => {
                    return this.util.RandomFloat(this.number(arg))
                }
                case "RandomFloatInRange" => {
                    val floatComma : Int = GDInstructionOperands.operator(arg, ",")
                    return this.util.RandomFloatInRange(this.number(arg.substring(0, floatComma)), this.number(arg.substring(floatComma + 1)))
                }
                case "RandomInRange" => {
                    val comma : Int = GDInstructionOperands.operator(arg, ",")
                    return this.util.RandomInRange(this.number(arg.substring(0, comma)).toInt, this.number(arg.substring(comma + 1)).toInt)
                }
                case "Random" => {
                    return this.util.Random(this.number(arg).toInt)
                }
                case "DialogueTree::OptionsCount" | "DialogueTree::this.gdUtil.OptionsCount" => {
                    return this.state.dialogue.optionCount()
                }
                case "AngleDifference" => {
                    val angleSeparator : Int = GDInstructionOperands.operator(arg, ",")
                    return Math.IEEEremainder(this.number(arg.substring(0, angleSeparator)) - this.number(arg.substring(angleSeparator + 1)), 360.0)
                }
                case "exp" => {
                    return Math.exp(this.number(arg))
                }
                case "abs" => {
                    return Math.abs(this.number(arg))
                }
                case "MousePointerLock::MovementX" | "MousePointerLock::this.gdUtil.MovementX" | "MousePointerLock::MovementY" | "MousePointerLock::this.gdUtil.MovementY" => {
                    this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                    return (if (function.endsWith("MovementX")) this.state.relativePointer.dx else this.state.relativePointer.dy)
                }
                case "MousePointerLock::TouchSpeedFactor" | "MousePointerLock::this.gdUtil.TouchSpeedFactor" => {
                    return this.state.relativePointer.touchSpeed
                }
                case "MousePointerLock::TouchX" | "MousePointerLock::this.gdUtil.TouchX" | "MousePointerLock::TouchY" | "MousePointerLock::this.gdUtil.TouchY" => {
                    return this.state.touchCoordinate(this.number(arg).toInt, function.endsWith("TouchX"))
                }
                case "WithThreeJS::this.gdUtil.CameraAngle" => {
                    val axis : String = this.text(arg)
                    if ("X".equals(axis)) {
                        return -Math.IEEEremainder(this.state.cameraPitch, 360)
                    }
                    if ("Y".equals(axis)) {
                        return Math.IEEEremainder(this.state.cameraYaw, 360)
                    }
                    throw new UnsupportedOperationException("Camera axis " + axis)
                }
                case "TimerElapsedTime" => {
                    return this.state.timerSeconds(this.text(arg))
                }
                case "Raycaster3D::IntersectionX" | "Raycaster3D::this.gdUtil.IntersectionX" => {
                    return this.state.intersectionX
                }
                case "Raycaster3D::IntersectionY" | "Raycaster3D::this.gdUtil.IntersectionY" => {
                    return this.state.intersectionY
                }
                case "ColorConversion::Hue" | "ColorConversion::this.gdUtil.Hue" => {
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).hue * 360
                }
                case "ColorConversion::Saturation" | "ColorConversion::this.gdUtil.Saturation" => {
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).saturation * 100
                }
                case "ColorConversion::Lightness" | "ColorConversion::this.gdUtil.Lightness" => {
                    return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).lightness * 100
                }
                case "LinkTools::CostSum" | "LinkTools::this.gdUtil.CostSum" => {
                    this.collect(arg.trim(), this.other)
                    if (this.other.isEmpty()) {
                        return 0
                    }
                    return this.numericVariable(this.sourceLayer(this.other).gdObject, GDLinkedGrid.DISTANCE)
                }
                case "FPS::FPS" | "FPS::PreciseFPS" => {
                    return this.state.frameRate()
                }
                case "TimeDelta" => {
                    return this.util.TimeDelta()
                }
                case "SoundChannelVolume" | "MusicChannelVolume" => {

                    {
                        val volumeChannel : GDGlobals#Channel = ((if ("SoundChannelVolume".equals(function)) this.game.soundChannels else this.game.musicChannels)).get(Integer.valueOf(this.number(arg).toInt))
                        return (if (volumeChannel == null) 0 else volumeChannel.volume + volumeChannel.volumeFraction)
                    }
                    val music : GDGlobals#Channel = this.game.musicChannels.get(Integer.valueOf(this.number(arg).toInt))
                    return (if (music == null) 0 else music.player.getMediaTime() / 1000000.0)
                }
                case "MusicChannelPlayingOffset" => {
                    val music : GDGlobals#Channel = this.game.musicChannels.get(Integer.valueOf(this.number(arg).toInt))
                    return (if (music == null) 0 else music.player.getMediaTime() / 1000000.0)
                }
                case "TimeFromStart" => {
                    return this.state.sceneTime() * 0.001
                }
                case "TimeScale" => {
                    return this.state.timeScale
                }
                case "LayerTimeScale" => {
                    return this.state.layerTimeScale.getOrDefault(this.text(arg), _root_.java.lang.Double.valueOf(1.0))
                }
                case "Time" => {
                    return this.util.Time(this.text(arg))
                }
                case "CameraZoom" => {
                    return this.state.cameraZoom(this.cameraLayer(arg))
                }
                case "CameraX" | "CameraCenterX" => {
                    return this.state.cameraLeft(this.cameraLayer(arg)) + (this.util.SceneWindowWidth() / 2.0)
                }
                case "CameraY" | "CameraCenterY" => {
                    return this.state.cameraTop(this.cameraLayer(arg)) + (this.util.SceneWindowHeight() / 2.0)
                }
                case "CameraRotation" | "VueRotation" | "CameraAngle" => {
                    return this.state.cameraAngles.getOrDefault(this.cameraLayer(arg), _root_.java.lang.Double.valueOf(0.0))
                }
                case "CameraBorderLeft" => {
                    return this.state.cameraLeft(this.cameraLayer(arg))
                }
                case "CameraBorderTop" => {
                    return this.state.cameraTop(this.cameraLayer(arg))
                }
                case "CameraBorderRight" => {
                    return this.state.cameraLeft(this.cameraLayer(arg)) + this.util.SceneWindowWidth()
                }
                case "CameraBorderBottom" => {
                    return this.state.cameraTop(this.cameraLayer(arg)) + this.util.SceneWindowHeight()
                }
                case "ArrayTools::IndexOf" | "ArrayTools::this.gdUtil.IndexOf" => {
                    val splitAt : Int = GDInstructionOperands.operator(arg, ",")
                    if (splitAt < 0) {
                        return -1
                    }
                    val sourceName : String = GDInstructionOperands.path(arg.substring(0, splitAt).trim())
                    val items : Object = this.variables.get(this.scope(sourceName), sourceName)
                    if (!items.getClass().isArray()) {
                        return -1
                    }
                    val sought : Double = this.number(arg.substring(splitAt + 1))

                    {
                        var at : Int = 0
                        while (at < _root_.java.lang.reflect.Array.getLength(items)) {
                            val item : Object = _root_.java.lang.reflect.Array.get(items, at)
                            if (item.isInstanceOf[Number] && ((item.asInstanceOf[Number]).doubleValue() == sought)) {
                                return at
                            }
                            at += 1
                        }
                    }
                    return -1
                }
                case "Inventory::Count" | "Inventories::ItemCount" | "Inventories::this.gdUtil.ItemCount" | "Inventories::ItemCapacity" | "Inventories::this.gdUtil.ItemCapacity" => {
                    val separator : Int = GDInstructionOperands.operator(arg, ",")
                    if (separator < 0) {
                        return 0
                    }
                    val inventoryName : String = this.text(arg.substring(0, separator))
                    val itemName : String = this.text(arg.substring(separator + 1))
                    if (itemName.isEmpty()) {
                        return 0
                    }
                    return this.numericVariable(this.scene, ((("Inventories." + inventoryName) + ".") + itemName) + ((if (function.endsWith("ItemCapacity")) ".Capacity" else ".Count")))
                }
                case "SceneInstancesCount" => {
                    return this.countInstances(GDInstructionOperands.path(arg), false)
                }
                case "PickedInstancesCount" => {
                    return this.countInstances(GDInstructionOperands.path(arg), true)
                }
                case "VariableChildCount" => {
                    return this.variables.count(this.scope(arg), (if (arg.contains("][")) this.structurePath(arg) else GDInstructionOperands.path(arg)))
                }
                case "GlobalVariableChildCount" => {
                    return this.variables.count(this.game, GDInstructionOperands.path(arg))
                }
                case _ => {
                    val dot : Int = function.indexOf('.')
                    if (dot > 0) {
                        val name : String = function.substring(0, dot)
                        val method : String = function.substring(dot + 1)
                        var layer : GDGameLayer = null
                        if ((this.selected < this.selection.size()) && name.equals(this.selection.get(this.selected).gdObject.name)) {
                            layer = this.selection.get(this.selected)
                        } else {
                            this.collect(name, this.other)
                            if (this.other.isEmpty()) {
                                return 0
                            }
                            layer = this.sourceLayer(this.other)
                        }
                        val behaviorSeparator : Int = method.indexOf("::")
                        if (layer.dialogueBox ne GDDialogueBox.EMPTY) {
                            if (method.equals("LineCount")) {
                                return layer.dialogueBox.lineCount()
                            }
                            if (method.equals("CurrentLineIndex")) {
                                return layer.dialogueBox.lineIndex()
                            }
                        }
                        if ((layer.weaponHud ne GDWeaponHud.EMPTY) && method.equals("ActiveSlot")) {
                            return layer.weaponHud.selected()
                        }
                        if (method.startsWith("FireBullet::")) {
                            val stat : String = GDInstructionOperands.term(method.substring("FireBullet::".length()))
                            if (stat.equals("ReloadTimeLeft")) {
                                return Math.max(0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"))
                            }
                            if (((stat.equals("ShotsPerReload") || stat.equals("ShotsBeforeNextReload")) || stat.equals("AmmoQuantity")) || stat.equals("ReloadDuration")) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." + stat)
                            }
                        }
                        if (layer.upgradePicker ne GDUpgradePicker.EMPTY) {
                            if (method.equals("RerollCount") || method.equals("this.gdUtil.RerollCount")) {
                                return layer.upgradePicker.rerolls
                            }
                            if (method.equals("CardCount") || method.equals("this.gdUtil.CardCount")) {
                                return layer.upgradePicker.count()
                            }
                        }
                        // PlayingCard computes Id and SuiteId from the per-instance CardId.
                        if (method.startsWith("PlayingCard::")) {
                            return this.behaviorValue(layer, function, arg)
                        }
                        if (((behaviorSeparator > 0) && method.endsWith("Id")) && arg.isEmpty()) {
                            val behavior : String = method.substring(0, behaviorSeparator + 2)
                            val property : String = GDInstructionOperands.term(method.substring(behaviorSeparator + 2))
                            return this.numericVariable(layer.gdObject, behavior + property)
                        }
                        if (method.equals("TweenBehavior::Progress") || method.equals("TweenBehavior::this.gdUtil.Progress")) {
                            return this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime())
                        }
                        if (("JoystickAngle".equals(method) || "JoystickForce".equals(method)) || "StickAngle".equals(method)) {
                            return this.state.joystick(layer, !"JoystickForce".equals(method))
                        }
                        if ("StickForce".equals(method) && layer.gdObject.isInstanceOf[SoftJoystickInterface]) {
                            return this.state.joystick(layer, false)
                        }
                        if (method.equals("PlatformerObject::MaxSpeed") || method.equals("PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return this.state.platforms.maximumSpeed(layer)
                        }
                        if (method.startsWith("PlatformerObject::")) {
                            val setting : String = method.substring(behaviorSeparator + 2).replace("this.gdUtil.", "")
                            setting match {
                                case "Gravity" => {
                                    return this.state.platforms.gravity(layer)
                                }
                                case "MaxFallingSpeed" => {
                                    return this.state.platforms.maxFall(layer)
                                }
                                case "JumpSustainTime" => {
                                    return this.state.platforms.sustain(layer)
                                }
                                case "JumpSpeed" => {
                                    return this.state.platforms.jumpSpeed(layer)
                                }
                                case _ => {
                                }
                            }
                        }
                        if (method.startsWith("PlatformerEvaluator::")) {
                            val measurement : String = method.substring(behaviorSeparator + 2).replace("this.gdUtil.", "")
                            val jumpSeparator : Int = GDInstructionOperands.operator(arg, ",")
                            if (measurement.equals("JumpPeakY") || measurement.equals("JumpPeakTime")) {
                                return this.state.platforms.evaluateJump(layer, measurement, 0, this.number(arg))
                            }
                            if ((jumpSeparator >= 0) && ((measurement.equals("JumpY") || measurement.equals("JumpUpTime")) || measurement.equals("JumpDownTime"))) {
                                return this.state.platforms.evaluateJump(layer, measurement, this.number(arg.substring(0, jumpSeparator)), this.number(arg.substring(jumpSeparator + 1)))
                            }
                        }
                        if (method.endsWith("::CurrentSpeed") || method.endsWith("::this.gdUtil.CurrentSpeed")) {
                            return this.state.platforms.horizontalSpeed(layer)
                        }
                        if (method.startsWith("Physics2::") || method.startsWith("Physics2Behavior::")) {
                            val property : String = method.substring(method.indexOf("::") + 2).replace("this.gdUtil.", "")
                            if (property.equals("TimeScale")) {
                                return this.state.physics().timeScale()
                            }
                            if (property.contains("Joint") && !property.equals("JointReactionForce")) {
                                return this.state.physics().jointValue(property, this.number(arg).toInt)
                            }
                            if (property.equals("Mass")) {
                                return this.state.physics().mass(layer)
                            }
                            if (property.equals("MassCenterX")) {
                                return this.state.physics().massCenter(layer, true)
                            }
                            if (property.equals("MassCenterY")) {
                                return this.state.physics().massCenter(layer, false)
                            }
                            if (property.equals("LinearVelocityAngle")) {
                                if (!this.state.physics().ready()) {
                                    return 0
                                }
                                return Math.toDegrees(Math.atan2(this.state.physics().velocity(layer, false), this.state.physics().velocity(layer, true)))
                            }
                            if (property.equals("LinearVelocity") || property.equals("LinearVelocityLength")) {
                                if (!this.state.physics().ready()) {
                                    return 0
                                }
                                return Math.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false))
                            }
                            if (property.equals("LinearVelocityX") || property.equals("LinearVelocityY")) {
                                if (this.state.physics().ready()) {
                                    return this.state.physics().velocity(layer, property.endsWith("X"))
                                }
                            }
                        }
                        if (method.endsWith("::JointReactionForce") || method.endsWith("::this.gdUtil.JointReactionForce")) {
                            return this.state.physics().reactionForce(this.number(arg).toInt)
                        }
                        if (method.startsWith("RectangleMovement::")) {
                            return layer.rectanglePath.value(method.substring(method.lastIndexOf(':') + 1).replace("this.gdUtil.", ""))
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("MovementAngle")) {
                            return this.state.curves.angle(layer)
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("Speed")) {
                            return this.state.curves.speed(layer)
                        }
                        if ("TopDownMovement::Angle".equals(method) || "TopDownMovement::this.gdUtil.Angle".equals(method)) {
                            return this.state.topDown.angle(layer)
                        }
                        if (method.equals("Territory::Completion") || method.equals("Territory::this.gdUtil.Completion")) {
                            return layer.field.completion()
                        }
                        if (method.startsWith("MarchingSquaresBehavior::")) {
                            val fieldMethod : String = GDInstructionOperands.term(method.substring(method.indexOf("::") + 2))
                            if ("CellWidth".equals(fieldMethod)) {
                                return layer.field.cellWidth()
                            }
                            if ("CellHeight".equals(fieldMethod)) {
                                return layer.field.cellHeight()
                            }
                            if ("ContourThreshold".equals(fieldMethod)) {
                                return layer.field.threshold()
                            }
                            if ("DimensionX".equals(fieldMethod)) {
                                return layer.field.columns()
                            }
                            if ("DimensionY".equals(fieldMethod)) {
                                return layer.field.rows()
                            }
                            if ("AreaLeft".equals(fieldMethod) || "AreaTop".equals(fieldMethod)) {
                                return 0
                            }
                            if ("AreaRight".equals(fieldMethod)) {
                                return layer.field.width()
                            }
                            if ("AreaBottom".equals(fieldMethod)) {
                                return layer.field.height()
                            }
                            if (("NormalX".equals(fieldMethod) || "NormalY".equals(fieldMethod)) || "NormalZ".equals(fieldMethod)) {
                                val normalSeparator : Int = GDInstructionOperands.operator(arg, ",")
                                return layer.field.normal(this.number(arg.substring(0, normalSeparator)), this.number(arg.substring(normalSeparator + 1)), fieldMethod.charAt(6) - 'X')
                            }
                            if ("FieldValue".equals(fieldMethod)) {
                                val pointComma : Int = GDInstructionOperands.operator(arg, ",")
                                return layer.field.valueAt(this.number(arg.substring(0, pointComma)), this.number(arg.substring(pointComma + 1)))
                            }
                        }
                        if ((method.contains("::") && !method.startsWith("DraggableSliderControl::")) && !method.startsWith("Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function, arg)
                        }
                        if (method.equals("Charges") || method.equals("this.gdUtil.Charges")) {
                            return layer.abilities.charges(this.text(arg))
                        }
                        if (method.equals("ForceLength")) {
                            return this.state.eventForces.speed(layer)
                        }
                        if (method.equals("ForceX") || method.equals("ForceY")) {
                            return this.state.eventForces.component(layer, method.equals("ForceX"), this.state.frameIndex())
                        }
                        if (method.equals("ForceAngle")) {
                            return this.state.eventForces.angle(layer)
                        }
                        if (method.equals("ObjectTimerElapsedTime")) {
                            return this.state.readObjectTimer(layer, this.text(arg))
                        }
                        if (method.equals("AngleToObject")) {
                            this.collect(arg.trim(), this.other)
                            if (this.other.isEmpty()) {
                                return 0
                            }
                            val center : GDObject = this.sourceLayer(this.other).gdObject
                            return Math.toDegrees(Math.atan2(center.CenterY() - layer.gdObject.CenterY(), center.CenterX() - layer.gdObject.CenterX()))
                        }
                        if (method.equals("AngleToPosition")) {
                            val angleSeparatorForPoint : Int = GDInstructionOperands.operator(arg, ",")
                            return Math.toDegrees(Math.atan2(this.number(arg.substring(angleSeparatorForPoint + 1)) - layer.gdObject.CenterY(), this.number(arg.substring(0, angleSeparatorForPoint)) - layer.gdObject.CenterX()))
                        }
                        if (method.equals("VariableChildCount")) {
                            return this.variables.count(layer.gdObject, GDInstructionOperands.path(arg))
                        }
                        if (method.equals("Sprite")) {
                            return layer.getIndexedAnimationInterface().getFrame()
                        }
                        if (method.equals("XOffset")) {
                            return layer.textureOffsetX
                        }
                        if (method.equals("YOffset")) {
                            return layer.textureOffsetY
                        }
                        if (method.equals("ClaimedReward")) {
                            return this.numericVariable(layer.gdObject, "ClaimedAmount")
                        }
                        if (method.equals("ActiveSlot")) {
                            return this.numericVariable(layer.gdObject, "ActiveSlotNum")
                        }
                        if (method.equals("Variable")) {
                            return this.numericVariable(layer.gdObject, arg)
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityX".equals(method)) {
                            return layer.isMovingX()
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityY".equals(method)) {
                            return layer.isMovingY()
                        }
                        if ("DistanceToPosition".equals(method)) {
                            val distanceComma : Int = GDInstructionOperands.operator(arg, ",")
                            return Math.hypot(this.number(arg.substring(0, distanceComma)) - layer.gdObject.CenterX(), this.number(arg.substring(distanceComma + 1)) - layer.gdObject.CenterY())
                        }
                        if ("Distance".equals(method)) {
                            this.collect(arg, this.other)
                            if (this.other.isEmpty()) {
                                return 0
                            }
                            val target : GDObject = this.other.get(0).gdObject
                            return Math.hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY())
                        }
                        if ("ChosenLevel".equals(method)) {
                            return layer.selector.chosen
                        }
                        if ("ItemLevel".equals(method)) {
                            return layer.shop.level(this.text(arg))
                        }
                        if ("Money".equals(method)) {
                            return layer.shop.money(this.text(arg))
                        }
                        if ("Scale::Value".equals(method) || "Scale::this.gdUtil.Value".equals(method)) {
                            return layer.gdObject.scaleX
                        }
                        if ("Value".equals(method) || "this.gdUtil.Value".equals(method)) {
                            return this.state.panelControls.get(layer)
                        }
                        if ("DraggableSliderControl::this.gdUtil.Value".equals(method) || "DraggableSliderControl::Value".equals(method)) {
                            return this.state.sliderValues.getOrDefault(layer, 0.0)
                        }
                        if ((("PointX".equals(method) || "PointY".equals(method)) && this.state.hasPhysics()) && this.state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return this.state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), "PointX".equals(method))
                        }
                        if ("PointX".equals(method) || "PointY".equals(method)) {
                            val horizontal : Boolean = "PointX".equals(method)
                            val point : String = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                            if (this.state.hasOffsetOrigin(layer.gdObject, point) && !this.state.platforms.usesLayerBounds(layer)) {
                                return this.state.spriteWorldPoint(layer.gdObject, point, horizontal)
                            }
                            val coordinate : Int = this.state.pointOffset(layer, point, (if (horizontal) 0 else 1), (if (horizontal) this.pointOffsetX else this.pointOffsetY))
                            val scale : Float = (if (horizontal) layer.gdObject.scaleX else layer.gdObject.scaleY)
                            val offset : Int = Math.round(Math.abs(scale) * coordinate)
                            val dimension : Int = (if (horizontal) layer.gdObject.width else layer.gdObject.height)
                            return ((if (horizontal) layer.getXP() else layer.getYP())) + ((if (scale < 0) dimension - offset else offset))
                        }
                        return this.expressionProperty(layer.gdObject, method)
                    }
                }
            }
            throw new IllegalArgumentException("Unsupported numeric expression " + expression)
        }
        if (this.arguments.containsKey(expression)) {
            return _root_.java.lang.Double.parseDouble(this.arguments.get(expression).toString())
        }
        if (this.state.eventNumbers.containsKey(expression)) {
            return this.state.eventNumbers.get(expression)
        }
        val arrayStart : Int = expression.indexOf('[')
        val arrayEnd : Int = expression.indexOf("].", arrayStart + 1)
        if (((arrayStart > 0) && (arrayEnd > arrayStart)) && !this.state.structureStrings.isEmpty()) {
            val arrayName : String = GDInstructionOperands.path(expression.substring(0, arrayStart))
            val item : Int = this.number(expression.substring(arrayStart + 1, arrayEnd)).toInt
            val key : String = ((arrayName + '[') + item) + expression.substring(arrayEnd)
            if (this.state.structureStrings.containsKey(key)) {
                val valueText : String = this.state.structureStrings.get(key)
                return (if (valueText.isEmpty()) 0 else _root_.java.lang.Double.parseDouble(valueText))
            }
        }
        val dot : Int = expression.indexOf('.')
        if ((dot > 0) && !expression.startsWith("this.")) {
            this.collect(expression.substring(0, dot), this.other)
            if (!this.other.isEmpty()) {
                val owner : GDObject = this.sourceLayer(this.other).gdObject
                val path : String = expression.substring(dot + 1)
                val bracket : Int = path.indexOf('[')
                if ((bracket > 0) && path.endsWith("]")) {
                    val fieldName : String = path.substring(0, bracket)
                    if (!this.variables.has(owner, fieldName)) {
                        return 0
                    }
                    val array : Object = this.variables.get(owner, fieldName)
                    val index : Int = this.number(path.substring(bracket + 1, path.length() - 1)).toInt
                    if ((!array.getClass().isArray() || (index < 0)) || (index >= _root_.java.lang.reflect.Array.getLength(array))) {
                        return 0
                    }
                    return _root_.java.lang.Double.parseDouble(_root_.java.lang.reflect.Array.get(array, index).toString())
                }
                return this.numericVariable(owner, path)
            }
        }
        val bracketStart : Int = expression.indexOf('[')
        if ((bracketStart > 0) && expression.endsWith("]")) {
            val container : String = expression.substring(0, bracketStart)
            val parent : Object = this.scope(container)
            val field : String = GDInstructionOperands.path(container)
            if (!this.variables.has(parent, field)) {
                return 0
            }
            val values : Object = this.variables.get(parent, field)
            if (!values.getClass().isArray() && expression.substring(bracketStart).contains(".")) {
                return this.numericVariable(parent, this.structurePath(expression))
            }
            val nested : Int = expression.indexOf("][", bracketStart + 1)
            if ((nested > 0) && values.isInstanceOf[Array[Array[String]]]) {
                val row : Int = this.number(expression.substring(bracketStart + 1, nested)).toInt
                val col : Int = this.number(expression.substring(nested + 2, expression.length() - 1)).toInt
                val rows : Array[Array[String]] = values.asInstanceOf[Array[Array[String]]]
                if ((((row < 0) || (row >= rows.length)) || (col < 0)) || (col >= rows(row).length)) {
                    return 0
                }
                return _root_.java.lang.Double.parseDouble(rows(row)(col))
            }
            val index : Int = this.number(expression.substring(bracketStart + 1, expression.length() - 1)).toInt
            if ((!values.getClass().isArray() || (index < 0)) || (index >= _root_.java.lang.reflect.Array.getLength(values))) {
                return 0
            }
            val entry : Object = _root_.java.lang.reflect.Array.get(values, index)
            if (entry == null) {
                return 0
            }
            if (entry.isInstanceOf[Number]) {
                return (entry.asInstanceOf[Number]).doubleValue()
            }
            return _root_.java.lang.Double.parseDouble(entry.toString())
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression))
    }

}

object GDInstructionOperands {
    private val RANKS_PER_SUIT : Int = 13

    private val SUITS : Int = 4

    def cardColor(id : Double) : String = {
        return (if (id <= ((2 * GDInstructionOperands.RANKS_PER_SUIT) - 1)) "Red" else "Black")
    }

    def cardNumber(id : Double, member : String) : Double = {
        if ("Value".equals(member)) {
            return id % GDInstructionOperands.RANKS_PER_SUIT
        }
        if ("SuiteId".equals(member)) {
            return Math.floor(id / GDInstructionOperands.RANKS_PER_SUIT)
        }
        if ("Id".equals(member)) {
            return id
        }
        throw new IllegalArgumentException("Unknown card property " + member)
    }

    val GRID_NEIGHBORS : String = "__Minesweeper.Neighbors"

    private val NO_FILTERS : Array[Int] = new Array[Int](0)

    final class PositionFilter(param_target : String, param_horizontal : Boolean, param_op : String, param_threshold : String, param_inverted : Boolean) {

        var target : String = scala.compiletime.uninitialized

        var horizontal : Boolean = scala.compiletime.uninitialized

        var op : String = scala.compiletime.uninitialized

        var threshold : String = scala.compiletime.uninitialized

        var inverted : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val target : String = param_target
            val horizontal : Boolean = param_horizontal
            val op : String = param_op
            val threshold : String = param_threshold
            val inverted : Boolean = param_inverted
            this.target = target
            this.horizontal = horizontal
            this.op = op
            this.threshold = threshold
            this.inverted = inverted
        }

    }

    def unquote(value : String) : String = {
        if (((value.length() >= 2) && value.startsWith("\"")) && value.endsWith("\"")) {
            val literal : String = value.substring(1, value.length() - 1)
            if (literal.indexOf('\\') < 0) {
                return literal
            }
            val text : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()

            {
                var i : Int = 0
                while (i < literal.length()) {
                    val ch : Char = literal.charAt(i)
                    if ((ch == '\\') && ((i + 1) < literal.length())) {
                        val escaped : Char = literal.charAt({ i += 1; i })
                        if ((escaped != '\\') && (escaped != '"')) {
                            text.append('\\')
                        }
                        text.append(escaped)
                    } else {
                        text.append(ch)
                    }
                    i += 1
                }
            }
            return text.toString()
        }
        return value
    }

    def compare(left : Double, op : String, right : Double) : Boolean = {
        op match {
            case "=" | "==" => {
                return left == right
            }
            case "!=" | "<>" => {
                return left != right
            }
            case "<" => {
                return left < right
            }
            case "<=" => {
                return left <= right
            }
            case ">" => {
                return left > right
            }
            case ">=" => {
                return left >= right
            }
            case _ => {
                throw new IllegalArgumentException("Comparison " + op)
            }
        }
        throw new IllegalStateException()
    }

    private def halfExtent(anyType : GDObject, horizontal : Boolean) : Double = {
        val width : Double = (if (horizontal) anyType.width else anyType.height)
        val height : Double = (if (horizontal) anyType.height else anyType.width)
        val angle : Int = anyType.Angle() % 180
        if (angle == 0) {
            return width * 0.5
        }
        if (Math.abs(angle) == 90) {
            return height * 0.5
        }
        val radians : Double = Math.toRadians(angle)
        return ((Math.abs(Math.cos(radians)) * width) + (Math.abs(Math.sin(radians)) * height)) * 0.5
    }

    def edgeCoordinate(layer : GDGameLayer, side : String) : Double = {
        val horizontal : Boolean = "BoundingBoxLeft".equals(side) || "BoundingBoxRight".equals(side)
        return GDInstructionOperands.property(layer.gdObject, side) - ((if (horizontal) layer.spriteOriginX() else layer.spriteOriginY()))
    }

    def movingCenter(layer : GDGameLayer, horizontal : Boolean) : Double = {
        val origin : Int = (if (horizontal) layer.spriteOriginX() else layer.spriteOriginY())
        if (origin == 0) {
            return GDInstructionOperands.property(layer.gdObject, (if (horizontal) "BoundingBoxCenterX" else "BoundingBoxCenterY"))
        }
        return ((if (horizontal) layer.gdObject.X() + (layer.gdObject.width * 0.5) else layer.gdObject.Y() + (layer.gdObject.height * 0.5))) - origin
    }

    def distanceToClosestEdge(center : GDGameLayer, moving : GDGameLayer) : Double = {
        val x : Double = GDInstructionOperands.movingCenter(moving, true)
        val y : Double = GDInstructionOperands.movingCenter(moving, false)
        val left : Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
        val right : Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
        val top : Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
        val bottom : Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
        if ((((x >= left) && (x <= right)) && (y >= top)) && (y <= bottom)) {
            return Math.min(Math.min(x - left, right - x), Math.min(y - top, bottom - y))
        }
        return Math.hypot(x - Math.max(left, Math.min(right, x)), y - Math.max(top, Math.min(bottom, y)))
    }

    def property(anyType : GDObject, name : String) : Double = {
        name match {
            case "Opacity" => {
                return anyType.opacity
            }
            case "CurrentTime" => {
                return anyType.video.time()
            }
            case "Duration" => {
                return anyType.video.duration()
            }
            case "Volume" => {
                return anyType.video.volume()
            }
            case "PlaybackSpeed" => {
                return 1
            }
            case "Width" => {
                return anyType.width
            }
            case "Height" => {
                return anyType.height
            }
            case "X" => {
                return anyType.X()
            }
            case "Y" => {
                return anyType.Y()
            }
            case "BoundingBoxLeft" => {
                return (anyType.X() + (anyType.width * 0.5)) - GDInstructionOperands.halfExtent(anyType, true)
            }
            case "BoundingBoxTop" => {
                return (anyType.Y() + (anyType.height * 0.5)) - GDInstructionOperands.halfExtent(anyType, false)
            }
            case "CenterX" | "BoundingBoxCenterX" => {
                return anyType.X() + (anyType.width * (0.5 - anyType.maskAnchorX))
            }
            case "CenterY" | "BoundingBoxCenterY" => {
                return anyType.Y() + (anyType.height * (0.5 - anyType.maskAnchorY))
            }
            case "BoundingBoxRight" => {
                return (anyType.X() + (anyType.width * 0.5)) + GDInstructionOperands.halfExtent(anyType, true)
            }
            case "BoundingBoxBottom" => {
                return (anyType.Y() + (anyType.height * 0.5)) + GDInstructionOperands.halfExtent(anyType, false)
            }
            case "Animation" => {
                return anyType.animation
            }
            case "AnimationSpeedScale" => {
                return anyType.timeScale
            }
            case "SpineObject::Animation" | "SpineObject::SpineObject::Animation" => {
                return anyType.animationMixingDuration
            }
            case "ZOrder" => {
                return anyType.zOrder - anyType.placementDepthBase
            }
            case "Direction" => {
                return anyType.directionOrAngle()
            }
            case "ScaleX" => {
                return anyType.scaleX
            }
            case "ScaleY" => {
                return anyType.scaleY
            }
            case "Angle" => {
                return anyType.Angle()
            }
            case _ => {
                throw new IllegalArgumentException("Object property " + name)
            }
        }
        throw new IllegalStateException()
    }

    def operator(expression : String, operators : String) : Int = {
        var depth : Int = 0
        var last : Int = -1
        var quoted : Boolean = false

        {
            var i : Int = 0
            while (i < expression.length()) {
                scala.util.boundary { (continue_N109148 : scala.util.boundary.Label[Unit]) ?=>
                    val ch : Char = expression.charAt(i)
                    if (quoted && (ch == '\\')) {
                        i += 1
                        scala.util.boundary.break()(using continue_N109148)
                    }
                    if (ch == '"') {
                        quoted = !quoted
                    }
                    if (quoted) {
                        scala.util.boundary.break()(using continue_N109148)
                    }
                    if ((ch == '(') || (ch == '[')) {
                        depth += 1
                    }
                    if ((ch == ')') || (ch == ']')) {
                        depth -= 1
                    }
                    if (depth < 0) {
                        throw new IllegalArgumentException("Unbalanced expression " + expression)
                    }
                    if ((depth == 0) && (operators.indexOf(ch) >= 0)) {
                        var previous : Int = i - 1

                        {
                            while ((previous >= 0) && Character.isWhitespace(expression.charAt(previous))) {
                                previous -= 1
                            }
                        }
                        if ((previous < 0) || ("+-*/(".indexOf(expression.charAt(previous)) >= 0)) {
                            scala.util.boundary.break()(using continue_N109148)
                        }
                        if ((((previous > 0) && ("eE".indexOf(expression.charAt(previous)) >= 0)) && Character.isDigit(expression.charAt(previous - 1))) && ((ch == '+') || (ch == '-'))) {
                            scala.util.boundary.break()(using continue_N109148)
                        }
                        last = i
                    }
                }
                i += 1
            }
        }
        if ((depth != 0) || quoted) {
            throw new IllegalArgumentException("Unbalanced expression " + expression)
        }
        return last
    }

    // Remove the helper prefix only at the beginning of a term, never within a literal.
    private def term(value : String) : String = {
        val term : String = value.trim()
        if (term.startsWith("this.gdUtil.")) {
            return term.substring("this.gdUtil.".length())
        }
        if (term.startsWith("gdUtil.")) {
            return term.substring("gdUtil.".length())
        }
        return term
    }

    private def path(value : String) : String = {
        val name : String = value.trim()
        if (name.startsWith("this.globals.")) {
            return name.substring("this.globals.".length())
        }
        if (name.startsWith("this.gameGlobals.")) {
            return name.substring("this.gameGlobals.".length())
        }
        if (name.startsWith("globals.")) {
            return name.substring("globals.".length())
        }
        if (name.startsWith("gameGlobals.")) {
            return name.substring("gameGlobals.".length())
        }
        if (name.startsWith("this.")) {
            return name.substring("this.".length())
        }
        return name
    }

    def stringValue(value : Object) : String = {
        if (value.isInstanceOf[Number]) {
            val number : Number = value.asInstanceOf[Number]
            if (number.doubleValue() == number.longValue()) {
                return _root_.java.lang.Long.toString(number.longValue())
            }
        }
        return String.valueOf(value)
    }

    def channel(hue : Double, saturation : Double, lightness : Double, offset : Int) : Int = {
        val k : Double = (offset + (hue / 30)) % 12
        val amplitude : Double = saturation * Math.min(lightness, 1 - lightness)
        val factor : Double = Math.max(-1, Math.min(1, Math.min(k - 3, 9 - k)))
        return Math.round(255 * (lightness - (amplitude * factor))).toInt
    }

    // The original extension accepts a leading decimal (including a signed exponent) like parseFloat.
    private def parseChoice(raw : String) : Double = {
        val value : String = raw.trim()
        var index : Int = (if (value.startsWith("+") || value.startsWith("-")) 1 else 0)
        val start : Int = index

        {
            while (((index < value.length()) && (value.charAt(index) >= '0')) && (value.charAt(index) <= '9')) {
                index += 1
            }
        }
        var digits : Int = index - start
        if ((index < value.length()) && (value.charAt(index) == '.')) {
            index += 1

            {
                while (((index < value.length()) && (value.charAt(index) >= '0')) && (value.charAt(index) <= '9')) {
                    index += 1
                    digits += 1
                }
            }
        }
        if (digits == 0) {
            return _root_.java.lang.Double.NaN
        }
        if ((index < value.length()) && ((value.charAt(index) == 'E') || (value.charAt(index) == 'e'))) {
            val exp : Int = { val value_N117788 = index; index += 1; value_N117788 }
            if ((index < value.length()) && ((value.charAt(index) == '-') || (value.charAt(index) == '+'))) {
                index += 1
            }
            val after : Int = index

            {
                while (((index < value.length()) && (value.charAt(index) >= '0')) && (value.charAt(index) <= '9')) {
                    index += 1
                }
            }
            if (index == after) {
                index = exp
            }
        }
        return _root_.java.lang.Double.parseDouble(value.substring(0, index))
    }

}



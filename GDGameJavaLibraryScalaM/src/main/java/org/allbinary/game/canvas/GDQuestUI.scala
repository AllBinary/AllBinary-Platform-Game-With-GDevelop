/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.LinkedHashMap
import _root_.javax.microedition.lcdui.Font
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer

/** Shared state of the objective, inventory and pause panels in a scene. */
final class GDQuestUI {
    import _root_.org.allbinary.game.canvas.GDQuestUI.{*}

    private val items : LinkedHashMap[String, Item] = new LinkedHashMap()

    var enabled : Boolean = scala.compiletime.uninitialized

    def panel(`type` : String, title : String, inventory : String, w : Int, h : Int) : Panel = {
        this.enabled = true
        return new Panel(this, `type`, title, inventory, w, h)
    }

    def reset() : Unit = {
        this.items.clear()
        this.enabled = false
    }

    private def quantity(data : GDInstruction, inventory : String, id : String, count : Int) : Unit = {
        if (!this.items.containsKey(id)) {
            this.items.put(id, new Item(id, false))
        }
        val total : Int = Math.max(0, count)
        this.items.get(id).count = total
        data.variables.set(data.scene, ((("Inventories." + inventory) + ".") + id) + ".Count", Integer.valueOf(total))
    }

    def process(data : GDInstruction, instruction : String) : Boolean = {
        if ("InventoryUI::DefineItem".equals(instruction)) {
            this.items.put(data.text(data.p(1)), new Item(data.text(data.p(2)), "Consumable".equals(data.text(data.p(5)))))
            return true
        }
        if ("Inventories::SetItemCount".equals(instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), data.n(2).toInt)
            return true
        }
        if ("InventoryUI::AddItems".equals(instruction) || "Inventories::RemoveItem".equals(instruction)) {
            val id : String = data.text(data.p(2))
            val current : Int = (if (this.items.containsKey(id)) this.items.get(id).count else 0)
            this.quantity(data, data.text(data.p(1)), id, current + ((if (instruction.endsWith("RemoveItem")) -1 else data.n(3).toInt)))
            return true
        }
        if ("Inventories::SetIsItemEquipped".equals(instruction)) {
            val item : Item = this.items.get(data.text(data.p(2)))
            if (item == null) {
                return false
            }
            item.equipped = "yes".equalsIgnoreCase(data.p(3))
            return true
        }
        data.collect(data.p(0), data.selection)
        var accepted : Boolean = false
        val operation : String = instruction.substring(instruction.lastIndexOf("::") + 2)

        {
            val iterator_N101936 = data.selection.iterator()
            while (iterator_N101936.hasNext()) {
                val layer : GDGameLayer = iterator_N101936.next().asInstanceOf[GDGameLayer]
                if (layer.questPanel ne Panel.EMPTY) {
                    accepted |= layer.questPanel.process(data, layer, operation)
                }
            }
        }
        return accepted
    }

}

object GDQuestUI {
    final class Task(param_title : String, param_target : Int, param_reward : Int) {

        var title : String = scala.compiletime.uninitialized

        var target : Int = scala.compiletime.uninitialized

        var reward : Int = scala.compiletime.uninitialized

        var progress : Int = scala.compiletime.uninitialized

        var claimed : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val title : String = param_title
            val target : Int = param_target
            val reward : Int = param_reward
            this.title = title
            this.target = Math.max(1, target)
            this.reward = reward
        }

    }

    final class Item(param_name : String, param_consumable : Boolean) {

        var name : String = scala.compiletime.uninitialized

        var consumable : Boolean = scala.compiletime.uninitialized

        var count : Int = scala.compiletime.uninitialized

        var equipped : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val name : String = param_name
            val consumable : Boolean = param_consumable
            this.name = name
            this.consumable = consumable
        }

    }

    final class Panel(param_ui : GDQuestUI, param_type : String, param_title : String, param_inventory : String, param_width : Int, param_height : Int) {
        import _root_.org.allbinary.game.canvas.GDQuestUI.Panel.{EMPTY as _, *}
        def EMPTY : Panel = _root_.org.allbinary.game.canvas.GDQuestUI.Panel.EMPTY

        private[GDQuestUI] var ui : GDQuestUI = scala.compiletime.uninitialized

        private[GDQuestUI] var `type` : String = scala.compiletime.uninitialized

        private[GDQuestUI] var title : String = scala.compiletime.uninitialized

        private[GDQuestUI] var inventory : String = scala.compiletime.uninitialized

        private[GDQuestUI] var width : Int = scala.compiletime.uninitialized

        private[GDQuestUI] var height : Int = scala.compiletime.uninitialized

        private[GDQuestUI] val tasks : LinkedHashMap[String, Task] = new LinkedHashMap()

        private[GDQuestUI] var opened : Boolean = scala.compiletime.uninitialized

        private[GDQuestUI] var interactive : Boolean = true

        private[GDQuestUI] var closed : Long = -1

        private[GDQuestUI] var used : Long = -1

        private[GDQuestUI] var claimed : Long = -1

        private[GDQuestUI] var sampled : Long = -1

        private[GDQuestUI] var banner : String = ""

        private[GDQuestUI] var until : Long = scala.compiletime.uninitialized

        private[GDQuestUI] var previousScale : Double = 1

        private[GDQuestUI] var markerX : Int = scala.compiletime.uninitialized

        private[GDQuestUI] var markerY : Int = scala.compiletime.uninitialized

        private[GDQuestUI] var pointing : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val ui : GDQuestUI = param_ui
            val `type` : String = param_type
            val title : String = param_title
            val inventory : String = param_inventory
            val width : Int = param_width
            val height : Int = param_height
            this.ui = ui
            this.`type` = `type`
            this.title = title
            this.inventory = inventory
            this.width = width
            this.height = height
        }

        private[GDQuestUI] def show(state : GDInstructionState, open : Boolean) : Unit = {
            if (this.opened == open) {
                return
            }
            if ("PauseDialog".equals(this.`type`)) {
                if (open) {
                    this.previousScale = state.timeScale
                }
                state.timeScale = (if (open) 0 else this.previousScale)
            }
            this.opened = open
            if (!open) {
                this.closed = state.frameIndex()
            }
        }

        private[GDQuestUI] def input(data : GDInstruction, layer : GDGameLayer) : Unit = {
            val state : GDInstructionState = data.state
            val frame : Long = state.frameIndex()
            if (frame == this.sampled) {
                return
            }
            this.sampled = frame
            if ((this.opened && state.justPressed("Escape")) && !"PauseDialog".equals(this.`type`)) {
                this.show(state, false)
            }
            if (!this.opened && !"InventoryBar".equals(this.`type`)) {
                return
            }
            if ("MissionsDialog".equals(this.`type`)) {
                var row : Int = 0

                {
                    val iterator_N94796 = this.tasks.values().iterator()
                    while (iterator_N94796.hasNext()) {
                        val task : Task = iterator_N94796.next().asInstanceOf[Task]
                        if ((!task.claimed && (task.progress >= task.target)) && (state.titleHit(layer, Array[Int](this.width, this.height, 12, 54 + (row * 44), this.width - 24, 40)) == 0)) {
                            this.claimed = frame
                            task.claimed = true
                            data.variables.set(layer.gdObject, "ClaimedAmount", Integer.valueOf(task.reward))
                        }
                        row += 1
                    }
                }
            } else if ("PauseDialog".equals(this.`type`)) {
                if (state.titleHit(layer, Array[Int](this.width, this.height, 0, 50, this.width, this.height - 50)) == 0) {
                    this.show(state, false)
                }
            } else if (this.interactive) {
                var slot : Int = 0

                {
                    val iterator_N93819 = this.ui.items.keySet().iterator()
                    scala.util.boundary { (break_N93819 : scala.util.boundary.Label[Unit]) ?=>
                        while (iterator_N93819.hasNext()) {
                            val key : String = iterator_N93819.next().asInstanceOf[String]
                            scala.util.boundary { (continue_N93819 : scala.util.boundary.Label[Unit]) ?=>
                                val item : Item = this.ui.items.get(key)
                                if (item.count < 1) {
                                    scala.util.boundary.break()(using continue_N93819)
                                }
                                val bar : Boolean = "InventoryBar".equals(this.`type`)
                                val x : Int = (if (bar) slot * 84 else 12)
                                val y : Int = (if (bar) 8 else 54 + (slot * 44))
                                val w : Int = (if (bar) 80 else this.width - 24)
                                if (item.consumable && (state.justPressed("Num" + (slot + 1)) || (state.titleHit(layer, Array[Int](this.width, this.height, x, y, w, (if (bar) 88 else 40))) == 0))) {
                                    this.ui.quantity(data, this.inventory, key, item.count - 1)
                                    this.used = frame
                                    scala.util.boundary.break()(using break_N93819)
                                }
                                slot += 1
                            }
                        }
                    }
                }
            }
        }

        private[GDQuestUI] def process(data : GDInstruction, layer : GDGameLayer, op : String) : Boolean = {
            val state : GDInstructionState = data.state
            this.input(data, layer)
            op match {
                case "IsOpen" => {
                    return this.opened
                }
                case "WasClosed" => {
                    return this.closed == state.frameIndex()
                }
                case "WasItemUsed" => {
                    return this.used == state.frameIndex()
                }
                case "WasRewardClaimed" => {
                    return this.claimed == state.frameIndex()
                }
                case "Toggle" => {
                    this.show(state, !this.opened)

                }
                case "Open" => {
                    this.show(state, true)

                }
                case "Close" => {
                    this.show(state, false)

                }
                case "SetInteractive" => {
                    this.interactive = "yes".equalsIgnoreCase(data.p(1))

                }
                case "StartMission" => {
                    this.banner = (data.text(data.p(1)) + "  -  ") + data.text(data.p(2))
                    this.until = System.currentTimeMillis() + 4000

                }
                case "CompleteMission" => {
                    this.banner = "Mission complete!"
                    this.until = System.currentTimeMillis() + 4000

                }
                case "AddMission" | "AddObjective" => {
                    val mission : Boolean = op.equals("AddMission")
                    this.tasks.put(data.text(data.p(1)), new Task(data.text(data.p(2)), data.n((if (mission) 4 else 3)).toInt, (if (mission) data.n(5).toInt else 0)))

                }
                case "AddObjectiveProgress" | "CompleteObjective" | "SetMissionProgress" | "AddMissionProgress" => {
                    val task : Task = this.tasks.get(data.text(data.p(1)))
                    if (task == null) {
                        return false
                    }
                    if (op.equals("CompleteObjective")) {
                        task.progress = task.target
                    } else if (op.equals("SetMissionProgress")) {
                        task.progress = data.n(2).toInt
                    } else {
                        task.progress += data.n(2).toInt
                    }

                }
                case "PointToObject" => {
                    val targets : ArrayList[GDGameLayer] = new ArrayList()
                    data.collect(data.p(2), targets)
                    this.pointing = !targets.isEmpty()
                    if (this.pointing) {
                        this.markerX = targets.get(0).gdObject.CenterX()
                        this.markerY = targets.get(0).gdObject.Y() - 16
                    }

                }
                case "ClearTarget" => {
                    this.pointing = false

                }
                case _ => {
                    return false
                }
            }
            return true
        }

        def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
            if (this.`type`.endsWith("Dialog") && !this.opened) {
                return
            }
            val oldFont : Font = graphics.getFont()
            val oldColor : Int = graphics.getColor()
            try {
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16))
                if (this.`type`.equals("ObjectiveMarker")) {
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY)
                    }
                    return
                }
                if (this.`type`.equals("MissionBanner")) {
                    if (System.currentTimeMillis() < this.until) {
                        GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b)
                        GDSettingsDialog.center(graphics, this.banner, x + (this.width / 2), y + 23)
                    }
                    return
                }
                GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840)
                GDSettingsDialog.center(graphics, this.title, x + (this.width / 2), y + 18)
                if (this.`type`.equals("PauseDialog")) {
                    GDSettingsDialog.center(graphics, "Resume", x + (this.width / 2), y + (this.height / 2))
                } else if (this.`type`.startsWith("Inventory")) {
                    var slot : Int = 0

                    {
                        val iterator_N98861 = this.ui.items.values().iterator()
                        while (iterator_N98861.hasNext()) {
                            val item : Item = iterator_N98861.next().asInstanceOf[Item]
                            scala.util.boundary { (continue_N98861 : scala.util.boundary.Label[Unit]) ?=>
                                if (item.count < 1) {
                                    scala.util.boundary.break()(using continue_N98861)
                                }
                                val bar : Boolean = this.`type`.equals("InventoryBar")
                                val left : Int = (if (bar) (x + (slot * 84)) + 2 else x + 12)
                                val top : Int = (if (bar) y + 10 else (y + 54) + (slot * 44))
                                val w : Int = (if (bar) 80 else this.width - 24)
                                GDSettingsDialog.box(graphics, left, top, w, (if (bar) 86 else 40), (if (item.equipped) 0x236e72 else 0x34516c))
                                GDSettingsDialog.center(graphics, item.name, left + (w / 2), top + ((if (bar) 26 else 20)))
                                if (bar) {
                                    GDSettingsDialog.center(graphics, "x" + item.count, left + (w / 2), top + 60)
                                }
                                slot += 1
                            }
                        }
                    }
                } else {
                    var row : Int = 0

                    {
                        val iterator_N98243 = this.tasks.values().iterator()
                        while (iterator_N98243.hasNext()) {
                            val task : Task = iterator_N98243.next().asInstanceOf[Task]
                            val progress : String = (String.valueOf(Math.min(task.progress, task.target)) + " / ") + task.target
                            val done : Boolean = task.progress >= task.target
                            val claim : Boolean = (!task.claimed && done) && (task.reward > 0)
                            GDSettingsDialog.text(graphics, (task.title + "   ") + ((if (claim) "Claim " + task.reward else progress)), x + 15, y + ((if (this.opened) 74 + (44 * row) else 45 + (25 * row))), (if (done) 0x8ce6aa else 0xe4edf4))
                            row += 1
                        }
                    }
                }
            } finally {
                graphics.setFont(oldFont)
                graphics.setColor(oldColor)
            }
        }

    }

    object Panel {
        val EMPTY : Panel = new Panel(new GDQuestUI(), "", "", "", 0, 0)

    }

}



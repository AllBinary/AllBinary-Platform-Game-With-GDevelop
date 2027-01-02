
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import javax.microedition.lcdui.Font
import org.allbinary.game.layer.GDGameLayer
import javax.microedition.lcdui.Graphics
import java.util.LinkedHashMap

open class GDQuestUI : java.lang.Object {
    constructor() : super()

    open class Task : java.lang.Object {
        @JvmField var title: String? = null

        @JvmField var target: Int = 0

        @JvmField var reward: Int = 0

        @JvmField var progress: Int = 0

        @JvmField var claimed: Boolean = false

        constructor(title: String?, target: Int, reward: Int) : super() {
            this.title = title
            this.target = Math.max(1, target)
            this.reward = reward
        }

    }

    open class Item : java.lang.Object {
        @JvmField var name: String? = null

        @JvmField var consumable: Boolean = false

        @JvmField var count: Int = 0

        @JvmField var equipped: Boolean = false

        constructor(name: String?, consumable: Boolean) : super() {
            this.name = name
            this.consumable = consumable
        }

    }

    open class Panel : java.lang.Object {
        companion object {
            @JvmField val EMPTY: GDQuestUI.Panel = GDQuestUI.Panel(GDQuestUI(), "", "", "", 0, 0)

        }

        private var ui: GDQuestUI? = null

        private var type: String? = null

        private var title: String? = null

        private var inventory: String? = null

        private var width: Int = 0

        private var height: Int = 0

        private val tasks: LinkedHashMap<String?, GDQuestUI.Task?> = LinkedHashMap<String?, GDQuestUI.Task?>()

        private var opened: Boolean = false

        private var interactive: Boolean = true

        private var closed: Long = -1L

        private var used: Long = -1L

        private var claimed: Long = -1L

        private var sampled: Long = -1L

        private var banner: String? = ""

        private var until: Long = 0L

        private var previousScale: Double = 1.0

        private var markerX: Int = 0

        private var markerY: Int = 0

        private var pointing: Boolean = false

        constructor(ui: GDQuestUI?, type: String?, title: String?, inventory: String?, width: Int, height: Int) : super() {
            this.ui = ui
            this.type = type
            this.title = title
            this.inventory = inventory
            this.width = width
            this.height = height
        }

        private fun show(state: GDInstructionState?, open: Boolean) {
            if (this.opened == open) {
                return
            }
            if ("PauseDialog".equals(this.type)) {
                if (open) {
                    this.previousScale = state!!.timeScale
                }
                state!!.timeScale = if (open) 0.0 else this.previousScale
            }
            this.opened = open
            if (!open) {
                this.closed = state!!.frameIndex()
            }
        }

        private fun input(data: GDInstruction?, layer: GDGameLayer?) {
            val state: GDInstructionState? = data!!.state
            val frame: Long = state!!.frameIndex()
            if (frame == this.sampled) {
                return
            }
            this.sampled = frame
            if (this.opened && state!!.justPressed("Escape") && !"PauseDialog".equals(this.type)) {
                this.show(state, false)
            }
            if (!this.opened && !"InventoryBar".equals(this.type)) {
                return
            }
            if ("MissionsDialog".equals(this.type)) {
                var row: Int = 0
                for (task in this.tasks.values) {
                    if (!task!!.claimed && task!!.progress >= task!!.target && state!!.titleHit(layer, intArrayOf(this.width, this.height, 12, 54 + row * 44, this.width - 24, 40)) == 0) {
                        this.claimed = frame
                        task!!.claimed = true
                        data!!.variables!!.set(layer!!.gdObject, "ClaimedAmount", task!!.reward)
                    }
                    row++
                }
            } else if ("PauseDialog".equals(this.type)) {
                if (state!!.titleHit(layer, intArrayOf(this.width, this.height, 0, 50, this.width, this.height - 50)) == 0) {
                    this.show(state, false)
                }
            } else if (this.interactive) {
                var slot: Int = 0
                for (key in this.ui!!.items.keys) {
                    val item: GDQuestUI.Item? = this.ui!!.items.get(key)
                    if (item!!.count < 1) {
                        continue
                    }
                    val bar: Boolean = "InventoryBar".equals(this.type)
                    val x: Int = if (bar) slot * 84 else 12
                    val y: Int = if (bar) 8 else 54 + slot * 44
                    val w: Int = if (bar) 80 else this.width - 24
                    if (item!!.consumable && (state!!.justPressed("Num" + (slot + 1)) || state!!.titleHit(layer, intArrayOf(this.width, this.height, x, y, w, if (bar) 88 else 40)) == 0)) {
                        this.ui!!.quantity(data, this.inventory, key, item!!.count - 1)
                        this.used = frame
                        break
                    }
                    slot++
                }
            }
        }

        internal fun process(data: GDInstruction?, layer: GDGameLayer?, op: String?): Boolean {
            val state: GDInstructionState? = data!!.state
            this.input(data, layer)
            when (op!!) {
                "IsOpen" -> {
                    return this.opened
                }
                "WasClosed" -> {
                    return this.closed == state!!.frameIndex()
                }
                "WasItemUsed" -> {
                    return this.used == state!!.frameIndex()
                }
                "WasRewardClaimed" -> {
                    return this.claimed == state!!.frameIndex()
                }
                "Toggle" -> {
                    this.show(state, !this.opened)
                }
                "Open" -> {
                    this.show(state, true)
                }
                "Close" -> {
                    this.show(state, false)
                }
                "SetInteractive" -> {
                    this.interactive = "yes".equals(data!!.p(1), ignoreCase = true)
                }
                "StartMission" -> {
                    this.banner = data!!.text(data!!.p(1)) + "  -  " + data!!.text(data!!.p(2))
                    this.until = System.currentTimeMillis() + 4000L
                }
                "CompleteMission" -> {
                    this.banner = "Mission complete!"
                    this.until = System.currentTimeMillis() + 4000L
                }
                "AddMission", "AddObjective" -> {
                    val mission: Boolean = op!!.equals("AddMission")
                    this.tasks.put(data!!.text(data!!.p(1)), GDQuestUI.Task(data!!.text(data!!.p(2)), data!!.n(if (mission) 4 else 3).toInt(), if (mission) data!!.n(5).toInt() else 0))
                }
                "AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress" -> {
                    val task: GDQuestUI.Task? = this.tasks.get(data!!.text(data!!.p(1)))
                    if (task == null) {
                        return false
                    }
                    if (op!!.equals("CompleteObjective")) {
                        task!!.progress = task!!.target
                    } else if (op!!.equals("SetMissionProgress")) {
                        task!!.progress = data!!.n(2).toInt()
                    } else {
                        task!!.progress += data!!.n(2).toInt()
                    }
                }
                "PointToObject" -> {
                    val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
                    data!!.collect(data!!.p(2), targets)
                    this.pointing = !targets.isEmpty()
                    if (this.pointing) {
                        this.markerX = targets.get(0)!!.gdObject.CenterX()
                        this.markerY = targets.get(0)!!.gdObject.Y() - 16
                    }
                }
                "ClearTarget" -> {
                    this.pointing = false
                }
                else -> {
                    return false
                }
            }
            return true
        }

        open fun paint(graphics: Graphics?, x: Int, y: Int) {
            if (this.type!!.endsWith("Dialog") && !this.opened) {
                return
            }
            val oldFont: Font? = graphics!!.getFont()
            val oldColor: Int = graphics!!.getColor()
            try {
                graphics!!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16)!!)
                if (this.type!!.equals("ObjectiveMarker")) {
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, "V", this.markerX, this.markerY)
                    }
                    return
                }
                if (this.type!!.equals("MissionBanner")) {
                    if (System.currentTimeMillis() < this.until) {
                        GDSettingsDialog.box(graphics, x, y, this.width, 46, 2506331)
                        GDSettingsDialog.center(graphics, this.banner, x + this.width / 2, y + 23)
                    }
                    return
                }
                GDSettingsDialog.box(graphics, x, y, this.width, this.height, 1452096)
                GDSettingsDialog.center(graphics, this.title, x + this.width / 2, y + 18)
                if (this.type!!.equals("PauseDialog")) {
                    GDSettingsDialog.center(graphics, "Resume", x + this.width / 2, y + this.height / 2)
                } else if (this.type!!.startsWith("Inventory")) {
                    var slot: Int = 0
                    for (item in this.ui!!.items.values) {
                        if (item!!.count < 1) {
                            continue
                        }
                        val bar: Boolean = this.type!!.equals("InventoryBar")
                        val left: Int = if (bar) x + slot * 84 + 2 else x + 12
                        val top: Int = if (bar) y + 10 else y + 54 + slot * 44
                        val w: Int = if (bar) 80 else this.width - 24
                        GDSettingsDialog.box(graphics, left, top, w, if (bar) 86 else 40, if (item!!.equipped) 2322034 else 3428716)
                        GDSettingsDialog.center(graphics, item!!.name, left + w / 2, top + (if (bar) 26 else 20))
                        if (bar) {
                            GDSettingsDialog.center(graphics, "x" + item!!.count, left + w / 2, top + 60)
                        }
                        slot++
                    }
                } else {
                    var row: Int = 0
                    for (task in this.tasks.values) {
                        val progress: String = "" + Math.min(task!!.progress, task!!.target) + " / " + task!!.target
                        val done: Boolean = task!!.progress >= task!!.target
                        val claim: Boolean = !task!!.claimed && done && task!!.reward > 0
                        GDSettingsDialog.text(graphics, task!!.title + "   " + (if (claim) "Claim " + task!!.reward else progress), x + 15, y + (if (this.opened) 74 + 44 * row else 45 + 25 * row), if (done) 9234090 else 15003124)
                        row++
                    }
                }
            } finally {
                graphics!!.setFont(oldFont!!)
                graphics!!.setColor(oldColor)
            }
        }

    }

    private val items: LinkedHashMap<String?, GDQuestUI.Item?> = LinkedHashMap<String?, GDQuestUI.Item?>()

    @JvmField var enabled: Boolean = false

    open fun panel(type: String?, title: String?, inventory: String?, w: Int, h: Int): GDQuestUI.Panel? {
        this.enabled = true
        return GDQuestUI.Panel(this, type, title, inventory, w, h)
    }

    open fun reset() {
        this.items.clear()
        this.enabled = false
    }

    private fun quantity(data: GDInstruction?, inventory: String?, id: String?, count: Int) {
        if (!this.items.containsKey(id)) {
            this.items.put(id, GDQuestUI.Item(id, false))
        }
        val total: Int = Math.max(0, count)
        this.items.get(id)!!.count = total
        data!!.variables!!.set(data!!.scene, "Inventories." + inventory + "." + id + ".Count", total)
    }

    open fun process(data: GDInstruction?, instruction: String?): Boolean {
        if ("InventoryUI::DefineItem".equals(instruction)) {
            this.items.put(data!!.text(data!!.p(1)), GDQuestUI.Item(data!!.text(data!!.p(2)), "Consumable".equals(data!!.text(data!!.p(5)))))
            return true
        }
        if ("Inventories::SetItemCount".equals(instruction)) {
            this.quantity(data, data!!.text(data!!.p(3)), data!!.text(data!!.p(4)), data!!.n(2).toInt())
            return true
        }
        if ("InventoryUI::AddItems".equals(instruction) || "Inventories::RemoveItem".equals(instruction)) {
            val id: String? = data!!.text(data!!.p(2))
            val current: Int = if (this.items.containsKey(id)) this.items.get(id)!!.count else 0
            this.quantity(data, data!!.text(data!!.p(1)), id, current + (if (instruction!!.endsWith("RemoveItem")) -1 else data!!.n(3).toInt()))
            return true
        }
        if ("Inventories::SetIsItemEquipped".equals(instruction)) {
            val item: GDQuestUI.Item? = this.items.get(data!!.text(data!!.p(2)))
            if (item == null) {
                return false
            }
            item!!.equipped = "yes".equals(data!!.p(3), ignoreCase = true)
            return true
        }
        data!!.collect(data!!.p(0), data!!.selection)
        var accepted: Boolean = false
        val operation: String = instruction!!.substring((instruction!! as java.lang.String).lastIndexOf("::") + 2)
        for (layer in data!!.selection) {
            if (layer!!.questPanel !== GDQuestUI.Panel.EMPTY) {
                accepted = accepted or layer!!.questPanel.process(data, layer, operation)
            }
        }
        return accepted
    }

}



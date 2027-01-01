/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

/** Shared state of the objective, inventory and pause panels in a scene. */
@groovy.transform.CompileStatic
public final class GDQuestUI {
    private static final class Task {
        @groovy.transform.PackageScope final String title;

        @groovy.transform.PackageScope final int target;

        @groovy.transform.PackageScope final int reward;

        @groovy.transform.PackageScope int progress;

        @groovy.transform.PackageScope boolean claimed;

        Task(final String title, final int target, final int reward) {
            this.@title = title;
            this.@target = Math.max(1, target);
            this.@reward = reward;
        }

    }

    private static final class Item {
        @groovy.transform.PackageScope final String name;

        @groovy.transform.PackageScope final boolean consumable;

        @groovy.transform.PackageScope int count;

        @groovy.transform.PackageScope boolean equipped;

        Item(final String name, final boolean consumable) {
            this.@name = name;
            this.@consumable = consumable;
        }

    }

    public static final class Panel {
        public static final Panel EMPTY = new Panel(new GDQuestUI(), '', '', '', 0, 0);

        private final GDQuestUI ui;

        private final String type;

        private final String title;

        private final String inventory;

        private final int width;

        private final int height;

        private final LinkedHashMap<String, Task> tasks = new LinkedHashMap<>();

        private boolean opened;

        private boolean interactive = true;

        private long closed = -1;

        private long used = -1;

        private long claimed = -1;

        private long sampled = -1;

        private String banner = '';

        private long until;

        private double previousScale = 1;

        private int markerX;

        private int markerY;

        private boolean pointing;

        Panel(final GDQuestUI ui, final String type, final String title, final String inventory, final int width, final int height) {
            this.@ui = ui;
            this.@type = type;
            this.@title = title;
            this.@inventory = inventory;
            this.@width = width;
            this.@height = height;
        }

        private void show(final GDInstructionState state, final boolean open) {
            if (this.opened == open) {
                return;
            }
            if ('PauseDialog'.equals(this.type)) {
                if (open) {
                    this.@previousScale = state.@timeScale;
                }
                state.@timeScale = open ? 0 : this.previousScale;
            }
            this.@opened = open;
            if (!open) {
                this.@closed = state.frameIndex();
            }
        }

        private void input(final GDInstruction data, final GDGameLayer layer) throws Exception {
            final GDInstructionState state = data.@state;
            final long frame = state.frameIndex();
            if (frame == this.sampled) {
                return;
            }
            this.@sampled = frame;
            if (this.opened && state.justPressed('Escape') && !'PauseDialog'.equals(this.type)) {
                this.show(state, false);
            }
            if (!this.opened && !'InventoryBar'.equals(this.type)) {
                return;
            }
            if ('MissionsDialog'.equals(this.type)) {
                int row = 0;
                for (final Task task : this.tasks.values()) {
                    if (!task.@claimed && task.@progress >= task.@target && state.titleHit(layer, new int[] {this.width, this.height, 12, 54 + row * 44, this.width - 24, 40}) == 0) {
                        this.@claimed = frame;
                        task.@claimed = true;
                        data.@variables.set(layer.@gdObject, 'ClaimedAmount', task.@reward);
                    }
                    row++;
                }
            } else if ('PauseDialog'.equals(this.type)) {
                if (state.titleHit(layer, new int[] {this.width, this.height, 0, 50, this.width, this.height - 50}) == 0) {
                    this.show(state, false);
                }
            } else if (this.interactive) {
                int slot = 0;
                for (final String key : this.ui.@items.keySet()) {
                    final Item item = this.ui.@items.get(key);
                    if (item.@count < 1) {
                        continue;
                    }
                    final boolean bar = 'InventoryBar'.equals(this.type);
                    final int x = bar ? slot * 84 : 12;
                    final int y = bar ? 8 : 54 + slot * 44;
                    final int w = bar ? 80 : this.width - 24;
                    if (item.@consumable && (state.justPressed('Num' + (slot + 1)) || state.titleHit(layer, new int[] {this.width, this.height, x, y, w, bar ? 88 : 40}) == 0)) {
                        this.ui.quantity(data, this.inventory, key, item.@count - 1);
                        this.@used = frame;
                        break;
                    }
                    slot++;
                }
            }
        }

        private boolean process(final GDInstruction data, final GDGameLayer layer, final String op) throws Exception {
            final GDInstructionState state = data.@state;
            this.input(data, layer);
            switch (op) {
                case 'IsOpen':
                    return this.opened;
                case 'WasClosed':
                    return this.closed == state.frameIndex();
                case 'WasItemUsed':
                    return this.used == state.frameIndex();
                case 'WasRewardClaimed':
                    return this.claimed == state.frameIndex();
                case 'Toggle':
                    this.show(state, !this.opened);
                    break;
                case 'Open':
                    this.show(state, true);
                    break;
                case 'Close':
                    this.show(state, false);
                    break;
                case 'SetInteractive':
                    this.@interactive = 'yes'.equalsIgnoreCase(data.p(1));
                    break;
                case 'StartMission':
                    this.@banner = data.text(data.p(1)) + '  -  ' + data.text(data.p(2));
                    this.@until = System.currentTimeMillis() + 4000;
                    break;
                case 'CompleteMission':
                    this.@banner = 'Mission complete!';
                    this.@until = System.currentTimeMillis() + 4000;
                    break;
                case 'AddMission':
                case 'AddObjective':
                    final boolean mission = op.equals('AddMission');
                    this.tasks.put(data.text(data.p(1)), new Task(data.text(data.p(2)), ((int) data.n(mission ? 4 : 3)), mission ? ((int) data.n(5)) : 0));
                    break;
                case 'AddObjectiveProgress':
                case 'CompleteObjective':
                case 'SetMissionProgress':
                case 'AddMissionProgress':
                    final Task task = this.tasks.get(data.text(data.p(1)));
                    if (task == null) {
                        return false;
                    }
                    if (op.equals('CompleteObjective')) {
                        task.@progress = task.@target;
                    } else if (op.equals('SetMissionProgress')) {
                        task.@progress = ((int) data.n(2));
                    } else {
                        task.@progress += ((int) data.n(2));
                    }
                    break;
                case 'PointToObject':
                    final ArrayList<GDGameLayer> targets = new ArrayList<>();
                    data.collect(data.p(2), targets);
                    this.@pointing = !targets.isEmpty();
                    if (this.pointing) {
                        this.@markerX = targets.get(0).@gdObject.CenterX();
                        this.@markerY = targets.get(0).@gdObject.Y() - 16;
                    }
                    break;
                case 'ClearTarget':
                    this.@pointing = false;
                    break;
                default:
                    return false;
            }
            return true;
        }

        public void paint(final Graphics graphics, final int x, final int y) {
            if (this.type.endsWith('Dialog') && !this.opened) {
                return;
            }
            final Font oldFont = graphics.getFont();
            final int oldColor = graphics.getColor();
            try {
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16));
                if (this.type.equals('ObjectiveMarker')) {
                    if (this.pointing) {
                        GDSettingsDialog.center(graphics, 'V', this.markerX, this.markerY);
                    }
                    return;
                }
                if (this.type.equals('MissionBanner')) {
                    if (System.currentTimeMillis() < this.until) {
                        GDSettingsDialog.box(graphics, x, y, this.width, 46, 0x263e5b);
                        GDSettingsDialog.center(graphics, this.banner, x + Math.divideExact(this.width, 2), y + 23);
                    }
                    return;
                }
                GDSettingsDialog.box(graphics, x, y, this.width, this.height, 0x162840);
                GDSettingsDialog.center(graphics, this.title, x + Math.divideExact(this.width, 2), y + 18);
                if (this.type.equals('PauseDialog')) {
                    GDSettingsDialog.center(graphics, 'Resume', x + Math.divideExact(this.width, 2), y + Math.divideExact(this.height, 2));
                } else if (this.type.startsWith('Inventory')) {
                    int slot = 0;
                    for (final Item item : this.ui.@items.values()) {
                        if (item.@count < 1) {
                            continue;
                        }
                        final boolean bar = this.type.equals('InventoryBar');
                        final int left = bar ? x + slot * 84 + 2 : x + 12;
                        final int top = bar ? y + 10 : y + 54 + slot * 44;
                        final int w = bar ? 80 : this.width - 24;
                        GDSettingsDialog.box(graphics, left, top, w, bar ? 86 : 40, item.@equipped ? 0x236e72 : 0x34516c);
                        GDSettingsDialog.center(graphics, item.@name, left + Math.divideExact(w, 2), top + (bar ? 26 : 20));
                        if (bar) {
                            GDSettingsDialog.center(graphics, 'x' + item.@count, left + Math.divideExact(w, 2), top + 60);
                        }
                        slot++;
                    }
                } else {
                    int row = 0;
                    for (final Task task : this.tasks.values()) {
                        final String progress = Math.min(task.@progress, task.@target) + ' / ' + task.@target;
                        final boolean done = task.@progress >= task.@target;
                        final boolean claim = !task.@claimed && done && task.@reward > 0;
                        GDSettingsDialog.text(graphics, task.@title + '   ' + (claim ? 'Claim ' + task.@reward : progress), x + 15, y + (this.opened ? 74 + 44 * row : 45 + 25 * row), done ? 0x8ce6aa : 0xe4edf4);
                        row++;
                    }
                }
            } finally {
                graphics.setFont(oldFont);
                graphics.setColor(oldColor);
            }
        }

    }

    private final LinkedHashMap<String, Item> items = new LinkedHashMap<>();

    @groovy.transform.PackageScope boolean enabled;

    public Panel panel(final String type, final String title, final String inventory, final int w, final int h) {
        this.@enabled = true;
        return new Panel(this, type, title, inventory, w, h);
    }

    @groovy.transform.PackageScope void reset() {
        this.items.clear();
        this.@enabled = false;
    }

    private void quantity(final GDInstruction data, final String inventory, final String id, final int count) throws Exception {
        if (!this.items.containsKey(id)) {
            this.items.put(id, new Item(id, false));
        }
        final int total = Math.max(0, count);
        this.items.get(id).@count = total;
        data.@variables.set(data.@scene, 'Inventories.' + inventory + '.' + id + '.Count', total);
    }

    @groovy.transform.PackageScope boolean process(final GDInstruction data, final String instruction) throws Exception {
        if ('InventoryUI::DefineItem'.equals(instruction)) {
            this.items.put(data.text(data.p(1)), new Item(data.text(data.p(2)), 'Consumable'.equals(data.text(data.p(5)))));
            return true;
        }
        if ('Inventories::SetItemCount'.equals(instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), ((int) data.n(2)));
            return true;
        }
        if ('InventoryUI::AddItems'.equals(instruction) || 'Inventories::RemoveItem'.equals(instruction)) {
            final String id = data.text(data.p(2));
            final int current = this.items.containsKey(id) ? this.items.get(id).@count : 0;
            this.quantity(data, data.text(data.p(1)), id, current + (instruction.endsWith('RemoveItem') ? -1 : ((int) data.n(3))));
            return true;
        }
        if ('Inventories::SetIsItemEquipped'.equals(instruction)) {
            final Item item = this.items.get(data.text(data.p(2)));
            if (item == null) {
                return false;
            }
            item.@equipped = 'yes'.equalsIgnoreCase(data.p(3));
            return true;
        }
        data.collect(data.p(0), data.@selection);
        boolean accepted = false;
        final String operation = instruction.substring(instruction.lastIndexOf('::') + 2);
        for (final GDGameLayer layer : data.@selection) {
            if (layer.@questPanel !== Panel.EMPTY) {
                accepted |= layer.@questPanel.process(data, layer, operation);
            }
        }
        return accepted;
    }

}



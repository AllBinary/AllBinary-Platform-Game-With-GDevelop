package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** External placements and per-instance variables on sprite controls. */
final class GDScenePlacements<Piece extends GDSceneBody,Button> {
    interface Factory {
        void place() throws Exception;
    }

    private final GDSceneEventState<Piece> scene;
    private final HashMap<String,ArrayList<Piece>> layouts=new HashMap<>();
    private final HashMap<String,ArrayList<Factory>> factories=new HashMap<>();
    private final HashMap<Button,Piece> buttons=new HashMap<>();
    private final HashSet<String> globals=new HashSet<>();

    private final ArrayList<Button> controls;
    private final Iterable<String> groups;
    private final Consumer<Button> proxy;
    private final BiConsumer<Button,Boolean> setVisible;

    GDScenePlacements(final GDSceneEventState<Piece> scene,final ArrayList<Button> controls,
            final Iterable<String> groups,final Consumer<Button> proxy,final BiConsumer<Button,Boolean> setVisible) {
        this.scene=scene;
        this.controls=controls;
        this.groups=groups;
        this.proxy=proxy;
        this.setVisible=setVisible;
    }
    void declare(final String name) { this.globals.add(name); }

    void transfer(final GDSceneEventState<Piece> next) {
        for (final String key : this.globals) {
            if (this.scene.numbers.containsKey(key)) { next.numbers.put(key,this.scene.numbers.get(key)); }
            if (this.scene.strings.containsKey(key)) { next.strings.put(key,this.scene.strings.get(key)); }
        }
    }

    void reserve(final String name) {
        final Piece p=this.scene.pieces.remove(this.scene.pieces.size()-1);
        this.layouts.computeIfAbsent(name,k -> new ArrayList<>()).add(p);
    }

    void define(final String layout, final Factory factory) throws Exception {
        // Register the prototype before asset loading. Later insertions require
        // fresh instances so moved, hidden and deleted actors do not carry over.
        factory.place();
        this.reserve(layout);
        this.factories.computeIfAbsent(layout,k -> new ArrayList<>()).add(factory);
    }

    void insertAt(final String layout, final Piece anchor) {
        this.insert(layout,anchor.x,anchor.y);
        this.scene.selection.put(anchor.name,anchor);
    }

    void releaseDeleted(final String name) {
        if (this.scene.selection.containsKey(name) && !this.scene.pieces.contains(this.scene.selection.get(name))) {
            this.scene.selection.remove(name);
        }
    }

    void insert(final String layout,final double x,final double y) {
        if (!this.layouts.containsKey(layout)) { throw new IllegalArgumentException("Missing external layout "+layout); }
        final ArrayList<Piece> list=this.layouts.get(layout);
        if (list.isEmpty() && this.factories.containsKey(layout)) {
            for (final Factory factory : this.factories.get(layout)) {
                try { factory.place(); }
                catch (final Exception error) { throw new IllegalStateException("Placing "+layout,error); }
                this.reserve(layout);
            }
        }
        if (list.isEmpty()) { throw new IllegalArgumentException("Already inserted "+layout); }
        for (final Piece p : list) {
            p.x+=x;
            p.y+=y;
            this.scene.add(p);
        }
        list.clear();
    }

    void bind(final Button button) {
        this.proxy.accept(button);
        this.buttons.put(button,this.scene.last());
    }
    private int clickedIndex=-1;
    void choose(final Button button) {
        if (this.buttons.containsKey(button)) { this.clickedIndex=this.controls.indexOf(button); }
    }
    void begin() {
        if (this.clickedIndex<0) { return; }
        final Button button=this.controls.get(this.clickedIndex);
        this.clickedIndex=-1;
        final Piece target=this.buttons.get(button);
        this.scene.selection.put(target.name,target);
        for (final String group : this.groups) {
            if (this.scene.belongs(target.name,group)) { this.scene.selection.put(group,target); }
        }
    }
    void release() {
        if (!this.buttons.isEmpty()) { this.scene.selection.values().removeIf(this.buttons::containsValue); }
    }
    boolean visible(final String name, final boolean show) {
        boolean found=false;
        for (final Button button : this.buttons.keySet()) {
            if (!this.scene.belongs(this.buttons.get(button).name,name)) { continue; }
            if (!this.scene.selection.containsKey(name) || this.scene.selection.get(name)==this.buttons.get(button)) {
                this.setVisible.accept(button,show);
                found=true;
            }
        }
        return found;
    }
    void removeAbsent() {
        if (!this.buttons.isEmpty()) {
            this.controls.removeIf(b -> this.buttons.containsKey(b) && !this.scene.pieces.contains(this.buttons.get(b)));
        }
    }
}

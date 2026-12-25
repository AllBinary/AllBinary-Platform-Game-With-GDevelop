package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Object-variable arrays of structures share the same dotted member paths as scalar variables. */
final class GDSceneRecords {
    private final GDJoglScene scene;
    private final HashMap<Piece,HashMap<String,Integer>> lengths=new HashMap<>();

    GDSceneRecords(final GDJoglScene scene) { this.scene=scene; }
    int size(final Piece piece,final String key) {
        if (!this.lengths.containsKey(piece)) { return 0; }
        return this.lengths.get(piece).getOrDefault(key,0);
    }
    private static <T> void copy(final HashMap<String,T> source,final String prefix,final HashMap<String,T> target,final String destination) {
        for (final String key : source.keySet()) {
            if (key.startsWith(prefix)) { target.put(destination+key.substring(prefix.length()),source.get(key)); }
        }
    }
    void push(final Piece piece,final String key,final String local) {
        final int index=this.size(piece,key);
        final String prefix=key+"["+index+"].";
        GDSceneRecords.copy(this.scene.numbers,local+".",piece.variables,prefix);
        GDSceneRecords.copy(this.scene.strings,local+".",piece.strings,prefix);
        this.lengths.computeIfAbsent(piece,p -> new HashMap<>()).put(key,index+1);
    }
    private static <T> void shift(final HashMap<String,T> fields,final String key,final int index) {
        final String prefix=key+"[";
        final HashMap<String,T> moved=new HashMap<>();
        for (final String field : new ArrayList<>(fields.keySet())) {
            if (!field.startsWith(prefix)) { continue; }
            final int end=field.indexOf(']',prefix.length());
            final int row=Integer.parseInt(field.substring(prefix.length(),end));
            if (row>index) { moved.put(prefix+(row-1)+field.substring(end),fields.get(field)); }
            if (row>=index) { fields.remove(field); }
        }
        fields.putAll(moved);
    }
    void remove(final Piece piece,final String key,final int index) {
        final int count=this.size(piece,key);
        if (index<0 || index>=count) { return; }
        GDSceneRecords.shift(piece.variables,key,index);
        GDSceneRecords.shift(piece.strings,key,index);
        this.lengths.get(piece).put(key,count-1);
    }
    String json(final Piece piece,final String key) {
        final JSONArray rows=new JSONArray();
        try {
            for (int i=0;i<this.size(piece,key);i++) {
                final JSONObject row=new JSONObject();
                final String prefix=key+"["+i+"].";
                for (final String field : piece.variables.keySet()) {
                    if (field.startsWith(prefix)) { row.put(field.substring(prefix.length()),piece.variables.get(field).doubleValue()); }
                }
                for (final String field : piece.strings.keySet()) {
                    if (field.startsWith(prefix)) { row.put(field.substring(prefix.length()),piece.strings.get(field)); }
                }
                rows.put(row);
            }
            return rows.toString();
        } catch (final Exception failure) { throw new IllegalStateException("Cannot serialize "+key,failure); }
    }
}

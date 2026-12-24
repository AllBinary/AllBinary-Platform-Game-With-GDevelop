package org.allbinary.gdevelop.loader;

import org.json.JSONArray;
import org.json.JSONObject;

/** Resolve a modern slider variant into the legacy child descriptors consumed by the XSLs. */
final class GDSliderVariants {
    private static JSONObject named(final JSONArray values, final String name) throws Exception {
        if (values != null) {
            for (int index = 0; index < values.length(); index++) {
                final JSONObject value = values.getJSONObject(index);
                if (name.equals(value.optString("name"))) { return value; }
            }
        }
        return new JSONObject();
    }

    private void resolve(final JSONObject scope, final JSONObject definition) throws Exception {
        final JSONArray objects = scope.optJSONArray("objects");
        if (objects == null) { return; }
        for (int index = 0; index < objects.length(); index++) {
            final JSONObject slider = objects.getJSONObject(index);
            if (!"PanelSpriteSlider::PanelSpriteSlider".equals(slider.optString("type")) || slider.has("childrenContent")) { continue; }
            final JSONObject variant = GDSliderVariants.named(definition.optJSONArray("variants"),slider.optString("variant"));
            final JSONArray parts = variant.has("objects") ? variant.getJSONArray("objects") : definition.optJSONArray("objects");
            if (parts == null) { continue; }
            final JSONObject content = new JSONObject();
            for (int position = 0; position < parts.length(); position++) {
                final JSONObject part = parts.getJSONObject(position);
                final JSONObject data = new JSONObject((part.has("content") ? part.getJSONObject("content") : part).toString());
                if ("Label".equals(part.optString("name")) && data.opt("color") instanceof String) {
                    final String[] rgb = data.getString("color").split(";");
                    final JSONObject color = new JSONObject();
                    color.put("r",Integer.parseInt(rgb[0]));
                    color.put("g",Integer.parseInt(rgb[1]));
                    color.put("b",Integer.parseInt(rgb[2]));
                    data.put("color",color);
                }
                content.put(part.getString("name"),data);
            }
            slider.put("childrenContent",content);
        }
    }

    private void resolveUnits(final JSONObject scope, final JSONObject definition) throws Exception {
        final JSONArray objects = scope.optJSONArray("objects");
        if (objects == null) { return; }
        for (int index = 0; index < objects.length(); index++) {
            final JSONObject bar = objects.getJSONObject(index);
            if (!"TiledUnitsBar::TiledUnitsBar".equals(bar.optString("type"))) { continue; }
            final JSONObject variant = GDSliderVariants.named(definition.optJSONArray("variants"), bar.optString("variant"));
            final JSONObject fill = GDSliderVariants.named(variant.optJSONArray("objects"), "FillBar");
            final JSONObject placement = GDSliderVariants.named(variant.optJSONArray("instances"), "FillBar");
            if (fill.optString("texture").isEmpty() || !placement.has("width")) { continue; }
            final JSONObject content = bar.optJSONObject("content");
            final int width = content != null && content.has("UnitWidth") ? content.getInt("UnitWidth") : fill.getInt("width");
            if (width <= 0) { continue; }
            bar.put("type","TiledSpriteObject::TiledSprite");
            bar.put("texture",fill.getString("texture"));
            bar.put("width",placement.getInt("width"));
            bar.put("height",placement.getInt("height"));
            bar.put("gdUnitWidth",width);
        }
    }

    void prepare(final JSONObject game) throws Exception {
        final JSONObject units = GDSliderVariants.named(game.optJSONArray("eventsFunctionsExtensions"),"TiledUnitsBar");
        if (units.has("eventsBasedObjects")) {
            final JSONObject definition = GDSliderVariants.named(units.getJSONArray("eventsBasedObjects"),"TiledUnitsBar");
            this.resolveUnits(game,definition);
            final JSONArray scenes = game.getJSONArray("layouts");
            for (int index = 0; index < scenes.length(); index++) {
                this.resolveUnits(scenes.getJSONObject(index),definition);
            }
        }
        final JSONObject extension = GDSliderVariants.named(game.optJSONArray("eventsFunctionsExtensions"),"PanelSpriteSlider");
        final JSONObject object = GDSliderVariants.named(extension.optJSONArray("eventsBasedObjects"),"PanelSpriteSlider");
        if (!object.has("objects")) { return; }
        this.resolve(game,object);
        final JSONArray layouts = game.getJSONArray("layouts");
        for (int i = 0; i < layouts.length(); i++) { this.resolve(layouts.getJSONObject(i),object); }
    }
}

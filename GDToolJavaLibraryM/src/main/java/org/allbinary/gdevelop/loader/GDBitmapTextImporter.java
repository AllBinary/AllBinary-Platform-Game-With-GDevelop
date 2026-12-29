package org.allbinary.gdevelop.loader;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;

/** Translate local single-page AngelCode fonts into the renderer's glyph table. */
final class GDBitmapTextImporter {
    private static final Pattern GLYPH = Pattern.compile("(?m)(?:^\\s*|<)char\\s+([^>\\r\\n]+)");
    private static final Pattern ATTRIBUTE = Pattern.compile("(\\w+)\\s*=\\s*\"?(-?\\d+)");
    private static final String[] FIELDS = {"id","x","y","width","height","xoffset","yoffset","xadvance"};

    private static int number(final String record, final String key) {
        final Matcher match = GDBitmapTextImporter.ATTRIBUTE.matcher(record);
        while (match.find()) {
            if (key.equals(match.group(1))) { return Integer.parseInt(match.group(2)); }
        }
        throw new IllegalArgumentException("Missing bitmap font attribute " + key);
    }

    private static String metrics(final Path font) throws Exception {
        final String data = new String(Files.readAllBytes(font), StandardCharsets.UTF_8);
        final Matcher glyphs = GDBitmapTextImporter.GLYPH.matcher(data);
        final StringBuilder table = new StringBuilder();
        table.append(GDBitmapTextImporter.number(data, "lineHeight"));
        while (glyphs.find()) {
            final String record = glyphs.group(1);
            for (final String field : GDBitmapTextImporter.FIELDS) {
                table.append(',').append(GDBitmapTextImporter.number(record, field));
            }
        }
        if (table.indexOf(",") < 0) { throw new IllegalArgumentException("Empty bitmap font " + font); }
        return table.toString();
    }

    private static int tint(final String color) {
        if (color.startsWith("#")) { return Integer.parseInt(color.substring(1), 16); }
        final String[] channels = color.split(";");
        if (channels.length != 3) { throw new IllegalArgumentException("Bitmap font color " + color); }
        int value = 0;
        for (final String channel : channels) {
            final int part = Integer.parseInt(channel);
            if (part < 0 || part > 255) { throw new IllegalArgumentException("Bitmap font color " + color); }
            value = (value << 8) | part;
        }
        return value;
    }

    void prepare(final JSONObject game, final String directory) throws Exception {
        final Path root = Paths.get(directory).toAbsolutePath().normalize();
        final JSONArray scenes = game.optJSONArray("layouts");
        if (scenes == null) { return; }
        for (int i = 0; i < scenes.length(); i++) {
            final JSONObject scene = scenes.getJSONObject(i);
            final JSONArray objects = scene.optJSONArray("objects");
            if (objects == null) { continue; }
            for (int j = 0; j < objects.length(); j++) {
                final JSONObject object = objects.getJSONObject(j);
                if (!"BitmapText::BitmapTextObject".equals(object.optString("type"))) { continue; }
                final JSONObject content = object.getJSONObject("content");
                final String atlas = content.optString("textureAtlasResourceName");
                final Path font = root.resolve(content.optString("bitmapFontResourceName")).normalize();
                if (atlas.isEmpty() || !font.startsWith(root) || !Files.isRegularFile(font)
                        || !font.toRealPath().startsWith(root.toRealPath())) { continue; }
                final JSONObject payload = new JSONObject();
                payload.put("atlas", atlas);
                payload.put("metrics", GDBitmapTextImporter.metrics(font));
                payload.put("scale", content.optDouble("scale", 1.0));
                payload.put("tint", GDBitmapTextImporter.tint(content.optString("tint", "#ffffff")));
                final JSONArray placements = scene.optJSONArray("instances");
                int wrap = 0;
                if (placements != null) {
                    for (int k = 0; k < placements.length(); k++) {
                        final JSONObject placement = placements.getJSONObject(k);
                        if (object.getString("name").equals(placement.optString("name")) && placement.optBoolean("customSize", false)) {
                            wrap = placement.optInt("width", 0);
                            placement.put("customSize", false);
                        }
                    }
                }
                payload.put("wrap", content.optBoolean("wordWrap", false) ? wrap : 0);
                final StringBuilder text = new StringBuilder();
                final String initial = content.optString("text");
                for (int k = 0; k < initial.length(); k++) {
                    if (k > 0) { text.append(','); }
                    text.append((int) initial.charAt(k));
                }
                payload.put("initial", text.toString());
                final JSONArray animations = new JSONArray("[{\"name\":\"\",\"useMultipleDirections\":false,\"directions\":[{\"looping\":false,\"timeBetweenFrames\":1,\"sprites\":[{\"originPoint\":{\"name\":\"origine\",\"x\":0,\"y\":0},\"centerPoint\":{\"name\":\"centre\",\"automatic\":true,\"x\":0,\"y\":0},\"points\":[],\"hasCustomCollisionMask\":false}]}]}]");
                final JSONObject sprite = animations.getJSONObject(0).getJSONArray("directions").getJSONObject(0).getJSONArray("sprites").getJSONObject(0);
                sprite.put("image", atlas);
                sprite.put("customCollisionMask", new JSONArray());
                object.put("gdBitmap", payload);
                object.put("type", "Sprite");
                object.remove("content");
                object.put("animations", animations);
            }
        }
    }
}

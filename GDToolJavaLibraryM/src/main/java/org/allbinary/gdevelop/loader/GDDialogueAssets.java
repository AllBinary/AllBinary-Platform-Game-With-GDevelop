package org.allbinary.gdevelop.loader;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.TreeSet;
import org.json.JSONArray;
import org.json.JSONObject;

/** Resolve only explicitly loaded local Yarn JSON assets. Never evaluate node bodies as source. */
final class GDDialogueAssets {
    private static final String LOAD = "DialogueTree::LoadDialogueFromJsonFile";
    private static final String HEX = "0123456789abcdef";
    private static final int CHUNK = 8192;
    private static final int LIMIT = 4 * 1024 * 1024;

    private GDDialogueAssets() {}

    private static void events(final JSONArray events, final TreeSet<String> files, final boolean inDialogue) throws Exception {
        if (events == null) { return; }
        for (int i = 0; i < events.length(); i++) {
            final JSONObject event = events.getJSONObject(i);
            final JSONArray actions = event.optJSONArray("actions");
            final JSONArray conditions = event.optJSONArray("conditions");
            boolean related = inDialogue;
            if (actions != null) {
                for (int j = 0; j < actions.length(); j++) {
                    final JSONObject action = actions.getJSONObject(j);
                    final JSONObject type = action.optJSONObject("type");
                    if (type == null) { continue; }
                    final String name = type.optString("value");
                    if (GDDialogueAssets.LOAD.equals(name)) {
                        files.add(action.getJSONArray("parameters").getString(1));
                    } else if (name.startsWith("DialogueTree::")) {
                        related = true;
                    }
                }
            }
            if (conditions != null) {
                for (int j = 0; j < conditions.length(); j++) {
                    final JSONObject type = conditions.getJSONObject(j).optJSONObject("type");
                    if (type != null && type.optString("value").startsWith("DialogueTree::")) { related = true; }
                }
                // Poll scene keys in the same frame as the dialogue predicate. A separate callback
                // would fire for an inactive branch and overwrite other uses of the same key.
                if (related) {
                    for (int j = 0; j < conditions.length(); j++) {
                        final JSONObject type = conditions.getJSONObject(j).optJSONObject("type");
                        if (type == null) { continue; }
                        final String name = type.optString("value");
                        if ("KeyPressed".equals(name) || "KeyReleased".equals(name)) {
                            type.put("value", "DialogueTree::" + name);
                        }
                    }
                }
            }
            GDDialogueAssets.events(event.optJSONArray("events"), files, related);
        }
    }

    static void prepare(final JSONObject game, final Path directory) throws Exception {
        if (game.has("gdLocalDialogue")) { throw new IOException("Reserved GD dialogue field"); }
        final TreeSet<String> files = new TreeSet<String>();
        for (final String key : new String[]{"layouts", "externalEvents"}) {
            final JSONArray owners = game.optJSONArray(key);
            if (owners == null) { continue; }
            for (int i = 0; i < owners.length(); i++) {
                GDDialogueAssets.events(owners.getJSONObject(i).optJSONArray("events"), files, false);
            }
        }
        if (files.isEmpty()) { return; }
        final JSONArray resources = game.getJSONObject("resources").getJSONArray("resources");
        final Path root = directory.toRealPath();
        final JSONArray table = new JSONArray();
        for (final String file : files) {
            boolean listed = false;
            for (int index = 0; index < resources.length(); index++) {
                final JSONObject record = resources.getJSONObject(index);
                if ("json".equals(record.optString("kind")) && file.equals(record.optString("file"))) { listed = true; }
            }
            if (!listed || !file.matches("[A-Za-z0-9_-][A-Za-z0-9_.-]*[.]json") || file.contains("..")) {
                throw new IOException("Expected a declared normalized Yarn resource " + file);
            }
            final Path source = root.resolve(file);
            if (!source.equals(source.toRealPath()) || !Files.isRegularFile(source) || Files.size(source) > GDDialogueAssets.LIMIT) {
                throw new IOException("Invalid local Yarn file " + file);
            }
            final byte[] bytes = Files.readAllBytes(source);
            final JSONArray nodes = new JSONArray(new String(bytes, StandardCharsets.UTF_8));
            for (int index = 0; index < nodes.length(); index++) {
                final JSONObject node = nodes.getJSONObject(index);
                node.getString("title");
                node.getString("body");
            }
            final JSONObject item = new JSONObject();
            item.put("name",file);
            final JSONArray chunks = new JSONArray();
            final StringBuilder text = new StringBuilder(GDDialogueAssets.CHUNK);
            for (final byte value : bytes) {
                text.append(GDDialogueAssets.HEX.charAt((value & 255) >>> 4));
                text.append(GDDialogueAssets.HEX.charAt(value & 15));
                if (text.length() == GDDialogueAssets.CHUNK) {
                    chunks.put(text.toString());
                    text.setLength(0);
                }
            }
            if (text.length() > 0) { chunks.put(text.toString()); }
            item.put("chunks",chunks);
            table.put(item);
        }
        game.put("gdLocalDialogue",table);
    }
}

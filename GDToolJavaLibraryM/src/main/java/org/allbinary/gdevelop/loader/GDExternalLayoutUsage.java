package org.allbinary.gdevelop.loader;

import java.util.HashSet;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/** The editor association supplies a default scene. Placement nodes must use the scene that creates the objects. */
final class GDExternalLayoutUsage {
    private static JSONArray rows(final JSONObject item, final String key) {
        final JSONArray array=item.optJSONArray(key);
        if (array==null) { return new JSONArray(); }
        return array;
    }

    private static void collect(final JSONObject parent, final HashSet<String> names, final HashSet<String> prefixes,
            final HashMap<String,JSONObject> sheets, final HashSet<String> visited) {
        final JSONArray events=GDExternalLayoutUsage.rows(parent,"events");
        for (int i=0;i<events.length();i++) {
            final JSONObject event=events.getJSONObject(i);
            if (event.optBoolean("disabled", false)) { continue; }
            if ("BuiltinCommonInstructions::Link".equals(event.optString("type"))) {
                final String target = event.optString("target");
                if (sheets.containsKey(target) && visited.add(target)) {
                    GDExternalLayoutUsage.collect(sheets.get(target), names, prefixes, sheets, visited);
                }
            }
            final JSONArray actions=GDExternalLayoutUsage.rows(event,"actions");
            for (int j=0;j<actions.length();j++) {
                final JSONObject action=actions.getJSONObject(j);
                if (!"BuiltinExternalLayouts::CreateObjectsFromExternalLayout".equals(action.getJSONObject("type").optString("value"))) {
                    continue;
                }
                final String expression=action.getJSONArray("parameters").getString(1).trim();
                final int end=expression.indexOf('"',1);
                if (!expression.startsWith("\"") || end<2) { continue; }
                final String literal=expression.substring(1,end);
                final String rest=expression.substring(end+1).trim();
                if (rest.isEmpty()) { names.add(literal); }
                else if (rest.startsWith("+")) { prefixes.add(literal); }
            }
            GDExternalLayoutUsage.collect(event,names,prefixes,sheets,visited);
        }
    }

    private static boolean requested(final String name, final HashSet<String> names, final HashSet<String> prefixes) {
        if (names.contains(name)) { return true; }
        for (final String prefix : prefixes) {
            if (name.startsWith(prefix)) { return true; }
        }
        return false;
    }

    private static void objects(final JSONObject owner, final HashSet<String> available) {
        final JSONArray definitions=GDExternalLayoutUsage.rows(owner,"objects");
        for (int i=0;i<definitions.length();i++) { available.add(definitions.getJSONObject(i).getString("name")); }
    }

    static void prepare(final JSONObject game) {
        final JSONArray layouts=GDExternalLayoutUsage.rows(game,"layouts");
        final JSONArray externals=GDExternalLayoutUsage.rows(game,"externalLayouts");
        final int count=externals.length();
        if (count==0) { return; }
        final HashMap<String,JSONObject> sheets = new HashMap<>();
        final JSONArray links = GDExternalLayoutUsage.rows(game, "externalEvents");
        for (int i = 0; i < links.length(); i++) {
            final JSONObject sheet = links.getJSONObject(i);
            sheets.put(sheet.getString("name"), sheet);
        }
        for (int i=0;i<layouts.length();i++) {
            final JSONObject scene=layouts.getJSONObject(i);
            final String target=scene.getString("name");
            final HashSet<String> names=new HashSet<>();
            final HashSet<String> prefixes=new HashSet<>();
            GDExternalLayoutUsage.collect(scene,names,prefixes,sheets,new HashSet<String>());
            if (names.isEmpty() && prefixes.isEmpty()) { continue; }
            final HashSet<String> available=new HashSet<>();
            GDExternalLayoutUsage.objects(game,available);
            GDExternalLayoutUsage.objects(scene,available);
            final HashSet<String> registered=new HashSet<>();
            for (int j=0;j<count;j++) {
                final JSONObject source=externals.getJSONObject(j);
                if (target.equals(source.optString("associatedLayout"))) { registered.add(source.getString("name")); }
            }
            for (int j=0;j<count;j++) {
                final JSONObject source=externals.getJSONObject(j);
                final String name=source.getString("name");
                if (registered.contains(name) || !GDExternalLayoutUsage.requested(name,names,prefixes)) { continue; }
                final JSONArray instances=GDExternalLayoutUsage.rows(source,"instances");
                boolean compatible=true;
                for (int k=0;k<instances.length();k++) {
                    if (!available.contains(instances.getJSONObject(k).getString("name"))) {
                        compatible=false;
                        break;
                    }
                }
                if (compatible) {
                    // Share placement data, but bind the generated factories to the destination's own object lists.
                    final JSONObject binding=new JSONObject();
                    binding.put("name",name);
                    binding.put("associatedLayout",target);
                    binding.put("instances",instances);
                    externals.put(binding);
                    registered.add(name);
                }
            }
        }
    }
}

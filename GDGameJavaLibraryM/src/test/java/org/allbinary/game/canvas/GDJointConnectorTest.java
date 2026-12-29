package org.allbinary.game.canvas;

import java.awt.image.BufferedImage;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashSet;
import javax.imageio.ImageIO;
import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

public final class GDJointConnectorTest extends TestCase {
    private final GDGridCopiesTest.GridScene scene = new GDGridCopiesTest.GridScene();
    private final GDInstructionState state = this.scene.instructions;
    private final GDGridCopiesTest factory = new GDGridCopiesTest();
    private final GDGlobals game = new GDGlobals();
    private final GDPhysicsWorld world = this.state.physics();

    private GDInstruction command(final String operation, final String... args) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0],
                "JointConnector::" + operation, false, args);
    }

    private GDGameLayer setupPair(final int secondX, final int markerX) throws Exception {
        final GDExtensionObjectList parts = this.factory.factory("Tile", this.scene.TileGDGameLayerList);
        parts.create(this.state, 0, 0, "");
        parts.create(this.state, secondX, 0, "");
        final GDGameLayer marker = this.factory.factory("Mine", this.scene.MineGDGameLayerList)
                .create(this.state, markerX, 0, "");
        this.world.begin(100, 0, 0);
        this.world.bind(this.scene.TileGDGameLayerList, "Tile", "Dynamic", "Box",
                0, 0, 0, 0, 1, 0, 0, 0, 0, 0, false, false, true, 1, 1, false, "", 0, 0, 0);
        this.state.jointConnector(marker).configure(0, 20, 1, 10000, true, 90, 300, true, -45, 45);
        return marker;
    }

    private int create(final String operation, final GDGameLayer marker) throws Exception {
        final GDInstruction action = this.command(operation, "", "Tile", "Physics2", "Mine", "");
        assertTrue(action.execute());
        final int id = ((Number) this.state.variables.get(marker.gdObject, "JointID")).intValue();
        assertTrue(id > 0);
        assertEquals(2, marker.linkedGDGameLayerList.size());
        for (int i = 0; i < 2; i++) {
            final GDGameLayer body = (GDGameLayer) this.scene.TileGDGameLayerList.get(i);
            assertTrue(body.linkedGDGameLayerList.contains(marker));
        }
        action.execute();
        assertEquals(id, this.state.variables.get(marker.gdObject, "JointID"));
        this.world.step(this.state, 16);
        return id;
    }

    public void testRevolute() throws Exception {
        final GDGameLayer marker = this.setupPair(32, 16);
        this.command("RevoluteJoint::SetMotorStrength", "Mine", "RevoluteJoint", "65", "").execute();
        final int id = this.create("CreateRevoluteJoints", marker);
        assertEquals(65, this.world.jointValue("RevoluteJointMaxMotorTorque", id), 0.001);
        assertEquals(-45, this.world.jointValue("RevoluteJointMinAngle", id), 0.001);
        assertEquals(45, this.world.jointValue("RevoluteJointMaxAngle", id), 0.001);
        assertEquals(1, this.world.jointValue("RevoluteJointMotorEnabled", id), 0.001);
    }

    public void testWeldAndBreakingForce() throws Exception {
        final GDGameLayer marker = this.setupPair(32, 16);
        final int id = this.create("CreateWeldJoints", marker);
        assertEquals(30, this.world.jointValue("WeldJointFrequency", id), 0.001);
        assertEquals(1, this.world.jointValue("WeldJointDampingRatio", id), 0.001);
        this.command("WeldJoint::SetBreakingForce", "Mine", "WeldJoint", "0", "").execute();
        this.command("WeldJoint::BreakJointIfNeeded", "Mine", "WeldJoint", "Tile", "Physics2", "").execute();
        assertEquals(0, this.world.jointValue("WeldJointFrequency", id), 0.001);
    }

    public void testRope() throws Exception {
        final GDGameLayer marker = this.setupPair(100, 0);
        marker.setTextGeometry(150, 48);
        final int id = this.create("CreateRopeJoints", marker);
        assertEquals(100, this.world.jointValue("RopeJointMaxLength", id), 0.001);
    }

    public void testRotatedDistanceMarker() throws Exception {
        final GDGameLayer marker = this.setupPair(100, 50);
        marker.setTextGeometry(48, 150);
        marker.gdObject.setY(-51);
        marker.gdObject.setAngle((short) 90);
        final int id = this.create("CreateDistanceJoints", marker);
        assertEquals(100, this.world.jointValue("DistanceJointLength", id), 0.001);
        assertEquals(20, this.world.jointValue("DistanceJointFrequency", id), 0.001);
        assertEquals(1, this.world.jointValue("DistanceJointDampingRatio", id), 0.001);
    }

    public void testExternalLayoutOffsetIsScoped() throws Exception {
        final GDObject item = new GDObject(48, 48, "Tile", "Sprite");
        item.set("", 10, -20, 0);
        this.state.placeExternalLayout(this.scene, this.game, new GDNode(1) {
            @Override
            public boolean process() {
                GDJointConnectorTest.this.state.offsetExternalObject(item);
                return true;
            }
        }, "370", "220");
        assertEquals(380, item.X());
        assertEquals(200, item.Y());
        this.state.offsetExternalObject(item);
        assertEquals(380, item.X());
        assertEquals(200, item.Y());
    }

    private static JSONObject named(final JSONArray collection, final String name) throws Exception {
        for (int i = 0; i < collection.length(); i++) {
            final JSONObject item = collection.getJSONObject(i);
            if (name.equals(item.getString("name"))) { return item; }
        }
        return new JSONObject();
    }

    private void verifyLayout(final Path raw, final JSONObject game, final String layoutName, final String operation,
            final String markerName, final String bodyName) throws Exception {
        final JSONObject layout = GDJointConnectorTest.named(game.getJSONArray("externalLayouts"), layoutName);
        final JSONObject scope = GDJointConnectorTest.named(game.getJSONArray("layouts"), layout.getString("associatedLayout"));
        final JSONArray placements = layout.getJSONArray("instances");
        final GDExtensionObjectList parts = this.factory.factory("Tile", this.scene.TileGDGameLayerList);
        final GDExtensionObjectList markers = this.factory.factory("Mine", this.scene.MineGDGameLayerList);
        final JSONObject group = GDJointConnectorTest.named(scope.getJSONArray("objectsGroups"), bodyName);
        final HashSet<String> bodyNames = new HashSet<>();
        if (group.has("objects")) {
            final JSONArray names = group.getJSONArray("objects");
            for (int i = 0; i < names.length(); i++) { bodyNames.add(names.getJSONObject(i).getString("name")); }
        } else {
            bodyNames.add(bodyName);
        }
        for (int i = 0; i < placements.length(); i++) {
            final JSONObject placement = placements.getJSONObject(i);
            final String name = placement.getString("name");
            if (!markerName.equals(name) && !bodyNames.contains(name)) { continue; }
            final GDExtensionObjectList factory = markerName.equals(name) ? markers : parts;
            final GDGameLayer layer = factory.create(this.state, (int) placement.getDouble("x"),
                    (int) placement.getDouble("y"), "");
            if (placement.getBoolean("customSize")) {
                layer.setTextGeometry((int) placement.getDouble("width"), (int) placement.getDouble("height"));
            } else {
                JSONObject object = GDJointConnectorTest.named(scope.getJSONArray("objects"), name);
                if (!object.has("animations")) { object = GDJointConnectorTest.named(game.getJSONArray("objects"), name); }
                final String sprite = object.getJSONArray("animations").getJSONObject(0).getJSONArray("directions")
                        .getJSONObject(0).getJSONArray("sprites").getJSONObject(0).getString("image");
                final Path image = raw.resolve(sprite).toRealPath();
                assertTrue(image.startsWith(raw));
                final BufferedImage art = ImageIO.read(image.toFile());
                layer.setTextGeometry(art.getWidth(), art.getHeight());
            }
            layer.gdObject.setAngle((short) Math.round(placement.getDouble("angle")));
        }
        this.world.begin(100, 0, 0);
        this.world.bind(this.scene.TileGDGameLayerList, "Tile", "Dynamic", "Box",
                0, 0, 0, 0, 1, 0, 0, 0, 0, 0, false, false, true, 1, 1, false, "", 0, 0, 0);
        this.command(operation, "", "Tile", "Physics2", "Mine", "").execute();
        int connected = 0;
        for (int i = 0; i < this.scene.MineGDGameLayerList.size(); i++) {
            final GDGameLayer marker = (GDGameLayer) this.scene.MineGDGameLayerList.get(i);
            if (marker.linkedGDGameLayerList.size() == 2 && this.state.variables.has(marker.gdObject, "JointID")) {
                connected++;
            }
        }
        this.world.step(this.state, 16);
        System.out.println(layoutName + " " + connected + "/" + this.scene.MineGDGameLayerList.size());
        assertTrue(connected > 0);
        assertEquals(this.scene.MineGDGameLayerList.size(), connected);
    }

    public void testProjectMarkersWhenProvided() throws Exception {
        final String directory = System.getProperty("gd.test.jointMarkers", "");
        if (directory.isEmpty()) { return; }
        final Path project = Paths.get(directory).toRealPath();
        final Path raw = project.resolve("2d/Resources/2d/res/raw").toRealPath();
        final JSONObject game = new JSONObject(new String(Files.readAllBytes(project.resolve("game.json")), StandardCharsets.UTF_8));
        new GDJointConnectorTest().verifyLayout(raw, game, "HardG", "CreateWeldJoints", "WeldJointConnector", "BlueBackground");
        new GDJointConnectorTest().verifyLayout(raw, game, "RopeJoint", "CreateRopeJoints", "RopeJointConnector", "DistanceJointObjects");
        new GDJointConnectorTest().verifyLayout(raw, game, "DistanceJoint", "CreateDistanceJoints", "DistanceJointConnector", "DistanceJointObjects");
        new GDJointConnectorTest().verifyLayout(raw, game, "RagDoll", "CreateRevoluteJoints", "JointConnector", "BodyParts");
    }
}

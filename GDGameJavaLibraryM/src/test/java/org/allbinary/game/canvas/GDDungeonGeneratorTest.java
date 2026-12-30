package org.allbinary.game.canvas;

import java.util.Random;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import junit.framework.TestCase;
import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDRotationBehaviorFactory;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.media.ScaleProperties;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

public final class GDDungeonGeneratorTest extends TestCase {
    private static final class Tiles extends GDWorldImage.Source {
        int loads;

        @Override
        public Image load(final String resource) {
            this.loads++;
            return new Image() {
                @Override
                public int getWidth() { return 64; }
                @Override
                public int getHeight() { return 64; }
            };
        }
    }

    private static final class TileCanvas extends Graphics {
        int draws;

        @Override
        public void setColor(final int rgb) {
            // The headless canvas only measures image draws.
        }

        @Override
        public void drawImage(final Image image, final int x, final int y, final int anchor) {
            this.draws++;
        }
    }

    public void testFullGridUsesSharedSpriteBeforeAnimationSetup() throws Exception {
        final GDGridCopiesTest.GridScene scene = new GDGridCopiesTest.GridScene();
        final BasicArrayList cells = scene.TileGDGameLayerList;
        final GDObjectFactory objects = new GDObjectFactory() {
            @Override
            public GDObject get(final int width, final int height, final String name) {
                return new GDObject(width, height, name, "Sprite");
            }
        };
        final AnimationInterfaceFactoryInterface regular = new AnimationInterfaceFactoryInterface() {
            @Override
            public Animation getInstance(final int id) { throw new AssertionError("Per-tile image creation"); }
            @Override
            public void setInitialScale(final ScaleProperties scale) { throw new AssertionError("Per-tile scaling"); }
        };
        final GDGameLayerFactory layers = new GDGameLayerFactory(cells, new BasicArrayListD(), new Group[0],
                new BasicArrayListD(), new AnimationInterfaceFactoryInterface[]{regular},
                new BasicAnimationInterfaceFactoryInterface[0], new Rectangle(PointFactory.getInstance().ZERO_ZERO, 64, 64),
                new Rectangle[0][0], GDRotationBehaviorFactory.getInstance(), false);
        final GDExtensionObjectList tiles = new GDExtensionObjectList(0, "Tile", objects, layers, cells, 64, 64, 1);
        final GDInstruction generator = new GDInstruction(scene, new GDGlobals(), new BasicArrayList[0],
                "DungeonGenerator::GenerateDungeonCave", false, new String[]{"", "64", "60", "60", "Rock",
                "Tile", "", "Walker", "0.4", "2", "2", "no", "Wall", "yes"});
        generator.withDungeonObject("Tile", "floor.png", tiles)
                .withDungeonObject("Rock", "rock.png", tiles)
                .withDungeonObject("Wall", "wall.png", tiles);
        final Tiles source = new Tiles();
        GDWorldImage.install(source);
        try {
            assertTrue(generator.execute());
            assertEquals(3600, cells.size());
            assertEquals(3, source.loads);
            final TileCanvas graphics = new TileCanvas();
            for (int i = 0; i < cells.size(); i++) {
                final GDGameLayer tile = (GDGameLayer)cells.get(i);
                assertEquals(1, tile.worldImage.length);
                assertSame(tile.gdObject.sharedFrame, tile.worldImage);
                assertEquals(64, tile.getX2() - tile.getXP());
                tile.paint(graphics);
            }
            assertEquals(cells.size(), graphics.draws);
        } finally {
            GDWorldImage.install(new GDWorldImage.Source());
        }
    }

    private int connected(final GDDungeonGenerator map) {
        final int[] queue = new int[map.tiles.length];
        final boolean[] visited = new boolean[map.tiles.length];
        int total = 0;
        for (int i = 0; i < map.tiles.length; i++) {
            if (map.tiles[i] != 0) {
                queue[0] = i;
                total++;
            }
        }
        assertTrue(total > 0);
        int count = 1;
        visited[queue[0]] = true;
        final int[] directions = {1, -1, map.width, -map.width};
        for (int index = 0; index < count; index++) {
            for (final int delta : directions) {
                final int next = queue[index] + delta;
                if (map.tiles[next] != 0 && !visited[next]) {
                    visited[next] = true;
                    queue[count++] = next;
                }
            }
        }
        assertEquals(total, count);
        return count;
    }

    public void testDefaultRoomsConnectedAndAccessible() {
        for (int seed = 0; seed < 30; seed++) {
            final GDDungeonGenerator map = new GDDungeonGenerator(60, 60, new Random(seed));
            map.rooms(8, 10, 10, 10, 10, 5000, 2, true, 2);
            assertEquals(8, map.rooms.size());
            assertTrue(this.connected(map) > 800);
            int entrances = 0;
            for (int i = 0; i < map.tiles.length; i++) {
                if (map.entrance(i)) { entrances++; }
            }
            assertTrue(entrances >= 8);
        }
    }

    public void testCaveDensityBorderAndNeighborCount() {
        for (int brush = 1; brush <= 5; brush++) {
            final GDDungeonGenerator map = new GDDungeonGenerator(60, 60, new Random(brush));
            map.cave(0.4, brush, 2);
            final int cells = this.connected(map);
            assertTrue(cells >= 1440 && cells < 1440 + brush * brush);
            for (int i = 0; i < map.tiles.length; i++) {
                if (map.tiles[i] != 0) {
                    assertTrue(i % 60 >= 2 && i % 60 < 58 && i / 60 >= 2 && i / 60 < 58);
                    assertTrue(map.neighbors(i) >= 1 && map.neighbors(i) <= 8);
                }
            }
        }
        final GDDungeonGenerator tiny = new GDDungeonGenerator(7, 7, new Random(2));
        tiny.cave(1, 1, 2);
        assertEquals(9, this.connected(tiny));
        assertEquals(8, tiny.neighbors(24));
    }

    public void testSceneBindings() throws Exception {
        final GDGridCopiesTest.GridScene scene = new GDGridCopiesTest.GridScene();
        final GDGlobals game = new GDGlobals();
        final GDGridCopiesTest bindings = new GDGridCopiesTest();
        final BasicArrayList walls = new BasicArrayListD();
        final GDInstruction generator = new GDInstruction(scene, game, new BasicArrayList[0],
                "DungeonGenerator::GenerateDungeonRooms", false, new String[]{"", "64", "20", "20", "Rock", "Tile",
                "Mine", "3", "", "4", "4", "4", "4", "Walker", "Pathfinding", "200", "yes", "2", "0", "True", "Wall", "", ""});
        generator.withDungeonObject("Tile", "", bindings.factory("Tile", scene.TileGDGameLayerList))
                .withDungeonObject("Mine", "", bindings.factory("Mine", scene.MineGDGameLayerList))
                .withDungeonObject("Wall", "", bindings.factory("Wall", walls));
        scene.instructions.instanceRandom.setSeed(1);
        assertTrue(generator.execute());
        assertEquals(3, scene.TileGDGameLayerList.size());
        assertTrue(scene.MineGDGameLayerList.size() > 0);
        assertTrue(walls.size() > 0);
        final GDGameLayer room = (GDGameLayer)scene.TileGDGameLayerList.get(0);
        assertEquals(256, room.gdObject.width);
        assertEquals(1.0, generator.number("DungeonGenerator::this.gdUtil.RoomID(Tile)"), 0);
        scene.instructions.setCameraZoom("", 0.125);
        assertEquals(0.125, room.viewZoom, 0);
    }
}

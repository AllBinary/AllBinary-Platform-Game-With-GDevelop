package org.allbinary.game.canvas;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import junit.framework.TestCase;
import org.allbinary.util.BasicArrayList;

public final class GDDirectoriesTest extends TestCase {
    private final GDSceneGlobals scene = new GDSceneGlobals();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction mkdir(final String base) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0],
                "FileSystem::MakeDirectory", false, new String[]{
                    "FileSystem::" + base + "Path()+FileSystem::PathDelimiter()+VariableString(Name)", "Error"});
    }

    public void testUnavailableCapability() throws Exception {
        final GDDirectories previous = GDDirectories.getInstance();
        try {
            GDDirectories.install(new GDDirectories());
            this.scene.instructions.variables.set(this.scene, "Name", "Unavailable");
            assertFalse(this.mkdir("Documents").execute());
            assertEquals(GDDirectories.ERROR, this.scene.instructions.variables.get(this.scene, "Error"));
            assertFalse(new GDInstruction(this.scene, this.game, new BasicArrayList[0],
                    "TextObject::String", false, new String[]{"Notice", "=", "\"Created\""})
                    .afterDirectoryCreation("Error").execute());
        } finally {
            GDDirectories.install(previous);
        }
    }

    public void testScopedNativeCreation() throws Exception {
        if (!Boolean.getBoolean("gd.test.directoryScratch")) { return; }
        final Path scratch = Paths.get("G:/c/Users/User/AppData/Local/Temp/codex");
        if (!scratch.equals(scratch.toRealPath())) { throw new IllegalStateException("Untrusted test path"); }
        final Path root = Files.createTempDirectory(scratch, "gd-directory-check-");
        final Path desktop = Files.createDirectory(root.resolve("Desktop"));
        final Path documents = Files.createDirectory(root.resolve("Documents"));
        final GDDirectories previous = GDDirectories.getInstance();
        try {
            final GDNativeDirectories nativeFolders = new GDNativeDirectories(root.toFile());
            GDDirectories.install(nativeFolders);
            final GDInstruction create = this.mkdir("Documents");
            this.scene.instructions.variables.set(this.scene, "Name", "NewEmptyDirectory");
            assertEquals(documents.toString(), create.text("FileSystem::this.gdUtil.DocumentsPath()"));
            assertTrue(create.execute());
            assertTrue(Files.isDirectory(documents.resolve("NewEmptyDirectory")));
            assertEquals(GDDirectories.OK, this.scene.instructions.variables.get(this.scene, "Error"));
            assertFalse(create.execute());
            assertEquals(GDDirectories.ERROR, this.scene.instructions.variables.get(this.scene, "Error"));
            assertTrue(this.mkdir("Desktop").execute());
            assertTrue(Files.isDirectory(desktop.resolve("NewEmptyDirectory")));
            for (final String invalid : new String[]{"", ".", "..", "../escape", "..\\escape",
                    "NewEmptyDirectory/subdir", "a:b", "test.", "CON", "NUL.txt"}) {
                this.scene.instructions.variables.set(this.scene, "Name", invalid);
                assertFalse(invalid, create.execute());
            }
            assertFalse(nativeFolders.makeDirectory(root.resolve("outside").toString()));
            assertFalse(Files.exists(root.resolve("escape")));
            assertFalse(Files.exists(root.resolve("outside")));
            System.out.println("Scratch-only directories verified at " + root);
        } finally {
            GDDirectories.install(previous);
        }
    }
}

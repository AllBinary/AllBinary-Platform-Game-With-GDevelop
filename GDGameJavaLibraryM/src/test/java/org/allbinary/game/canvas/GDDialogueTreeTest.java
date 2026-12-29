package org.allbinary.game.canvas;

import java.io.IOException;
import junit.framework.TestCase;
import org.allbinary.util.BasicArrayList;

public final class GDDialogueTreeTest extends TestCase {
    public static final class Scene extends GDSceneGlobals {
        public String memory = "";
    }

    private final Scene scene = new Scene();
    private final GDGlobals game = new GDGlobals();
    private final GDDialogueTree tree = this.scene.instructions.dialogue;

    private boolean run(final String type, final String... parameters) throws Exception {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[0],
                "DialogueTree::" + type, false, parameters).execute();
    }

    public void testCommandsChoicesAndPersistentFlags() throws Exception {
        this.tree.read("[{\"title\":\"intro\",\"body\":\"<<avatar hero>><<set $seen to true>>Ready?\\n[[Yes|win]] [[No|leave]]\"},"
                + "{\"title\":\"leave\",\"body\":\"<<if $seen == true>>\\nBye\\n<<else>>\\nHello\\n<<endif>>\"}]");
        this.run("StartDialogueFromBranch", "\"intro\"");
        assertTrue(this.run("IsCommandCalled","\"avatar\""));
        assertEquals("hero", this.tree.expression("CommandParameter","0"));
        assertEquals("avatar", this.tree.expression("CommandParameter","-1"));
        this.run("ScrollClippedText");
        assertEquals("R", this.tree.expression("ClippedLineText",""));
        this.run("CompleteClippedTextScrolling");
        assertTrue(this.run("HasClippedTextScrollingCompleted"));
        this.run("SaveState", "memory");
        this.run("ClearState");
        assertFalse(this.run("WasBranchVisited","\"intro\""));
        this.run("LoadState", "memory");
        assertTrue(this.run("WasBranchVisited","\"intro\""));
        assertTrue(this.run("CompareDialogueStateBooleanVariable","\"seen\"","True"));
        this.run("GoToNextLine");
        assertTrue(this.run("IsDialogueLineType","\"options\""));
        TestCase.assertEquals(2,this.scene.instructions.repeatCount(this.scene,this.game,"DialogueTree::OptionsCount()"));
        this.scene.instructions.setLoopIndex("OptionIndex",1);
        TestCase.assertEquals("No",this.scene.instructions.readText(this.scene,this.game,
                "DialogueTree::this.gdUtil.Option(OptionIndex)"));
        TestCase.assertEquals("",this.scene.instructions.readText(this.scene,this.game,"DialogueTree::Option(2)"));
        this.run("SelectPreviousOption");
        assertEquals(" Yes\n>No",this.tree.expression("VerticalOptionsList",">"));
        this.run("ConfirmSelectOption");
        assertTrue(this.run("WasBranchVisited","\"leave\""));
        assertEquals("Bye",this.tree.expression("LineText",""));
        this.run("GoToNextLine");
        assertFalse(this.run("IsDialogueRunning"));
    }

    public void testInlineCommandAndUtf8Asset() throws Exception {
        this.tree.read("[{\"title\":\"start\",\"body\":\"a<<speed 3>>b\"}]");
        this.run("StartDialogueFromBranch","\"start\"");
        assertFalse(this.run("IsCommandCalled","\"speed\""));
        this.run("ScrollClippedText");
        assertTrue(this.run("IsCommandCalled","\"speed\""));
        assertEquals("3",this.tree.expression("CommandParameter","0"));
        assertEquals("ab",this.tree.expression("LineText",""));
        GDDialogueTree.register("test.json",new String[]{"5b7b227469746c65223a2278222c", "22626f6479223a22c3a9227d5d"});
        this.run("LoadDialogueFromJsonFile","","test.json");
        this.run("StartDialogueFromBranch","\"x\"");
        assertEquals("\u00e9",this.tree.expression("LineText",""));
        try {
            this.tree.load("../test.json");
            fail("Path traversal was accepted");
        } catch (final IOException expected) {
            assertTrue(expected.getMessage().contains("local"));
        }
    }
}

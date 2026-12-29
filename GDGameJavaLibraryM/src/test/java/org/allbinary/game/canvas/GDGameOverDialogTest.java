package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDGameOverDialogTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDInstructionState state = this.fixture.scene.instructions;

    private void tap(final int x, final int y) throws Exception {
        this.state.finishFrame();
        this.state.beginFrame(16);
        final PointFactory points = PointFactory.getInstance();
        this.state.startTouch(1, points.createXY(x, y));
        this.state.moveTouch(1, points.createXY(x, y), true);
    }

    public void testRetryOnVisibleScoredDialog() throws Exception {
        final GDGameLayer layer = this.fixture.layer(0);
        layer.gdObject.width = 960;
        layer.gdObject.height = 540;
        layer.gdObject.gdLayerName = "EndScreen";
        layer.setVisible(true);
        layer.gameOverDialog = new GDGameOverDialog("Congratulations!", "Highest!", "Retry", 950,
                new int[]{960, 540, 384, 389, 192, 69});
        final GDGlobals game = new GDGlobals();
        final GDInstruction retry = new GDInstruction(this.fixture.scene, game, new BasicArrayList[0],
                "GameOverDialog::GameOverDialog::IsRetryClicked", false, new String[]{"Target", ""});
        final GDInstruction score = new GDInstruction(this.fixture.scene, game, new BasicArrayList[0],
                "GameOverDialog::GameOverDialog::SetScore", false, new String[]{"Target", "950", ""});
        this.tap(480, 423);
        assertFalse(retry.execute());
        assertTrue(score.execute());
        this.state.setLayerVisible("EndScreen", false);
        assertFalse(retry.execute());
        this.state.setLayerVisible("EndScreen", true);
        this.tap(480, 360);
        assertFalse(retry.execute());
        this.tap(480, 423);
        assertTrue(retry.execute());
        layer.gdObject.width = 480;
        layer.gdObject.height = 270;
        this.tap(240, 212);
        assertTrue(retry.execute());
        layer.gameOverDialog.reset();
        assertFalse(retry.execute());
    }
}

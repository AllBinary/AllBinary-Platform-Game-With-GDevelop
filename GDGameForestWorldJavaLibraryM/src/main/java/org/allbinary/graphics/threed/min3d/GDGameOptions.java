

/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
*
* By agreeing to this license you and any business entity you represent are
* legally bound to the AllBinary Open License Version 1 legal agreement.
*
* You may obtain the AllBinary Open License Version 1 legal agreement from
* AllBinary or the root directory of AllBinary's AllBinary Platform repository.
*
* Created By: Travis Berthelot
*
*/
package org.allbinary.graphics.threed.min3d;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

import org.allbinary.game.canvas.GDInstructionState;
import org.allbinary.game.canvas.GDSceneGlobals;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.font.FontDebugFactory;
import org.allbinary.graphics.form.CommandFormColors;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;

/**
 * The options of a game: a slider for the music and one for the sounds, over the scene that opened them. It has the colors of the menu of the
 * game, and the volumes are kept between two visits.
 */
public class GDGameOptions
{
    private static final GDGameOptions instance = new GDGameOptions();

    public static GDGameOptions getInstance()
    {
        return GDGameOptions.instance;
    }

    //The values of the scene variable
    public static final int CLOSED = 0;
    public static final int OPEN = 1;
    //The volume of the sounds was changed, so the scene can play one
    public static final int SOUND_CHANGED = 2;

    private static final String STORE = "OptionsV1";
    private static final String SEPARATOR = ";";
    private static final String LEFT_BUTTON = "Left";
    private static final String TITLE = "Options";
    private static final String BACK_TEXT = "Back";
    private static final String PERCENT = "%";
    private static final String[] NAME_ARRAY = {"Music", "Sound"};

    private static final int MUSIC = 0;
    private static final int SOUND = 1;
    private static final int BACK = 2;
    private static final int NONE = 3;

    private static final int ALL = 100;
    //Thousandths of the height, or of three quarters of the width in a narrow window
    private static final int WIDTH = 1200;
    private static final int HEIGHT = 780;
    private static final int TITLE_TOP = 60;
    private static final int LABEL_LEFT = 70;
    private static final int ROW_TOP = 270;
    private static final int ROW_STEP = 160;
    private static final int BAR_LEFT = 300;
    private static final int BAR_WIDTH = 660;
    private static final int BAR_HEIGHT = 26;
    private static final int KNOB_WIDTH = 34;
    private static final int KNOB_HEIGHT = 76;
    private static final int VALUE_LEFT = 1010;
    private static final int BACK_WIDTH = 280;
    private static final int BACK_HEIGHT = 100;
    private static final int BACK_TOP = 590;
    private static final int TEXT_PART = 20;

    //A tap can arrive in two ticks, and the second one is not for the scene below
    private static final float CLOSE_SECONDS = .3f;

    public final Command DISPLAY_COMMAND = new Command(TITLE, StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);

    private final LogUtil logUtil = LogUtil.getInstance();
    private final CommonStrings commonStrings = CommonStrings.getInstance();
    private final CommandFormColors commandFormColors = CommandFormColors.getInstance();
    private final DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
    private final GDGameStore gdGameStore = new GDGameStore(STORE);

    private final int[] shareArray = {ALL, ALL};

    private boolean isLoaded;
    private boolean isRequested;
    private boolean isOpen;
    //The finger that opened it is still down
    private boolean isWaiting;
    private boolean isDown;
    private long pressNumber;
    private int held = NONE;
    private float closeSeconds;

    private int unit;
    private int left;
    private int top;
    private int fontUnit;
    private Font font = Font.getDefaultFont();

    private GDGameOptions()
    {
    }

    /**
     * Opens it with the next tick, for the menu
     */
    public void request()
    {
        this.isRequested = true;
    }

    public boolean isOpen()
    {
        return this.isOpen;
    }

    void processTick(final GDGameForestWorld gdGameForestWorld, final float seconds)
    {
        this.load();
        if (!GDSceneGlobals.hasCurrent()) {
            return;
        }
        if (this.isRequested) {
            this.isRequested = false;
            gdGameForestWorld.setOptions(OPEN);
        }
        final GDInstructionState gdInstructionState = GDSceneGlobals.current().instructions;
        final boolean isShown = gdGameForestWorld.getOptions() != CLOSED;
        if (isShown && !this.isOpen) {
            this.isWaiting = true;
            this.held = NONE;
            this.closeSeconds = 0;
        }
        this.isOpen = isShown;
        if (this.closeSeconds > 0) {
            this.closeSeconds -= seconds;
            if (this.closeSeconds <= 0) {
                gdGameForestWorld.setOptions(CLOSED);
                this.isOpen = false;
            }
        } else if (this.isOpen) {
            this.processPointer(gdGameForestWorld, gdInstructionState);
        }
        gdGameForestWorld.setVolumes(this.shareArray[MUSIC], this.shareArray[SOUND]);
    }

    private void processPointer(final GDGameForestWorld gdGameForestWorld, final GDInstructionState gdInstructionState)
    {
        final boolean isNowDown = gdInstructionState.pointerDown(LEFT_BUTTON);
        //A short tap can begin and end between two ticks
        final boolean isPressed = gdInstructionState.pressNumber() != this.pressNumber;
        this.pressNumber = gdInstructionState.pressNumber();
        if (this.isWaiting) {
            this.isWaiting = isNowDown;
            this.isDown = isNowDown;
            return;
        }

        this.place();
        final int x = GDUtil.getInstance().MouseX();
        final int y = GDUtil.getInstance().MouseY();
        if (isPressed) {
            this.held = this.find(x, y);
        }
        if (this.held == MUSIC || this.held == SOUND) {
            this.shareArray[this.held] = Math.max(0, Math.min(ALL, Math.round((x - this.left - this.scale(BAR_LEFT)) * (float) ALL / this.scale(BAR_WIDTH))));
        }
        if (!isNowDown && (this.isDown || isPressed)) {
            if (this.held == BACK && this.find(x, y) == BACK) {
                this.closeSeconds = CLOSE_SECONDS;
            } else if (this.held == MUSIC || this.held == SOUND) {
                this.save();
                if (this.held == SOUND) {
                    gdGameForestWorld.setOptions(SOUND_CHANGED);
                }
            }
            this.held = NONE;
        }
        this.isDown = isNowDown;
    }

    private int find(final int x, final int y)
    {
        if (this.isInside(x, y, (WIDTH - BACK_WIDTH) / 2, BACK_TOP, BACK_WIDTH, BACK_HEIGHT)) {
            return BACK;
        }
        for (int row = 0; row < this.shareArray.length; row++) {
            //Fingers are wider than the bar
            if (this.isInside(x, y, BAR_LEFT - KNOB_WIDTH, ROW_TOP + (row * ROW_STEP) - (ROW_STEP / 2), BAR_WIDTH + (2 * KNOB_WIDTH), ROW_STEP)) {
                return row;
            }
        }
        return NONE;
    }

    private boolean isInside(final int x, final int y, final int areaLeft, final int areaTop, final int width, final int height)
    {
        final int fromLeft = x - this.left - this.scale(areaLeft);
        final int fromTop = y - this.top - this.scale(areaTop);
        return fromLeft >= 0 && fromTop >= 0 && fromLeft < this.scale(width) && fromTop < this.scale(height);
    }

    private int scale(final int thousandths)
    {
        return thousandths * this.unit / 1000;
    }

    private void place()
    {
        final int width = this.displayInfoSingleton.getLastWidth();
        final int height = this.displayInfoSingleton.getLastHeight();
        this.unit = Math.min(height, width * 3 / 4);
        this.left = (width - this.scale(WIDTH)) / 2;
        this.top = (height - this.scale(HEIGHT)) / 2;
    }

    public void paint(final Graphics graphics)
    {
        if (!this.isOpen || this.closeSeconds > 0) {
            return;
        }
        this.place();
        if (this.fontUnit != this.unit) {
            this.fontUnit = this.unit;
            this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, this.unit / TEXT_PART);
        }
        final Font existingFont = graphics.getFont();
        final FontDebugFactory fontDebugFactory = FontDebugFactory.getInstance();
        fontDebugFactory.setFont(this.font, graphics);

        this.paintBox(graphics, 0, 0, WIDTH, HEIGHT, this.commandFormColors.getButtonBasicColor());
        this.paintMiddle(graphics, TITLE, TITLE_TOP);
        for (int row = 0; row < this.shareArray.length; row++) {
            this.paintSlider(graphics, NAME_ARRAY[row], this.shareArray[row], ROW_TOP + (row * ROW_STEP));
        }
        this.paintBox(graphics, (WIDTH - BACK_WIDTH) / 2, BACK_TOP, BACK_WIDTH, BACK_HEIGHT, this.commandFormColors.getSelectedButtonBasicColor());
        this.paintMiddle(graphics, BACK_TEXT, BACK_TOP + (BACK_HEIGHT / 2) - (this.font.getHeight() * 500 / this.unit));

        fontDebugFactory.setFont(existingFont, graphics);
    }

    private void paintSlider(final Graphics graphics, final String name, final int share, final int middle)
    {
        final int filled = BAR_WIDTH * share / ALL;
        final int textTop = this.top + this.scale(middle) - (this.font.getHeight() / 2);
        this.paintBox(graphics, BAR_LEFT, middle - (BAR_HEIGHT / 2), BAR_WIDTH, BAR_HEIGHT, this.commandFormColors.getButtonBasicColor());
        if (filled > 0) {
            this.paintBox(graphics, BAR_LEFT, middle - (BAR_HEIGHT / 2), filled, BAR_HEIGHT, this.commandFormColors.getSelectedButtonBasicColor());
        }
        this.paintBox(graphics, BAR_LEFT + filled - (KNOB_WIDTH / 2), middle - (KNOB_HEIGHT / 2), KNOB_WIDTH, KNOB_HEIGHT, this.commandFormColors.getTextBasicColor());
        graphics.drawString(name, this.left + this.scale(LABEL_LEFT), textTop, 0);
        graphics.drawString(new StringMaker().append(Integer.toString(share)).append(PERCENT).toString(), this.left + this.scale(VALUE_LEFT), textTop, 0);
    }

    /**
     * Leaves the color of the texts for what comes after it
     */
    private void paintBox(final Graphics graphics, final int boxLeft, final int boxTop, final int width, final int height, final BasicColor basicColor)
    {
        final int x = this.left + this.scale(boxLeft);
        final int y = this.top + this.scale(boxTop);
        graphics.setColor(basicColor.intValue());
        graphics.fillRect(x, y, this.scale(width), this.scale(height));
        graphics.setColor(this.commandFormColors.getTextBasicColor().intValue());
        graphics.drawRect(x, y, this.scale(width), this.scale(height));
    }

    private void paintMiddle(final Graphics graphics, final String text, final int textTop)
    {
        graphics.drawString(text, this.left + ((this.scale(WIDTH) - this.font.stringWidth(text)) / 2), this.top + this.scale(textTop), 0);
    }

    private void load()
    {
        if (this.isLoaded) {
            return;
        }
        this.isLoaded = true;
        try {
            final String[] valueArray = this.gdGameStore.read().split(SEPARATOR);
            if (valueArray.length >= this.shareArray.length) {
                for (int index = 0; index < this.shareArray.length; index++) {
                    this.shareArray[index] = Math.max(0, Math.min(ALL, Integer.parseInt(valueArray[index])));
                }
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
        }
    }

    private void save()
    {
        this.gdGameStore.write(new StringMaker().append(Integer.toString(this.shareArray[MUSIC])).append(SEPARATOR).append(Integer.toString(this.shareArray[SOUND])).toString());
    }
}

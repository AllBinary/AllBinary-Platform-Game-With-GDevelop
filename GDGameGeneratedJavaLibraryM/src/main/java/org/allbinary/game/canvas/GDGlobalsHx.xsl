<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17765" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18101" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="node18161" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="node18179" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="node18275" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="node18293" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18745" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node18830" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="node19447" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="node19507" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="node19531" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19603" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="node19710" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19780" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19865" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="node20113" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node20403" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="node20577" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="node20683" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="node20869" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="node20955" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.HighScoresHelper2;
import org.allbinary.game.score.HighScoresHelperBase;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GDGameGlobals extends GDGlobals {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDGameGlobals();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDGameGlobals;
    private static function get_instance() : GDGameGlobals { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDGameGlobals
    #else
    private static final instance : GDGameGlobals = new GDGameGlobals()
    #end
    ;
    public static function getInstance() : GDGameGlobals {
        return GDGameGlobals.instance;
    }

    public final logUtil : LogUtil;
    private final stringUtil : StringUtil;
    private final basicColorUtil : BasicColorUtil;
    private final smallBasicColorCacheFactory : SmallBasicColorCacheFactory;
    private final gameLayerStrings : GDGameLayerStrings;
    public final highScoresHelper : HighScoresHelperBase;
    public final NODE_106 : Int = 0;
    public final NODE_7074 : Int = 1;
    public final NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> : Int = 2;
    public final NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> : Int = 3;
    public final NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> : Int = 4;
    public final NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> : Int = 5;
    public final PARAM_NODE_17138 : Int = 6;
    public final PARAM_NODE_17140 : Int = 7;
    public final NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> : Int = 8;
    public final PARAM_NODE_17152 : Int = 9;
    public final PARAM_NODE_17154 : Int = 10;
    public final NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> : Int = 11;
    public final PARAM_NODE_17166 : Int = 12;
    public final PARAM_NODE_17169 : Int = 13;
    public final PARAM_NODE_17172 : Int = 14;
    public final NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> : Int = 15;
    public final PARAM_NODE_17184 : Int = 16;
    public final PARAM_NODE_17187 : Int = 17;
    public final PARAM_NODE_17190 : Int = 18;
    public final NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> : Int = 19;
    public final PARAM_NODE_17202 : Int = 20;
    public final PARAM_NODE_17205 : Int = 21;
    public final PARAM_NODE_17208 : Int = 22;
    public final NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> : Int = 23;
    public final PARAM_NODE_17220 : Int = 24;
    public final PARAM_NODE_17223 : Int = 25;
    public final PARAM_NODE_17226 : Int = 26;
    public final NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> : Int = 27;
    public final PARAM_NODE_17238 : Int = 28;
    public final PARAM_NODE_17241 : Int = 29;
    public final PARAM_NODE_17244 : Int = 30;
    public final NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> : Int = 31;
    public final PARAM_NODE_17256 : Int = 32;
    public final PARAM_NODE_17259 : Int = 33;
    public final PARAM_NODE_17262 : Int = 34;
    public final NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> : Int = 35;
    public final PARAM_NODE_17274 : Int = 36;
    public final PARAM_NODE_17277 : Int = 37;
    public final PARAM_NODE_17280 : Int = 38;
    public final NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> : Int = 39;
    public final PARAM_NODE_17292 : Int = 40;
    public final PARAM_NODE_17295 : Int = 41;
    public final PARAM_NODE_17298 : Int = 42;
    public final NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> : Int = 43;
    public final PARAM_NODE_17310 : Int = 44;
    public final PARAM_NODE_17313 : Int = 45;
    public final PARAM_NODE_17316 : Int = 46;
    public final NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> : Int = 47;
    public final PARAM_NODE_17328 : Int = 48;
    public final PARAM_NODE_17331 : Int = 49;
    public final PARAM_NODE_17334 : Int = 50;
    public final NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> : Int = 51;
    public final PARAM_NODE_17346 : Int = 52;
    public final PARAM_NODE_17349 : Int = 53;
    public final PARAM_NODE_17352 : Int = 54;
    public final NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> : Int = 55;
    public final NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> : Int = 56;
    public final NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> : Int = 57;
    public final NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> : Int = 58;
    public final PARAM_NODE_17429 : Int = 59;
    public final PARAM_NODE_17432 : Int = 60;
    public final PARAM_NODE_17435 : Int = 61;
    public final NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> : Int = 62;
    public final PARAM_NODE_17447 : Int = 63;
    public final PARAM_NODE_17450 : Int = 64;
    public final PARAM_NODE_17453 : Int = 65;
    public final NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> : Int = 66;
    public final NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> : Int = 67;
    public final PARAM_NODE_17474 : Int = 68;
    public final PARAM_NODE_17477 : Int = 69;
    public final PARAM_NODE_17480 : Int = 70;
    public final NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> : Int = 71;
    public final PARAM_NODE_17492 : Int = 72;
    public final PARAM_NODE_17495 : Int = 73;
    public final PARAM_NODE_17498 : Int = 74;
    public final NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> : Int = 75;
    public final NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> : Int = 76;
    public final PARAM_NODE_17519 : Int = 77;
    public final PARAM_NODE_17522 : Int = 78;
    public final PARAM_NODE_17525 : Int = 79;
    public final NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> : Int = 80;
    public final PARAM_NODE_17537 : Int = 81;
    public final PARAM_NODE_17540 : Int = 82;
    public final PARAM_NODE_17543 : Int = 83;
    public final NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> : Int = 84;
    public final NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> : Int = 85;
    public final PARAM_NODE_17564 : Int = 86;
    public final PARAM_NODE_17567 : Int = 87;
    public final PARAM_NODE_17570 : Int = 88;
    public final NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> : Int = 89;
    public final PARAM_NODE_17582 : Int = 90;
    public final PARAM_NODE_17585 : Int = 91;
    public final PARAM_NODE_17588 : Int = 92;
    public final NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> : Int = 93;
    public final NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> : Int = 94;
    public final NODE_17634 : Int = 95;
    public final PARAM_NODE_17642 : Int = 96;
    public final PARAM_NODE_17644 : Int = 97;
    public final PARAM_NODE_17647 : Int = 98;
    public final PARAM_NODE_17650 : Int = 99;
    public final PARAM_NODE_17653 : Int = 100;
    public final NODE_17658 : Int = 101;
    public final NODE_17688 : Int = 102;
    public final NODE_17699 : Int = 103;
    public final PARAM_NODE_17707 : Int = 104;
    public final PARAM_NODE_17709 : Int = 105;
    public final PARAM_NODE_17712 : Int = 106;
    public final PARAM_NODE_17715 : Int = 107;
    public final PARAM_NODE_17718 : Int = 108;
    public final NODE_17722 : Int = 109;
    public final NODE_17727 : Int = 110;
    public final PARAM_NODE_17735 : Int = 111;
    public final PARAM_NODE_17738 : Int = 112;
    public final PARAM_NODE_17741 : Int = 113;
    public final PARAM_NODE_17744 : Int = 114;
    public final NODE_17748 : Int = 115;
    public final PARAM_NODE_17756 : Int = 116;
    public final PARAM_NODE_17759 : Int = 117;
    public final PARAM_NODE_17762 : Int = 118;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node17765"/><xsl:text> : Int = 119;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    public final NODE_17773 : Int = 120;
    public final NODE_17778 : Int = 121;
    public final PARAM_NODE_17786 : Int = 122;
    public final PARAM_NODE_17789 : Int = 123;
    public final PARAM_NODE_17792 : Int = 124;
    public final NODE_17801 : Int = 125;
    public final NODE_17831 : Int = 126;
    public final NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> : Int = 127;
    public final PARAM_NODE_17844 : Int = 128;
    public final PARAM_NODE_17846 : Int = 129;
    public final PARAM_NODE_17849 : Int = 130;
    public final PARAM_NODE_17852 : Int = 131;
    public final PARAM_NODE_17855 : Int = 132;
    public final NODE_17859 : Int = 133;
    public final NODE_17864 : Int = 134;
    public final PARAM_NODE_17872 : Int = 135;
    public final PARAM_NODE_17875 : Int = 136;
    public final PARAM_NODE_17878 : Int = 137;
    public final PARAM_NODE_17881 : Int = 138;
    public final NODE_17885 : Int = 139;
    public final PARAM_NODE_17893 : Int = 140;
    public final PARAM_NODE_17896 : Int = 141;
    public final PARAM_NODE_17899 : Int = 142;
    public final PARAM_NODE_17902 : Int = 143;
    public final NODE_17910 : Int = 144;
    public final NODE_17915 : Int = 145;
    public final PARAM_NODE_17923 : Int = 146;
    public final PARAM_NODE_17926 : Int = 147;
    public final PARAM_NODE_17929 : Int = 148;
    public final NODE_17933 : Int = 149;
    public final PARAM_NODE_17941 : Int = 150;
    public final PARAM_NODE_17944 : Int = 151;
    public final PARAM_NODE_17947 : Int = 152;
    public final NODE_17956 : Int = 153;
    public final NODE_17961 : Int = 154;
    public final NODE_17979 : Int = 155;
    public final NODE_17981 : Int = 156;
    public final NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> : Int = 157;
    public final PARAM_NODE_18013 : Int = 158;
    public final PARAM_NODE_18015 : Int = 159;
    public final PARAM_NODE_18018 : Int = 160;
    public final PARAM_NODE_18021 : Int = 161;
    public final PARAM_NODE_18024 : Int = 162;
    public final NODE_18027 : Int = 163;
    public final PARAM_NODE_18035 : Int = 164;
    public final PARAM_NODE_18038 : Int = 165;
    public final PARAM_NODE_18041 : Int = 166;
    public final NODE_18045 : Int = 167;
    public final PARAM_NODE_18053 : Int = 168;
    public final PARAM_NODE_18055 : Int = 169;
    public final PARAM_NODE_18058 : Int = 170;
    public final PARAM_NODE_18061 : Int = 171;
    public final PARAM_NODE_18064 : Int = 172;
    public final NODE_18067 : Int = 173;
    public final PARAM_NODE_18075 : Int = 174;
    public final PARAM_NODE_18078 : Int = 175;
    public final PARAM_NODE_18081 : Int = 176;
    public final NODE_18085 : Int = 177;
    public final PARAM_NODE_18093 : Int = 178;
    public final PARAM_NODE_18095 : Int = 179;
    public final PARAM_NODE_18098 : Int = 180;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18101"/><xsl:text> : Int = 181;
    public final PARAM_NODE_18104 : Int = 182;
    public final NODE_18107 : Int = 183;
    public final PARAM_NODE_18115 : Int = 184;
    public final PARAM_NODE_18118 : Int = 185;
    public final PARAM_NODE_18121 : Int = 186;
    public final NODE_18127 : Int = 187;
    public final NODE_18132 : Int = 188;
    public final PARAM_NODE_18140 : Int = 189;
    public final PARAM_NODE_18143 : Int = 190;
    public final PARAM_NODE_18146 : Int = 191;
    public final NODE_18150 : Int = 192;
    public final PARAM_NODE_18158 : Int = 193;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18161"/><xsl:text> : Int = 194;
    public final PARAM_NODE_18164 : Int = 195;
    public final NODE_18168 : Int = 196;
    public final PARAM_NODE_18176 : Int = 197;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18179"/><xsl:text> : Int = 198;
    public final PARAM_NODE_18182 : Int = 199;
    public final NODE_18188 : Int = 200;
    public final NODE_18211 : Int = 201;
    public final NODE_18241 : Int = 202;
    public final NODE_18246 : Int = 203;
    public final NODE_18264 : Int = 204;
    public final PARAM_NODE_18272 : Int = 205;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18275"/><xsl:text> : Int = 206;
    public final PARAM_NODE_18278 : Int = 207;
    public final NODE_18282 : Int = 208;
    public final PARAM_NODE_18290 : Int = 209;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18293"/><xsl:text> : Int = 210;
    public final PARAM_NODE_18296 : Int = 211;
    public final NODE_18301 : Int = 212;
    public final NODE_18306 : Int = 213;
    public final NODE_18324 : Int = 214;
    public final PARAM_NODE_18332 : Int = 215;
    public final PARAM_NODE_18334 : Int = 216;
    public final NODE_18338 : Int = 217;
    public final PARAM_NODE_18346 : Int = 218;
    public final NODE_18350 : Int = 219;
    public final PARAM_NODE_18358 : Int = 220;
    public final NODE_18362 : Int = 221;
    public final PARAM_NODE_18370 : Int = 222;
    public final NODE_18375 : Int = 223;
    public final NODE_18380 : Int = 224;
    public final NODE_18397 : Int = 225;
    public final NODE_18402 : Int = 226;
    public final PARAM_NODE_18410 : Int = 227;
    public final PARAM_NODE_18413 : Int = 228;
    public final PARAM_NODE_18416 : Int = 229;
    public final NODE_18420 : Int = 230;
    public final PARAM_NODE_18428 : Int = 231;
    public final PARAM_NODE_18431 : Int = 232;
    public final PARAM_NODE_18434 : Int = 233;
    public final NODE_18438 : Int = 234;
    public final PARAM_NODE_18446 : Int = 235;
    public final PARAM_NODE_18449 : Int = 236;
    public final PARAM_NODE_18452 : Int = 237;
    public final NODE_18456 : Int = 238;
    public final NODE_18461 : Int = 239;
    public final NODE_18463 : Int = 240;
    public final NODE_18481 : Int = 241;
    public final NODE_18506 : Int = 242;
    public final PARAM_NODE_18514 : Int = 243;
    public final PARAM_NODE_18516 : Int = 244;
    public final PARAM_NODE_18519 : Int = 245;
    public final PARAM_NODE_18522 : Int = 246;
    public final PARAM_NODE_18525 : Int = 247;
    public final NODE_18528 : Int = 248;
    public final PARAM_NODE_18536 : Int = 249;
    public final PARAM_NODE_18539 : Int = 250;
    public final PARAM_NODE_18542 : Int = 251;
    public final NODE_18551 : Int = 252;
    public final NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> : Int = 253;
    public final PARAM_NODE_18564 : Int = 254;
    public final PARAM_NODE_18567 : Int = 255;
    public final PARAM_NODE_18570 : Int = 256;
    public final NODE_18574 : Int = 257;
    public final PARAM_NODE_18582 : Int = 258;
    public final PARAM_NODE_18585 : Int = 259;
    public final PARAM_NODE_18588 : Int = 260;
    public final NODE_18592 : Int = 261;
    public final PARAM_NODE_18600 : Int = 262;
    public final PARAM_NODE_18603 : Int = 263;
    public final PARAM_NODE_18606 : Int = 264;
    public final NODE_18610 : Int = 265;
    public final NODE_18615 : Int = 266;
    public final NODE_18617 : Int = 267;
    public final NODE_18635 : Int = 268;
    public final NODE_18660 : Int = 269;
    public final PARAM_NODE_18668 : Int = 270;
    public final PARAM_NODE_18670 : Int = 271;
    public final PARAM_NODE_18673 : Int = 272;
    public final PARAM_NODE_18676 : Int = 273;
    public final PARAM_NODE_18679 : Int = 274;
    public final NODE_18682 : Int = 275;
    public final PARAM_NODE_18690 : Int = 276;
    public final PARAM_NODE_18693 : Int = 277;
    public final PARAM_NODE_18696 : Int = 278;
    public final NODE_18701 : Int = 279;
    public final NODE_18711 : Int = 280;
    public final NODE_18716 : Int = 281;
    public final PARAM_NODE_18724 : Int = 282;
    public final PARAM_NODE_18727 : Int = 283;
    public final PARAM_NODE_18730 : Int = 284;
    public final NODE_18734 : Int = 285;
    public final PARAM_NODE_18742 : Int = 286;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18745"/><xsl:text> : Int = 287;
    public final PARAM_NODE_18748 : Int = 288;
    public final NODE_18752 : Int = 289;
    public final PARAM_NODE_18760 : Int = 290;
    public final PARAM_NODE_18763 : Int = 291;
    public final PARAM_NODE_18766 : Int = 292;
    public final NODE_18770 : Int = 293;
    public final NODE_18775 : Int = 294;
    public final NODE_18777 : Int = 295;
    public final NODE_18795 : Int = 296;
    public final NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> : Int = 297;
    public final PARAM_NODE_18828 : Int = 298;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node18830"/><xsl:text> : Int = 299;
    public final PARAM_NODE_18833 : Int = 300;
    public final PARAM_NODE_18836 : Int = 301;
    public final PARAM_NODE_18839 : Int = 302;
    public final NODE_18842 : Int = 303;
    public final PARAM_NODE_18850 : Int = 304;
    public final PARAM_NODE_18853 : Int = 305;
    public final PARAM_NODE_18856 : Int = 306;
    public final NODE_18860 : Int = 307;
    public final PARAM_NODE_18868 : Int = 308;
    public final PARAM_NODE_18870 : Int = 309;
    public final PARAM_NODE_18873 : Int = 310;
    public final PARAM_NODE_18876 : Int = 311;
    public final PARAM_NODE_18879 : Int = 312;
    public final PARAM_NODE_18882 : Int = 313;
    public final NODE_18890 : Int = 314;
    public final NODE_18895 : Int = 315;
    public final PARAM_NODE_18903 : Int = 316;
    public final PARAM_NODE_18905 : Int = 317;
    public final NODE_18909 : Int = 318;
    public final PARAM_NODE_18917 : Int = 319;
    public final PARAM_NODE_18919 : Int = 320;
    public final PARAM_NODE_18922 : Int = 321;
    public final PARAM_NODE_18925 : Int = 322;
    public final PARAM_NODE_18928 : Int = 323;
    public final PARAM_NODE_18931 : Int = 324;
    public final NODE_18935 : Int = 325;
    public final NODE_18965 : Int = 326;
    public final NODE_18970 : Int = 327;
    public final NODE_18975 : Int = 328;
    public final NODE_18993 : Int = 329;
    public final PARAM_NODE_19001 : Int = 330;
    public final PARAM_NODE_19004 : Int = 331;
    public final PARAM_NODE_19007 : Int = 332;
    public final NODE_19011 : Int = 333;
    public final PARAM_NODE_19019 : Int = 334;
    public final PARAM_NODE_19022 : Int = 335;
    public final PARAM_NODE_19025 : Int = 336;
    public final NODE_19029 : Int = 337;
    public final NODE_19034 : Int = 338;
    public final NODE_19052 : Int = 339;
    public final PARAM_NODE_19060 : Int = 340;
    public final PARAM_NODE_19063 : Int = 341;
    public final PARAM_NODE_19066 : Int = 342;
    public final NODE_19072 : Int = 343;
    public final NODE_19077 : Int = 344;
    public final NODE_19095 : Int = 345;
    public final PARAM_NODE_19103 : Int = 346;
    public final PARAM_NODE_19106 : Int = 347;
    public final PARAM_NODE_19109 : Int = 348;
    public final NODE_19113 : Int = 349;
    public final PARAM_NODE_19121 : Int = 350;
    public final PARAM_NODE_19124 : Int = 351;
    public final PARAM_NODE_19127 : Int = 352;
    public final NODE_19136 : Int = 353;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    public final NODE_19166 : Int = 354;
    public final NODE_19171 : Int = 355;
    public final NODE_19190 : Int = 356;
    public final PARAM_NODE_19198 : Int = 357;
    public final PARAM_NODE_19201 : Int = 358;
    public final NODE_19206 : Int = 359;
    public final NODE_19236 : Int = 360;
    public final NODE_19241 : Int = 361;
    public final NODE_19259 : Int = 362;
    public final PARAM_NODE_19267 : Int = 363;
    public final PARAM_NODE_19270 : Int = 364;
    public final PARAM_NODE_19273 : Int = 365;
    public final NODE_19277 : Int = 366;
    public final PARAM_NODE_19285 : Int = 367;
    public final PARAM_NODE_19288 : Int = 368;
    public final PARAM_NODE_19291 : Int = 369;
    public final NODE_19296 : Int = 370;
    public final NODE_19301 : Int = 371;
    public final NODE_19319 : Int = 372;
    public final PARAM_NODE_19327 : Int = 373;
    public final PARAM_NODE_19330 : Int = 374;
    public final PARAM_NODE_19333 : Int = 375;
    public final NODE_19337 : Int = 376;
    public final PARAM_NODE_19345 : Int = 377;
    public final PARAM_NODE_19348 : Int = 378;
    public final PARAM_NODE_19351 : Int = 379;
    public final NODE_19356 : Int = 380;
    public final NODE_19361 : Int = 381;
    public final NODE_19379 : Int = 382;
    public final PARAM_NODE_19387 : Int = 383;
    public final PARAM_NODE_19390 : Int = 384;
    public final PARAM_NODE_19393 : Int = 385;
    public final NODE_19397 : Int = 386;
    public final PARAM_NODE_19405 : Int = 387;
    public final PARAM_NODE_19408 : Int = 388;
    public final PARAM_NODE_19411 : Int = 389;
    public final NODE_19416 : Int = 390;
    public final NODE_19421 : Int = 391;
    public final NODE_19439 : Int = 392;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19447"/><xsl:text> : Int = 393;
    public final PARAM_NODE_19450 : Int = 394;
    public final PARAM_NODE_19453 : Int = 395;
    public final NODE_19457 : Int = 396;
    public final PARAM_NODE_19465 : Int = 397;
    public final PARAM_NODE_19468 : Int = 398;
    public final PARAM_NODE_19471 : Int = 399;
    public final NODE_19476 : Int = 400;
    public final NODE_19481 : Int = 401;
    public final NODE_19499 : Int = 402;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19507"/><xsl:text> : Int = 403;
    public final PARAM_NODE_19510 : Int = 404;
    public final PARAM_NODE_19513 : Int = 405;
    public final NODE_19517 : Int = 406;
    public final PARAM_NODE_19525 : Int = 407;
    public final PARAM_NODE_19528 : Int = 408;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19531"/><xsl:text> : Int = 409;
    public final NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> : Int = 410;
    public final NODE_19559 : Int = 411;
    public final NODE_19564 : Int = 412;
    public final NODE_19578 : Int = 413;
    public final PARAM_NODE_19586 : Int = 414;
    public final PARAM_NODE_19588 : Int = 415;
    public final NODE_19592 : Int = 416;
    public final PARAM_NODE_19600 : Int = 417;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19603"/><xsl:text> : Int = 418;
    public final NODE_19606 : Int = 419;
    public final PARAM_NODE_19614 : Int = 420;
    public final PARAM_NODE_19617 : Int = 421;
    public final NODE_19620 : Int = 422;
    public final PARAM_NODE_19628 : Int = 423;
    public final PARAM_NODE_19631 : Int = 424;
    public final NODE_19634 : Int = 425;
    public final PARAM_NODE_19642 : Int = 426;
    public final PARAM_NODE_19645 : Int = 427;
    public final PARAM_NODE_19648 : Int = 428;
    public final NODE_19652 : Int = 429;
    public final NODE_19657 : Int = 430;
    public final NODE_19676 : Int = 431;
    public final NODE_19681 : Int = 432;
    public final NODE_19699 : Int = 433;
    public final PARAM_NODE_19707 : Int = 434;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19710"/><xsl:text> : Int = 435;
    public final PARAM_NODE_19713 : Int = 436;
    public final NODE_19719 : Int = 437;
    public final NODE_19724 : Int = 438;
    public final NODE_19743 : Int = 439;
    public final NODE_19748 : Int = 440;
    public final NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> : Int = 441;
    public final PARAM_NODE_19774 : Int = 442;
    public final PARAM_NODE_19777 : Int = 443;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19780"/><xsl:text> : Int = 444;
    public final NODE_19786 : Int = 445;
    public final NODE_19791 : Int = 446;
    public final NODE_19810 : Int = 447;
    public final NODE_19815 : Int = 448;
    public final NODE_19833 : Int = 449;
    public final PARAM_NODE_19841 : Int = 450;
    public final PARAM_NODE_19843 : Int = 451;
    public final PARAM_NODE_19846 : Int = 452;
    public final PARAM_NODE_19849 : Int = 453;
    public final PARAM_NODE_19852 : Int = 454;
    public final NODE_19855 : Int = 455;
    public final PARAM_NODE_19863 : Int = 456;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node19865"/><xsl:text> : Int = 457;
    public final PARAM_NODE_19868 : Int = 458;
    public final PARAM_NODE_19871 : Int = 459;
    public final PARAM_NODE_19874 : Int = 460;
    public final PARAM_NODE_19877 : Int = 461;
    public final NODE_19883 : Int = 462;
    public final NODE_19906 : Int = 463;
    public final NODE_19911 : Int = 464;
    public final NODE_19925 : Int = 465;
    public final NODE_19930 : Int = 466;
    public final NODE_19948 : Int = 467;
    public final PARAM_NODE_19956 : Int = 468;
    public final PARAM_NODE_19959 : Int = 469;
    public final PARAM_NODE_19962 : Int = 470;
    public final NODE_19968 : Int = 471;
    public final NODE_19973 : Int = 472;
    public final NODE_19987 : Int = 473;
    public final NODE_19992 : Int = 474;
    public final NODE_20010 : Int = 475;
    public final PARAM_NODE_20018 : Int = 476;
    public final PARAM_NODE_20021 : Int = 477;
    public final PARAM_NODE_20024 : Int = 478;
    public final NODE_20030 : Int = 479;
    public final NODE_20035 : Int = 480;
    public final NODE_20049 : Int = 481;
    public final NODE_20054 : Int = 482;
    public final NODE_20072 : Int = 483;
    public final PARAM_NODE_20080 : Int = 484;
    public final PARAM_NODE_20082 : Int = 485;
    public final PARAM_NODE_20085 : Int = 486;
    public final PARAM_NODE_20088 : Int = 487;
    public final PARAM_NODE_20091 : Int = 488;
    public final NODE_20094 : Int = 489;
    public final PARAM_NODE_20102 : Int = 490;
    public final PARAM_NODE_20104 : Int = 491;
    public final PARAM_NODE_20107 : Int = 492;
    public final PARAM_NODE_20110 : Int = 493;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node20113"/><xsl:text> : Int = 494;
    public final PARAM_NODE_20116 : Int = 495;
    public final NODE_20121 : Int = 496;
    public final NODE_20144 : Int = 497;
    public final NODE_20149 : Int = 498;
    public final NODE_20168 : Int = 499;
    public final PARAM_NODE_20176 : Int = 500;
    public final PARAM_NODE_20179 : Int = 501;
    public final NODE_20182 : Int = 502;
    public final PARAM_NODE_20190 : Int = 503;
    public final PARAM_NODE_20193 : Int = 504;
    public final NODE_20196 : Int = 505;
    public final PARAM_NODE_20204 : Int = 506;
    public final PARAM_NODE_20207 : Int = 507;
    public final PARAM_NODE_20210 : Int = 508;
    public final NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> : Int = 509;
    public final PARAM_NODE_20222 : Int = 510;
    public final PARAM_NODE_20225 : Int = 511;
    public final PARAM_NODE_20228 : Int = 512;
    public final NODE_20232 : Int = 513;
    public final PARAM_NODE_20240 : Int = 514;
    public final PARAM_NODE_20242 : Int = 515;
    public final PARAM_NODE_20245 : Int = 516;
    public final PARAM_NODE_20248 : Int = 517;
    public final PARAM_NODE_20251 : Int = 518;
    public final PARAM_NODE_20254 : Int = 519;
    public final NODE_20258 : Int = 520;
    public final NODE_20263 : Int = 521;
    public final NODE_20282 : Int = 522;
    public final PARAM_NODE_20290 : Int = 523;
    public final PARAM_NODE_20293 : Int = 524;
    public final NODE_20296 : Int = 525;
    public final PARAM_NODE_20304 : Int = 526;
    public final PARAM_NODE_20307 : Int = 527;
    public final NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> : Int = 528;
    public final PARAM_NODE_20318 : Int = 529;
    public final PARAM_NODE_20321 : Int = 530;
    public final PARAM_NODE_20324 : Int = 531;
    public final NODE_20328 : Int = 532;
    public final PARAM_NODE_20336 : Int = 533;
    public final PARAM_NODE_20338 : Int = 534;
    public final PARAM_NODE_20341 : Int = 535;
    public final PARAM_NODE_20344 : Int = 536;
    public final PARAM_NODE_20347 : Int = 537;
    public final PARAM_NODE_20350 : Int = 538;
    public final NODE_20354 : Int = 539;
    public final NODE_20359 : Int = 540;
    public final NODE_20378 : Int = 541;
    public final PARAM_NODE_20386 : Int = 542;
    public final PARAM_NODE_20389 : Int = 543;
    public final NODE_20392 : Int = 544;
    public final PARAM_NODE_20400 : Int = 545;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node20403"/><xsl:text> : Int = 546;
    public final NODE_20406 : Int = 547;
    public final PARAM_NODE_20414 : Int = 548;
    public final PARAM_NODE_20416 : Int = 549;
    public final PARAM_NODE_20419 : Int = 550;
    public final PARAM_NODE_20422 : Int = 551;
    public final PARAM_NODE_20425 : Int = 552;
    public final PARAM_NODE_20428 : Int = 553;
    public final NODE_20432 : Int = 554;
    public final NODE_20437 : Int = 555;
    public final PARAM_NODE_20445 : Int = 556;
    public final PARAM_NODE_20448 : Int = 557;
    public final PARAM_NODE_20451 : Int = 558;
    public final NODE_20455 : Int = 559;
    public final NODE_20460 : Int = 560;
    public final NODE_20478 : Int = 561;
    public final PARAM_NODE_20486 : Int = 562;
    public final PARAM_NODE_20489 : Int = 563;
    public final NODE_20497 : Int = 564;
    public final NODE_20520 : Int = 565;
    public final NODE_20525 : Int = 566;
    public final PARAM_NODE_20533 : Int = 567;
    public final PARAM_NODE_20536 : Int = 568;
    public final PARAM_NODE_20539 : Int = 569;
    public final NODE_20543 : Int = 570;
    public final NODE_20548 : Int = 571;
    public final NODE_20566 : Int = 572;
    public final PARAM_NODE_20574 : Int = 573;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node20577"/><xsl:text> : Int = 574;
    public final NODE_20580 : Int = 575;
    public final PARAM_NODE_20588 : Int = 576;
    public final PARAM_NODE_20591 : Int = 577;
    public final PARAM_NODE_20594 : Int = 578;
    public final NODE_20603 : Int = 579;
    public final NODE_20608 : Int = 580;
    public final NODE_20627 : Int = 581;
    public final PARAM_NODE_20635 : Int = 582;
    public final PARAM_NODE_20638 : Int = 583;
    public final NODE_20641 : Int = 584;
    public final PARAM_NODE_20649 : Int = 585;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    public final PARAM_NODE_20652 : Int = 586;
    public final NODE_20655 : Int = 587;
    public final PARAM_NODE_20663 : Int = 588;
    public final PARAM_NODE_20666 : Int = 589;
    public final PARAM_NODE_20669 : Int = 590;
    public final NODE_20673 : Int = 591;
    public final PARAM_NODE_20681 : Int = 592;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node20683"/><xsl:text> : Int = 593;
    public final PARAM_NODE_20686 : Int = 594;
    public final PARAM_NODE_20689 : Int = 595;
    public final PARAM_NODE_20692 : Int = 596;
    public final PARAM_NODE_20695 : Int = 597;
    public final NODE_20699 : Int = 598;
    public final NODE_20722 : Int = 599;
    public final NODE_20727 : Int = 600;
    public final NODE_20744 : Int = 601;
    public final NODE_20749 : Int = 602;
    public final NODE_20767 : Int = 603;
    public final PARAM_NODE_20775 : Int = 604;
    public final PARAM_NODE_20777 : Int = 605;
    public final PARAM_NODE_20780 : Int = 606;
    public final PARAM_NODE_20783 : Int = 607;
    public final PARAM_NODE_20786 : Int = 608;
    public final NODE_20789 : Int = 609;
    public final PARAM_NODE_20797 : Int = 610;
    public final PARAM_NODE_20799 : Int = 611;
    public final NODE_20805 : Int = 612;
    public final NODE_20810 : Int = 613;
    public final PARAM_NODE_20818 : Int = 614;
    public final PARAM_NODE_20821 : Int = 615;
    public final PARAM_NODE_20824 : Int = 616;
    public final NODE_20828 : Int = 617;
    public final NODE_20833 : Int = 618;
    public final NODE_20847 : Int = 619;
    public final PARAM_NODE_20855 : Int = 620;
    public final PARAM_NODE_20857 : Int = 621;
    public final PARAM_NODE_20860 : Int = 622;
    public final PARAM_NODE_20863 : Int = 623;
    public final PARAM_NODE_20866 : Int = 624;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node20869"/><xsl:text> : Int = 625;
    public final NODE_20877 : Int = 626;
    public final NODE_20882 : Int = 627;
    public final NODE_20901 : Int = 628;
    public final PARAM_NODE_20909 : Int = 629;
    public final PARAM_NODE_20912 : Int = 630;
    public final NODE_20915 : Int = 631;
    public final PARAM_NODE_20923 : Int = 632;
    public final PARAM_NODE_20926 : Int = 633;
    public final NODE_20929 : Int = 634;
    public final PARAM_NODE_20937 : Int = 635;
    public final PARAM_NODE_20940 : Int = 636;
    public final PARAM_NODE_20943 : Int = 637;
    public final NODE_20947 : Int = 638;
    public final PARAM_NODE_</xsl:text><xsl:value-of select="$node20955"/><xsl:text> : Int = 639;
    public final PARAM_NODE_20958 : Int = 640;
    public final PARAM_NODE_20961 : Int = 641;
    public final NODE_20965 : Int = 642;
    public final PARAM_NODE_20973 : Int = 643;
    public final PARAM_NODE_20975 : Int = 644;
    public final PARAM_NODE_20978 : Int = 645;
    public final PARAM_NODE_20981 : Int = 646;
    public final PARAM_NODE_20984 : Int = 647;
    public final PARAM_NODE_20987 : Int = 648;
    public final NODE_20991 : Int = 649;
    public final NODE_21014 : Int = 650;
    public final NODE_21019 : Int = 651;
    public final NODE_21037 : Int = 652;
    public final PARAM_NODE_21045 : Int = 653;
    public final PARAM_NODE_21047 : Int = 654;
    public final PARAM_NODE_21050 : Int = 655;
    public final NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> : Int = 656;
    public final PARAM_NODE_21061 : Int = 657;
    public final PARAM_NODE_21064 : Int = 658;
    public final PARAM_NODE_21067 : Int = 659;
    public final NODE_21072 : Int = 660;
    public final NODE_21095 : Int = 661;
    public final NODE_21100 : Int = 662;
    public final PARAM_NODE_21108 : Int = 663;
    public final PARAM_NODE_21111 : Int = 664;
    public final PARAM_NODE_21114 : Int = 665;
    public final NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> : Int = 666;
    public final NODE_21142 : Int = 667;
    public final NODE_21172 : Int = 668;
    public final NODE_21177 : Int = 669;
    public final NODE_21179 : Int = 670;
    public final NODE_21198 : Int = 671;
    public final NODE_21224 : Int = 672;
    public final PARAM_NODE_21232 : Int = 673;
    public final PARAM_NODE_21234 : Int = 674;
    public final PARAM_NODE_21237 : Int = 675;
    public final NODE_21241 : Int = 676;
    public final NODE_21267 : Int = 677;
    public final NODE_21272 : Int = 678;
    public final PARAM_NODE_21280 : Int = 679;
    public final PARAM_NODE_21283 : Int = 680;
    public final PARAM_NODE_21286 : Int = 681;
    public final NODE_21290 : Int = 682;
    public final PARAM_NODE_21298 : Int = 683;
    public final PARAM_NODE_21301 : Int = 684;
    public final PARAM_NODE_21304 : Int = 685;
    public final NODE_22250 : Int = 686;
    public final NODE_22255 : Int = 687;
    public final NODE_22266 : Int = 688;
    public final PARAM_NODE_22274 : Int = 689;
    public final PARAM_NODE_22277 : Int = 690;
    public final PARAM_NODE_22280 : Int = 691;
    public final NODE_22284 : Int = 692;
    public final PARAM_NODE_22292 : Int = 693;
    public final PARAM_NODE_22295 : Int = 694;
    public final PARAM_NODE_22298 : Int = 695;
    public final NODE_22302 : Int = 696;
    public final PARAM_NODE_22310 : Int = 697;
    public final PARAM_NODE_22313 : Int = 698;
    public final PARAM_NODE_22316 : Int = 699;
    public final NODE_22320 : Int = 700;
    public final PARAM_NODE_22328 : Int = 701;
    public final PARAM_NODE_22331 : Int = 702;
    public final PARAM_NODE_22334 : Int = 703;
    public final NODE_22338 : Int = 704;
    public final PARAM_NODE_22346 : Int = 705;
    public final PARAM_NODE_22349 : Int = 706;
    public final PARAM_NODE_22352 : Int = 707;
    public final NODE_22357 : Int = 708;
    public final NODE_22387 : Int = 709;
    public final NODE_22392 : Int = 710;
    public final NODE_22406 : Int = 711;
    public final PARAM_NODE_22414 : Int = 712;
    public final PARAM_NODE_22416 : Int = 713;
    public final PARAM_NODE_22419 : Int = 714;
    public final NODE_22424 : Int = 715;
    public final NODE_22429 : Int = 716;
    public final NODE_22440 : Int = 717;
    public final PARAM_NODE_22448 : Int = 718;
    public final PARAM_NODE_22450 : Int = 719;
    public final PARAM_NODE_22453 : Int = 720;
    private final MAX_NODES : Int = 721;
    public final nodeArray : haxe.ds.Vector&lt;GDNode&gt;;
    public final channelSoundArray : haxe.ds.Vector&lt;BasicArrayList&gt;;
    public final SPRITE : String = "Sprite";
    public final TEXTOBJECT__TEXT : String = "TextObject::Text";
    public var eventListenerInterfaceLastPoint : GDMotionGestureEventListener;
    public var scoreLong : haxe.Int64;
    public var difficultyNominator : Int;
    public var defaultDenominator : Int;
    public var controlsTimeoutTime : haxe.Int64;
    public var player_hold_num0_key : String;
    public var player_turnright_key : String;
    public var player_turnleft_key : String;
    public final tempGameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;;
    public final creationIndex : haxe.ds.Vector&lt;Int&gt;;
    private final layerManagerEventListener : LayerManagerEventListener;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.basicColorUtil = BasicColorUtil.getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
        this.gameLayerStrings = GDGameLayerStrings.getInstance();
        this.highScoresHelper = new HighScoresHelper2();
        this.nodeArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.MAX_NODES) null]);
        this.channelSoundArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...16) null]);
        this.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
        this.scoreLong = 0;
        this.difficultyNominator = 1000;
        this.defaultDenominator = 1000;
        this.controlsTimeoutTime = haxe.Int64.ofInt(-1);
        this.player_hold_num0_key = this.stringUtil.EMPTY_STRING;
        this.player_turnright_key = this.stringUtil.EMPTY_STRING;
        this.player_turnleft_key = this.stringUtil.EMPTY_STRING;
        this.tempGameLayerArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...51) null]);
        this.creationIndex = haxe.ds.Vector.fromArrayCopy([for (index in 0...26) 0]);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        final size : Int = this.channelSoundArray.length;
        for (index in 0...size) {
            this.channelSoundArray[index] = new BasicArrayListD();
        }
        final layerManagerEventHandler : LayerManagerEventHandler = LayerManagerEventHandler.getInstance();
        this.layerManagerEventListener = new GDGG_GlobalsLayerManagerEventLis_0ynoohc(this, this);
        layerManagerEventHandler.addListener(this.layerManagerEventListener);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }

    public function layerManagerEventListenerRemove(layerInterface : AllBinaryLayer) : Void {
    }

    public function reset() : Void {
    }

    public function VariableString(string : String) : String {
        return string;
    }

}
// GD_MODULE GDGG_GlobalsLayerManagerEventLis_0ynoohc
/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.animation.text.CustomTextAnimation;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.layer.GDGameLayerStrings;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
import org.allbinary.game.layer.behavior.GDBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.HighScoresHelper2;
import org.allbinary.game.score.HighScoresHelperBase;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.event.LayerManagerEvent;
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.layer.event.LayerManagerEventListener;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.Sound;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

@:allow(org.allbinary.game.canvas) class GDGG_GlobalsLayerManagerEventLis_0ynoohc extends LayerManagerEventListener {
    public var jouter : GDGameGlobals;
    private final gdGameGlobals : GDGameGlobals;
    public function new(jouter : GDGameGlobals, gdGameGlobals : GDGameGlobals) {
        super();
        this.jouter = jouter;
        this.gdGameGlobals = gdGameGlobals;
    }

    // throws Exception
    public override function onDeleteLayerManagerEvent(layerManagerEvent : LayerManagerEvent) : Void {
        final layerInterface : AllBinaryLayer = layerManagerEvent.getLayerInterface();
        this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface);
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>

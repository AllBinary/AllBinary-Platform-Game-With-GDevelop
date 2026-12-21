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
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:template match="/">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12090"/>
<xsl:call-template name="part24179"/>
<xsl:call-template name="part36259"/>
<xsl:call-template name="part48416"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        













class GDGameLayerStrings;
class GDGameLayer;

class GDNode;





class HighScoresHelper2;
class HighScoresHelperBase;

class SmallBasicColorCacheFactory;
class BasicColorUtil;





class GDMotionGestureEventListener;
class AllBinaryLayer;
class LayerManagerEvent;
class LayerManagerEventHandler;
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;
class StringUtil;




class LogUtil;



class BasicArrayList;
class BasicArrayListD;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDGlobals.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
class GDGameGlobals: public GDGlobals {

    private: static GDGameGlobals* instance_owner();
    private: static GDGameGlobals* instance;

    public: static GDGameGlobals* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: StringUtil* stringUtil;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: GDGameLayerStrings* gameLayerStrings;

    public: HighScoresHelperBase* highScoresHelper;

    public: const int32_t NODE_106 = 0;

    public: const int32_t NODE_7074 = 1;

    public: const int32_t NODE_17091 = 2;

    public: const int32_t NODE_17114 = 3;

    public: const int32_t NODE_17119 = 4;

    public: const int32_t NODE_17130 = 5;

    public: const int32_t PARAM_NODE_17138 = 6;

    public: const int32_t PARAM_NODE_17140 = 7;

    public: const int32_t NODE_17144 = 8;

    public: const int32_t PARAM_NODE_17152 = 9;

    public: const int32_t PARAM_NODE_17154 = 10;

    public: const int32_t NODE_17158 = 11;

    public: const int32_t PARAM_NODE_17166 = 12;

    public: const int32_t PARAM_NODE_17169 = 13;

    public: const int32_t PARAM_NODE_17172 = 14;

    public: const int32_t NODE_17176 = 15;

    public: const int32_t PARAM_NODE_17184 = 16;

    public: const int32_t PARAM_NODE_17187 = 17;

    public: const int32_t PARAM_NODE_17190 = 18;

    public: const int32_t NODE_17194 = 19;

    public: const int32_t PARAM_NODE_17202 = 20;

    public: const int32_t PARAM_NODE_17205 = 21;

    public: const int32_t PARAM_NODE_17208 = 22;

    public: const int32_t NODE_17212 = 23;

    public: const int32_t PARAM_NODE_17220 = 24;

    public: const int32_t PARAM_NODE_17223 = 25;

    public: const int32_t PARAM_NODE_17226 = 26;

    public: const int32_t NODE_17230 = 27;

    public: const int32_t PARAM_NODE_17238 = 28;

    public: const int32_t PARAM_NODE_17241 = 29;

    public: const int32_t PARAM_NODE_17244 = 30;

    public: const int32_t NODE_17248 = 31;

    public: const int32_t PARAM_NODE_17256 = 32;

    public: const int32_t PARAM_NODE_17259 = 33;

    public: const int32_t PARAM_NODE_17262 = 34;

    public: const int32_t NODE_17266 = 35;

    public: const int32_t PARAM_NODE_17274 = 36;

    public: const int32_t PARAM_NODE_17277 = 37;

    public: const int32_t PARAM_NODE_17280 = 38;

    public: const int32_t NODE_17284 = 39;

    public: const int32_t PARAM_NODE_17292 = 40;

    public: const int32_t PARAM_NODE_17295 = 41;

    public: const int32_t PARAM_NODE_17298 = 42;

    public: const int32_t NODE_17302 = 43;

    public: const int32_t PARAM_NODE_17310 = 44;

    public: const int32_t PARAM_NODE_17313 = 45;

    public: const int32_t PARAM_NODE_17316 = 46;

    public: const int32_t NODE_17320 = 47;

    public: const int32_t PARAM_NODE_17328 = 48;

    public: const int32_t PARAM_NODE_17331 = 49;

    public: const int32_t PARAM_NODE_17334 = 50;

    public: const int32_t NODE_17338 = 51;

    public: const int32_t PARAM_NODE_17346 = 52;

    public: const int32_t PARAM_NODE_17349 = 53;

    public: const int32_t PARAM_NODE_17352 = 54;

    public: const int32_t NODE_17356 = 55;

    public: const int32_t NODE_17386 = 56;

    public: const int32_t NODE_17416 = 57;

    public: const int32_t NODE_17421 = 58;

    public: const int32_t PARAM_NODE_17429 = 59;

    public: const int32_t PARAM_NODE_17432 = 60;

    public: const int32_t PARAM_NODE_17435 = 61;

    public: const int32_t NODE_17439 = 62;

    public: const int32_t PARAM_NODE_17447 = 63;

    public: const int32_t PARAM_NODE_17450 = 64;

    public: const int32_t PARAM_NODE_17453 = 65;

    public: const int32_t NODE_17461 = 66;

    public: const int32_t NODE_17466 = 67;

    public: const int32_t PARAM_NODE_17474 = 68;

    public: const int32_t PARAM_NODE_17477 = 69;

    public: const int32_t PARAM_NODE_17480 = 70;

    public: const int32_t NODE_17484 = 71;

    public: const int32_t PARAM_NODE_17492 = 72;

    public: const int32_t PARAM_NODE_17495 = 73;

    public: const int32_t PARAM_NODE_17498 = 74;

    public: const int32_t NODE_17506 = 75;

    public: const int32_t NODE_17511 = 76;

    public: const int32_t PARAM_NODE_17519 = 77;

    public: const int32_t PARAM_NODE_17522 = 78;

    public: const int32_t PARAM_NODE_17525 = 79;

    public: const int32_t NODE_17529 = 80;

    public: const int32_t PARAM_NODE_17537 = 81;

    public: const int32_t PARAM_NODE_17540 = 82;

    public: const int32_t PARAM_NODE_17543 = 83;

    public: const int32_t NODE_17551 = 84;

    public: const int32_t NODE_17556 = 85;

    public: const int32_t PARAM_NODE_17564 = 86;

    public: const int32_t PARAM_NODE_17567 = 87;

    public: const int32_t PARAM_NODE_17570 = 88;

    public: const int32_t NODE_17574 = 89;

    public: const int32_t PARAM_NODE_17582 = 90;

    public: const int32_t PARAM_NODE_17585 = 91;

    public: const int32_t PARAM_NODE_17588 = 92;

    public: const int32_t NODE_17596 = 93;

    public: const int32_t NODE_17626 = 94;

    public: const int32_t NODE_17634 = 95;

    public: const int32_t PARAM_NODE_17642 = 96;

    public: const int32_t PARAM_NODE_17644 = 97;

    public: const int32_t PARAM_NODE_17647 = 98;

    public: const int32_t PARAM_NODE_17650 = 99;

    public: const int32_t PARAM_NODE_17653 = 100;

    public: const int32_t NODE_17658 = 101;

    public: const int32_t NODE_17688 = 102;

    public: const int32_t NODE_17699 = 103;

    public: const int32_t PARAM_NODE_17707 = 104;

    public: const int32_t PARAM_NODE_17709 = 105;

    public: const int32_t PARAM_NODE_17712 = 106;

    public: const int32_t PARAM_NODE_17715 = 107;

    public: const int32_t PARAM_NODE_17718 = 108;

    public: const int32_t NODE_17722 = 109;

    public: const int32_t NODE_17727 = 110;

    public: const int32_t PARAM_NODE_17735 = 111;

    public: const int32_t PARAM_NODE_17738 = 112;

    public: const int32_t PARAM_NODE_17741 = 113;

    public: const int32_t PARAM_NODE_17744 = 114;

    public: const int32_t NODE_17748 = 115;

    public: const int32_t PARAM_NODE_17756 = 116;

    public: const int32_t PARAM_NODE_17759 = 117;

    public: const int32_t PARAM_NODE_17762 = 118;

    public: const int32_t PARAM_NODE_17765 = 119;

    public: const int32_t NODE_17773 = 120;

    public: const int32_t NODE_17778 = 121;

    public: const int32_t PARAM_NODE_17786 = 122;

    public: const int32_t PARAM_NODE_17789 = 123;

    public: const int32_t PARAM_NODE_17792 = 124;

    public: const int32_t NODE_17801 = 125;

    public: const int32_t NODE_17831 = 126;

    public: const int32_t NODE_17836 = 127;

    public: const int32_t PARAM_NODE_17844 = 128;

    public: const int32_t PARAM_NODE_17846 = 129;

    public: const int32_t PARAM_NODE_17849 = 130;

    public: const int32_t PARAM_NODE_17852 = 131;

    public: const int32_t PARAM_NODE_17855 = 132;

    public: const int32_t NODE_17859 = 133;

    public: const int32_t NODE_17864 = 134;

    public: const int32_t PARAM_NODE_17872 = 135;

    public: const int32_t PARAM_NODE_17875 = 136;

    public: const int32_t PARAM_NODE_17878 = 137;

    public: const int32_t PARAM_NODE_17881 = 138;

    public: const int32_t NODE_17885 = 139;

    public: const int32_t PARAM_NODE_17893 = 140;

    public: const int32_t PARAM_NODE_17896 = 141;

    public: const int32_t PARAM_NODE_17899 = 142;

    public: const int32_t PARAM_NODE_17902 = 143;

    public: const int32_t NODE_17910 = 144;

    public: const int32_t NODE_17915 = 145;

    public: const int32_t PARAM_NODE_17923 = 146;

    public: const int32_t PARAM_NODE_17926 = 147;

    public: const int32_t PARAM_NODE_17929 = 148;

    public: const int32_t NODE_17933 = 149;

    public: const int32_t PARAM_NODE_17941 = 150;

    public: const int32_t PARAM_NODE_17944 = 151;

    public: const int32_t PARAM_NODE_17947 = 152;

    public: const int32_t NODE_17956 = 153;

    public: const int32_t NODE_17961 = 154;

    public: const int32_t NODE_17979 = 155;

    public: const int32_t NODE_17981 = 156;

    public: const int32_t NODE_18005 = 157;

    public: const int32_t PARAM_NODE_18013 = 158;

    public: const int32_t PARAM_NODE_18015 = 159;

    public: const int32_t PARAM_NODE_18018 = 160;

    public: const int32_t PARAM_NODE_18021 = 161;

    public: const int32_t PARAM_NODE_18024 = 162;

    public: const int32_t NODE_18027 = 163;

    public: const int32_t PARAM_NODE_18035 = 164;

    public: const int32_t PARAM_NODE_18038 = 165;

    public: const int32_t PARAM_NODE_18041 = 166;

    public: const int32_t NODE_18045 = 167;

    public: const int32_t PARAM_NODE_18053 = 168;

    public: const int32_t PARAM_NODE_18055 = 169;

    public: const int32_t PARAM_NODE_18058 = 170;

    public: const int32_t PARAM_NODE_18061 = 171;

    public: const int32_t PARAM_NODE_18064 = 172;

    public: const int32_t NODE_18067 = 173;

    public: const int32_t PARAM_NODE_18075 = 174;

    public: const int32_t PARAM_NODE_18078 = 175;

    public: const int32_t PARAM_NODE_18081 = 176;

    public: const int32_t NODE_18085 = 177;

    public: const int32_t PARAM_NODE_18093 = 178;

    public: const int32_t PARAM_NODE_18095 = 179;

    public: const int32_t PARAM_NODE_18098 = 180;

    public: const int32_t PARAM_NODE_18101 = 181;

    public: const int32_t PARAM_NODE_18104 = 182;

    public: const int32_t NODE_18107 = 183;

    public: const int32_t PARAM_NODE_18115 = 184;

    public: const int32_t PARAM_NODE_18118 = 185;

    public: const int32_t PARAM_NODE_18121 = 186;

    public: const int32_t NODE_18127 = 187;

    public: const int32_t NODE_18132 = 188;

    public: const int32_t PARAM_NODE_18140 = 189;

    public: const int32_t PARAM_NODE_18143 = 190;

    public: const int32_t PARAM_NODE_18146 = 191;

    public: const int32_t NODE_18150 = 192;

    public: const int32_t PARAM_NODE_18158 = 193;

    public: const int32_t PARAM_NODE_18161 = 194;

    public: const int32_t PARAM_NODE_18164 = 195;

    public: const int32_t NODE_18168 = 196;

    public: const int32_t PARAM_NODE_18176 = 197;

    public: const int32_t PARAM_NODE_18179 = 198;

    public: const int32_t PARAM_NODE_18182 = 199;

    public: const int32_t NODE_18188 = 200;

    public: const int32_t NODE_18211 = 201;

    public: const int32_t NODE_18241 = 202;

    public: const int32_t NODE_18246 = 203;

    public: const int32_t NODE_18264 = 204;

    public: const int32_t PARAM_NODE_18272 = 205;

    public: const int32_t PARAM_NODE_18275 = 206;

    public: const int32_t PARAM_NODE_18278 = 207;

    public: const int32_t NODE_18282 = 208;
</xsl:text>
</xsl:template>

<xsl:template name="part12090">
<xsl:text>
    public: const int32_t PARAM_NODE_18290 = 209;

    public: const int32_t PARAM_NODE_18293 = 210;

    public: const int32_t PARAM_NODE_18296 = 211;

    public: const int32_t NODE_18301 = 212;

    public: const int32_t NODE_18306 = 213;

    public: const int32_t NODE_18324 = 214;

    public: const int32_t PARAM_NODE_18332 = 215;

    public: const int32_t PARAM_NODE_18334 = 216;

    public: const int32_t NODE_18338 = 217;

    public: const int32_t PARAM_NODE_18346 = 218;

    public: const int32_t NODE_18350 = 219;

    public: const int32_t PARAM_NODE_18358 = 220;

    public: const int32_t NODE_18362 = 221;

    public: const int32_t PARAM_NODE_18370 = 222;

    public: const int32_t NODE_18375 = 223;

    public: const int32_t NODE_18380 = 224;

    public: const int32_t NODE_18397 = 225;

    public: const int32_t NODE_18402 = 226;

    public: const int32_t PARAM_NODE_18410 = 227;

    public: const int32_t PARAM_NODE_18413 = 228;

    public: const int32_t PARAM_NODE_18416 = 229;

    public: const int32_t NODE_18420 = 230;

    public: const int32_t PARAM_NODE_18428 = 231;

    public: const int32_t PARAM_NODE_18431 = 232;

    public: const int32_t PARAM_NODE_18434 = 233;

    public: const int32_t NODE_18438 = 234;

    public: const int32_t PARAM_NODE_18446 = 235;

    public: const int32_t PARAM_NODE_18449 = 236;

    public: const int32_t PARAM_NODE_18452 = 237;

    public: const int32_t NODE_18456 = 238;

    public: const int32_t NODE_18461 = 239;

    public: const int32_t NODE_18463 = 240;

    public: const int32_t NODE_18481 = 241;

    public: const int32_t NODE_18506 = 242;

    public: const int32_t PARAM_NODE_18514 = 243;

    public: const int32_t PARAM_NODE_18516 = 244;

    public: const int32_t PARAM_NODE_18519 = 245;

    public: const int32_t PARAM_NODE_18522 = 246;

    public: const int32_t PARAM_NODE_18525 = 247;

    public: const int32_t NODE_18528 = 248;

    public: const int32_t PARAM_NODE_18536 = 249;

    public: const int32_t PARAM_NODE_18539 = 250;

    public: const int32_t PARAM_NODE_18542 = 251;

    public: const int32_t NODE_18551 = 252;

    public: const int32_t NODE_18556 = 253;

    public: const int32_t PARAM_NODE_18564 = 254;

    public: const int32_t PARAM_NODE_18567 = 255;

    public: const int32_t PARAM_NODE_18570 = 256;

    public: const int32_t NODE_18574 = 257;

    public: const int32_t PARAM_NODE_18582 = 258;

    public: const int32_t PARAM_NODE_18585 = 259;

    public: const int32_t PARAM_NODE_18588 = 260;

    public: const int32_t NODE_18592 = 261;

    public: const int32_t PARAM_NODE_18600 = 262;

    public: const int32_t PARAM_NODE_18603 = 263;

    public: const int32_t PARAM_NODE_18606 = 264;

    public: const int32_t NODE_18610 = 265;

    public: const int32_t NODE_18615 = 266;

    public: const int32_t NODE_18617 = 267;

    public: const int32_t NODE_18635 = 268;

    public: const int32_t NODE_18660 = 269;

    public: const int32_t PARAM_NODE_18668 = 270;

    public: const int32_t PARAM_NODE_18670 = 271;

    public: const int32_t PARAM_NODE_18673 = 272;

    public: const int32_t PARAM_NODE_18676 = 273;

    public: const int32_t PARAM_NODE_18679 = 274;

    public: const int32_t NODE_18682 = 275;

    public: const int32_t PARAM_NODE_18690 = 276;

    public: const int32_t PARAM_NODE_18693 = 277;

    public: const int32_t PARAM_NODE_18696 = 278;

    public: const int32_t NODE_18701 = 279;

    public: const int32_t NODE_18711 = 280;

    public: const int32_t NODE_18716 = 281;

    public: const int32_t PARAM_NODE_18724 = 282;

    public: const int32_t PARAM_NODE_18727 = 283;

    public: const int32_t PARAM_NODE_18730 = 284;

    public: const int32_t NODE_18734 = 285;

    public: const int32_t PARAM_NODE_18742 = 286;

    public: const int32_t PARAM_NODE_18745 = 287;

    public: const int32_t PARAM_NODE_18748 = 288;

    public: const int32_t NODE_18752 = 289;

    public: const int32_t PARAM_NODE_18760 = 290;

    public: const int32_t PARAM_NODE_18763 = 291;

    public: const int32_t PARAM_NODE_18766 = 292;

    public: const int32_t NODE_18770 = 293;

    public: const int32_t NODE_18775 = 294;

    public: const int32_t NODE_18777 = 295;

    public: const int32_t NODE_18795 = 296;

    public: const int32_t NODE_18820 = 297;

    public: const int32_t PARAM_NODE_18828 = 298;

    public: const int32_t PARAM_NODE_18830 = 299;

    public: const int32_t PARAM_NODE_18833 = 300;

    public: const int32_t PARAM_NODE_18836 = 301;

    public: const int32_t PARAM_NODE_18839 = 302;

    public: const int32_t NODE_18842 = 303;

    public: const int32_t PARAM_NODE_18850 = 304;

    public: const int32_t PARAM_NODE_18853 = 305;

    public: const int32_t PARAM_NODE_18856 = 306;

    public: const int32_t NODE_18860 = 307;

    public: const int32_t PARAM_NODE_18868 = 308;

    public: const int32_t PARAM_NODE_18870 = 309;

    public: const int32_t PARAM_NODE_18873 = 310;

    public: const int32_t PARAM_NODE_18876 = 311;

    public: const int32_t PARAM_NODE_18879 = 312;

    public: const int32_t PARAM_NODE_18882 = 313;

    public: const int32_t NODE_18890 = 314;

    public: const int32_t NODE_18895 = 315;

    public: const int32_t PARAM_NODE_18903 = 316;

    public: const int32_t PARAM_NODE_18905 = 317;

    public: const int32_t NODE_18909 = 318;

    public: const int32_t PARAM_NODE_18917 = 319;

    public: const int32_t PARAM_NODE_18919 = 320;

    public: const int32_t PARAM_NODE_18922 = 321;

    public: const int32_t PARAM_NODE_18925 = 322;

    public: const int32_t PARAM_NODE_18928 = 323;

    public: const int32_t PARAM_NODE_18931 = 324;

    public: const int32_t NODE_18935 = 325;

    public: const int32_t NODE_18965 = 326;

    public: const int32_t NODE_18970 = 327;

    public: const int32_t NODE_18975 = 328;

    public: const int32_t NODE_18993 = 329;

    public: const int32_t PARAM_NODE_19001 = 330;

    public: const int32_t PARAM_NODE_19004 = 331;

    public: const int32_t PARAM_NODE_19007 = 332;

    public: const int32_t NODE_19011 = 333;

    public: const int32_t PARAM_NODE_19019 = 334;

    public: const int32_t PARAM_NODE_19022 = 335;

    public: const int32_t PARAM_NODE_19025 = 336;

    public: const int32_t NODE_19029 = 337;

    public: const int32_t NODE_19034 = 338;

    public: const int32_t NODE_19052 = 339;

    public: const int32_t PARAM_NODE_19060 = 340;

    public: const int32_t PARAM_NODE_19063 = 341;

    public: const int32_t PARAM_NODE_19066 = 342;

    public: const int32_t NODE_19072 = 343;

    public: const int32_t NODE_19077 = 344;

    public: const int32_t NODE_19095 = 345;

    public: const int32_t PARAM_NODE_19103 = 346;

    public: const int32_t PARAM_NODE_19106 = 347;

    public: const int32_t PARAM_NODE_19109 = 348;

    public: const int32_t NODE_19113 = 349;

    public: const int32_t PARAM_NODE_19121 = 350;

    public: const int32_t PARAM_NODE_19124 = 351;

    public: const int32_t PARAM_NODE_19127 = 352;

    public: const int32_t NODE_19136 = 353;

    public: const int32_t NODE_19166 = 354;

    public: const int32_t NODE_19171 = 355;

    public: const int32_t NODE_19190 = 356;

    public: const int32_t PARAM_NODE_19198 = 357;

    public: const int32_t PARAM_NODE_19201 = 358;

    public: const int32_t NODE_19206 = 359;

    public: const int32_t NODE_19236 = 360;

    public: const int32_t NODE_19241 = 361;

    public: const int32_t NODE_19259 = 362;

    public: const int32_t PARAM_NODE_19267 = 363;

    public: const int32_t PARAM_NODE_19270 = 364;

    public: const int32_t PARAM_NODE_19273 = 365;

    public: const int32_t NODE_19277 = 366;

    public: const int32_t PARAM_NODE_19285 = 367;

    public: const int32_t PARAM_NODE_19288 = 368;

    public: const int32_t PARAM_NODE_19291 = 369;

    public: const int32_t NODE_19296 = 370;

    public: const int32_t NODE_19301 = 371;

    public: const int32_t NODE_19319 = 372;

    public: const int32_t PARAM_NODE_19327 = 373;

    public: const int32_t PARAM_NODE_19330 = 374;

    public: const int32_t PARAM_NODE_19333 = 375;

    public: const int32_t NODE_19337 = 376;

    public: const int32_t PARAM_NODE_19345 = 377;

    public: const int32_t PARAM_NODE_19348 = 378;

    public: const int32_t PARAM_NODE_19351 = 379;

    public: const int32_t NODE_19356 = 380;

    public: const int32_t NODE_19361 = 381;

    public: const int32_t NODE_19379 = 382;

    public: const int32_t PARAM_NODE_19387 = 383;

    public: const int32_t PARAM_NODE_19390 = 384;

    public: const int32_t PARAM_NODE_19393 = 385;

    public: const int32_t NODE_19397 = 386;

    public: const int32_t PARAM_NODE_19405 = 387;

    public: const int32_t PARAM_NODE_19408 = 388;

    public: const int32_t PARAM_NODE_19411 = 389;

    public: const int32_t NODE_19416 = 390;

    public: const int32_t NODE_19421 = 391;

    public: const int32_t NODE_19439 = 392;

    public: const int32_t PARAM_NODE_19447 = 393;

    public: const int32_t PARAM_NODE_19450 = 394;

    public: const int32_t PARAM_NODE_19453 = 395;

    public: const int32_t NODE_19457 = 396;

    public: const int32_t PARAM_NODE_19465 = 397;

    public: const int32_t PARAM_NODE_19468 = 398;

    public: const int32_t PARAM_NODE_19471 = 399;

    public: const int32_t NODE_19476 = 400;

    public: const int32_t NODE_19481 = 401;

    public: const int32_t NODE_19499 = 402;

    public: const int32_t PARAM_NODE_19507 = 403;

    public: const int32_t PARAM_NODE_19510 = 404;

    public: const int32_t PARAM_NODE_19513 = 405;

    public: const int32_t NODE_19517 = 406;

    public: const int32_t PARAM_NODE_19525 = 407;

    public: const int32_t PARAM_NODE_19528 = 408;

    public: const int32_t PARAM_NODE_19531 = 409;

    public: const int32_t NODE_19536 = 410;

    public: const int32_t NODE_19559 = 411;

    public: const int32_t NODE_19564 = 412;

    public: const int32_t NODE_19578 = 413;

    public: const int32_t PARAM_NODE_19586 = 414;

    public: const int32_t PARAM_NODE_19588 = 415;

    public: const int32_t NODE_19592 = 416;

    public: const int32_t PARAM_NODE_19600 = 417;

    public: const int32_t PARAM_NODE_19603 = 418;

    public: const int32_t NODE_19606 = 419;

    public: const int32_t PARAM_NODE_19614 = 420;

    public: const int32_t PARAM_NODE_19617 = 421;

    public: const int32_t NODE_19620 = 422;

    public: const int32_t PARAM_NODE_19628 = 423;

    public: const int32_t PARAM_NODE_19631 = 424;

    public: const int32_t NODE_19634 = 425;

    public: const int32_t PARAM_NODE_19642 = 426;

    public: const int32_t PARAM_NODE_19645 = 427;

    public: const int32_t PARAM_NODE_19648 = 428;

    public: const int32_t NODE_19652 = 429;

    public: const int32_t NODE_19657 = 430;

    public: const int32_t NODE_19676 = 431;

    public: const int32_t NODE_19681 = 432;

    public: const int32_t NODE_19699 = 433;

    public: const int32_t PARAM_NODE_19707 = 434;

    public: const int32_t PARAM_NODE_19710 = 435;

    public: const int32_t PARAM_NODE_19713 = 436;

    public: const int32_t NODE_19719 = 437;

    public: const int32_t NODE_19724 = 438;

    public: const int32_t NODE_19743 = 439;

    public: const int32_t NODE_19748 = 440;

    public: const int32_t NODE_19766 = 441;

    public: const int32_t PARAM_NODE_19774 = 442;

    public: const int32_t PARAM_NODE_19777 = 443;

    public: const int32_t PARAM_NODE_19780 = 444;

    public: const int32_t NODE_19786 = 445;

    public: const int32_t NODE_19791 = 446;

    public: const int32_t NODE_19810 = 447;

    public: const int32_t NODE_19815 = 448;

    public: const int32_t NODE_19833 = 449;

    public: const int32_t PARAM_NODE_19841 = 450;

    public: const int32_t PARAM_NODE_19843 = 451;

    public: const int32_t PARAM_NODE_19846 = 452;

    public: const int32_t PARAM_NODE_19849 = 453;

    public: const int32_t PARAM_NODE_19852 = 454;

    public: const int32_t NODE_19855 = 455;

    public: const int32_t PARAM_NODE_19863 = 456;
</xsl:text>
</xsl:template>

<xsl:template name="part24179">
<xsl:text>
    public: const int32_t PARAM_NODE_19865 = 457;

    public: const int32_t PARAM_NODE_19868 = 458;

    public: const int32_t PARAM_NODE_19871 = 459;

    public: const int32_t PARAM_NODE_19874 = 460;

    public: const int32_t PARAM_NODE_19877 = 461;

    public: const int32_t NODE_19883 = 462;

    public: const int32_t NODE_19906 = 463;

    public: const int32_t NODE_19911 = 464;

    public: const int32_t NODE_19925 = 465;

    public: const int32_t NODE_19930 = 466;

    public: const int32_t NODE_19948 = 467;

    public: const int32_t PARAM_NODE_19956 = 468;

    public: const int32_t PARAM_NODE_19959 = 469;

    public: const int32_t PARAM_NODE_19962 = 470;

    public: const int32_t NODE_19968 = 471;

    public: const int32_t NODE_19973 = 472;

    public: const int32_t NODE_19987 = 473;

    public: const int32_t NODE_19992 = 474;

    public: const int32_t NODE_20010 = 475;

    public: const int32_t PARAM_NODE_20018 = 476;

    public: const int32_t PARAM_NODE_20021 = 477;

    public: const int32_t PARAM_NODE_20024 = 478;

    public: const int32_t NODE_20030 = 479;

    public: const int32_t NODE_20035 = 480;

    public: const int32_t NODE_20049 = 481;

    public: const int32_t NODE_20054 = 482;

    public: const int32_t NODE_20072 = 483;

    public: const int32_t PARAM_NODE_20080 = 484;

    public: const int32_t PARAM_NODE_20082 = 485;

    public: const int32_t PARAM_NODE_20085 = 486;

    public: const int32_t PARAM_NODE_20088 = 487;

    public: const int32_t PARAM_NODE_20091 = 488;

    public: const int32_t NODE_20094 = 489;

    public: const int32_t PARAM_NODE_20102 = 490;

    public: const int32_t PARAM_NODE_20104 = 491;

    public: const int32_t PARAM_NODE_20107 = 492;

    public: const int32_t PARAM_NODE_20110 = 493;

    public: const int32_t PARAM_NODE_20113 = 494;

    public: const int32_t PARAM_NODE_20116 = 495;

    public: const int32_t NODE_20121 = 496;

    public: const int32_t NODE_20144 = 497;

    public: const int32_t NODE_20149 = 498;

    public: const int32_t NODE_20168 = 499;

    public: const int32_t PARAM_NODE_20176 = 500;

    public: const int32_t PARAM_NODE_20179 = 501;

    public: const int32_t NODE_20182 = 502;

    public: const int32_t PARAM_NODE_20190 = 503;

    public: const int32_t PARAM_NODE_20193 = 504;

    public: const int32_t NODE_20196 = 505;

    public: const int32_t PARAM_NODE_20204 = 506;

    public: const int32_t PARAM_NODE_20207 = 507;

    public: const int32_t PARAM_NODE_20210 = 508;

    public: const int32_t NODE_20214 = 509;

    public: const int32_t PARAM_NODE_20222 = 510;

    public: const int32_t PARAM_NODE_20225 = 511;

    public: const int32_t PARAM_NODE_20228 = 512;

    public: const int32_t NODE_20232 = 513;

    public: const int32_t PARAM_NODE_20240 = 514;

    public: const int32_t PARAM_NODE_20242 = 515;

    public: const int32_t PARAM_NODE_20245 = 516;

    public: const int32_t PARAM_NODE_20248 = 517;

    public: const int32_t PARAM_NODE_20251 = 518;

    public: const int32_t PARAM_NODE_20254 = 519;

    public: const int32_t NODE_20258 = 520;

    public: const int32_t NODE_20263 = 521;

    public: const int32_t NODE_20282 = 522;

    public: const int32_t PARAM_NODE_20290 = 523;

    public: const int32_t PARAM_NODE_20293 = 524;

    public: const int32_t NODE_20296 = 525;

    public: const int32_t PARAM_NODE_20304 = 526;

    public: const int32_t PARAM_NODE_20307 = 527;

    public: const int32_t NODE_20310 = 528;

    public: const int32_t PARAM_NODE_20318 = 529;

    public: const int32_t PARAM_NODE_20321 = 530;

    public: const int32_t PARAM_NODE_20324 = 531;

    public: const int32_t NODE_20328 = 532;

    public: const int32_t PARAM_NODE_20336 = 533;

    public: const int32_t PARAM_NODE_20338 = 534;

    public: const int32_t PARAM_NODE_20341 = 535;

    public: const int32_t PARAM_NODE_20344 = 536;

    public: const int32_t PARAM_NODE_20347 = 537;

    public: const int32_t PARAM_NODE_20350 = 538;

    public: const int32_t NODE_20354 = 539;

    public: const int32_t NODE_20359 = 540;

    public: const int32_t NODE_20378 = 541;

    public: const int32_t PARAM_NODE_20386 = 542;

    public: const int32_t PARAM_NODE_20389 = 543;

    public: const int32_t NODE_20392 = 544;

    public: const int32_t PARAM_NODE_20400 = 545;

    public: const int32_t PARAM_NODE_20403 = 546;

    public: const int32_t NODE_20406 = 547;

    public: const int32_t PARAM_NODE_20414 = 548;

    public: const int32_t PARAM_NODE_20416 = 549;

    public: const int32_t PARAM_NODE_20419 = 550;

    public: const int32_t PARAM_NODE_20422 = 551;

    public: const int32_t PARAM_NODE_20425 = 552;

    public: const int32_t PARAM_NODE_20428 = 553;

    public: const int32_t NODE_20432 = 554;

    public: const int32_t NODE_20437 = 555;

    public: const int32_t PARAM_NODE_20445 = 556;

    public: const int32_t PARAM_NODE_20448 = 557;

    public: const int32_t PARAM_NODE_20451 = 558;

    public: const int32_t NODE_20455 = 559;

    public: const int32_t NODE_20460 = 560;

    public: const int32_t NODE_20478 = 561;

    public: const int32_t PARAM_NODE_20486 = 562;

    public: const int32_t PARAM_NODE_20489 = 563;

    public: const int32_t NODE_20497 = 564;

    public: const int32_t NODE_20520 = 565;

    public: const int32_t NODE_20525 = 566;

    public: const int32_t PARAM_NODE_20533 = 567;

    public: const int32_t PARAM_NODE_20536 = 568;

    public: const int32_t PARAM_NODE_20539 = 569;

    public: const int32_t NODE_20543 = 570;

    public: const int32_t NODE_20548 = 571;

    public: const int32_t NODE_20566 = 572;

    public: const int32_t PARAM_NODE_20574 = 573;

    public: const int32_t PARAM_NODE_20577 = 574;

    public: const int32_t NODE_20580 = 575;

    public: const int32_t PARAM_NODE_20588 = 576;

    public: const int32_t PARAM_NODE_20591 = 577;

    public: const int32_t PARAM_NODE_20594 = 578;

    public: const int32_t NODE_20603 = 579;

    public: const int32_t NODE_20608 = 580;

    public: const int32_t NODE_20627 = 581;

    public: const int32_t PARAM_NODE_20635 = 582;

    public: const int32_t PARAM_NODE_20638 = 583;

    public: const int32_t NODE_20641 = 584;

    public: const int32_t PARAM_NODE_20649 = 585;

    public: const int32_t PARAM_NODE_20652 = 586;

    public: const int32_t NODE_20655 = 587;

    public: const int32_t PARAM_NODE_20663 = 588;

    public: const int32_t PARAM_NODE_20666 = 589;

    public: const int32_t PARAM_NODE_20669 = 590;

    public: const int32_t NODE_20673 = 591;

    public: const int32_t PARAM_NODE_20681 = 592;

    public: const int32_t PARAM_NODE_20683 = 593;

    public: const int32_t PARAM_NODE_20686 = 594;

    public: const int32_t PARAM_NODE_20689 = 595;

    public: const int32_t PARAM_NODE_20692 = 596;

    public: const int32_t PARAM_NODE_20695 = 597;

    public: const int32_t NODE_20699 = 598;

    public: const int32_t NODE_20722 = 599;

    public: const int32_t NODE_20727 = 600;

    public: const int32_t NODE_20744 = 601;

    public: const int32_t NODE_20749 = 602;

    public: const int32_t NODE_20767 = 603;

    public: const int32_t PARAM_NODE_20775 = 604;

    public: const int32_t PARAM_NODE_20777 = 605;

    public: const int32_t PARAM_NODE_20780 = 606;

    public: const int32_t PARAM_NODE_20783 = 607;

    public: const int32_t PARAM_NODE_20786 = 608;

    public: const int32_t NODE_20789 = 609;

    public: const int32_t PARAM_NODE_20797 = 610;

    public: const int32_t PARAM_NODE_20799 = 611;

    public: const int32_t NODE_20805 = 612;

    public: const int32_t NODE_20810 = 613;

    public: const int32_t PARAM_NODE_20818 = 614;

    public: const int32_t PARAM_NODE_20821 = 615;

    public: const int32_t PARAM_NODE_20824 = 616;

    public: const int32_t NODE_20828 = 617;

    public: const int32_t NODE_20833 = 618;

    public: const int32_t NODE_20847 = 619;

    public: const int32_t PARAM_NODE_20855 = 620;

    public: const int32_t PARAM_NODE_20857 = 621;

    public: const int32_t PARAM_NODE_20860 = 622;

    public: const int32_t PARAM_NODE_20863 = 623;

    public: const int32_t PARAM_NODE_20866 = 624;

    public: const int32_t PARAM_NODE_20869 = 625;

    public: const int32_t NODE_20877 = 626;

    public: const int32_t NODE_20882 = 627;

    public: const int32_t NODE_20901 = 628;

    public: const int32_t PARAM_NODE_20909 = 629;

    public: const int32_t PARAM_NODE_20912 = 630;

    public: const int32_t NODE_20915 = 631;

    public: const int32_t PARAM_NODE_20923 = 632;

    public: const int32_t PARAM_NODE_20926 = 633;

    public: const int32_t NODE_20929 = 634;

    public: const int32_t PARAM_NODE_20937 = 635;

    public: const int32_t PARAM_NODE_20940 = 636;

    public: const int32_t PARAM_NODE_20943 = 637;

    public: const int32_t NODE_20947 = 638;

    public: const int32_t PARAM_NODE_20955 = 639;

    public: const int32_t PARAM_NODE_20958 = 640;

    public: const int32_t PARAM_NODE_20961 = 641;

    public: const int32_t NODE_20965 = 642;

    public: const int32_t PARAM_NODE_20973 = 643;

    public: const int32_t PARAM_NODE_20975 = 644;

    public: const int32_t PARAM_NODE_20978 = 645;

    public: const int32_t PARAM_NODE_20981 = 646;

    public: const int32_t PARAM_NODE_20984 = 647;

    public: const int32_t PARAM_NODE_20987 = 648;

    public: const int32_t NODE_20991 = 649;

    public: const int32_t NODE_21014 = 650;

    public: const int32_t NODE_21019 = 651;

    public: const int32_t NODE_21037 = 652;

    public: const int32_t PARAM_NODE_21045 = 653;

    public: const int32_t PARAM_NODE_21047 = 654;

    public: const int32_t PARAM_NODE_21050 = 655;

    public: const int32_t NODE_21053 = 656;

    public: const int32_t PARAM_NODE_21061 = 657;

    public: const int32_t PARAM_NODE_21064 = 658;

    public: const int32_t PARAM_NODE_21067 = 659;

    public: const int32_t NODE_21072 = 660;

    public: const int32_t NODE_21095 = 661;

    public: const int32_t NODE_21100 = 662;

    public: const int32_t PARAM_NODE_21108 = 663;

    public: const int32_t PARAM_NODE_21111 = 664;

    public: const int32_t PARAM_NODE_21114 = 665;

    public: const int32_t NODE_21119 = 666;

    public: const int32_t NODE_21142 = 667;

    public: const int32_t NODE_21172 = 668;

    public: const int32_t NODE_21177 = 669;

    public: const int32_t NODE_21179 = 670;

    public: const int32_t NODE_21198 = 671;

    public: const int32_t NODE_21224 = 672;

    public: const int32_t PARAM_NODE_21232 = 673;

    public: const int32_t PARAM_NODE_21234 = 674;

    public: const int32_t PARAM_NODE_21237 = 675;

    public: const int32_t NODE_21241 = 676;

    public: const int32_t NODE_21267 = 677;

    public: const int32_t NODE_21272 = 678;

    public: const int32_t PARAM_NODE_21280 = 679;

    public: const int32_t PARAM_NODE_21283 = 680;

    public: const int32_t PARAM_NODE_21286 = 681;

    public: const int32_t NODE_21290 = 682;

    public: const int32_t PARAM_NODE_21298 = 683;

    public: const int32_t PARAM_NODE_21301 = 684;

    public: const int32_t PARAM_NODE_21304 = 685;

    public: const int32_t NODE_22250 = 686;

    public: const int32_t NODE_22255 = 687;

    public: const int32_t NODE_22266 = 688;

    public: const int32_t PARAM_NODE_22274 = 689;

    public: const int32_t PARAM_NODE_22277 = 690;

    public: const int32_t PARAM_NODE_22280 = 691;

    public: const int32_t NODE_22284 = 692;

    public: const int32_t PARAM_NODE_22292 = 693;

    public: const int32_t PARAM_NODE_22295 = 694;

    public: const int32_t PARAM_NODE_22298 = 695;

    public: const int32_t NODE_22302 = 696;

    public: const int32_t PARAM_NODE_22310 = 697;

    public: const int32_t PARAM_NODE_22313 = 698;

    public: const int32_t PARAM_NODE_22316 = 699;

    public: const int32_t NODE_22320 = 700;

    public: const int32_t PARAM_NODE_22328 = 701;

    public: const int32_t PARAM_NODE_22331 = 702;

    public: const int32_t PARAM_NODE_22334 = 703;
</xsl:text>
</xsl:template>

<xsl:template name="part36259">
<xsl:text>
    public: const int32_t NODE_22338 = 704;

    public: const int32_t PARAM_NODE_22346 = 705;

    public: const int32_t PARAM_NODE_22349 = 706;

    public: const int32_t PARAM_NODE_22352 = 707;

    public: const int32_t NODE_22357 = 708;

    public: const int32_t NODE_22387 = 709;

    public: const int32_t NODE_22392 = 710;

    public: const int32_t NODE_22406 = 711;

    public: const int32_t PARAM_NODE_22414 = 712;

    public: const int32_t PARAM_NODE_22416 = 713;

    public: const int32_t PARAM_NODE_22419 = 714;

    public: const int32_t NODE_22424 = 715;

    public: const int32_t NODE_22429 = 716;

    public: const int32_t NODE_22440 = 717;

    public: const int32_t PARAM_NODE_22448 = 718;

    public: const int32_t PARAM_NODE_22450 = 719;

    public: const int32_t PARAM_NODE_22453 = 720;

    private: const int32_t MAX_NODES = 721;

    public: std::vector&lt;GDNode*&gt; nodeArray;

    public: std::vector&lt;BasicArrayList*&gt; channelSoundArray;

    public: const std::string SPRITE = "Sprite";

    public: const std::string TEXTOBJECT__TEXT = "TextObject::Text";

    public: GDMotionGestureEventListener* eventListenerInterfaceLastPoint;

    public: int64_t scoreLong = 0;

    public: int32_t difficultyNominator = 1000;

    public: int32_t defaultDenominator = 1000;

    public: int64_t controlsTimeoutTime =  -1;

    public: std::string player_hold_num0_key;

    public: std::string player_turnright_key;

    public: std::string player_turnleft_key;

    public: std::vector&lt;GDGameLayer*&gt; tempGameLayerArray;

    public: std::vector&lt;int32_t&gt; creationIndex;

    private: LayerManagerEventListener* layerManagerEventListener = {};

private: GDGameGlobals();

    public: void layerManagerEventListenerRemove(AllBinaryLayer* layerInterface);

    public: void reset();

    public: std::string VariableString(std::string string);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_H_COMPLETE
        












#if __has_include(&lt;org/allbinary/game/layer/GDGameLayerStrings.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayerStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/score/HighScoresHelper2.h&gt;)
#include &lt;org/allbinary/game/score/HighScoresHelper2.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/score/HighScoresHelperBase.h&gt;)
#include &lt;org/allbinary/game/score/HighScoresHelperBase.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/AllBinaryLayer.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;)
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif




#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif



#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif

        #endif
//@@ABSOURCE@@
/*game
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameGlobals.h"
        
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Font.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/json/me/JSONTokener.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layer/SWTUtil.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerStrings.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehavior.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresHelper2.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresHelperBase.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEvent.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;

      
#include &lt;org/allbinary/layer/event/LayerManagerEventListener.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/util/event/EventListenerInterface.h&gt;

      
#include &lt;org/allbinary/logic/io/file/FileSystem.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/media/audio/Sound.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#elif __has_include("GDGlobals.h")
#include "GDGlobals.h"
#endif
//GameGlobals name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
auto GDGameGlobals::instance_owner() -&gt; GDGameGlobals* { static std::unique_ptr&lt;GDGameGlobals&gt; value(new GDGameGlobals()); return value.get(); }
GDGameGlobals* GDGameGlobals::instance = nullptr;

    auto GDGameGlobals::getInstance() -&gt; GDGameGlobals* { return instance_owner(); }


GDGameGlobals::GDGameGlobals() : logUtil(LogUtil::getInstance()), stringUtil(StringUtil::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), gameLayerStrings(GDGameLayerStrings::getInstance()), highScoresHelper(new HighScoresHelper2()), nodeArray(std::vector&lt;GDNode*&gt;(this-&gt;MAX_NODES)), channelSoundArray(std::vector&lt;BasicArrayList*&gt;(16)), eventListenerInterfaceLastPoint(GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER), player_hold_num0_key(this-&gt;stringUtil-&gt;EMPTY_STRING), player_turnright_key(this-&gt;stringUtil-&gt;EMPTY_STRING), player_turnleft_key(this-&gt;stringUtil-&gt;EMPTY_STRING), tempGameLayerArray(std::vector&lt;GDGameLayer*&gt;(51)), creationIndex(std::vector&lt;int32_t&gt;(26)){
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    int32_t size = static_cast&lt;int32_t&gt;(this-&gt;channelSoundArray.size());;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
this-&gt;channelSoundArray[index]= new BasicArrayListD();
    
}


    LayerManagerEventHandler* layerManagerEventHandler = LayerManagerEventHandler::getInstance();;
    

//inner=true member= isStatic=
class GlobalsLayerManagerEventListener: public LayerManagerEventListener {

    private: GDGameGlobals* gdGameGlobals;

public: GlobalsLayerManagerEventListener(GDGameGlobals* gdGameGlobals){
this-&gt;gdGameGlobals= gdGameGlobals;
    
}


                //@Throws(Exception.constructor)
            
    public: void onDeleteLayerManagerEvent(LayerManagerEvent* layerManagerEvent){

    AllBinaryLayer* layerInterface = layerManagerEvent-&gt;getLayerInterface();;
    
this-&gt;gdGameGlobals-&gt;layerManagerEventListenerRemove(layerInterface);
    
}


};

            

                    //Otherwise - statement - EmptyStmt

this-&gt;layerManagerEventListener= new GlobalsLayerManagerEventListener(this);
    
layerManagerEventHandler-&gt;addListener(this-&gt;layerManagerEventListener);
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


    auto GDGameGlobals::layerManagerEventListenerRemove(AllBinaryLayer* layerInterface) -&gt; void{
}


    auto GDGameGlobals::reset() -&gt; void{
}


    auto GDGameGlobals::VariableString(std::string string) -&gt; std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part48416">
<xsl:text>                        
                        
                        return string;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEGLOBALS_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>

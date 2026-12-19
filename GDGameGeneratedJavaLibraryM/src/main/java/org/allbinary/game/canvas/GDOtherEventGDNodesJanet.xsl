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
<xsl:variable name="selected" select="$events[contains($GD_NODE_IDS, concat(',',number(substring(generate-id(.),2)) - 65536,','))]"/>
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[15]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[23]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[84]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[11]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[35]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[40]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[42]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id79" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id80" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id81" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id82" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id83" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id84" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id85" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id86" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id87" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id88" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="id89" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="id90" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="id91" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="id92" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="id93" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id94" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="id95" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="id96" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="id97" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="id98" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="id99" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="id100" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="id101" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="id102" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="id103" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="id104" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="id105" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="id106" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="id107" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="id108" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="id109" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="id110" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="id111" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id112" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="id113" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="id114" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id115" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="id116" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="id117" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="id118" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="id119" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="id120" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="id121" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="id122" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id123" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="id124" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="id125" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="id126" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id127" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="id128" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="id129" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id130" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="id131" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="id132" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id133" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="id134" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="id135" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id136" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id137" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="id138" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id139" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="id140" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="id141" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id142" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id143" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="id144" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="id145" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="id146" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="id147" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="id148" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id149" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="id150" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="id151" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="id152" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="id153" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="id154" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id155" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="id156" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="id157" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id158" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="id159" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="id160" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="id161" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="id162" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id163" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id164" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="id165" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="id166" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id167" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="id168" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="id169" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id170" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="id171" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="id172" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="id173" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="id174" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="id175" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="id176" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id177" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id178" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="id179" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="id180" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="id181" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="id182" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="id183" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="id184" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="id185" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="id186" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="id187" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id188" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="id189" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="id190" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="id191" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id192" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id193" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="id194" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id195" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="id196" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id197" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="id198" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="id199" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id200" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="id201" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="id202" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id203" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="id204" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="id205" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id206" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="id207" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="id208" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id209" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="id210" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="id211" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id212" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id213" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id214" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id215" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id216" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id217" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id218" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="id219" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id220" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id221" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id222" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id223" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="id224" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id225" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id226" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="id227" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id228" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="id229" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="id230" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id231" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="id232" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="id233" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="id234" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="id235" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id236" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="id237" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="id238" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id239" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="id240" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id241" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="id242" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="id243" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="id244" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="id245" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="id246" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="id247" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="id248" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::While:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GD0GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory" "jm_getInstance" args))
(defn- GD0SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD0SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(import ../../../../../../org/allbinary/game/layout/GDNode :as GDNode)
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#selectedNodeIdSet=1
# Java class GD0BuiltIn0GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(JR/aliasClass (curenv) "GD0BuiltIn0GDNodes/")
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode/jnew_0 nil)

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[1])"><xsl:call-template name="events0"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[2])"><xsl:call-template name="events1"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[6])"><xsl:call-template name="events2"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[8])"><xsl:call-template name="events3"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[13])"><xsl:call-template name="events4"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[14])"><xsl:call-template name="events5"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[15]) or generate-id()=generate-id($events[23]) or generate-id()=generate-id($events[84])"><xsl:call-template name="events6"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[16])"><xsl:call-template name="events7"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[18])"><xsl:call-template name="events8"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[24])"><xsl:call-template name="events9"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[25])"><xsl:call-template name="events10"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[29])"><xsl:call-template name="events11"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[30])"><xsl:call-template name="events12"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[31])"><xsl:call-template name="events13"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[32])"><xsl:call-template name="events14"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[33])"><xsl:call-template name="events15"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[34])"><xsl:call-template name="events16"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[37])"><xsl:call-template name="events17"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[39])"><xsl:call-template name="events18"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[50])"><xsl:call-template name="events19"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[53])"><xsl:call-template name="events20"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[55])"><xsl:call-template name="events21"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[56])"><xsl:call-template name="events22"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[61])"><xsl:call-template name="events23"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[63])"><xsl:call-template name="events24"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[64])"><xsl:call-template name="events25"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[66])"><xsl:call-template name="events26"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[67])"><xsl:call-template name="events27"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[70])"><xsl:call-template name="events28"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[71])"><xsl:call-template name="events29"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[72])"><xsl:call-template name="events30"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[74])"><xsl:call-template name="events31"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[75])"><xsl:call-template name="events32"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[79])"><xsl:call-template name="events33"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[80])"><xsl:call-template name="events34"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[81])"><xsl:call-template name="events35"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[85])"><xsl:call-template name="events36"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[86])"><xsl:call-template name="events37"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text>
(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD0BuiltIn0GDNodes" :jname "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes" :f_logUtil nil :f_commonStrings nil :f_nullUtil nil :f_arrayUtil nil :f_smallIntegerSingletonFactory nil :f_gameTickDisplayInfoSingleton nil :f_gameGlobalsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_gdObjectsFactory nil :f_globals nil :f_imageResources nil :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_gdObjectsFactory (GD0GDObjectsFactory/jm_getInstance))
    (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    (put this :f_imageResources (GD0SpecialAnimationImageResources/jm_getInstance))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode/jnew_0))
    this))

(set jproto @{:java-type "GD0BuiltIn0GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::While:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::ForEach:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::ForEach:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Group:1;BuiltinCommonInstructions::Comment:0;BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Group:0;BuiltinCommonInstructions::Standard:1;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GD0GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory" "jm_getInstance" args))
(defn- GD0SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD0SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(import ../../../../../../org/allbinary/game/layout/GDNode :as GDNode)
(defn- GDStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDStrings" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#selectedNodeIdSet=7
# Java class GD0BuiltIn1GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(JR/aliasClass (curenv) "GD0BuiltIn1GDNodes/")
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jm_processList_1 nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jm_processReleased_0 nil)

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[3]) or generate-id()=generate-id($events[4]) or generate-id()=generate-id($events[9]) or generate-id()=generate-id($events[11]) or generate-id()=generate-id($events[35]) or generate-id()=generate-id($events[40]) or generate-id()=generate-id($events[42])"><xsl:call-template name="events6"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[5])"><xsl:call-template name="events38"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[7])"><xsl:call-template name="events39"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[10])"><xsl:call-template name="events40"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[12])"><xsl:call-template name="events41"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[17])"><xsl:call-template name="events42"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[19])"><xsl:call-template name="events43"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[20])"><xsl:call-template name="events44"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[21])"><xsl:call-template name="events45"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[22])"><xsl:call-template name="events46"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[26])"><xsl:call-template name="events47"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[27])"><xsl:call-template name="events48"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[28])"><xsl:call-template name="events49"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[36])"><xsl:call-template name="events50"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[38])"><xsl:call-template name="events51"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[41])"><xsl:call-template name="events52"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[43])"><xsl:call-template name="events53"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[44])"><xsl:call-template name="events54"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[45])"><xsl:call-template name="events55"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[46])"><xsl:call-template name="events56"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[47])"><xsl:call-template name="events57"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[48])"><xsl:call-template name="events58"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[49])"><xsl:call-template name="events59"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[51])"><xsl:call-template name="events60"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[52])"><xsl:call-template name="events61"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[54])"><xsl:call-template name="events62"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[57])"><xsl:call-template name="events63"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[58])"><xsl:call-template name="events64"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[59])"><xsl:call-template name="events65"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[60])"><xsl:call-template name="events66"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[62])"><xsl:call-template name="events67"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[65])"><xsl:call-template name="events68"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[68])"><xsl:call-template name="events69"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[69])"><xsl:call-template name="events70"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[73])"><xsl:call-template name="events71"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[76])"><xsl:call-template name="events72"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[77])"><xsl:call-template name="events73"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[78])"><xsl:call-template name="events74"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[82])"><xsl:call-template name="events75"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[83])"><xsl:call-template name="events76"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[87])"><xsl:call-template name="events77"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text>
(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD0BuiltIn1GDNodes" :jname "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes" :f_logUtil nil :f_commonStrings nil :f_nullUtil nil :f_arrayUtil nil :f_smallIntegerSingletonFactory nil :f_gameTickDisplayInfoSingleton nil :f_gameGlobalsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_gdObjectsFactory nil :f_globals nil :f_imageResources nil :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_gdObjectsFactory (GD0GDObjectsFactory/jm_getInstance))
    (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    (put this :f_imageResources (GD0SpecialAnimationImageResources/jm_getInstance))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> (JR/newInner (JR/enclosing this "GD0BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode/jnew_0))
    this))

(set jproto @{:java-type "GD0BuiltIn1GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GD1GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory" "jm_getInstance" args))
(defn- GD1SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD1SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(import ../../../../../../org/allbinary/game/layout/GDNode :as GDNode)
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#selectedNodeIdSet=4
# Java class GD1BuiltIn0GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(JR/aliasClass (curenv) "GD1BuiltIn0GDNodes/")
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jm_processReleased_0 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jm_process_0 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jm_processIndex_1 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jm_processMotion_2 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jm_processGD_1 nil)
(var GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jm_processReleased_0 nil)

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[1])"><xsl:call-template name="events78"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[4])"><xsl:call-template name="events79"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text>
(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD1BuiltIn0GDNodes" :jname "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes" :f_logUtil nil :f_commonStrings nil :f_nullUtil nil :f_arrayUtil nil :f_smallIntegerSingletonFactory nil :f_gameTickDisplayInfoSingleton nil :f_gameGlobalsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_gdObjectsFactory nil :f_globals nil :f_imageResources nil :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_gdObjectsFactory (GD1GDObjectsFactory/jm_getInstance))
    (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    (put this :f_imageResources (GD1SpecialAnimationImageResources/jm_getInstance))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> (JR/newInner (JR/enclosing this "GD1BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> (JR/newInner (JR/enclosing this "GD1BuiltIn0GDNodes") GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode/jnew_0))
    this))

(set jproto @{:java-type "GD1BuiltIn0GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:variable name="signature">
  <xsl:for-each select="$events">
    <xsl:value-of select="type/value | type[not(value)]"/><xsl:text>:</xsl:text>
    <xsl:value-of select="floor(((number(substring(generate-id(),2)) - 65536) mod 10) div 5)"/><xsl:text>;</xsl:text>
  </xsl:for-each>
</xsl:variable>
<xsl:if test="string($signature) != 'BuiltinCommonInstructions::Standard:0;BuiltinCommonInstructions::Comment:1;BuiltinCommonInstructions::Standard:1;BuiltinCommonInstructions::Standard:0;'">
  <xsl:message terminate="yes">The event structure changed. Update the native event templates before generating this layout.</xsl:message>
</xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GD1GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory" "jm_getInstance" args))
(defn- GD1SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD1SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(import ../../../../../../org/allbinary/game/layout/GDNode :as GDNode)
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#selectedNodeIdSet=7
# Java class GD1BuiltIn1GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(JR/aliasClass (curenv) "GD1BuiltIn1GDNodes/")
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jproto nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jnew_0 nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jm_process nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jm_processIndex nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jm_processMotion nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jm_processGD nil)
(var GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jm_processReleased nil)

</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[2])"><xsl:call-template name="events80"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[3])"><xsl:call-template name="events81"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text>
(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD1BuiltIn1GDNodes" :jname "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes" :f_logUtil nil :f_commonStrings nil :f_nullUtil nil :f_arrayUtil nil :f_smallIntegerSingletonFactory nil :f_gameTickDisplayInfoSingleton nil :f_gameGlobalsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_gdObjectsFactory nil :f_globals nil :f_imageResources nil :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> nil :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_gdObjectsFactory (GD1GDObjectsFactory/jm_getInstance))
    (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    (put this :f_imageResources (GD1SpecialAnimationImageResources/jm_getInstance))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> (JR/newInner (JR/enclosing this "GD1BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode/jnew_0))
    (put this :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> (JR/newInner (JR/enclosing this "GD1BuiltIn1GDNodes") GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode/jnew_0))
    this))

(set jproto @{:java-type "GD1BuiltIn1GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="events0">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events1">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events2">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_RightGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_RightGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _RightGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _RightGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 11) _RightGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events3">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_ShipGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_ShipGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _ShipGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _ShipGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 7) _ShipGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events4">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _BackgroundGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _BackgroundGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 8) _BackgroundGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events5">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _BaseGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _BaseGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 19) _BaseGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events6">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events7">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)) :jm_processIndex _index3)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_processIndex _index3)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)) :jm_processGD _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_processGD _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)) :jm_processReleased)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_processReleased)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events8">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _BaseGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _BaseGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 19) _BaseGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events9">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events10">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events11">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_Invader2GDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_Invader2GDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _Invader2GDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _Invader2GDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 5) _Invader2GDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events12">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events13">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events14">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_Invader3GDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_Invader3GDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _Invader3GDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _Invader3GDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 6) _Invader3GDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events15">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events16">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)) :jm_processIndex _index3)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)) :jm_processGD _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)) :jm_processReleased)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events17">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events18">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events19">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events20">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events21">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events22">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events23">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events24">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events25">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events26">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events27">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _BulletGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _BulletGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _BulletGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id152"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events28">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _BombGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _BombGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 16) _BombGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id153"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events29">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events30">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events31">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events32">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events33">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events34">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events35">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events36">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events37">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true")
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events38">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_LeftGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_LeftGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _LeftGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _LeftGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 10) _LeftGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id170"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id171"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events39">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_FireGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_FireGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _FireGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _FireGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 12) _FireGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id172"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id173"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events40">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events41">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events42">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _BackgroundGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _BackgroundGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 8) _BackgroundGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id174"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id175"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events43">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events44">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::While - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdStrings nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :f_iterationTotal 0 :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_gdStrings (GDStrings/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
        
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (set (this :f_iterationTotal) 0)
            (do
                (while (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_process)
                    (do
                (set (this :f_iterationTotal) (+ (this :f_iterationTotal) 1))
                (if (= (% (this :f_iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF (string (string (this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>) (JR/str ((this :f_gdStrings) :f_LONG_RUNNING_WHILE_LOOP))) (JR/str (this :f_iterationTotal))) this ((this :f_commonStrings) :f_PROCESS))))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processEnd))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (set (this :f_iterationTotal) 0)
            (do
                (while (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_processIndex _index3)
                    (do
                (set (this :f_iterationTotal) (+ (this :f_iterationTotal) 1))
                (if (= (% (this :f_iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF (string (string (this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>) (JR/str ((this :f_gdStrings) :f_LONG_RUNNING_WHILE_LOOP))) (JR/str (this :f_iterationTotal))) this ((this :f_commonStrings) :f_PROCESS))))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processEnd))))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (set (this :f_iterationTotal) 0)
            (do
                (while (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (do
                (set (this :f_iterationTotal) (+ (this :f_iterationTotal) 1))
                (if (= (% (this :f_iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF (string (string (this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>) (JR/str ((this :f_gdStrings) :f_LONG_RUNNING_WHILE_LOOP))) (JR/str (this :f_iterationTotal))) this ((this :f_commonStrings) :f_PROCESS))))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processEnd))))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (set (this :f_iterationTotal) 0)
            (do
                (while (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_processGD _gameLayerArray)
                    (do
                (set (this :f_iterationTotal) (+ (this :f_iterationTotal) 1))
                (if (= (% (this :f_iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF (string (string (this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>) (JR/str ((this :f_gdStrings) :f_LONG_RUNNING_WHILE_LOOP))) (JR/str (this :f_iterationTotal))) this ((this :f_commonStrings) :f_PROCESS))))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>)) :jm_processEnd)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>)) :jm_processEnd))))
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events45">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>)) :jm_processIndex _index3)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>)) :jm_processIndex _index3)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>)) :jm_processGD _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>)) :jm_processGD _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>)) :jm_processReleased)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>)) :jm_processReleased)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events46">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events47">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events48">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_Invader1GDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_Invader1GDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _Invader1GDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _Invader1GDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 4) _Invader1GDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id188"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id189"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id190"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events49">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events50">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _size3 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
            (do
                (var _index3 0)
                (while (&lt; _index3 _size3)
                    (do
                (var _gdGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _index3))
                (JR/invoke this :jm_processList _gdGameLayerList))
                    (do (set _index3 (JR/i32 (+ _index3 1))))))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _size3 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
            (do
                (var _index3 0)
                (while (&lt; _index3 _size3)
                    (do
                (var _gdGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _index3))
                (JR/invoke this :jm_processList _gdGameLayerList))
                    (do (set _index3 (JR/i32 (+ _index3 1))))))
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _EnemyGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _EnemyGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _EnemyGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events51">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events52">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events53">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events54">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events55">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events56">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events57">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events58">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events59">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events60">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events61">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events62">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events63">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events64">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events65">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events66">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events67">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processCreate)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processEnd)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events68">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events69">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events70">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events71">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events72">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processList_1 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (var _gdGameLayerList ((this :f_globals) :f_UFOGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke this :jm_process)))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (var _gdGameLayerList ((this :f_globals) :f_UFOGDGameLayerList))
            (JR/invoke this :jm_processList _gdGameLayerList)
            true))
        
(set jm_processList_1 (fn jm_processList_1 [this _gdGameLayerList]
            (var _UFOGDGameLayer nil)
            (var _index 0)
            (do
                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                    (do
                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                (set _UFOGDGameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 15) _UFOGDGameLayer)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id237"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                    (do
                    (set _index (JR/i32 (- _index 1)))))
                (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processList_1 jm_processList_1 :types_jm_processList_1 ["Any" "BasicArrayList" ] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events73">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events74">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events75">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events76">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            true))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events77">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>)) :jm_process)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>)) :jm_processIndex _index3)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>)) :jm_processIndex _index3)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>)) :jm_processGD _gameLayerArray)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>)) :jm_processGD _gameLayerArray)
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>)) :jm_processReleased)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>)) :jm_processReleased)
            false))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events78">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_process)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_process)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_process)))
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processIndex _index3)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processIndex _index3)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processIndex _index3)))
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) :jm_processReleased)
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events79">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process_0 nil)
(var jm_processIndex_1 nil)
(var jm_processMotion_2 nil)
(var jm_processGD_1 nil)
(var jm_processReleased_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process_0 (fn jm_process_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex_1 (fn jm_processIndex_1 [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion_2 (fn jm_processMotion_2 [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD_1 (fn jm_processGD_1 [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process_0 jm_process_0 :jm_processIndex_1 jm_processIndex_1 :jm_processMotion_2 jm_processMotion_2 :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processGD_1 jm_processGD_1 :jm_processReleased_0 jm_processReleased_0} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events80">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] } GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>

<xsl:template name="events81">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text># Java member class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(def- jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode (make-env (curenv)))
(each jform '[
#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
# Java class GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)
(var jm_processIndex nil)
(var jm_processMotion nil)
(var jm_processGD nil)
(var jm_processReleased nil)

        
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :jname "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :f_nullUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDNode/jproto GDNode/jnew_1 </xsl:text><xsl:value-of select="$nodeId"/><xsl:text>)
        (put this :f_nullUtil (NullUtil/jm_getInstance))
        (put this :f_gdUtil (GDUtil/jm_getInstance))
        (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
        (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
        (put this :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    this))
        
(set jm_process (fn jm_process [this]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processIndex (fn jm_processIndex [this _index3]
            (JR/invokeFrom GDNode/jproto this :jm_processStats)
            true))
        
(set jm_processMotion (fn jm_processMotion [this _motionGestureEvent _lastMotionGestureInput]
            (JR/invokeFrom GDNode/jproto this :jm_processMotionStats _motionGestureEvent)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)))
            true))
        
(set jm_processGD (fn jm_processGD [this _gameLayerArray]
            (JR/invokeFrom GDNode/jproto this :jm_processGDStats _gameLayerArray)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processGD _gameLayerArray)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processGD _gameLayerArray)))
            true))
        
(set jm_processReleased (fn jm_processReleased [this]
            (JR/invokeFrom GDNode/jproto this :jm_processReleasedStats)
            (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>)) :jm_processReleased)
                (do
                (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) :jm_processReleased)
                (break true)))
            (break false)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process :jm_processIndex jm_processIndex :jm_processIndex_1 jm_processIndex :jm_processMotion jm_processMotion :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processMotion_2 jm_processMotion :jm_processGD jm_processGD :jm_processGD_1 jm_processGD :jm_processReleased jm_processReleased :jm_processReleased_0 jm_processReleased} GDNode/jproto))

] (eval jform jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode))
(JR/mergeClass (curenv) jenv_GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode "GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode/")
</xsl:text>
</xsl:template>
</xsl:stylesheet>

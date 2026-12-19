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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GD0LayoutUtil = @import("org/allbinary/game/canvas/GD0LayoutUtil.zig").GD0LayoutUtil;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GD0SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.zig").GD0SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDStrings = @import("org/allbinary/game/layout/GDStrings.zig").GDStrings;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//selectedNodeIdSet=1
pub const GD0BuiltIn0GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    gdObjectsFactory: ?*GD0GDObjectsFactory = null,
    globals: ?*GD0SpecialAnimationGlobals = null,
    imageResources: ?*GD0SpecialAnimationImageResources = null,
    NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
        this.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id2"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id3"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id4"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id5"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id6"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id7"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id8"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id9"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id10"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id11"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id12"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id13"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id14"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id15"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id16"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id17"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id18"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id19"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id20"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id21"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id22"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id23"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id24"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id25"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id26"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id27"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id28"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id29"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id30"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id31"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id32"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id33"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id34"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id35"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id36"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id37"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id38"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id39"/><xsl:text>GDNode, "create", .{  }, this);
    }
    

    pub fn getInstance() ?*GD0BuiltIn0GDNodes {
        Self.jclinit();
        if (Object.same(GD0BuiltIn0GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0BuiltIn0GDNodes.instance = Inheritance.upcast(@TypeOf(GD0BuiltIn0GDNodes.instance), GD0BuiltIn0GDNodes.create());
        }
        return Inheritance.upcast(?*GD0BuiltIn0GDNodes, Inheritance.upcast(?*GD0BuiltIn0GDNodes, Inheritance.cast(?*GD0BuiltIn0GDNodes, GD0BuiltIn0GDNodes.instance)));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        this.initFields();
    }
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
<xsl:text>};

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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GD0LayoutUtil = @import("org/allbinary/game/canvas/GD0LayoutUtil.zig").GD0LayoutUtil;
const GD0GDObjectsFactory = @import("org/allbinary/game/canvas/GD0GDObjectsFactory.zig").GD0GDObjectsFactory;
const GD0SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.zig").GD0SpecialAnimationGlobals;
const GD0SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.zig").GD0SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDStrings = @import("org/allbinary/game/layout/GDStrings.zig").GDStrings;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//selectedNodeIdSet=7
pub const GD0BuiltIn1GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    gdObjectsFactory: ?*GD0GDObjectsFactory = null,
    globals: ?*GD0SpecialAnimationGlobals = null,
    imageResources: ?*GD0SpecialAnimationImageResources = null,
    NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD0GDObjectsFactory, GD0GDObjectsFactory.getInstance());
        this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
        this.imageResources = Inheritance.upcast(?*GD0SpecialAnimationImageResources, GD0SpecialAnimationImageResources.getInstance());
        this.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id42"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id43"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id44"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id45"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id46"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id47"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id48"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id49"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id50"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id51"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id52"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id53"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id54"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id55"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id56"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id57"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id58"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id59"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id60"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id61"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id62"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id63"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id64"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id65"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id66"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id67"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id68"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id69"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id70"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id71"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id72"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id73"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id74"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id75"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id76"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id77"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id78"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id79"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id80"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id81"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id82"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id83"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id84"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id85"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id86"/><xsl:text>GDNode, "create", .{  }, this);
    }
    

    pub fn getInstance() ?*GD0BuiltIn1GDNodes {
        Self.jclinit();
        if (Object.same(GD0BuiltIn1GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD0BuiltIn1GDNodes.instance = Inheritance.upcast(@TypeOf(GD0BuiltIn1GDNodes.instance), GD0BuiltIn1GDNodes.create());
        }
        return Inheritance.upcast(?*GD0BuiltIn1GDNodes, Inheritance.upcast(?*GD0BuiltIn1GDNodes, Inheritance.cast(?*GD0BuiltIn1GDNodes, GD0BuiltIn1GDNodes.instance)));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        this.initFields();
    }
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
<xsl:text>};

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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GD1LayoutUtil = @import("org/allbinary/game/canvas/GD1LayoutUtil.zig").GD1LayoutUtil;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GD1SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.zig").GD1SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDStrings = @import("org/allbinary/game/layout/GDStrings.zig").GDStrings;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//selectedNodeIdSet=4
pub const GD1BuiltIn0GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    gdObjectsFactory: ?*GD1GDObjectsFactory = null,
    globals: ?*GD1SpecialAnimationGlobals = null,
    imageResources: ?*GD1SpecialAnimationImageResources = null,
    NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
        this.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id0"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id41"/><xsl:text>GDNode, "create", .{  }, this);
    }
    

    pub fn getInstance() ?*GD1BuiltIn0GDNodes {
        Self.jclinit();
        if (Object.same(GD1BuiltIn0GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1BuiltIn0GDNodes.instance = Inheritance.upcast(@TypeOf(GD1BuiltIn0GDNodes.instance), GD1BuiltIn0GDNodes.create());
        }
        return Inheritance.upcast(?*GD1BuiltIn0GDNodes, Inheritance.upcast(?*GD1BuiltIn0GDNodes, Inheritance.cast(?*GD1BuiltIn0GDNodes, GD1BuiltIn0GDNodes.instance)));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        this.initFields();
    }
</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[1])"><xsl:call-template name="events78"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[4])"><xsl:call-template name="events79"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text>};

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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.builtin

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
// const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
// const Image = @import("javax/microedition/lcdui/Image.zig").Image;
const JSONArray = @import("org/json/me/JSONArray.zig").JSONArray;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const GameGlobalsFactory = @import("org/allbinary/canvas/GameGlobalsFactory.zig").GameGlobalsFactory;
const GDGameGlobals = @import("org/allbinary/game/canvas/GDGameGlobals.zig").GDGameGlobals;
const GD1LayoutUtil = @import("org/allbinary/game/canvas/GD1LayoutUtil.zig").GD1LayoutUtil;
const GD1GDObjectsFactory = @import("org/allbinary/game/canvas/GD1GDObjectsFactory.zig").GD1GDObjectsFactory;
const GD1SpecialAnimationGlobals = @import("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.zig").GD1SpecialAnimationGlobals;
const GD1SpecialAnimationImageResources = @import("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.zig").GD1SpecialAnimationImageResources;
const GDExtensionGDNodes = @import("org/allbinary/game/canvas/GDExtensionGDNodes.zig").GDExtensionGDNodes;
const GDStructure = @import("org/allbinary/game/configuration/persistance/GDStructure.zig").GDStructure;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const CollidableCompositeLayer = @import("org/allbinary/game/layer/CollidableCompositeLayer.zig").CollidableCompositeLayer;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDStrings = @import("org/allbinary/game/layout/GDStrings.zig").GDStrings;
const GDObjectStrings = @import("org/allbinary/game/layout/GDObjectStrings.zig").GDObjectStrings;
const MyRandomFactory = @import("org/allbinary/game/rand/MyRandomFactory.zig").MyRandomFactory;
const GameTickDisplayInfoSingleton = @import("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.zig").GameTickDisplayInfoSingleton;
const MotionGestureInput = @import("org/allbinary/input/motion/gesture/MotionGestureInput.zig").MotionGestureInput;
const MotionGestureEvent = @import("org/allbinary/input/motion/gesture/observer/MotionGestureEvent.zig").MotionGestureEvent;
const SmallIntegerSingletonFactory = @import("org/allbinary/logic/math/SmallIntegerSingletonFactory.zig").SmallIntegerSingletonFactory;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const CommonSeps = @import("org/allbinary/string/CommonSeps.zig").CommonSeps;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const FileSystem = @import("org/allbinary/logic/io/file/FileSystem.zig").FileSystem;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const TimeDelayHelper = @import("org/allbinary/time/TimeDelayHelper.zig").TimeDelayHelper;
const ArrayUtil = @import("org/allbinary/util/ArrayUtil.zig").ArrayUtil;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const Exception = @import("java/lang/Exception.zig").Exception;

//selectedNodeIdSet=7
pub const GD1BuiltIn1GDNodes = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    nullUtil: ?*NullUtil = null,
    arrayUtil: ?*ArrayUtil = null,
    smallIntegerSingletonFactory: ?*SmallIntegerSingletonFactory = null,
    gameTickDisplayInfoSingleton: ?*GameTickDisplayInfoSingleton = null,
    gameGlobalsFactory: ?*GameGlobalsFactory = null,
    gdUtil: ?*GDUtil = null,
    gameGlobals: ?*GDGameGlobals = null,
    gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
    gdObjectsFactory: ?*GD1GDObjectsFactory = null,
    globals: ?*GD1SpecialAnimationGlobals = null,
    imageResources: ?*GD1SpecialAnimationImageResources = null,
    NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode = null,
    NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>: ?*GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode = null,
    var instance: ?Object = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = Inheritance.upcast(?Object, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*);
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
        this.arrayUtil = Inheritance.upcast(?*ArrayUtil, ArrayUtil.getInstance());
        this.smallIntegerSingletonFactory = Inheritance.upcast(?*SmallIntegerSingletonFactory, SmallIntegerSingletonFactory.getInstance());
        this.gameTickDisplayInfoSingleton = Inheritance.upcast(?*GameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.getInstance());
        this.gameGlobalsFactory = Inheritance.upcast(?*GameGlobalsFactory, GameGlobalsFactory.getInstance());
        this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
        this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
        this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
        this.gdObjectsFactory = Inheritance.upcast(?*GD1GDObjectsFactory, GD1GDObjectsFactory.getInstance());
        this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
        this.imageResources = Inheritance.upcast(?*GD1SpecialAnimationImageResources, GD1SpecialAnimationImageResources.getInstance());
        this.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id1"/><xsl:text>GDNode, "create", .{  }, this);
        this.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = Inheritance.createInner(GD</xsl:text><xsl:value-of select="$id40"/><xsl:text>GDNode, "create", .{  }, this);
    }
    

    pub fn getInstance() ?*GD1BuiltIn1GDNodes {
        Self.jclinit();
        if (Object.same(GD1BuiltIn1GDNodes.instance, Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_OBJECT").*)) {
            GD1BuiltIn1GDNodes.instance = Inheritance.upcast(@TypeOf(GD1BuiltIn1GDNodes.instance), GD1BuiltIn1GDNodes.create());
        }
        return Inheritance.upcast(?*GD1BuiltIn1GDNodes, Inheritance.upcast(?*GD1BuiltIn1GDNodes, Inheritance.cast(?*GD1BuiltIn1GDNodes, GD1BuiltIn1GDNodes.instance)));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        this.initFields();
    }
</xsl:text>
<xsl:for-each select="$selected"><xsl:choose>
<xsl:when test="generate-id()=generate-id($events[2])"><xsl:call-template name="events80"/></xsl:when>
<xsl:when test="generate-id()=generate-id($events[3])"><xsl:call-template name="events81"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported event graph</xsl:message></xsl:otherwise></xsl:choose></xsl:for-each>
<xsl:text>};

</xsl:text>
</xsl:template>

<xsl:template name="events0">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events1">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events2">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "RightGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "RightGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var RightGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                RightGDGameLayer = Inheritance.upcast(@TypeOf(RightGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(11)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(11)]), RightGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events3">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "ShipGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "ShipGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var ShipGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                ShipGDGameLayer = Inheritance.upcast(@TypeOf(ShipGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(7)]), ShipGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events4">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BackgroundGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BackgroundGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var BackgroundGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                BackgroundGDGameLayer = Inheritance.upcast(@TypeOf(BackgroundGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(8)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(8)]), BackgroundGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events5">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BaseGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BaseGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var BaseGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                BaseGDGameLayer = Inheritance.upcast(@TypeOf(BaseGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(19)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(19)]), BaseGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events6">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events7">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>").*)].?, "processReleased", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>").*)].?, "processReleased", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events8">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BaseGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BaseGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var BaseGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                BaseGDGameLayer = Inheritance.upcast(@TypeOf(BaseGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(19)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(19)]), BaseGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events9">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events10">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events11">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "Invader2GDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "Invader2GDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var Invader2GDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                Invader2GDGameLayer = Inheritance.upcast(@TypeOf(Invader2GDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(5)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(5)]), Invader2GDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events12">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events13">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events14">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "Invader3GDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "Invader3GDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var Invader3GDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                Invader3GDGameLayer = Inheritance.upcast(@TypeOf(Invader3GDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(6)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(6)]), Invader3GDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events15">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events16">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>").*)].?, "processReleased", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events17">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id129"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id130"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id131"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events18">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id132"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id133"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id134"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events19">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id135"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events20">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id136"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id137"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events21">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id138"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id140"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id139"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events22">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events23">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id141"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events24">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events25">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id142"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id143"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id144"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id145"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id146"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id147"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events26">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id148"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id149"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id150"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id151"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events27">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BulletGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BulletGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var BulletGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                BulletGDGameLayer = Inheritance.upcast(@TypeOf(BulletGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(9)]), BulletGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id152"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events28">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BombGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BombGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var BombGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                BombGDGameLayer = Inheritance.upcast(@TypeOf(BombGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(16)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(16)]), BombGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id153"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events29">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id154"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id155"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id156"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events30">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id157"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id158"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id159"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id160"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id161"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events31">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id162"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events32">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id163"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id165"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id164"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events33">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events34">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id166"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id167"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id168"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events35">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events36">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id169"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events37">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events38">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "LeftGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "LeftGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var LeftGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                LeftGDGameLayer = Inheritance.upcast(@TypeOf(LeftGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(10)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(10)]), LeftGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id170"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id171"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events39">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "FireGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "FireGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var FireGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                FireGDGameLayer = Inheritance.upcast(@TypeOf(FireGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(12)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(12)]), FireGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id172"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id173"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events40">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events41">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events42">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BackgroundGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "BackgroundGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var BackgroundGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                BackgroundGDGameLayer = Inheritance.upcast(@TypeOf(BackgroundGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(8)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(8)]), BackgroundGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id174"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id175"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events43">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events44">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::While - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        gdStrings: ?*GDStrings = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,
        iterationTotal: i64 = 0,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.gdStrings = Inheritance.upcast(?*GDStrings, GDStrings.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=");
            this.iterationTotal = 0;
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            self.iterationTotal = 0;
            while (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "process", .{  })) {
                self.iterationTotal += 1;
                if (@rem(self.iterationTotal, 10000) == 0) {
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(String.plus(self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>, Inheritance.fieldPointer(self.gdStrings.?, "LONG_RUNNING_WHILE_LOOP").*), self.iterationTotal), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            self.iterationTotal = 0;
            while (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                self.iterationTotal += 1;
                if (@rem(self.iterationTotal, 10000) == 0) {
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(String.plus(self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>, Inheritance.fieldPointer(self.gdStrings.?, "LONG_RUNNING_WHILE_LOOP").*), self.iterationTotal), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            self.iterationTotal = 0;
            while (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                self.iterationTotal += 1;
                if (@rem(self.iterationTotal, 10000) == 0) {
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(String.plus(self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>, Inheritance.fieldPointer(self.gdStrings.?, "LONG_RUNNING_WHILE_LOOP").*), self.iterationTotal), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            self.iterationTotal = 0;
            while (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                self.iterationTotal += 1;
                if (@rem(self.iterationTotal, 10000) == 0) {
                    _ = Inheritance.call(Inheritance.fieldPointer(self, "logUtil").*.?, "putF", .{ String.plus(String.plus(self.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>, Inheritance.fieldPointer(self.gdStrings.?, "LONG_RUNNING_WHILE_LOOP").*), self.iterationTotal), self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").* });
                }
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id179"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id181"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id183"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id178"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id180"/><xsl:text>").*)].?, "processEnd", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id182"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events45">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id184"/><xsl:text>").*)].?, "processReleased", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id185"/><xsl:text>").*)].?, "processReleased", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id186"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events46">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events47">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id187"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events48">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "Invader1GDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "Invader1GDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var Invader1GDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                Invader1GDGameLayer = Inheritance.upcast(@TypeOf(Invader1GDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(4)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(4)]), Invader1GDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id188"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id189"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id190"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events49">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id191"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events50">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const size3: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
            {
                var index3: i32 = 0;
                while (index3 &lt; size3) : (index3 += 1) {
                const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ index3 })));
                _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
                }
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const size3: i32 = Inheritance.call(Inheritance.fieldPointer(self.globals.?, "EnemyGDGameLayerListOfList").*.?, "size", .{  });
            {
                var index3: i32 = 0;
                while (index3 &lt; size3) : (index3 += 1) {
                const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, Inheritance.call(Inheritance.fieldPointer(self.globals.?, "EnemyGDGameLayerListOfList").*.?, "get", .{ index3 })));
                _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
                }
            }
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var EnemyGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                EnemyGDGameLayer = Inheritance.upcast(@TypeOf(EnemyGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(0)]), EnemyGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events51">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id192"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id193"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events52">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id194"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id195"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events53">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id196"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id197"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id198"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events54">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id199"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id200"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id201"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events55">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id202"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id203"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id204"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events56">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id205"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id206"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id207"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events57">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id208"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id209"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id210"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events58">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events59">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id211"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id212"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id213"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id214"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id215"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id216"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events60">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id217"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id218"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events61">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id219"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events62">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id220"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events63">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id221"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events64">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id222"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id223"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events65">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id224"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events66">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id225"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id226"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events67">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processCreate", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processEnd", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id227"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id229"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id228"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events68">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id230"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id231"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id232"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id233"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id234"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events69">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id235"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id236"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events70">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events71">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events72">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "UFOGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return Inheritance.call(self, "process", .{  });
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            const gdGameLayerList: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.fieldPointer(self.globals.?, "UFOGDGameLayerList").*);
            _ = Inheritance.call(self, "processList", .{ gdGameLayerList });
            return true;
        }
        

        // throws Exception
        pub fn processList(self: *Self1, gdGameLayerList: ?*BasicArrayList) void {
            var UFOGDGameLayer: ?*GDGameLayer = null;
            var index: i32 = 0;
            while (index &lt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                const initialSize: i32 = Inheritance.call(gdGameLayerList.?, "size", .{  });
                UFOGDGameLayer = Inheritance.upcast(@TypeOf(UFOGDGameLayer), Inheritance.cast(?*GDGameLayer, Inheritance.call(gdGameLayerList.?, "get", .{ index })));
                Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(15)] = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").*[@intCast(15)]), UFOGDGameLayer);
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id237"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                if (initialSize &gt; Inheritance.call(gdGameLayerList.?, "size", .{  })) {
                    index -= 1;
                }
                index += 1;
            }
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events73">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id238"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id239"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events74">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>").*)].?, "processGD", .{ Inheritance.fieldPointer(self.gameGlobals.?, "tempGameLayerArray").* });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id240"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id241"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id242"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id243"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id244"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id245"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events75">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id246"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events76">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = lastMotionGestureInput;
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            return true;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events77">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD0SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD0SpecialAnimationGlobals, GD0SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>").*)].?, "process", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>").*)].?, "process", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id247"/><xsl:text>").*)].?, "processReleased", .{  });
            _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id248"/><xsl:text>").*)].?, "processReleased", .{  });
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events78">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD1SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "process", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "process", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "process", .{  });
            }
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processIndex", .{ index3 })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processIndex", .{ index3 });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processIndex", .{ index3 });
            }
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>").*)].?, "processReleased", .{  });
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events79">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD1SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id177"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events80">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD1SpecialAnimationGlobals = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
    };
</xsl:text>
</xsl:template>

<xsl:template name="events81">
<xsl:variable name="nodeId" select="number(substring(generate-id(.),2)) - 65536"/><xsl:text>    //BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    pub const GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.node.builtin.GD</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>GDNode";
        base: GDNode = undefined,
        jouter: ?*Self = null,
        nullUtil: ?*NullUtil = null,
        gdUtil: ?*GDUtil = null,
        gameGlobals: ?*GDGameGlobals = null,
        gdExtensionGDNodes: ?*GDExtensionGDNodes = null,
        globals: ?*GD1SpecialAnimationGlobals = null,
        EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text>: ?*String = null,

    fn initFields(this: *Self1) void {
            this.nullUtil = Inheritance.upcast(?*NullUtil, NullUtil.getInstance());
            this.gdUtil = Inheritance.upcast(?*GDUtil, GDUtil.getInstance());
            this.gameGlobals = Inheritance.upcast(?*GDGameGlobals, GDGameGlobals.getInstance());
            this.gdExtensionGDNodes = Inheritance.upcast(?*GDExtensionGDNodes, GDExtensionGDNodes.getInstance());
            this.globals = Inheritance.upcast(?*GD1SpecialAnimationGlobals, GD1SpecialAnimationGlobals.getInstance());
            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$nodeId"/><xsl:text> = String.literal("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=");
    }
        

        pub fn create() *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit();
            return this;
        }

        pub fn jinit(this: *Self1) void {
            _ = &amp;this;
            Inheritance.construct(&amp;this.base, "create1", .{ </xsl:text><xsl:value-of select="$nodeId"/><xsl:text> });
            this.initFields();
            Inheritance.bindOverrides(this);
        }
        

        // throws Exception
        pub fn process(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processIndex(self: *Self1, index3: i32) bool {
            _ = index3;
            _ = Inheritance.callSuper(&amp;self.base, "processStats", .{  });
            return true;
        }
        

        // throws Exception
        pub fn processMotion(self: *Self1, motionGestureEvent: ?*MotionGestureEvent, lastMotionGestureInput: ?*MotionGestureInput) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processMotionStats", .{ motionGestureEvent });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processMotion", .{ motionGestureEvent, lastMotionGestureInput });
            }
            return true;
        }
        

        // throws Exception
        pub fn processGD(self: *Self1, gameLayerArray: []?*GDGameLayer) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processGDStats", .{ gameLayerArray });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processGD", .{ gameLayerArray });
            }
            return true;
        }
        

        // throws Exception
        pub fn processReleased(self: *Self1) bool {
            _ = Inheritance.callSuper(&amp;self.base, "processReleasedStats", .{  });
            if (Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id176"/><xsl:text>").*)].?, "processReleased", .{  })) {
                _ = Inheritance.call(Inheritance.fieldPointer(self.gameGlobals.?, "nodeArray").*[@intCast(Inheritance.fieldPointer(self.gameGlobals.?, "NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>").*)].?, "processReleased", .{  });
                return true;
            }
            return false;
        }
    };
</xsl:text>
</xsl:template>
</xsl:stylesheet>

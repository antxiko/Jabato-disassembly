# Part one: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. The original text comes first, then the translation.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:60px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-a"><div class="plano" style="width:1000px;height:1396px">
<svg width="1000" height="1396"><line x1="414" y1="46" x2="414" y2="162" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="162" x2="414" y2="278" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="162" x2="582" y2="162" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="162" x2="246" y2="162" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="278" x2="414" y2="394" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="394" x2="414" y2="510" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="510" x2="582" y2="510" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="510" x2="582" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="510" x2="414" y2="394" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="626" x2="582" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="626" x2="750" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="626" x2="414" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="626" x2="750" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="626" x2="918" y2="626" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="626" x2="246" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="626" x2="246" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="742" x2="414" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="742" x2="750" y2="858" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="858" x2="750" y2="974" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="974" x2="750" y2="1090" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1090" x2="918" y2="1090" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="1090" x2="918" y2="1206" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="1206" x2="750" y2="1206" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1206" x2="582" y2="1206" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="1206" x2="414" y2="1322" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1206" x2="246" y2="1206" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="1322" x2="582" y2="1322" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1322" x2="246" y2="1322" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="1322" x2="750" y2="1322" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="1322" x2="918" y2="1322" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="1206" x2="414" y2="1206" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#a3" style="left:350px;top:14px"><img src="imagenes/loc_a_03.png" alt="Your cell">3. Your cell</a>
<a href="#a4" style="left:350px;top:130px"><img src="imagenes/loc_a_04.png" alt="The hall">4. The hall</a>
<a href="#a5" style="left:350px;top:246px"><img src="imagenes/loc_a_05.png" alt="The guards">5. The guards</a>
<a href="#a6" style="left:350px;top:362px"><img src="imagenes/loc_a_06.png" alt="Corridor">6. Corridor</a>
<a href="#a7" style="left:350px;top:478px"><img src="imagenes/loc_a_07.png" alt="Corridor">7. Corridor</a>
<a href="#a8" style="left:518px;top:478px"><img src="imagenes/loc_a_08.png" alt="Corridor">8. Corridor</a>
<a href="#a9" style="left:518px;top:594px"><img src="imagenes/loc_a_09.png" alt="Outside the prison">9. Outside the prison</a>
<a href="#a10" style="left:686px;top:594px"><img src="imagenes/loc_a_10.png" alt="The Vestals">10. The Vestals</a>
<a href="#a11" style="left:350px;top:594px"><img src="imagenes/loc_a_11.png" alt="The Colosseum">11. The Colosseum</a>
<a href="#a12" style="left:182px;top:594px"><img src="imagenes/loc_a_12.png" alt="The stands">12. The stands</a>
<a href="#a14" style="left:518px;top:130px"><img src="imagenes/loc_a_14.png" alt="Another cell">14. Another cell</a>
<a href="#a15" style="left:182px;top:130px"><img src="imagenes/loc_a_15.png" alt="Empty cell">15. Empty cell</a>
<a href="#a16" style="left:182px;top:710px"><img src="imagenes/loc_a_16.png" alt="The auction">16. The auction</a>
<a href="#a17" style="left:518px;top:710px"><img src="imagenes/loc_a_17.png" alt="The Pantheon">17. The Pantheon</a>
<a href="#a18" style="left:350px;top:710px"><img src="imagenes/loc_a_18.png" alt="Inside the Pantheon">18. Inside the Pantheon</a>
<a href="#a19" style="left:686px;top:710px"><img src="imagenes/loc_a_19.png" alt="Via Appia">19. Via Appia</a>
<a href="#a20" style="left:686px;top:826px"><img src="imagenes/loc_a_20.png" alt="Cecilia Metella">20. Cecilia Metella</a>
<a href="#a21" style="left:686px;top:942px"><img src="imagenes/loc_a_21.png" alt="The outskirts">21. The outskirts</a>
<a href="#a22" style="left:854px;top:594px"><img src="imagenes/loc_a_22.png" alt="The courtyard">22. The courtyard</a>
<a href="#a26" style="left:14px;top:594px"><img src="imagenes/loc_a_26.png" alt="Dead">26. Dead</a>
<a href="#a28" style="left:686px;top:1058px"><img src="imagenes/loc_a_28.png" alt="The caravans">28. The caravans</a>
<a href="#a29" style="left:854px;top:1058px"><img src="imagenes/loc_a_29.png" alt="The wagon">29. The wagon</a>
<a href="#a30" style="left:854px;top:1174px"><img src="imagenes/loc_a_30.png" alt="Gaul">30. Gaul</a>
<a href="#a31" style="left:686px;top:1174px"><img src="imagenes/loc_a_31.png" alt="The sanctuary">31. The sanctuary</a>
<a href="#a33" style="left:350px;top:1174px"><img src="imagenes/loc_a_33.png" alt="The tavern">33. The tavern</a>
<a href="#a34" style="left:182px;top:1174px"><img src="imagenes/loc_a_34.png" alt="The cellar">34. The cellar</a>
<a href="#a37" style="left:350px;top:1290px"><img src="imagenes/loc_a_37.png" alt="Saguntum">37. Saguntum</a>
<a href="#a38" style="left:182px;top:1290px"><img src="imagenes/loc_a_38.png" alt="The fortress">38. The fortress</a>
<a href="#a39" style="left:518px;top:1290px"><img src="imagenes/loc_a_39.png" alt="The harbour gate">39. The harbour gate</a>
<a href="#a40" style="left:686px;top:1290px"><img src="imagenes/loc_a_40.png" alt="The ship">40. The ship</a>
<a href="#a41" style="left:854px;top:1290px"><img src="imagenes/loc_a_41.png" alt="Bound for Africa">41. Bound for Africa</a>
<a href="#a42" style="left:518px;top:1174px"><img src="imagenes/loc_a_42.png" alt="The village">42. The village</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a3"><p><strong>3. Your cell</strong></p>
<p><img src="imagenes/loc_a_03.png" alt="Your cell"></p>
<p>De momento estás en una fría celda, junto a un fiambre bastante deteriorado. Tras los barrotes de tu puerta ves un lóbrego vestíbulo.</p>
<p class="trad">For now you are in a cold cell, next to a rather decayed stiff. Through the bars of your door you see a gloomy hall.</p>
<p>Here you find: a paving stone (in the wall), a belt (the corpse wears it).</p>
<p class="salidas"><a href="#a4">Out: The hall</a> <em>(with the keys, which the jailer has)</em></p>
</div>
<div class="sitio" id="a4"><p><strong>4. The hall</strong></p>
<p><img src="imagenes/loc_a_04.png" alt="The hall"></p>
<p>El vestíbulo de la cárcel es poco acogedor. Sobre todo para el carcelero que yace muerto en el suelo. Además de tu celda, hay dos más, una a la derecha y otra a la izquierda. Hacia el Sur se oyen ruidos.</p>
<p class="trad">The prison hall is not very welcoming. Least of all for the jailer lying dead on the floor. Besides your cell there are two more, one on the right and one on the left. Noises come from the South.</p>
<p>Here you find: an unlit torch, a Roman&#x27;s clothes (the jailer wears them).</p>
<p class="salidas"><a href="#a3">North: Your cell</a> <em>(with the door open)</em><br><a href="#a5">South: The guards</a> <em>(dressed as a Roman, or they kill you)</em><br><a href="#a14">East: Another cell</a> <em>(with the keys)</em><br><a href="#a15">West: Empty cell</a> <em>(with the keys)</em></p>
</div>
<div class="sitio" id="a5"><p><strong>5. The guards</strong></p>
<p><img src="imagenes/loc_a_05.png" alt="The guards"></p>
<p>Estás en el espartano cuartelillo de los guardas. Como único mueble destaca una mesa de noble madera que en estos momentos solo tiene varias jarras de cerveza.</p>
<p class="trad">You are in the guards&#x27; spartan quarters. The only furniture is a table of noble wood, which at the moment holds just several jugs of beer.</p>
<p>Here you find: a ring (a guard wears it).</p>
<p class="salidas"><a href="#a4">North: The hall</a><br><a href="#a6">South: Corridor</a> <em>(with the guards asleep, or they kill you)</em></p>
</div>
<div class="sitio" id="a6"><p><strong>6. Corridor</strong></p>
<p><img src="imagenes/loc_a_06.png" alt="Corridor"></p>
<p>Estás en un tortuoso y fétido corredor dentro de la cárcel.</p>
<p class="trad">You are in a winding, foul-smelling corridor inside the prison.</p>
<p class="salidas"><a href="#a5">North: The guards</a><br><a href="#a7">South: Corridor</a><br><a href="#a7">East: Corridor</a><br><a href="#a6">West: Corridor</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. Corridor</strong></p>
<p><img src="imagenes/loc_a_07.png" alt="Corridor"></p>
<p>Estás en un corredor fétido y tortuoso dentro de la cárcel.</p>
<p class="trad">You are in a foul-smelling, winding corridor inside the prison.</p>
<p class="salidas"><a href="#a6">North: Corridor</a><br><a href="#a6">South: Corridor</a><br><a href="#a8">East: Corridor</a> <em>(with the torch lit, or you die)</em><br><a href="#a7">West: Corridor</a></p>
</div>
<div class="sitio" id="a8"><p><strong>8. Corridor</strong></p>
<p><img src="imagenes/loc_a_08.png" alt="Corridor"></p>
<p>Estás en un fétido y tortuoso corredor dentro de la cárcel.</p>
<p class="trad">You are in a foul, winding corridor inside the prison.</p>
<p class="salidas"><a href="#a8">North: Corridor</a><br><a href="#a9">South: Outside the prison</a><br><a href="#a6">East: Corridor</a><br><a href="#a7">West: Corridor</a></p>
</div>
<div class="sitio" id="a9"><p><strong>9. Outside the prison</strong></p>
<p><img src="imagenes/loc_a_09.png" alt="Outside the prison"></p>
<p>Estás en el exterior de la cárcel. Ves varias avenidas de la bella Roma Imperial.</p>
<p class="trad">You are outside the prison. You see several avenues of beautiful Imperial Rome.</p>
<p class="salidas"><a href="#a8">North: Corridor</a><br><a href="#a17">South: The Pantheon</a><br><a href="#a10">East: The Vestals</a><br><a href="#a11">West: The Colosseum</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. The Vestals</strong></p>
<p><img src="imagenes/loc_a_10.png" alt="The Vestals"></p>
<p>Estás frente a la Casa de las Vestales, bello edificio de corte clásico que da cobijo a éstas sacerdotisas.</p>
<p class="trad">You are in front of the House of the Vestals, a fine classical building that shelters these priestesses.</p>
<p class="salidas"><a href="#a19">South: Via Appia</a><br><a href="#a22">In: The courtyard</a> <em>(if you give the Vestal the rose)</em><br><a href="#a9">West: Outside the prison</a></p>
</div>
<div class="sitio" id="a11"><p><strong>11. The Colosseum</strong></p>
<p><img src="imagenes/loc_a_11.png" alt="The Colosseum"></p>
<p>Estás ante el mayor monumento de Roma: El Coliseo. Numerosos pasillos y pasadizos te conducen al interior. Dentro podrás admirar la fuerza y agilidad de los gladiadores.</p>
<p class="trad">You are before the greatest monument in Rome: the Colosseum. Many passages and corridors lead you inside. There you can admire the strength and agility of the gladiators.</p>
<p class="salidas"><a href="#a9">East: Outside the prison</a><br><a href="#a12">In: The stands</a></p>
</div>
<div class="sitio" id="a12"><p><strong>12. The stands</strong></p>
<p><img src="imagenes/loc_a_12.png" alt="The stands"></p>
<p>Desde las seis filas de escalinatas del Coliseo, los espectadores tienen una buena vista de los dramas que ocurren en la arena.</p>
<p class="trad">From the six rows of steps in the Colosseum, the spectators have a good view of the dramas in the arena.</p>
<p class="salidas"><a href="#a11">Out: The Colosseum</a><br><a href="#a16">South: The auction</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. Another cell</strong></p>
<p><img src="imagenes/loc_a_14.png" alt="Another cell"></p>
<p>Entras en otra fría celda y te encuentras con otro fiambre medio putrefacto.</p>
<p class="trad">You enter another cold cell and find another half-rotten stiff.</p>
<p>Here you find: a tinderbox.</p>
<p class="salidas"><a href="#a4">Out: The hall</a> <em>(with the door open)</em></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Empty cell</strong></p>
<p><img src="imagenes/loc_a_15.png" alt="Empty cell"></p>
<p>Ahora entras en una celda, pero está vacía, sin ningún oloroso habitante.</p>
<p class="trad">Now you enter a cell, but it is empty, without a single smelly tenant.</p>
<p>Here you find: a pouch.</p>
<p class="salidas"><a href="#a4">Out: The hall</a> <em>(with the door open)</em></p>
</div>
<div class="sitio" id="a16"><p><strong>16. The auction</strong></p>
<p><img src="imagenes/loc_a_16.png" alt="The auction"></p>
<p>La sala de subastas de esclavos es un triste lugar que huele a sudor, miseria y doliente humanidad.</p>
<p class="trad">The slave auction room is a sad place that smells of sweat, misery and suffering humanity.</p>
<p class="salidas"><a href="#a12">North: The stands</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. The Pantheon</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="The Pantheon"></p>
<p>Ante el templo de todos los dioses del Olimpo y maravilla de la arquitectura romana: El Panteón de Agripa.</p>
<p class="trad">Before the temple of all the gods of Olympus and a wonder of Roman architecture: Agrippa&#x27;s Pantheon.</p>
<p class="salidas"><a href="#a9">North: Outside the prison</a><br><a href="#a18">In: Inside the Pantheon</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Inside the Pantheon</strong></p>
<p><img src="imagenes/loc_a_18.png" alt="Inside the Pantheon"></p>
<p>El interior del Panteón consiste en una inmensa bóveda que recibe la luz por un orificio superior.</p>
<p class="trad">The inside of the Pantheon is an immense vault lit through an opening at the top.</p>
<p>Here you find: a pile of money (Cuáles gives it to Fideo).</p>
<p class="salidas"><a href="#a17">Out: The Pantheon</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Via Appia</strong></p>
<p><img src="imagenes/loc_a_19.png" alt="Via Appia"></p>
<p>La Via Appia es la más importante calzada de comunicación entre la Ciudad Eterna y sus provincias.</p>
<p class="trad">The Via Appia is the most important road between the Eternal City and its provinces.</p>
<p>Here you find: a red rose.</p>
<p class="salidas"><a href="#a10">North: The Vestals</a><br><a href="#a20">South: Cecilia Metella</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Cecilia Metella</strong></p>
<p><img src="imagenes/loc_a_20.png" alt="Cecilia Metella"></p>
<p>Estás junto a la tumba de la patricia Cecilia Metella, el más bello monumento de la Via Appia.</p>
<p class="trad">You are next to the tomb of the patrician Cecilia Metella, the finest monument on the Via Appia.</p>
<p class="salidas"><a href="#a19">North: Via Appia</a><br><a href="#a21">South: The outskirts</a> <em>(if Taurus beats the gladiator)</em></p>
</div>
<div class="sitio" id="a21"><p><strong>21. The outskirts</strong></p>
<p><img src="imagenes/loc_a_21.png" alt="The outskirts"></p>
<p>Ya estás en las afueras de Roma y alejándote de ella por la Via Appia.</p>
<p class="trad">You are now on the outskirts of Rome, leaving it along the Via Appia.</p>
<p class="salidas"><a href="#a28">South: The caravans</a><br><a href="#a20">North: Cecilia Metella</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. The courtyard</strong></p>
<p><img src="imagenes/loc_a_22.png" alt="The courtyard"></p>
<p>Imprudentemente te has introducido en el inviolable patio de las intocables Vestales.</p>
<p class="trad">Rashly, you have entered the inviolable courtyard of the untouchable Vestals.</p>
<p class="salidas"><a href="#a10">Out: The Vestals</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. Dead</strong></p>
<p><img src="imagenes/loc_a_26.png" alt="Dead"></p>
<p>Sufres un poco mientras la vida se te va escapando dulcemente. Al final del proceso, muerto eres.</p>
<p class="trad">You suffer a little while life gently slips away. At the end of the process, you are dead.</p>
<p><em>Every death ends up here.</em></p>
</div>
<div class="sitio" id="a28"><p><strong>28. The caravans</strong></p>
<p><img src="imagenes/loc_a_28.png" alt="The caravans"></p>
<p>Todo el lugar vibra de actividad, pues hay varias caravanas a punto de partir. Un malencarado sujeto dirige toda la operación.</p>
<p class="trad">The whole place buzzes with activity, as several caravans are about to leave. A rough-looking fellow runs the whole operation.</p>
<p class="salidas"><a href="#a29">Up: The wagon</a> <em>(if Fideo comes along)</em><br><a href="#a21">North: The outskirts</a><br><a href="#a21">East: The outskirts</a><br><a href="#a21">West: The outskirts</a></p>
</div>
<div class="sitio" id="a29"><p><strong>29. The wagon</strong></p>
<p><img src="imagenes/loc_a_29.png" alt="The wagon"></p>
<p>Estás un poco apretujado dentro de uno de los carromatos de la caravana.</p>
<p class="trad">You are a little squashed inside one of the caravan&#x27;s wagons.</p>
<p class="salidas"><a href="#a30">Down: Gaul</a> <em>(once the caravan stops)</em></p>
</div>
<div class="sitio" id="a30"><p><strong>30. Gaul</strong></p>
<p><img src="imagenes/loc_a_30.png" alt="Gaul"></p>
<p>Llegas a un sereno y bucólico paraje de la Galia, cercano a la guarnición romana de Massilia.</p>
<p class="trad">You reach a serene and bucolic spot in Gaul, near the Roman garrison of Massilia.</p>
<p>Here you find: a magic potion (the old man gives it to you).</p>
<p class="salidas"><a href="#a31">West: The sanctuary</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. The sanctuary</strong></p>
<p><img src="imagenes/loc_a_31.png" alt="The sanctuary"></p>
<p>Estás profanando uno de los más sagrados santuarios megalíticos de los galos.</p>
<p class="trad">You are desecrating one of the most sacred megalithic sanctuaries of the Gauls.</p>
<p class="salidas"><a href="#a30">East: Gaul</a><br><a href="#a42">Wait: The village</a> <em>(the Gauls catch you)</em></p>
</div>
<div class="sitio" id="a33"><p><strong>33. The tavern</strong></p>
<p><img src="imagenes/loc_a_33.png" alt="The tavern"></p>
<p>Estás en la taberna de Monte Picayum, elegante hostal hispánicus. Un agradable fuego caldea la estancia.</p>
<p class="trad">You are in the tavern of Monte Picayum, an elegant hostal hispánicus. A pleasant fire warms the room.</p>
<p>Here you find: a cheese.</p>
<p class="salidas"><a href="#a37">South: Saguntum</a><br><a href="#a34">Down: The cellar</a> <em>(with the torch lit)</em></p>
</div>
<div class="sitio" id="a34"><p><strong>34. The cellar</strong></p>
<p><img src="imagenes/loc_a_34.png" alt="The cellar"></p>
<p>El tenebroso, mohoso y soso sótano de la taberna está en un estado de abandono lamentable, muy propicio para refugio de todo tipo de alimañas.</p>
<p class="trad">The dark, mouldy and dreary cellar of the tavern is in a sorry state of neglect, just right as a refuge for all kinds of vermin.</p>
<p>Here you find: a mouse.</p>
<p class="salidas"><a href="#a33">Up: The tavern</a></p>
</div>
<div class="sitio" id="a37"><p><strong>37. Saguntum</strong></p>
<p><img src="imagenes/loc_a_37.png" alt="Saguntum"></p>
<p>La fortaleza de Saguntum está rodeada por una amplia y rica vega.</p>
<p class="trad">The fortress of Saguntum is surrounded by a wide and rich plain.</p>
<p>Here you find: a cage.</p>
<p class="salidas"><a href="#a39">East: The harbour gate</a><br><a href="#a33">North: The tavern</a><br><a href="#a38">Up: The fortress</a> <em>(once the Carthaginians have gone)</em><br><a href="#a38">In: The fortress</a> <em>(once the Carthaginians have gone)</em></p>
</div>
<div class="sitio" id="a38"><p><strong>38. The fortress</strong></p>
<p><img src="imagenes/loc_a_38.png" alt="The fortress"></p>
<p>Te encuentras en el interior de la fortaleza. Aunque la población local mantiene el ánimo, se nota por doquier el cruel rastro de la guerra. Agradecidos, los saguntinos os vitorean.</p>
<p class="trad">You are inside the fortress. Although the townspeople keep their spirits up, the cruel mark of war is everywhere. The grateful Saguntines cheer you.</p>
<p>Here you find: a pile of money (Scipio gives it to you).</p>
<p class="salidas"><a href="#a37">Down: Saguntum</a><br><a href="#a37">Out: Saguntum</a></p>
</div>
<div class="sitio" id="a39"><p><strong>39. The harbour gate</strong></p>
<p><img src="imagenes/loc_a_39.png" alt="The harbour gate"></p>
<p>Estás justo ante las puertas de acceso al interior del puerto. Cerca quedan los Altius Fornius del Mare Nostrum.</p>
<p class="trad">You are right in front of the gates to the harbour. Nearby are the Altius Fornius of the Mare Nostrum.</p>
<p class="salidas"><a href="#a37">West: Saguntum</a><br><a href="#a40">In: The ship</a> <em>(once Taurus breaks the gate)</em></p>
</div>
<div class="sitio" id="a40"><p><strong>40. The ship</strong></p>
<p><img src="imagenes/loc_a_40.png" alt="The ship"></p>
<p>Estás ante uno de los muchos barcos que se aprestan a partir de éste ocupado puerto marino. El capitán del barco te observa.</p>
<p class="trad">You are in front of one of the many ships getting ready to leave this busy seaport. The ship&#x27;s captain watches you.</p>
<p class="salidas"><a href="#a39">Out: The harbour gate</a><br><a href="#a41">In: Bound for Africa</a> <em>(if you pay the captain)</em><br><a href="#a41">Up: Bound for Africa</a> <em>(if you pay the captain)</em></p>
</div>
<div class="sitio" id="a41"><p><strong>41. Bound for Africa</strong></p>
<p><img src="imagenes/loc_a_41.png" alt="Bound for Africa"></p>
<p>Por fin estás dentro del barco, libre del yugo opresor del Imperio y rumbo a Africa. Por tu mente pasan gratos recuerdos de tiempos más felices junto a tu amada Claudia y tu corazón se acelera al saberla más cercana.</p>
<p class="trad">At last you are on board, free from the oppressive yoke of the Empire and bound for Africa. Fond memories of happier times with your beloved Claudia cross your mind, and your heart races knowing she is closer.</p>
</div>
<div class="sitio" id="a42"><p><strong>42. The village</strong></p>
<p><img src="imagenes/loc_a_42.png" alt="The village"></p>
<p>El poblado de la tribu gala tiene una amplia plazoleta central rodeada por fuertes construcciones de variados estilos. El fortachón Oburrix mira a Taurus con evidente cabreo.</p>
<p class="trad">The village of the Gaulish tribe has a wide central square surrounded by sturdy buildings of various styles. Strongman Oburrix looks at Taurus, visibly annoyed.</p>
<p class="salidas"><a href="#a33">Go on: The tavern</a> <em>(if Taurus beats Oburrix with the potion)</em></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a3',false);
})();
</script>

The ones that show three faces and the letters AD have no picture of their own: the game puts that one in all of them.

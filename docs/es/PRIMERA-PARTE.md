# Primera parte: el mapa

**Pulsa en una localidad para ir a ella**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta.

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
<svg width="1000" height="1396"><line x1="414" y1="44" x2="414" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="160" x2="414" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="160" x2="582" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="160" x2="246" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="392" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="582" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="508" x2="582" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="508" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="624" x2="582" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="750" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="414" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="624" x2="750" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="624" x2="918" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="624" x2="246" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="624" x2="246" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="740" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="740" x2="750" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="750" y2="972" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="972" x2="750" y2="1088" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1088" x2="918" y2="1088" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="1088" x2="918" y2="1204" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="1204" x2="750" y2="1204" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="1204" x2="582" y2="1204" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="1204" x2="414" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1204" x2="246" y2="1204" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="1320" x2="582" y2="1320" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="1320" x2="246" y2="1320" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="1320" x2="750" y2="1320" stroke="#b8862f" stroke-width="3"/><line x1="750" y1="1320" x2="918" y2="1320" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="1204" x2="414" y2="1204" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#a3" style="left:350px;top:14px"><img src="../imagenes/loc_a_03.png" alt="Tu celda">3. Tu celda</a>
<a href="#a4" style="left:350px;top:130px"><img src="../imagenes/loc_a_04.png" alt="El vestíbulo">4. El vestíbulo</a>
<a href="#a5" style="left:350px;top:246px"><img src="../imagenes/loc_a_05.png" alt="Los guardas">5. Los guardas</a>
<a href="#a6" style="left:350px;top:362px"><img src="../imagenes/loc_a_06.png" alt="Corredor">6. Corredor</a>
<a href="#a7" style="left:350px;top:478px"><img src="../imagenes/loc_a_07.png" alt="Corredor">7. Corredor</a>
<a href="#a8" style="left:518px;top:478px"><img src="../imagenes/loc_a_08.png" alt="Corredor">8. Corredor</a>
<a href="#a9" style="left:518px;top:594px"><img src="../imagenes/loc_a_09.png" alt="Fuera de la cárcel">9. Fuera de la cárcel</a>
<a href="#a10" style="left:686px;top:594px"><img src="../imagenes/loc_a_10.png" alt="Las Vestales">10. Las Vestales</a>
<a href="#a11" style="left:350px;top:594px"><img src="../imagenes/loc_a_11.png" alt="El Coliseo">11. El Coliseo</a>
<a href="#a12" style="left:182px;top:594px"><img src="../imagenes/loc_a_12.png" alt="Las gradas">12. Las gradas</a>
<a href="#a14" style="left:518px;top:130px"><img src="../imagenes/loc_a_14.png" alt="Otra celda">14. Otra celda</a>
<a href="#a15" style="left:182px;top:130px"><img src="../imagenes/loc_a_15.png" alt="Celda vacía">15. Celda vacía</a>
<a href="#a16" style="left:182px;top:710px"><img src="../imagenes/loc_a_16.png" alt="La subasta">16. La subasta</a>
<a href="#a17" style="left:518px;top:710px"><img src="../imagenes/loc_a_17.png" alt="El Panteón">17. El Panteón</a>
<a href="#a18" style="left:350px;top:710px"><img src="../imagenes/loc_a_18.png" alt="Dentro del Panteón">18. Dentro del Panteón</a>
<a href="#a19" style="left:686px;top:710px"><img src="../imagenes/loc_a_19.png" alt="Via Appia">19. Via Appia</a>
<a href="#a20" style="left:686px;top:826px"><img src="../imagenes/loc_a_20.png" alt="Cecilia Metella">20. Cecilia Metella</a>
<a href="#a21" style="left:686px;top:942px"><img src="../imagenes/loc_a_21.png" alt="Las afueras">21. Las afueras</a>
<a href="#a22" style="left:854px;top:594px"><img src="../imagenes/loc_a_22.png" alt="El patio">22. El patio</a>
<a href="#a26" style="left:14px;top:594px"><img src="../imagenes/loc_a_26.png" alt="Muerto">26. Muerto</a>
<a href="#a28" style="left:686px;top:1058px"><img src="../imagenes/loc_a_28.png" alt="Las caravanas">28. Las caravanas</a>
<a href="#a29" style="left:854px;top:1058px"><img src="../imagenes/loc_a_29.png" alt="El carromato">29. El carromato</a>
<a href="#a30" style="left:854px;top:1174px"><img src="../imagenes/loc_a_30.png" alt="La Galia">30. La Galia</a>
<a href="#a31" style="left:686px;top:1174px"><img src="../imagenes/loc_a_31.png" alt="El santuario">31. El santuario</a>
<a href="#a33" style="left:350px;top:1174px"><img src="../imagenes/loc_a_33.png" alt="La taberna">33. La taberna</a>
<a href="#a34" style="left:182px;top:1174px"><img src="../imagenes/loc_a_34.png" alt="El sótano">34. El sótano</a>
<a href="#a37" style="left:350px;top:1290px"><img src="../imagenes/loc_a_37.png" alt="Saguntum">37. Saguntum</a>
<a href="#a38" style="left:182px;top:1290px"><img src="../imagenes/loc_a_38.png" alt="La fortaleza">38. La fortaleza</a>
<a href="#a39" style="left:518px;top:1290px"><img src="../imagenes/loc_a_39.png" alt="La puerta del puerto">39. La puerta del puerto</a>
<a href="#a40" style="left:686px;top:1290px"><img src="../imagenes/loc_a_40.png" alt="El barco">40. El barco</a>
<a href="#a41" style="left:854px;top:1290px"><img src="../imagenes/loc_a_41.png" alt="Rumbo a África">41. Rumbo a África</a>
<a href="#a42" style="left:518px;top:1174px"><img src="../imagenes/loc_a_42.png" alt="El poblado">42. El poblado</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a3"><p><strong>3. Tu celda</strong></p>
<p><img src="../imagenes/loc_a_03.png" alt="Tu celda"></p>
<p>De momento estás en una fría celda, junto a un fiambre bastante deteriorado. Tras los barrotes de tu puerta ves un lóbrego vestíbulo.</p>
<p>Aquí hay: un adoquín (en la pared), un cinturón (lo lleva el cadáver).</p>
<p class="salidas"><a href="#a4">Salir: El vestíbulo</a> <em>(con el llavero, que lleva el carcelero)</em></p>
</div>
<div class="sitio" id="a4"><p><strong>4. El vestíbulo</strong></p>
<p><img src="../imagenes/loc_a_04.png" alt="El vestíbulo"></p>
<p>El vestíbulo de la cárcel es poco acogedor. Sobre todo para el carcelero que yace muerto en el suelo. Además de tu celda, hay dos más, una a la derecha y otra a la izquierda. Hacia el Sur se oyen ruidos.</p>
<p>Aquí hay: una antorcha apagada, unas ropas de romano (las lleva el carcelero).</p>
<p class="salidas"><a href="#a3">Norte: Tu celda</a> <em>(con la puerta abierta)</em><br><a href="#a5">Sur: Los guardas</a> <em>(vestido de romano, o te matan)</em><br><a href="#a14">Este: Otra celda</a> <em>(con el llavero)</em><br><a href="#a15">Oeste: Celda vacía</a> <em>(con el llavero)</em></p>
</div>
<div class="sitio" id="a5"><p><strong>5. Los guardas</strong></p>
<p><img src="../imagenes/loc_a_05.png" alt="Los guardas"></p>
<p>Estás en el espartano cuartelillo de los guardas. Como único mueble destaca una mesa de noble madera que en estos momentos solo tiene varias jarras de cerveza.</p>
<p>Aquí hay: un anillo (lo lleva un guarda).</p>
<p class="salidas"><a href="#a4">Norte: El vestíbulo</a><br><a href="#a6">Sur: Corredor</a> <em>(con los guardas dormidos, o te matan)</em></p>
</div>
<div class="sitio" id="a6"><p><strong>6. Corredor</strong></p>
<p><img src="../imagenes/loc_a_06.png" alt="Corredor"></p>
<p>Estás en un tortuoso y fétido corredor dentro de la cárcel.</p>
<p class="salidas"><a href="#a5">Norte: Los guardas</a><br><a href="#a7">Sur: Corredor</a><br><a href="#a7">Este: Corredor</a><br><a href="#a6">Oeste: Corredor</a></p>
</div>
<div class="sitio" id="a7"><p><strong>7. Corredor</strong></p>
<p><img src="../imagenes/loc_a_07.png" alt="Corredor"></p>
<p>Estás en un corredor fétido y tortuoso dentro de la cárcel.</p>
<p class="salidas"><a href="#a6">Norte: Corredor</a><br><a href="#a6">Sur: Corredor</a><br><a href="#a8">Este: Corredor</a> <em>(con la antorcha encendida, o te matas)</em><br><a href="#a7">Oeste: Corredor</a></p>
</div>
<div class="sitio" id="a8"><p><strong>8. Corredor</strong></p>
<p><img src="../imagenes/loc_a_08.png" alt="Corredor"></p>
<p>Estás en un fétido y tortuoso corredor dentro de la cárcel.</p>
<p class="salidas"><a href="#a8">Norte: Corredor</a><br><a href="#a9">Sur: Fuera de la cárcel</a><br><a href="#a6">Este: Corredor</a><br><a href="#a7">Oeste: Corredor</a></p>
</div>
<div class="sitio" id="a9"><p><strong>9. Fuera de la cárcel</strong></p>
<p><img src="../imagenes/loc_a_09.png" alt="Fuera de la cárcel"></p>
<p>Estás en el exterior de la cárcel. Ves varias avenidas de la bella Roma Imperial.</p>
<p class="salidas"><a href="#a8">Norte: Corredor</a><br><a href="#a17">Sur: El Panteón</a><br><a href="#a10">Este: Las Vestales</a><br><a href="#a11">Oeste: El Coliseo</a></p>
</div>
<div class="sitio" id="a10"><p><strong>10. Las Vestales</strong></p>
<p><img src="../imagenes/loc_a_10.png" alt="Las Vestales"></p>
<p>Estás frente a la Casa de las Vestales, bello edificio de corte clásico que da cobijo a éstas sacerdotisas.</p>
<p class="salidas"><a href="#a19">Sur: Via Appia</a><br><a href="#a22">Entrar: El patio</a> <em>(si le das la rosa a la vestal)</em><br><a href="#a9">Oeste: Fuera de la cárcel</a></p>
</div>
<div class="sitio" id="a11"><p><strong>11. El Coliseo</strong></p>
<p><img src="../imagenes/loc_a_11.png" alt="El Coliseo"></p>
<p>Estás ante el mayor monumento de Roma: El Coliseo. Numerosos pasillos y pasadizos te conducen al interior. Dentro podrás admirar la fuerza y agilidad de los gladiadores.</p>
<p class="salidas"><a href="#a9">Este: Fuera de la cárcel</a><br><a href="#a12">Entrar: Las gradas</a></p>
</div>
<div class="sitio" id="a12"><p><strong>12. Las gradas</strong></p>
<p><img src="../imagenes/loc_a_12.png" alt="Las gradas"></p>
<p>Desde las seis filas de escalinatas del Coliseo, los espectadores tienen una buena vista de los dramas que ocurren en la arena.</p>
<p class="salidas"><a href="#a11">Salir: El Coliseo</a><br><a href="#a16">Sur: La subasta</a></p>
</div>
<div class="sitio" id="a14"><p><strong>14. Otra celda</strong></p>
<p><img src="../imagenes/loc_a_14.png" alt="Otra celda"></p>
<p>Entras en otra fría celda y te encuentras con otro fiambre medio putrefacto.</p>
<p>Aquí hay: un chisquero.</p>
<p class="salidas"><a href="#a4">Salir: El vestíbulo</a> <em>(con la puerta abierta)</em></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Celda vacía</strong></p>
<p><img src="../imagenes/loc_a_15.png" alt="Celda vacía"></p>
<p>Ahora entras en una celda, pero está vacía, sin ningún oloroso habitante.</p>
<p>Aquí hay: una petaca.</p>
<p class="salidas"><a href="#a4">Salir: El vestíbulo</a> <em>(con la puerta abierta)</em></p>
</div>
<div class="sitio" id="a16"><p><strong>16. La subasta</strong></p>
<p><img src="../imagenes/loc_a_16.png" alt="La subasta"></p>
<p>La sala de subastas de esclavos es un triste lugar que huele a sudor, miseria y doliente humanidad.</p>
<p class="salidas"><a href="#a12">Norte: Las gradas</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. El Panteón</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="El Panteón"></p>
<p>Ante el templo de todos los dioses del Olimpo y maravilla de la arquitectura romana: El Panteón de Agripa.</p>
<p class="salidas"><a href="#a9">Norte: Fuera de la cárcel</a><br><a href="#a18">Entrar: Dentro del Panteón</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Dentro del Panteón</strong></p>
<p><img src="../imagenes/loc_a_18.png" alt="Dentro del Panteón"></p>
<p>El interior del Panteón consiste en una inmensa bóveda que recibe la luz por un orificio superior.</p>
<p>Aquí hay: un montón de dinero (se lo da Cuáles a Fideo).</p>
<p class="salidas"><a href="#a17">Salir: El Panteón</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Via Appia</strong></p>
<p><img src="../imagenes/loc_a_19.png" alt="Via Appia"></p>
<p>La Via Appia es la más importante calzada de comunicación entre la Ciudad Eterna y sus provincias.</p>
<p>Aquí hay: una rosa roja.</p>
<p class="salidas"><a href="#a10">Norte: Las Vestales</a><br><a href="#a20">Sur: Cecilia Metella</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Cecilia Metella</strong></p>
<p><img src="../imagenes/loc_a_20.png" alt="Cecilia Metella"></p>
<p>Estás junto a la tumba de la patricia Cecilia Metella, el más bello monumento de la Via Appia.</p>
<p class="salidas"><a href="#a19">Norte: Via Appia</a><br><a href="#a21">Sur: Las afueras</a> <em>(si Taurus vence al gladiador)</em></p>
</div>
<div class="sitio" id="a21"><p><strong>21. Las afueras</strong></p>
<p><img src="../imagenes/loc_a_21.png" alt="Las afueras"></p>
<p>Ya estás en las afueras de Roma y alejándote de ella por la Via Appia.</p>
<p class="salidas"><a href="#a28">Sur: Las caravanas</a><br><a href="#a20">Norte: Cecilia Metella</a></p>
</div>
<div class="sitio" id="a22"><p><strong>22. El patio</strong></p>
<p><img src="../imagenes/loc_a_22.png" alt="El patio"></p>
<p>Imprudentemente te has introducido en el inviolable patio de las intocables Vestales.</p>
<p class="salidas"><a href="#a10">Salir: Las Vestales</a></p>
</div>
<div class="sitio" id="a26"><p><strong>26. Muerto</strong></p>
<p><img src="../imagenes/loc_a_26.png" alt="Muerto"></p>
<p>Sufres un poco mientras la vida se te va escapando dulcemente. Al final del proceso, muerto eres.</p>
<p><em>Aquí acaban todas las muertes.</em></p>
</div>
<div class="sitio" id="a28"><p><strong>28. Las caravanas</strong></p>
<p><img src="../imagenes/loc_a_28.png" alt="Las caravanas"></p>
<p>Todo el lugar vibra de actividad, pues hay varias caravanas a punto de partir. Un malencarado sujeto dirige toda la operación.</p>
<p class="salidas"><a href="#a29">Subir: El carromato</a> <em>(si viene Fideo)</em><br><a href="#a21">Norte: Las afueras</a><br><a href="#a21">Este: Las afueras</a><br><a href="#a21">Oeste: Las afueras</a></p>
</div>
<div class="sitio" id="a29"><p><strong>29. El carromato</strong></p>
<p><img src="../imagenes/loc_a_29.png" alt="El carromato"></p>
<p>Estás un poco apretujado dentro de uno de los carromatos de la caravana.</p>
<p class="salidas"><a href="#a30">Bajar: La Galia</a> <em>(cuando la caravana para)</em></p>
</div>
<div class="sitio" id="a30"><p><strong>30. La Galia</strong></p>
<p><img src="../imagenes/loc_a_30.png" alt="La Galia"></p>
<p>Llegas a un sereno y bucólico paraje de la Galia, cercano a la guarnición romana de Massilia.</p>
<p>Aquí hay: una poción mágica (te la da el anciano).</p>
<p class="salidas"><a href="#a31">Oeste: El santuario</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. El santuario</strong></p>
<p><img src="../imagenes/loc_a_31.png" alt="El santuario"></p>
<p>Estás profanando uno de los más sagrados santuarios megalíticos de los galos.</p>
<p class="salidas"><a href="#a30">Este: La Galia</a><br><a href="#a42">Esperar: El poblado</a> <em>(te cogen los galos)</em></p>
</div>
<div class="sitio" id="a33"><p><strong>33. La taberna</strong></p>
<p><img src="../imagenes/loc_a_33.png" alt="La taberna"></p>
<p>Estás en la taberna de Monte Picayum, elegante hostal hispánicus. Un agradable fuego caldea la estancia.</p>
<p>Aquí hay: un queso.</p>
<p class="salidas"><a href="#a37">Sur: Saguntum</a><br><a href="#a34">Bajar: El sótano</a> <em>(con la antorcha encendida)</em></p>
</div>
<div class="sitio" id="a34"><p><strong>34. El sótano</strong></p>
<p><img src="../imagenes/loc_a_34.png" alt="El sótano"></p>
<p>El tenebroso, mohoso y soso sótano de la taberna está en un estado de abandono lamentable, muy propicio para refugio de todo tipo de alimañas.</p>
<p>Aquí hay: un ratón.</p>
<p class="salidas"><a href="#a33">Subir: La taberna</a></p>
</div>
<div class="sitio" id="a37"><p><strong>37. Saguntum</strong></p>
<p><img src="../imagenes/loc_a_37.png" alt="Saguntum"></p>
<p>La fortaleza de Saguntum está rodeada por una amplia y rica vega.</p>
<p>Aquí hay: una jaula.</p>
<p class="salidas"><a href="#a39">Este: La puerta del puerto</a><br><a href="#a33">Norte: La taberna</a><br><a href="#a38">Subir: La fortaleza</a> <em>(cuando se van los cartagineses)</em><br><a href="#a38">Entrar: La fortaleza</a> <em>(cuando se van los cartagineses)</em></p>
</div>
<div class="sitio" id="a38"><p><strong>38. La fortaleza</strong></p>
<p><img src="../imagenes/loc_a_38.png" alt="La fortaleza"></p>
<p>Te encuentras en el interior de la fortaleza. Aunque la población local mantiene el ánimo, se nota por doquier el cruel rastro de la guerra. Agradecidos, los saguntinos os vitorean.</p>
<p>Aquí hay: un montón de dinero (te lo da Escipión).</p>
<p class="salidas"><a href="#a37">Bajar: Saguntum</a><br><a href="#a37">Salir: Saguntum</a></p>
</div>
<div class="sitio" id="a39"><p><strong>39. La puerta del puerto</strong></p>
<p><img src="../imagenes/loc_a_39.png" alt="La puerta del puerto"></p>
<p>Estás justo ante las puertas de acceso al interior del puerto. Cerca quedan los Altius Fornius del Mare Nostrum.</p>
<p class="salidas"><a href="#a37">Oeste: Saguntum</a><br><a href="#a40">Entrar: El barco</a> <em>(cuando Taurus rompe la puerta)</em></p>
</div>
<div class="sitio" id="a40"><p><strong>40. El barco</strong></p>
<p><img src="../imagenes/loc_a_40.png" alt="El barco"></p>
<p>Estás ante uno de los muchos barcos que se aprestan a partir de éste ocupado puerto marino. El capitán del barco te observa.</p>
<p class="salidas"><a href="#a39">Salir: La puerta del puerto</a><br><a href="#a41">Entrar: Rumbo a África</a> <em>(si pagas al capitán)</em><br><a href="#a41">Subir: Rumbo a África</a> <em>(si pagas al capitán)</em></p>
</div>
<div class="sitio" id="a41"><p><strong>41. Rumbo a África</strong></p>
<p><img src="../imagenes/loc_a_41.png" alt="Rumbo a África"></p>
<p>Por fin estás dentro del barco, libre del yugo opresor del Imperio y rumbo a Africa. Por tu mente pasan gratos recuerdos de tiempos más felices junto a tu amada Claudia y tu corazón se acelera al saberla más cercana.</p>
</div>
<div class="sitio" id="a42"><p><strong>42. El poblado</strong></p>
<p><img src="../imagenes/loc_a_42.png" alt="El poblado"></p>
<p>El poblado de la tribu gala tiene una amplia plazoleta central rodeada por fuertes construcciones de variados estilos. El fortachón Oburrix mira a Taurus con evidente cabreo.</p>
<p class="salidas"><a href="#a33">Seguir: La taberna</a> <em>(si Taurus vence a Oburrix con la poción)</em></p>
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

Las que enseñan tres caras y el rótulo AD no tienen dibujo: el juego pone ese en todas ellas.

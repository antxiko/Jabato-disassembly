# Part two: the map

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
<div class="mapa" id="mapa-b"><div class="plano" style="width:1672px;height:1048px">
<svg width="1672" height="1048"><line x1="78" y1="276" x2="78" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="276" x2="246" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="392" x2="78" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="508" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="740" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="740" x2="246" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="740" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="582" y2="740" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="740" x2="750" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="740" x2="582" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="856" x2="750" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="750" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="750" y2="972" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="414" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="624" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="276" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="276" x2="750" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="276" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="276" x2="582" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="508" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="392" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="276" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="160" x2="750" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="160" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="44" x2="918" y2="44" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="44" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="508" x2="582" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="624" x2="78" y2="624" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="624" x2="918" y2="44" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="44" x2="918" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="160" x2="1086" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="160" x2="1086" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="160" x2="1254" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="160" x2="918" y2="392" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="276" x2="1254" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="276" x2="1422" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="276" x2="1590" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="276" x2="1590" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="624" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1590" y1="392" x2="1590" y2="276" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="160" x2="1422" y2="160" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="392" x2="918" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="508" x2="1086" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="508" x2="1254" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="508" x2="1086" y2="624" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="508" x2="1422" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="508" x2="1590" y2="508" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="508" x2="1590" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="624" x2="1422" y2="624" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b10" style="left:14px;top:246px"><img src="imagenes/loc_b_10.png" alt="Caesarea">10. Caesarea</a>
<a href="#b11" style="left:182px;top:246px"><img src="imagenes/loc_b_11.png" alt="The market">11. The market</a>
<a href="#b12" style="left:14px;top:362px"><img src="imagenes/loc_b_12.png" alt="The suburb">12. The suburb</a>
<a href="#b13" style="left:14px;top:478px"><img src="imagenes/loc_b_13.png" alt="South gate">13. South gate</a>
<a href="#b14" style="left:14px;top:710px"><img src="imagenes/loc_b_14.png" alt="The Atlas">14. The Atlas</a>
<a href="#b15" style="left:182px;top:710px"><img src="imagenes/loc_b_15.png" alt="Heart of the Atlas">15. Heart of the Atlas</a>
<a href="#b16" style="left:350px;top:710px"><img src="imagenes/loc_b_16.png" alt="The gates of Morona">16. The gates of Morona</a>
<a href="#b17" style="left:518px;top:710px"><img src="imagenes/loc_b_17.png" alt="The cavern">17. The cavern</a>
<a href="#b18" style="left:518px;top:826px"><img src="imagenes/loc_b_18.png" alt="The spawn">18. The spawn</a>
<a href="#b19" style="left:686px;top:826px"><img src="imagenes/loc_b_19.png" alt="The feeding place">19. The feeding place</a>
<a href="#b20" style="left:686px;top:942px"><img src="imagenes/loc_b_20.png" alt="Marttus">20. Marttus</a>
<a href="#b21" style="left:686px;top:710px"><img src="imagenes/loc_b_21.png" alt="The glass">21. The glass</a>
<a href="#b22" style="left:350px;top:594px"><img src="imagenes/loc_b_22.png" alt="The vulture">22. The vulture</a>
<a href="#b23" style="left:350px;top:246px"><img src="imagenes/loc_b_23.png" alt="The scorpion">23. The scorpion</a>
<a href="#b24" style="left:686px;top:246px"><img src="imagenes/loc_b_24.png" alt="The little bird">24. The little bird</a>
<a href="#b25" style="left:350px;top:478px"><img src="imagenes/loc_b_25.png" alt="The desert">25. The desert</a>
<a href="#b26" style="left:350px;top:362px"><img src="imagenes/loc_b_26.png" alt="The desert">26. The desert</a>
<a href="#b27" style="left:518px;top:246px"><img src="imagenes/loc_b_27.png" alt="The desert">27. The desert</a>
<a href="#b28" style="left:686px;top:130px"><img src="imagenes/loc_b_28.png" alt="The dunes">28. The dunes</a>
<a href="#b29" style="left:686px;top:14px"><img src="imagenes/loc_b_29.png" alt="The silence">29. The silence</a>
<a href="#b30" style="left:518px;top:478px"><img src="imagenes/loc_b_30.png" alt="Lost">30. Lost</a>
<a href="#b31" style="left:518px;top:594px"><img src="imagenes/loc_b_31.png" alt="Very lost">31. Very lost</a>
<a href="#b32" style="left:14px;top:594px"><img src="imagenes/loc_b_32.png" alt="The Sahara">32. The Sahara</a>
<a href="#b33" style="left:854px;top:14px"><img src="imagenes/loc_b_33.png" alt="Alexandria">33. Alexandria</a>
<a href="#b34" style="left:854px;top:130px"><img src="imagenes/loc_b_34.png" alt="Alexandria market">34. Alexandria market</a>
<a href="#b35" style="left:1022px;top:130px"><img src="imagenes/loc_b_35.png" alt="The pyramids">35. The pyramids</a>
<a href="#b36" style="left:1022px;top:246px"><img src="imagenes/loc_b_36.png" alt="Cheops">36. Cheops</a>
<a href="#b37" style="left:1190px;top:246px"><img src="imagenes/loc_b_37.png" alt="Cheops">37. Cheops</a>
<a href="#b38" style="left:1358px;top:246px"><img src="imagenes/loc_b_38.png" alt="Cheops">38. Cheops</a>
<a href="#b39" style="left:854px;top:594px"><img src="imagenes/loc_b_39.png" alt="Inside the tomb">39. Inside the tomb</a>
<a href="#b40" style="left:1526px;top:130px"><img src="imagenes/loc_b_40.png" alt="The false tomb">40. The false tomb</a>
<a href="#b41" style="left:1526px;top:362px"><img src="imagenes/loc_b_41.png" alt="The royal tomb">41. The royal tomb</a>
<a href="#b42" style="left:1190px;top:130px"><img src="imagenes/loc_b_42.png" alt="The Sphinx">42. The Sphinx</a>
<a href="#b43" style="left:1358px;top:130px"><img src="imagenes/loc_b_43.png" alt="The Tuareg">43. The Tuareg</a>
<a href="#b44" style="left:854px;top:362px"><img src="imagenes/loc_b_44.png" alt="Greener desert">44. Greener desert</a>
<a href="#b45" style="left:854px;top:478px"><img src="imagenes/loc_b_45.png" alt="The Nile">45. The Nile</a>
<a href="#b46" style="left:1022px;top:478px"><img src="imagenes/loc_b_46.png" alt="Valley of the Kings">46. Valley of the Kings</a>
<a href="#b47" style="left:1190px;top:478px"><img src="imagenes/loc_b_47.png" alt="The barren land">47. The barren land</a>
<a href="#b48" style="left:1022px;top:594px"><img src="imagenes/loc_b_48.png" alt="Tut&#x27;s tomb">48. Tut&#x27;s tomb</a>
<a href="#b49" style="left:1526px;top:246px"><img src="imagenes/loc_b_49.png" alt="Cheops">49. Cheops</a>
<a href="#b50" style="left:1358px;top:478px"><img src="imagenes/loc_b_50.png" alt="Hatshepsut&#x27;s temple">50. Hatshepsut&#x27;s temple</a>
<a href="#b51" style="left:1526px;top:478px"><img src="imagenes/loc_b_51.png" alt="The passage">51. The passage</a>
<a href="#b52" style="left:1526px;top:594px"><img src="imagenes/loc_b_52.png" alt="Kepher Redivivo">52. Kepher Redivivo</a>
<a href="#b53" style="left:1358px;top:594px"><img src="imagenes/loc_b_53.png" alt="The ending">53. The ending</a>
</div></div>
<p><button id="todas-b" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-b">
<div class="sitio" id="b10"><p><strong>10. Caesarea</strong></p>
<p><img src="imagenes/loc_b_10.png" alt="Caesarea"></p>
<p>Cesarea es una activa ciudad del Continente Negro, frontera entre la conocida costa y los recónditos reinos del interior. En ella hay gentes de todos los tamaños, colores y razas.</p>
<p class="trad">Caesarea is a busy city on the Dark Continent, on the border between the known coast and the hidden kingdoms of the interior. There are people of every size, colour and race in it.</p>
<p class="salidas"><a href="#b12">South: The suburb</a><br><a href="#b11">East: The market</a></p>
</div>
<div class="sitio" id="b11"><p><strong>11. The market</strong></p>
<p><img src="imagenes/loc_b_11.png" alt="The market"></p>
<p>El mercado de Cesarea es un hervidero de negocios, tanto legales como no, aunque estos últimos abundan... Un vendedor te sonríe ampliamente.</p>
<p class="trad">The market of Caesarea is a hive of business, both legal and not, though the latter abound... A seller gives you a wide smile.</p>
<p>Here you find: a tinderbox (you buy it), a pile of money (Fideo has it).</p>
<p class="salidas"><a href="#b10">West: Caesarea</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. The suburb</strong></p>
<p><img src="imagenes/loc_b_12.png" alt="The suburb"></p>
<p>Llegas a uno de los arrabales que bordean la salida de Cesarea. El centro de la ciudad está hacia el Norte.</p>
<p class="trad">You reach one of the suburbs on the way out of Caesarea. The city centre is to the North.</p>
<p class="salidas"><a href="#b10">North: Caesarea</a><br><a href="#b13">South: South gate</a></p>
</div>
<div class="sitio" id="b13"><p><strong>13. South gate</strong></p>
<p><img src="imagenes/loc_b_13.png" alt="South gate"></p>
<p>Estás en la salida Sur de Cesarea, desde donde parten todas las rutas. Muy lejos, hacia el Sur, se yerguen los legendarios Montes Atlas.</p>
<p class="trad">You are at the southern way out of Caesarea, where all the routes begin. Far to the South rise the legendary Atlas Mountains.</p>
<p class="salidas"><a href="#b12">North: The suburb</a><br><a href="#b32">South: The Sahara</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. The Atlas</strong></p>
<p><img src="imagenes/loc_b_14.png" alt="The Atlas"></p>
<p>Estás internándote en el macizo del Atlas. La senda es tortuosa. Avanzas entre imponentes montañas y al lado de terribles precipicios.</p>
<p class="trad">You are going into the Atlas massif. The path is winding. You advance between imposing mountains and beside terrible cliffs.</p>
<p class="salidas"><a href="#b32">North: The Sahara</a><br><a href="#b15">East: Heart of the Atlas</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. Heart of the Atlas</strong></p>
<p><img src="imagenes/loc_b_15.png" alt="Heart of the Atlas"></p>
<p>En el corazón del Atlas, cerca de la temible región del Cus.</p>
<p class="trad">In the heart of the Atlas, near the fearsome region of the Cus.</p>
<p class="salidas"><a href="#b14">West: The Atlas</a><br><a href="#b16">East: The gates of Morona</a></p>
</div>
<div class="sitio" id="b16"><p><strong>16. The gates of Morona</strong></p>
<p><img src="imagenes/loc_b_16.png" alt="The gates of Morona"></p>
<p>Estas son las puertas de Morona. Se cuenta que nada se volvió a saber de los pocos que lograron entrar, y que nadie salió jamás por ellas... vivo.</p>
<p class="trad">These are the gates of Morona. They say nothing more was heard of the few who managed to get in, and that nobody ever came out... alive.</p>
<p class="salidas"><a href="#b15">West: Heart of the Atlas</a><br><a href="#b17">In: The cavern</a> <em>(by giving the statue the talisman and moving the knocker; alone)</em></p>
</div>
<div class="sitio" id="b17"><p><strong>17. The cavern</strong></p>
<p><img src="imagenes/loc_b_17.png" alt="The cavern"></p>
<p>En el interior de la caverna solo hay humedad y frío. Huele a rancio, se oyen débiles gemidos y tu espíritu se estremece atemorizado.</p>
<p class="trad">Inside the cavern there is only damp and cold. It smells stale, faint moans are heard and your spirit shudders with fear.</p>
<p class="salidas"><a href="#b16">Out: The gates of Morona</a><br><a href="#b21">East: The glass</a><br><a href="#b18">South: The spawn</a></p>
</div>
<div class="sitio" id="b18"><p><strong>18. The spawn</strong></p>
<p><img src="imagenes/loc_b_18.png" alt="The spawn"></p>
<p>Penumbra y repugnancia reinan en ésta cámara. Las paredes destilan mugre. Arracimadas en los fétidos rincones alcanzas a ver algunas criatura fofas y blanquecinas, cual fetos de quién sabe qué engendros.</p>
<p class="trad">Gloom and revulsion reign in this chamber. The walls ooze filth. Clustered in the foul corners you make out some flabby, whitish creatures, like foetuses of who knows what spawn.</p>
<p>Here you find: a vampire cub.</p>
<p class="salidas"><a href="#b17">North: The cavern</a><br><a href="#b19">East: The feeding place</a></p>
</div>
<div class="sitio" id="b19"><p><strong>19. The feeding place</strong></p>
<p><img src="imagenes/loc_b_19.png" alt="The feeding place"></p>
<p>En una zona aún más oscura donde el hedor es insoportable. Sin duda esto es un comedero, ya que por el suelo hay varios animales degollados sobre los cuales yacen grotescos seres vampirescos que sorben ávidamente su sangre.</p>
<p class="trad">In an even darker area where the stench is unbearable. This is surely a feeding place, as several slaughtered animals lie on the floor with grotesque vampire-like beings on them, greedily sucking their blood.</p>
<p class="salidas"><a href="#b21">North: The glass</a><br><a href="#b20">South: Marttus</a><br><a href="#b18">West: The spawn</a></p>
</div>
<div class="sitio" id="b20"><p><strong>20. Marttus</strong></p>
<p><img src="imagenes/loc_b_20.png" alt="Marttus"></p>
<p>Estás en la guarida del jefe de ésta sangrienta pocilga.</p>
<p class="trad">You are in the den of the chief of this bloody pigsty.</p>
<p class="salidas"><a href="#b19">North: The feeding place</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. The glass</strong></p>
<p><img src="imagenes/loc_b_21.png" alt="The glass"></p>
<p>Esta zona parece un poco más limpia. Un cristal central parte en dos la estancia. Tras el, contemplas asombrado al enano Maluva lanzarte un hacha que rebota contra el cristal...(¿?)</p>
<p class="trad">This area looks a little cleaner. A central pane of glass splits the room in two. Behind it, you are amazed to see Maluva the dwarf throw an axe at you, which bounces off the glass... (¿?)</p>
<p class="salidas"><a href="#b17">West: The cavern</a><br><a href="#b19">South: The feeding place</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. The vulture</strong></p>
<p><img src="imagenes/loc_b_22.png" alt="The vulture"></p>
<p>Esperando la próxima víctima del desierto, un buitre mira hacia el Sur.</p>
<p class="trad">Waiting for the desert&#x27;s next victim, a vulture looks South.</p>
<p class="salidas"><a href="#b25">North: The desert</a><br><a href="#b30">South: Lost</a><br><a href="#b30">East: Lost</a><br><a href="#b32">West: The Sahara</a></p>
</div>
<div class="sitio" id="b23"><p><strong>23. The scorpion</strong></p>
<p><img src="imagenes/loc_b_23.png" alt="The scorpion"></p>
<p>Soportando estoicamente la mordedura del Sol, un escorpión se escurre hacia el Este.</p>
<p class="trad">Stoically bearing the bite of the Sun, a scorpion slips away East.</p>
<p class="salidas"><a href="#b23">North: The scorpion</a><br><a href="#b26">South: The desert</a><br><a href="#b27">East: The desert</a><br><a href="#b30">West: Lost</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. The little bird</strong></p>
<p><img src="imagenes/loc_b_24.png" alt="The little bird"></p>
<p>Un pajarito vuela hacia el Norte huyendo de los ardores desérticos.</p>
<p class="trad">A little bird flies North, fleeing the desert heat.</p>
<p class="salidas"><a href="#b28">North: The dunes</a><br><a href="#b30">South: Lost</a><br><a href="#b30">East: Lost</a><br><a href="#b27">West: The desert</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. The desert</strong></p>
<p><img src="imagenes/loc_b_25.png" alt="The desert"></p>
<p>Sientes el peso agobiante del terrible Sol africano.</p>
<p class="trad">You feel the oppressive weight of the terrible African Sun.</p>
<p class="salidas"><a href="#b26">North: The desert</a><br><a href="#b22">South: The vulture</a><br><a href="#b30">East: Lost</a><br><a href="#b30">West: Lost</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. The desert</strong></p>
<p><img src="imagenes/loc_b_26.png" alt="The desert"></p>
<p>El calor hace reverberar el horizonte, desdibujando sus límites.</p>
<p class="trad">The heat makes the horizon shimmer, blurring its edges.</p>
<p class="salidas"><a href="#b23">North: The scorpion</a><br><a href="#b25">South: The desert</a><br><a href="#b30">East: Lost</a><br><a href="#b30">West: Lost</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. The desert</strong></p>
<p><img src="imagenes/loc_b_27.png" alt="The desert"></p>
<p>La ardiente arena hace que tus pasos sean cada vez más lentos.</p>
<p class="trad">The burning sand makes your steps slower and slower.</p>
<p class="salidas"><a href="#b30">North: Lost</a><br><a href="#b30">South: Lost</a><br><a href="#b24">East: The little bird</a><br><a href="#b23">West: The scorpion</a></p>
</div>
<div class="sitio" id="b28"><p><strong>28. The dunes</strong></p>
<p><img src="imagenes/loc_b_28.png" alt="The dunes"></p>
<p>Continúas vagando por este mar de ondulantes dunas.</p>
<p class="trad">You go on wandering through this sea of rolling dunes.</p>
<p class="salidas"><a href="#b29">North: The silence</a><br><a href="#b24">South: The little bird</a><br><a href="#b30">East: Lost</a><br><a href="#b30">West: Lost</a></p>
</div>
<div class="sitio" id="b29"><p><strong>29. The silence</strong></p>
<p><img src="imagenes/loc_b_29.png" alt="The silence"></p>
<p>El silencio mortal de este desolado panorama es roto únicamente por el sonido de tus cansinos pasos.</p>
<p class="trad">The deathly silence of this desolate landscape is broken only by the sound of your weary steps.</p>
<p class="salidas"><a href="#b33">North: Alexandria</a><br><a href="#b28">South: The dunes</a><br><a href="#b33">East: Alexandria</a><br><a href="#b30">West: Lost</a></p>
</div>
<div class="sitio" id="b30"><p><strong>30. Lost</strong></p>
<p><img src="imagenes/loc_b_30.png" alt="Lost"></p>
<p>Te detienes en lo alto de una duna, miras a tu alrededor y te das cuenta, con sorpresa, de que estás algo perdidillo.</p>
<p class="trad">You stop on top of a dune, look around and realise, to your surprise, that you are a little bit lost.</p>
<p class="salidas"><a href="#b31">North: Very lost</a><br><a href="#b31">South: Very lost</a><br><a href="#b31">East: Very lost</a><br><a href="#b31">West: Very lost</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. Very lost</strong></p>
<p><img src="imagenes/loc_b_31.png" alt="Very lost"></p>
<p>Desde abajo de la misma duna de marras, oteas a tu alrededor, y observas, ya sin asombro, que estás muy, pero que muy, perdido.</p>
<p class="trad">From the foot of that same dune you look around, and notice, no longer surprised, that you are very, very lost.</p>
<p class="salidas"><a href="#b30">North: Lost</a><br><a href="#b32">South: The Sahara</a><br><a href="#b30">East: Lost</a><br><a href="#b32">West: The Sahara</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. The Sahara</strong></p>
<p><img src="imagenes/loc_b_32.png" alt="The Sahara"></p>
<p>Estás abandonando toda traza de la poca civilización de la zona para internarte en el proceloso Sahara. Hacia el Este, a varias jornadas está Egipto.</p>
<p class="trad">You are leaving behind every trace of the little civilisation there is in the area to go into the stormy Sahara. To the East, several days away, lies Egypt.</p>
<p class="salidas"><a href="#b13">North: South gate</a><br><a href="#b14">South: The Atlas</a><br><a href="#b22">East: The vulture</a><br><a href="#b33">Go to alexandria: Alexandria</a> <em>(if you have been there already)</em></p>
</div>
<div class="sitio" id="b33"><p><strong>33. Alexandria</strong></p>
<p><img src="imagenes/loc_b_33.png" alt="Alexandria"></p>
<p>Alejandría, situada en el delta del Padre Nilo, es la puerta de entrada al milenario Egipto.</p>
<p class="trad">Alexandria, in the delta of Father Nile, is the gateway to age-old Egypt.</p>
<p class="salidas"><a href="#b29">West: The silence</a><br><a href="#b29">North: The silence</a><br><a href="#b34">South: Alexandria market</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. Alexandria market</strong></p>
<p><img src="imagenes/loc_b_34.png" alt="Alexandria market"></p>
<p>El mercado de Alejandría ofrece la típica mezcla de traficantes honrados amalgamados con toda clase de buscavidas.</p>
<p class="trad">The market of Alexandria offers the usual mix of honest traders jumbled up with all kinds of chancers.</p>
<p class="salidas"><a href="#b33">North: Alexandria</a><br><a href="#b35">With the trafficker: The pyramids</a> <em>(if you pay him and ask him to come along)</em></p>
</div>
<div class="sitio" id="b35"><p><strong>35. The pyramids</strong></p>
<p><img src="imagenes/loc_b_35.png" alt="The pyramids"></p>
<p>Jabato, desde éstas piedras veinte siglos de historia te contemplan. Estás ante la maravilla del mundo: Las pirámides.</p>
<p class="trad">Jabato, from these stones twenty centuries of history look down on you. You are before the wonder of the world: the Pyramids.</p>
<p class="salidas"><a href="#b34">North: Alexandria market</a><br><a href="#b36">In: Cheops</a> <em>(if the Tuareg has told you about the Great Tomb)</em><br><a href="#b42">East: The Sphinx</a><br><a href="#b44">West: Greener desert</a></p>
</div>
<div class="sitio" id="b36"><p><strong>36. Cheops</strong></p>
<p><img src="imagenes/loc_b_36.png" alt="Cheops"></p>
<p>El interior del gran mausoleo de Keops está lleno de pasajes, corredores y túneles de ventilación.</p>
<p class="trad">The inside of the great mausoleum of Cheops is full of passages, corridors and ventilation tunnels.</p>
<p class="salidas"><a href="#b35">Out: The pyramids</a><br><a href="#b37">East: Cheops</a><br><a href="#b37">West: Cheops</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. Cheops</strong></p>
<p><img src="imagenes/loc_b_37.png" alt="Cheops"></p>
<p>El interior del gran mausoleo de Keops está lleno de corredores, pasajes y túneles de ventilación.</p>
<p class="trad">The inside of the great mausoleum of Cheops is full of corridors, passages and ventilation tunnels.</p>
<p class="salidas"><a href="#b36">West: Cheops</a><br><a href="#b36">East: Cheops</a><br><a href="#b38">Down: Cheops</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. Cheops</strong></p>
<p><img src="imagenes/loc_b_38.png" alt="Cheops"></p>
<p>El interior del gran mausoleo de Keops está lleno de túneles de ventilación, corredores y pasajes.</p>
<p class="trad">The inside of the great mausoleum of Cheops is full of ventilation tunnels, corridors and passages.</p>
<p class="salidas"><a href="#b37">Up: Cheops</a><br><a href="#b40">Down: The false tomb</a><br><a href="#b49">East: Cheops</a><br><a href="#b49">West: Cheops</a></p>
</div>
<div class="sitio" id="b39"><p><strong>39. Inside the tomb</strong></p>
<p><img src="imagenes/loc_b_39.png" alt="Inside the tomb"></p>
<p>Dentro de la tumba del Rey Niño: Tut-ank-ammón y al lado de su inviolado sarcófago.</p>
<p class="trad">Inside the tomb of the Boy King, Tut-ank-ammon, beside his unviolated sarcophagus.</p>
<p>Here you find: a cartouche (under the mummy).</p>
<p class="salidas"><a href="#b48">Out: Tut&#x27;s tomb</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. The false tomb</strong></p>
<p><img src="imagenes/loc_b_40.png" alt="The false tomb"></p>
<p>Los faraones solían hacer contruir tumbas falsas para despistar a los depredadores humanos. Has encontrado una de ellas.</p>
<p class="trad">The pharaohs used to have false tombs built to mislead human predators. You have found one of them.</p>
<p>Here you find: a shovel (under the mummy).</p>
<p class="salidas"><a href="#b38">Up: Cheops</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. The royal tomb</strong></p>
<p><img src="imagenes/loc_b_41.png" alt="The royal tomb"></p>
<p>Estás junto a la tumba de un Real Faraón. Solo el catafalco queda de las muchas ofrendas que lo acompañaron en su viaje a la otra vida.</p>
<p class="trad">You are next to the tomb of a Royal Pharaoh. Only the catafalque is left of the many offerings that went with him on his journey to the other life.</p>
<p>Here you find: a scarab (under the mummy).</p>
<p class="salidas"><a href="#b49">Up: Cheops</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. The Sphinx</strong></p>
<p><img src="imagenes/loc_b_42.png" alt="The Sphinx"></p>
<p>Junto a la gigantesca Esfinge, símbolo de todo lo extraño e inescrutable del eterno Egipto.</p>
<p class="trad">Next to the gigantic Sphinx, symbol of all that is strange and inscrutable in eternal Egypt.</p>
<p>Here you find: an ankh (by digging), a pretty ring (by digging more, if you did not bring it).</p>
<p class="salidas"><a href="#b43">East: The Tuareg</a><br><a href="#b35">West: The pyramids</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. The Tuareg</strong></p>
<p><img src="imagenes/loc_b_43.png" alt="The Tuareg"></p>
<p>En una tienda Tuareg, los feroces pobladores del desierto. Hoy los desertícolas tienen ganas de bailar y entonan muy desafinadas cancioncillas.</p>
<p class="trad">In a tent of the Tuareg, the fierce people of the desert. Today the desert folk feel like dancing and are singing little songs, very much out of tune.</p>
<p>Here you find: a little bottle of paralysing water (the Tuareg gives it to you).</p>
<p class="salidas"><a href="#b42">West: The Sphinx</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. Greener desert</strong></p>
<p><img src="imagenes/loc_b_44.png" alt="Greener desert"></p>
<p>Otra vez el inmisericorde desierto. Pero ésta vez la pobre vegetación es un pelín mas verde y fresca, como si el agua estuviese cerca.</p>
<p class="trad">The merciless desert again. But this time the poor vegetation is a touch greener and fresher, as if there were water nearby.</p>
<p class="salidas"><a href="#b35">East: The pyramids</a><br><a href="#b45">South: The Nile</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. The Nile</strong></p>
<p><img src="imagenes/loc_b_45.png" alt="The Nile"></p>
<p>Frente al rio Padre Nilo, lozano caudal vital para Egipto y fuente de su economía y comunicaciones.</p>
<p class="trad">Facing the river, Father Nile, lush vital flow for Egypt and source of its economy and communications.</p>
<p class="salidas"><a href="#b44">North: Greener desert</a><br><a href="#b46">Up: Valley of the Kings</a> <em>(by paying the boatman)</em></p>
</div>
<div class="sitio" id="b46"><p><strong>46. Valley of the Kings</strong></p>
<p><img src="imagenes/loc_b_46.png" alt="Valley of the Kings"></p>
<p>El Valle de los Reyes, ya en el Alto Egipto y cerca de Tebas. Lugar de entierro de los faraones durante medio milenio.</p>
<p class="trad">The Valley of the Kings, now in Upper Egypt and near Thebes. Burial place of the pharaohs for half a millennium.</p>
<p class="salidas"><a href="#b47">East: The barren land</a><br><a href="#b48">Down: Tut&#x27;s tomb</a><br><a href="#b45">Up: The Nile</a> <em>(by paying again)</em></p>
</div>
<div class="sitio" id="b47"><p><strong>47. The barren land</strong></p>
<p><img src="imagenes/loc_b_47.png" alt="The barren land"></p>
<p>Em otro de los agrestes parajes del Valle de los Reyes, que puede tenga mucho de reyes, pero poco de valle. Es un horrendo peladero rocoso.</p>
<p class="trad">Another of the rugged spots in the Valley of the Kings, which may have plenty of kings, but not much of a valley. It is a horrid rocky wasteland.</p>
<p class="salidas"><a href="#b46">West: Valley of the Kings</a><br><a href="#b50">East: Hatshepsut&#x27;s temple</a></p>
</div>
<div class="sitio" id="b48"><p><strong>48. Tut&#x27;s tomb</strong></p>
<p><img src="imagenes/loc_b_48.png" alt="Tut&#x27;s tomb"></p>
<p>Has encontrado la entrada a la tumba de Tut-ank-ammón, faraoncito de la XVIII dinastía.</p>
<p class="trad">You have found the entrance to the tomb of Tut-ank-ammon, little pharaoh of the XVIIIth dynasty.</p>
<p class="salidas"><a href="#b46">Up: Valley of the Kings</a><br><a href="#b39">In: Inside the tomb</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. Cheops</strong></p>
<p><img src="imagenes/loc_b_49.png" alt="Cheops"></p>
<p>El interior del gran mausoleo de Keops está lleno de túneles de ventilación, pasajes y corredores.</p>
<p class="trad">The inside of the great mausoleum of Cheops is full of ventilation tunnels, passages and corridors.</p>
<p class="salidas"><a href="#b38">East: Cheops</a><br><a href="#b38">West: Cheops</a><br><a href="#b41">Down: The royal tomb</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. Hatshepsut&#x27;s temple</strong></p>
<p><img src="imagenes/loc_b_50.png" alt="Hatshepsut&#x27;s temple"></p>
<p>Estás en Deir-el-Bahori, frente a la entrada al grandioso templo de la Reina Hatshepsut. Por fín descubres el Nido Madre de la vil secta Kepher.</p>
<p class="trad">You are at Deir-el-Bahori, facing the entrance to the grandiose temple of Queen Hatshepsut. At last you discover the Mother Nest of the vile Kepher sect.</p>
<p class="salidas"><a href="#b47">North: The barren land</a><br><a href="#b51">In: The passage</a> <em>(if you show the cartouche)</em></p>
</div>
<div class="sitio" id="b51"><p><strong>51. The passage</strong></p>
<p><img src="imagenes/loc_b_51.png" alt="The passage"></p>
<p>En un largo y tenebroso pasillo apretado entre dos salas hipóstilas.</p>
<p class="trad">In a long, dark passage squeezed between two hypostyle halls.</p>
<p class="salidas"><a href="#b50">Out: Hatshepsut&#x27;s temple</a><br><a href="#b52">Down: Kepher Redivivo</a> <em>(if you leave the petrified scarab)</em></p>
</div>
<div class="sitio" id="b52"><p><strong>52. Kepher Redivivo</strong></p>
<p><img src="imagenes/loc_b_52.png" alt="Kepher Redivivo"></p>
<p>Contemplas horrorizado a tu amada Claudia encadenada y a punto de ser aniquilada por las potentes mandíbulas del dios de la secta: Kepher Redivivo. Entre los pinzopalpogarfios de la criatura, Claudia se retuerce frenéticamente de asco y miedo mientras de su garganta sale un potente: &quot;¡Yiepayajuuuuuuu, quitadme al bichoooo!&quot;</p>
<p class="trad">Horrified, you see your beloved Claudia in chains, about to be destroyed by the powerful jaws of the sect&#x27;s god: Kepher Redivivo.</p>
<p class="salidas"><a href="#b51">Up: The passage</a><br><a href="#b53">Attack: The ending</a> <em>(with the sword, the vampire cub loose and Claudia free)</em></p>
</div>
<div class="sitio" id="b53"><p><strong>53. The ending</strong></p>
<p><img src="imagenes/loc_b_53.png" alt="The ending"></p>
<p>Por fin has logrado rescatar a la bella Claudia. Los angustiosos dias y las mil penalidades han valido la pena solo por sentirla vibrar de felicidad entre tus brazos. Endus Totallis.</p>
<p class="trad">At last you have managed to rescue beautiful Claudia. The anguished days and the thousand hardships have been worth it just to feel her thrill with happiness in your arms. Endus Totallis.</p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-b'),m=document.getElementById('mapa-b'),b=document.getElementById('todas-b');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#b"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('b10',false);
})();
</script>

The desert between Caesarea and Alexandria has just one good route: east, north, north, north, east, east, north, north and north. Any other step leads to *Lost*. The clues are in the animals, and in the vampire's dream.

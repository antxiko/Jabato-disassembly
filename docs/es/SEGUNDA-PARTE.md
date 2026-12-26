# Segunda parte: el mapa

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
<div class="mapa" id="mapa-b"><div class="plano" style="width:1672px;height:1048px">
<svg width="1672" height="1048"><line x1="78" y1="278" x2="78" y2="394" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="278" x2="246" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="394" x2="78" y2="510" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="510" x2="78" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="742" x2="78" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="78" y1="742" x2="246" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="246" y1="742" x2="414" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="742" x2="582" y2="742" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="742" x2="750" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="742" x2="582" y2="858" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="858" x2="750" y2="858" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="858" x2="750" y2="742" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="858" x2="750" y2="974" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="626" x2="414" y2="510" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="626" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="626" x2="78" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="278" x2="414" y2="394" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="278" x2="582" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="278" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="278" x2="750" y2="162" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="278" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="278" x2="582" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="510" x2="414" y2="394" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="510" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="394" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="278" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="162" x2="750" y2="46" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="162" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="46" x2="918" y2="46" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="46" x2="582" y2="510" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="510" x2="582" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="626" x2="78" y2="626" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="78" y1="626" x2="918" y2="46" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="918" y1="46" x2="918" y2="162" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="162" x2="1086" y2="162" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="162" x2="1086" y2="278" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="162" x2="1254" y2="162" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="162" x2="918" y2="394" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="278" x2="1254" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="278" x2="1422" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="278" x2="1590" y2="162" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="278" x2="1590" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="626" x2="1086" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="1590" y1="394" x2="1590" y2="278" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="162" x2="1422" y2="162" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="394" x2="918" y2="510" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="510" x2="1086" y2="510" stroke="#b8862f" stroke-width="3"/><line x1="1086" y1="510" x2="1254" y2="510" stroke="#6a6aa8" stroke-width="3"/><line x1="1086" y1="510" x2="1086" y2="626" stroke="#6a6aa8" stroke-width="3"/><line x1="1254" y1="510" x2="1422" y2="510" stroke="#6a6aa8" stroke-width="3"/><line x1="1422" y1="510" x2="1590" y2="510" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="510" x2="1590" y2="626" stroke="#b8862f" stroke-width="3"/><line x1="1590" y1="626" x2="1422" y2="626" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/></svg>
<a href="#b10" style="left:14px;top:246px"><img src="../imagenes/loc_b_10.png" alt="Cesarea">10. Cesarea</a>
<a href="#b11" style="left:182px;top:246px"><img src="../imagenes/loc_b_11.png" alt="El mercado">11. El mercado</a>
<a href="#b12" style="left:14px;top:362px"><img src="../imagenes/loc_b_12.png" alt="El arrabal">12. El arrabal</a>
<a href="#b13" style="left:14px;top:478px"><img src="../imagenes/loc_b_13.png" alt="Salida sur">13. Salida sur</a>
<a href="#b14" style="left:14px;top:710px"><img src="../imagenes/loc_b_14.png" alt="El Atlas">14. El Atlas</a>
<a href="#b15" style="left:182px;top:710px"><img src="../imagenes/loc_b_15.png" alt="El corazón del Atlas">15. El corazón del Atlas</a>
<a href="#b16" style="left:350px;top:710px"><img src="../imagenes/loc_b_16.png" alt="Las puertas de Morona">16. Las puertas de Morona</a>
<a href="#b17" style="left:518px;top:710px"><img src="../imagenes/loc_b_17.png" alt="La caverna">17. La caverna</a>
<a href="#b18" style="left:518px;top:826px"><img src="../imagenes/loc_b_18.png" alt="Los engendros">18. Los engendros</a>
<a href="#b19" style="left:686px;top:826px"><img src="../imagenes/loc_b_19.png" alt="El comedero">19. El comedero</a>
<a href="#b20" style="left:686px;top:942px"><img src="../imagenes/loc_b_20.png" alt="Marttus">20. Marttus</a>
<a href="#b21" style="left:686px;top:710px"><img src="../imagenes/loc_b_21.png" alt="El cristal">21. El cristal</a>
<a href="#b22" style="left:350px;top:594px"><img src="../imagenes/loc_b_22.png" alt="El buitre">22. El buitre</a>
<a href="#b23" style="left:350px;top:246px"><img src="../imagenes/loc_b_23.png" alt="El escorpión">23. El escorpión</a>
<a href="#b24" style="left:686px;top:246px"><img src="../imagenes/loc_b_24.png" alt="El pajarito">24. El pajarito</a>
<a href="#b25" style="left:350px;top:478px"><img src="../imagenes/loc_b_25.png" alt="El desierto">25. El desierto</a>
<a href="#b26" style="left:350px;top:362px"><img src="../imagenes/loc_b_26.png" alt="El desierto">26. El desierto</a>
<a href="#b27" style="left:518px;top:246px"><img src="../imagenes/loc_b_27.png" alt="El desierto">27. El desierto</a>
<a href="#b28" style="left:686px;top:130px"><img src="../imagenes/loc_b_28.png" alt="Las dunas">28. Las dunas</a>
<a href="#b29" style="left:686px;top:14px"><img src="../imagenes/loc_b_29.png" alt="El silencio">29. El silencio</a>
<a href="#b30" style="left:518px;top:478px"><img src="../imagenes/loc_b_30.png" alt="Perdido">30. Perdido</a>
<a href="#b31" style="left:518px;top:594px"><img src="../imagenes/loc_b_31.png" alt="Muy perdido">31. Muy perdido</a>
<a href="#b32" style="left:14px;top:594px"><img src="../imagenes/loc_b_32.png" alt="El Sahara">32. El Sahara</a>
<a href="#b33" style="left:854px;top:14px"><img src="../imagenes/loc_b_33.png" alt="Alejandría">33. Alejandría</a>
<a href="#b34" style="left:854px;top:130px"><img src="../imagenes/loc_b_34.png" alt="Mercado de Alejandría">34. Mercado de Alejandría</a>
<a href="#b35" style="left:1022px;top:130px"><img src="../imagenes/loc_b_35.png" alt="Las pirámides">35. Las pirámides</a>
<a href="#b36" style="left:1022px;top:246px"><img src="../imagenes/loc_b_36.png" alt="Keops">36. Keops</a>
<a href="#b37" style="left:1190px;top:246px"><img src="../imagenes/loc_b_37.png" alt="Keops">37. Keops</a>
<a href="#b38" style="left:1358px;top:246px"><img src="../imagenes/loc_b_38.png" alt="Keops">38. Keops</a>
<a href="#b39" style="left:854px;top:594px"><img src="../imagenes/loc_b_39.png" alt="Dentro de la tumba">39. Dentro de la tumba</a>
<a href="#b40" style="left:1526px;top:130px"><img src="../imagenes/loc_b_40.png" alt="La tumba falsa">40. La tumba falsa</a>
<a href="#b41" style="left:1526px;top:362px"><img src="../imagenes/loc_b_41.png" alt="La tumba real">41. La tumba real</a>
<a href="#b42" style="left:1190px;top:130px"><img src="../imagenes/loc_b_42.png" alt="La Esfinge">42. La Esfinge</a>
<a href="#b43" style="left:1358px;top:130px"><img src="../imagenes/loc_b_43.png" alt="Los tuareg">43. Los tuareg</a>
<a href="#b44" style="left:854px;top:362px"><img src="../imagenes/loc_b_44.png" alt="Desierto verde">44. Desierto verde</a>
<a href="#b45" style="left:854px;top:478px"><img src="../imagenes/loc_b_45.png" alt="El Nilo">45. El Nilo</a>
<a href="#b46" style="left:1022px;top:478px"><img src="../imagenes/loc_b_46.png" alt="Valle de los Reyes">46. Valle de los Reyes</a>
<a href="#b47" style="left:1190px;top:478px"><img src="../imagenes/loc_b_47.png" alt="El peladero">47. El peladero</a>
<a href="#b48" style="left:1022px;top:594px"><img src="../imagenes/loc_b_48.png" alt="La tumba de Tut">48. La tumba de Tut</a>
<a href="#b49" style="left:1526px;top:246px"><img src="../imagenes/loc_b_49.png" alt="Keops">49. Keops</a>
<a href="#b50" style="left:1358px;top:478px"><img src="../imagenes/loc_b_50.png" alt="El templo de Hatshepsut">50. El templo de Hatshepsut</a>
<a href="#b51" style="left:1526px;top:478px"><img src="../imagenes/loc_b_51.png" alt="El pasillo">51. El pasillo</a>
<a href="#b52" style="left:1526px;top:594px"><img src="../imagenes/loc_b_52.png" alt="Kepher Redivivo">52. Kepher Redivivo</a>
<a href="#b53" style="left:1358px;top:594px"><img src="../imagenes/loc_b_53.png" alt="El final">53. El final</a>
</div></div>
<p><button id="todas-b" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-b">
<div class="sitio" id="b10"><p><strong>10. Cesarea</strong></p>
<p><img src="../imagenes/loc_b_10.png" alt="Cesarea"></p>
<p>Cesarea es una activa ciudad del Continente Negro, frontera entre la conocida costa y los recónditos reinos del interior. En ella hay gentes de todos los tamaños, colores y razas.</p>
<p class="salidas"><a href="#b12">Sur: El arrabal</a><br><a href="#b11">Este: El mercado</a></p>
</div>
<div class="sitio" id="b11"><p><strong>11. El mercado</strong></p>
<p><img src="../imagenes/loc_b_11.png" alt="El mercado"></p>
<p>El mercado de Cesarea es un hervidero de negocios, tanto legales como no, aunque estos últimos abundan... Un vendedor te sonríe ampliamente.</p>
<p>Aquí hay: un chisquero (se compra), un montón de dinero (lo lleva Fideo).</p>
<p class="salidas"><a href="#b10">Oeste: Cesarea</a></p>
</div>
<div class="sitio" id="b12"><p><strong>12. El arrabal</strong></p>
<p><img src="../imagenes/loc_b_12.png" alt="El arrabal"></p>
<p>Llegas a uno de los arrabales que bordean la salida de Cesarea. El centro de la ciudad está hacia el Norte.</p>
<p class="salidas"><a href="#b10">Norte: Cesarea</a><br><a href="#b13">Sur: Salida sur</a></p>
</div>
<div class="sitio" id="b13"><p><strong>13. Salida sur</strong></p>
<p><img src="../imagenes/loc_b_13.png" alt="Salida sur"></p>
<p>Estás en la salida Sur de Cesarea, desde donde parten todas las rutas. Muy lejos, hacia el Sur, se yerguen los legendarios Montes Atlas.</p>
<p class="salidas"><a href="#b12">Norte: El arrabal</a><br><a href="#b32">Sur: El Sahara</a></p>
</div>
<div class="sitio" id="b14"><p><strong>14. El Atlas</strong></p>
<p><img src="../imagenes/loc_b_14.png" alt="El Atlas"></p>
<p>Estás internándote en el macizo del Atlas. La senda es tortuosa. Avanzas entre imponentes montañas y al lado de terribles precipicios.</p>
<p class="salidas"><a href="#b32">Norte: El Sahara</a><br><a href="#b15">Este: El corazón del Atlas</a></p>
</div>
<div class="sitio" id="b15"><p><strong>15. El corazón del Atlas</strong></p>
<p><img src="../imagenes/loc_b_15.png" alt="El corazón del Atlas"></p>
<p>En el corazón del Atlas, cerca de la temible región del Cus.</p>
<p class="salidas"><a href="#b14">Oeste: El Atlas</a><br><a href="#b16">Este: Las puertas de Morona</a></p>
</div>
<div class="sitio" id="b16"><p><strong>16. Las puertas de Morona</strong></p>
<p><img src="../imagenes/loc_b_16.png" alt="Las puertas de Morona"></p>
<p>Estas son las puertas de Morona. Se cuenta que nada se volvió a saber de los pocos que lograron entrar, y que nadie salió jamás por ellas... vivo.</p>
<p class="salidas"><a href="#b15">Oeste: El corazón del Atlas</a><br><a href="#b17">Entrar: La caverna</a> <em>(dando el talismán a la estatua y moviendo la aldaba; solo)</em></p>
</div>
<div class="sitio" id="b17"><p><strong>17. La caverna</strong></p>
<p><img src="../imagenes/loc_b_17.png" alt="La caverna"></p>
<p>En el interior de la caverna solo hay humedad y frío. Huele a rancio, se oyen débiles gemidos y tu espíritu se estremece atemorizado.</p>
<p class="salidas"><a href="#b16">Salir: Las puertas de Morona</a><br><a href="#b21">Este: El cristal</a><br><a href="#b18">Sur: Los engendros</a></p>
</div>
<div class="sitio" id="b18"><p><strong>18. Los engendros</strong></p>
<p><img src="../imagenes/loc_b_18.png" alt="Los engendros"></p>
<p>Penumbra y repugnancia reinan en ésta cámara. Las paredes destilan mugre. Arracimadas en los fétidos rincones alcanzas a ver algunas criatura fofas y blanquecinas, cual fetos de quién sabe qué engendros.</p>
<p>Aquí hay: una cría de vampiro.</p>
<p class="salidas"><a href="#b17">Norte: La caverna</a><br><a href="#b19">Este: El comedero</a></p>
</div>
<div class="sitio" id="b19"><p><strong>19. El comedero</strong></p>
<p><img src="../imagenes/loc_b_19.png" alt="El comedero"></p>
<p>En una zona aún más oscura donde el hedor es insoportable. Sin duda esto es un comedero, ya que por el suelo hay varios animales degollados sobre los cuales yacen grotescos seres vampirescos que sorben ávidamente su sangre.</p>
<p class="salidas"><a href="#b21">Norte: El cristal</a><br><a href="#b20">Sur: Marttus</a><br><a href="#b18">Oeste: Los engendros</a></p>
</div>
<div class="sitio" id="b20"><p><strong>20. Marttus</strong></p>
<p><img src="../imagenes/loc_b_20.png" alt="Marttus"></p>
<p>Estás en la guarida del jefe de ésta sangrienta pocilga.</p>
<p class="salidas"><a href="#b19">Norte: El comedero</a></p>
</div>
<div class="sitio" id="b21"><p><strong>21. El cristal</strong></p>
<p><img src="../imagenes/loc_b_21.png" alt="El cristal"></p>
<p>Esta zona parece un poco más limpia. Un cristal central parte en dos la estancia. Tras el, contemplas asombrado al enano Maluva lanzarte un hacha que rebota contra el cristal...(¿?)</p>
<p class="salidas"><a href="#b17">Oeste: La caverna</a><br><a href="#b19">Sur: El comedero</a></p>
</div>
<div class="sitio" id="b22"><p><strong>22. El buitre</strong></p>
<p><img src="../imagenes/loc_b_22.png" alt="El buitre"></p>
<p>Esperando la próxima víctima del desierto, un buitre mira hacia el Sur.</p>
<p class="salidas"><a href="#b25">Norte: El desierto</a><br><a href="#b30">Sur: Perdido</a><br><a href="#b30">Este: Perdido</a><br><a href="#b32">Oeste: El Sahara</a></p>
</div>
<div class="sitio" id="b23"><p><strong>23. El escorpión</strong></p>
<p><img src="../imagenes/loc_b_23.png" alt="El escorpión"></p>
<p>Soportando estoicamente la mordedura del Sol, un escorpión se escurre hacia el Este.</p>
<p class="salidas"><a href="#b23">Norte: El escorpión</a><br><a href="#b26">Sur: El desierto</a><br><a href="#b27">Este: El desierto</a><br><a href="#b30">Oeste: Perdido</a></p>
</div>
<div class="sitio" id="b24"><p><strong>24. El pajarito</strong></p>
<p><img src="../imagenes/loc_b_24.png" alt="El pajarito"></p>
<p>Un pajarito vuela hacia el Norte huyendo de los ardores desérticos.</p>
<p class="salidas"><a href="#b28">Norte: Las dunas</a><br><a href="#b30">Sur: Perdido</a><br><a href="#b30">Este: Perdido</a><br><a href="#b27">Oeste: El desierto</a></p>
</div>
<div class="sitio" id="b25"><p><strong>25. El desierto</strong></p>
<p><img src="../imagenes/loc_b_25.png" alt="El desierto"></p>
<p>Sientes el peso agobiante del terrible Sol africano.</p>
<p class="salidas"><a href="#b26">Norte: El desierto</a><br><a href="#b22">Sur: El buitre</a><br><a href="#b30">Este: Perdido</a><br><a href="#b30">Oeste: Perdido</a></p>
</div>
<div class="sitio" id="b26"><p><strong>26. El desierto</strong></p>
<p><img src="../imagenes/loc_b_26.png" alt="El desierto"></p>
<p>El calor hace reverberar el horizonte, desdibujando sus límites.</p>
<p class="salidas"><a href="#b23">Norte: El escorpión</a><br><a href="#b25">Sur: El desierto</a><br><a href="#b30">Este: Perdido</a><br><a href="#b30">Oeste: Perdido</a></p>
</div>
<div class="sitio" id="b27"><p><strong>27. El desierto</strong></p>
<p><img src="../imagenes/loc_b_27.png" alt="El desierto"></p>
<p>La ardiente arena hace que tus pasos sean cada vez más lentos.</p>
<p class="salidas"><a href="#b30">Norte: Perdido</a><br><a href="#b30">Sur: Perdido</a><br><a href="#b24">Este: El pajarito</a><br><a href="#b23">Oeste: El escorpión</a></p>
</div>
<div class="sitio" id="b28"><p><strong>28. Las dunas</strong></p>
<p><img src="../imagenes/loc_b_28.png" alt="Las dunas"></p>
<p>Continúas vagando por este mar de ondulantes dunas.</p>
<p class="salidas"><a href="#b29">Norte: El silencio</a><br><a href="#b24">Sur: El pajarito</a><br><a href="#b30">Este: Perdido</a><br><a href="#b30">Oeste: Perdido</a></p>
</div>
<div class="sitio" id="b29"><p><strong>29. El silencio</strong></p>
<p><img src="../imagenes/loc_b_29.png" alt="El silencio"></p>
<p>El silencio mortal de este desolado panorama es roto únicamente por el sonido de tus cansinos pasos.</p>
<p class="salidas"><a href="#b33">Norte: Alejandría</a><br><a href="#b28">Sur: Las dunas</a><br><a href="#b33">Este: Alejandría</a><br><a href="#b30">Oeste: Perdido</a></p>
</div>
<div class="sitio" id="b30"><p><strong>30. Perdido</strong></p>
<p><img src="../imagenes/loc_b_30.png" alt="Perdido"></p>
<p>Te detienes en lo alto de una duna, miras a tu alrededor y te das cuenta, con sorpresa, de que estás algo perdidillo.</p>
<p class="salidas"><a href="#b31">Norte: Muy perdido</a><br><a href="#b31">Sur: Muy perdido</a><br><a href="#b31">Este: Muy perdido</a><br><a href="#b31">Oeste: Muy perdido</a></p>
</div>
<div class="sitio" id="b31"><p><strong>31. Muy perdido</strong></p>
<p><img src="../imagenes/loc_b_31.png" alt="Muy perdido"></p>
<p>Desde abajo de la misma duna de marras, oteas a tu alrededor, y observas, ya sin asombro, que estás muy, pero que muy, perdido.</p>
<p class="salidas"><a href="#b30">Norte: Perdido</a><br><a href="#b32">Sur: El Sahara</a><br><a href="#b30">Este: Perdido</a><br><a href="#b32">Oeste: El Sahara</a></p>
</div>
<div class="sitio" id="b32"><p><strong>32. El Sahara</strong></p>
<p><img src="../imagenes/loc_b_32.png" alt="El Sahara"></p>
<p>Estás abandonando toda traza de la poca civilización de la zona para internarte en el proceloso Sahara. Hacia el Este, a varias jornadas está Egipto.</p>
<p class="salidas"><a href="#b13">Norte: Salida sur</a><br><a href="#b14">Sur: El Atlas</a><br><a href="#b22">Este: El buitre</a><br><a href="#b33">Ir a alejandría: Alejandría</a> <em>(si ya has estado)</em></p>
</div>
<div class="sitio" id="b33"><p><strong>33. Alejandría</strong></p>
<p><img src="../imagenes/loc_b_33.png" alt="Alejandría"></p>
<p>Alejandría, situada en el delta del Padre Nilo, es la puerta de entrada al milenario Egipto.</p>
<p class="salidas"><a href="#b29">Oeste: El silencio</a><br><a href="#b29">Norte: El silencio</a><br><a href="#b34">Sur: Mercado de Alejandría</a></p>
</div>
<div class="sitio" id="b34"><p><strong>34. Mercado de Alejandría</strong></p>
<p><img src="../imagenes/loc_b_34.png" alt="Mercado de Alejandría"></p>
<p>El mercado de Alejandría ofrece la típica mezcla de traficantes honrados amalgamados con toda clase de buscavidas.</p>
<p class="salidas"><a href="#b33">Norte: Alejandría</a><br><a href="#b35">Con el traficante: Las pirámides</a> <em>(si le pagas y le dices que te acompañe)</em></p>
</div>
<div class="sitio" id="b35"><p><strong>35. Las pirámides</strong></p>
<p><img src="../imagenes/loc_b_35.png" alt="Las pirámides"></p>
<p>Jabato, desde éstas piedras veinte siglos de historia te contemplan. Estás ante la maravilla del mundo: Las pirámides.</p>
<p class="salidas"><a href="#b34">Norte: Mercado de Alejandría</a><br><a href="#b36">Entrar: Keops</a> <em>(si el tuareg te ha hablado de la Gran Tumba)</em><br><a href="#b42">Este: La Esfinge</a><br><a href="#b44">Oeste: Desierto verde</a></p>
</div>
<div class="sitio" id="b36"><p><strong>36. Keops</strong></p>
<p><img src="../imagenes/loc_b_36.png" alt="Keops"></p>
<p>El interior del gran mausoleo de Keops está lleno de pasajes, corredores y túneles de ventilación.</p>
<p class="salidas"><a href="#b35">Salir: Las pirámides</a><br><a href="#b37">Este: Keops</a><br><a href="#b37">Oeste: Keops</a></p>
</div>
<div class="sitio" id="b37"><p><strong>37. Keops</strong></p>
<p><img src="../imagenes/loc_b_37.png" alt="Keops"></p>
<p>El interior del gran mausoleo de Keops está lleno de corredores, pasajes y túneles de ventilación.</p>
<p class="salidas"><a href="#b36">Oeste: Keops</a><br><a href="#b36">Este: Keops</a><br><a href="#b38">Bajar: Keops</a></p>
</div>
<div class="sitio" id="b38"><p><strong>38. Keops</strong></p>
<p><img src="../imagenes/loc_b_38.png" alt="Keops"></p>
<p>El interior del gran mausoleo de Keops está lleno de túneles de ventilación, corredores y pasajes.</p>
<p class="salidas"><a href="#b37">Subir: Keops</a><br><a href="#b40">Bajar: La tumba falsa</a><br><a href="#b49">Este: Keops</a><br><a href="#b49">Oeste: Keops</a></p>
</div>
<div class="sitio" id="b39"><p><strong>39. Dentro de la tumba</strong></p>
<p><img src="../imagenes/loc_b_39.png" alt="Dentro de la tumba"></p>
<p>Dentro de la tumba del Rey Niño: Tut-ank-ammón y al lado de su inviolado sarcófago.</p>
<p>Aquí hay: un cartouche (bajo la momia).</p>
<p class="salidas"><a href="#b48">Salir: La tumba de Tut</a></p>
</div>
<div class="sitio" id="b40"><p><strong>40. La tumba falsa</strong></p>
<p><img src="../imagenes/loc_b_40.png" alt="La tumba falsa"></p>
<p>Los faraones solían hacer contruir tumbas falsas para despistar a los depredadores humanos. Has encontrado una de ellas.</p>
<p>Aquí hay: una pala (bajo la momia).</p>
<p class="salidas"><a href="#b38">Subir: Keops</a></p>
</div>
<div class="sitio" id="b41"><p><strong>41. La tumba real</strong></p>
<p><img src="../imagenes/loc_b_41.png" alt="La tumba real"></p>
<p>Estás junto a la tumba de un Real Faraón. Solo el catafalco queda de las muchas ofrendas que lo acompañaron en su viaje a la otra vida.</p>
<p>Aquí hay: un escarabajo (bajo la momia).</p>
<p class="salidas"><a href="#b49">Subir: Keops</a></p>
</div>
<div class="sitio" id="b42"><p><strong>42. La Esfinge</strong></p>
<p><img src="../imagenes/loc_b_42.png" alt="La Esfinge"></p>
<p>Junto a la gigantesca Esfinge, símbolo de todo lo extraño e inescrutable del eterno Egipto.</p>
<p>Aquí hay: un ank (cavando), un bonito anillo (cavando más, si no lo traes).</p>
<p class="salidas"><a href="#b43">Este: Los tuareg</a><br><a href="#b35">Oeste: Las pirámides</a></p>
</div>
<div class="sitio" id="b43"><p><strong>43. Los tuareg</strong></p>
<p><img src="../imagenes/loc_b_43.png" alt="Los tuareg"></p>
<p>En una tienda Tuareg, los feroces pobladores del desierto. Hoy los desertícolas tienen ganas de bailar y entonan muy desafinadas cancioncillas.</p>
<p>Aquí hay: una botellita de agua paralizadora (te la da el tuareg).</p>
<p class="salidas"><a href="#b42">Oeste: La Esfinge</a></p>
</div>
<div class="sitio" id="b44"><p><strong>44. Desierto verde</strong></p>
<p><img src="../imagenes/loc_b_44.png" alt="Desierto verde"></p>
<p>Otra vez el inmisericorde desierto. Pero ésta vez la pobre vegetación es un pelín mas verde y fresca, como si el agua estuviese cerca.</p>
<p class="salidas"><a href="#b35">Este: Las pirámides</a><br><a href="#b45">Sur: El Nilo</a></p>
</div>
<div class="sitio" id="b45"><p><strong>45. El Nilo</strong></p>
<p><img src="../imagenes/loc_b_45.png" alt="El Nilo"></p>
<p>Frente al rio Padre Nilo, lozano caudal vital para Egipto y fuente de su economía y comunicaciones.</p>
<p class="salidas"><a href="#b44">Norte: Desierto verde</a><br><a href="#b46">Subir: Valle de los Reyes</a> <em>(pagando al barquero)</em></p>
</div>
<div class="sitio" id="b46"><p><strong>46. Valle de los Reyes</strong></p>
<p><img src="../imagenes/loc_b_46.png" alt="Valle de los Reyes"></p>
<p>El Valle de los Reyes, ya en el Alto Egipto y cerca de Tebas. Lugar de entierro de los faraones durante medio milenio.</p>
<p class="salidas"><a href="#b47">Este: El peladero</a><br><a href="#b48">Bajar: La tumba de Tut</a><br><a href="#b45">Subir: El Nilo</a> <em>(pagando otra vez)</em></p>
</div>
<div class="sitio" id="b47"><p><strong>47. El peladero</strong></p>
<p><img src="../imagenes/loc_b_47.png" alt="El peladero"></p>
<p>Em otro de los agrestes parajes del Valle de los Reyes, que puede tenga mucho de reyes, pero poco de valle. Es un horrendo peladero rocoso.</p>
<p class="salidas"><a href="#b46">Oeste: Valle de los Reyes</a><br><a href="#b50">Este: El templo de Hatshepsut</a></p>
</div>
<div class="sitio" id="b48"><p><strong>48. La tumba de Tut</strong></p>
<p><img src="../imagenes/loc_b_48.png" alt="La tumba de Tut"></p>
<p>Has encontrado la entrada a la tumba de Tut-ank-ammón, faraoncito de la XVIII dinastía.</p>
<p class="salidas"><a href="#b46">Subir: Valle de los Reyes</a><br><a href="#b39">Entrar: Dentro de la tumba</a></p>
</div>
<div class="sitio" id="b49"><p><strong>49. Keops</strong></p>
<p><img src="../imagenes/loc_b_49.png" alt="Keops"></p>
<p>El interior del gran mausoleo de Keops está lleno de túneles de ventilación, pasajes y corredores.</p>
<p class="salidas"><a href="#b38">Este: Keops</a><br><a href="#b38">Oeste: Keops</a><br><a href="#b41">Bajar: La tumba real</a></p>
</div>
<div class="sitio" id="b50"><p><strong>50. El templo de Hatshepsut</strong></p>
<p><img src="../imagenes/loc_b_50.png" alt="El templo de Hatshepsut"></p>
<p>Estás en Deir-el-Bahori, frente a la entrada al grandioso templo de la Reina Hatshepsut. Por fín descubres el Nido Madre de la vil secta Kepher.</p>
<p class="salidas"><a href="#b47">Norte: El peladero</a><br><a href="#b51">Entrar: El pasillo</a> <em>(si enseñas el cartucho)</em></p>
</div>
<div class="sitio" id="b51"><p><strong>51. El pasillo</strong></p>
<p><img src="../imagenes/loc_b_51.png" alt="El pasillo"></p>
<p>En un largo y tenebroso pasillo apretado entre dos salas hipóstilas.</p>
<p class="salidas"><a href="#b50">Salir: El templo de Hatshepsut</a><br><a href="#b52">Bajar: Kepher Redivivo</a> <em>(si dejas el escarabajo petrificado)</em></p>
</div>
<div class="sitio" id="b52"><p><strong>52. Kepher Redivivo</strong></p>
<p><img src="../imagenes/loc_b_52.png" alt="Kepher Redivivo"></p>
<p>Contemplas horrorizado a tu amada Claudia encadenada y a punto de ser aniquilada por las potentes mandíbulas del dios de la secta: Kepher Redivivo. Entre los pinzopalpogarfios de la criatura, Claudia se retuerce frenéticamente de asco y miedo mientras de su garganta sale un potente: &quot;¡Yiepayajuuuuuuu, quitadme al bichoooo!&quot;</p>
<p class="salidas"><a href="#b51">Subir: El pasillo</a><br><a href="#b53">Atacar: El final</a> <em>(con la espada, la cría soltada y Claudia libre)</em></p>
</div>
<div class="sitio" id="b53"><p><strong>53. El final</strong></p>
<p><img src="../imagenes/loc_b_53.png" alt="El final"></p>
<p>Por fin has logrado rescatar a la bella Claudia. Los angustiosos dias y las mil penalidades han valido la pena solo por sentirla vibrar de felicidad entre tus brazos. Endus Totallis.</p>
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

El desierto entre Cesarea y Alejandría tiene un solo camino bueno: este, norte, norte, norte, este, este, norte, norte y norte. Cualquier otro paso lleva a *Perdido*. Las pistas están en los animales, y en el sueño del vampiro.

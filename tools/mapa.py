#!/usr/bin/env python3
"""Los datos del mapa de cada parte: los textos y las salidas salen de la cinta (tools/aventura.py); los nombres cortos, la traduccion, el sitio en el plano
y lo que hay que hacer para pasar, de aqui. Uso: mapa.py a|b"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402

POR = {"ADELA": ("norte", "north"), "S": ("sur", "south"), "DEREC": ("este", "east"), "IZQUI": ("oeste", "west"), "ARRIB": ("subir", "up"), "ABAJO": ("bajar", "down"),
       "ENTRA": ("entrar", "in"), "SALGO": ("salir", "out")}
# localidad: (x, y, nombre, name, traduccion)
A_ = {
    3: (3, 0, "Tu celda", "Your cell", "For now you are in a cold cell, next to a rather decayed stiff. Through the bars of your door you see a gloomy hall."),
    4: (3, 1, "El vestíbulo", "The hall", "The prison hall is not very welcoming. Least of all for the jailer lying dead on the floor. Besides your cell there are two more, one on the right and one on the left. Noises come from the South."),
    15: (2, 1, "Celda vacía", "Empty cell", "Now you enter a cell, but it is empty, without a single smelly tenant."),
    14: (4, 1, "Otra celda", "Another cell", "You enter another cold cell and find another half-rotten stiff."),
    5: (3, 2, "Los guardas", "The guards", "You are in the guards' spartan quarters. The only furniture is a table of noble wood, which at the moment holds just several jugs of beer."),
    6: (3, 3, "Corredor", "Corridor", "You are in a winding, foul-smelling corridor inside the prison."),
    7: (3, 4, "Corredor", "Corridor", "You are in a foul-smelling, winding corridor inside the prison."),
    8: (4, 4, "Corredor", "Corridor", "You are in a foul, winding corridor inside the prison."),
    9: (4, 5, "Fuera de la cárcel", "Outside the prison", "You are outside the prison. You see several avenues of beautiful Imperial Rome."),
    10: (5, 5, "Las Vestales", "The Vestals", "You are in front of the House of the Vestals, a fine classical building that shelters these priestesses."),
    22: (6, 5, "El patio", "The courtyard", "Rashly, you have entered the inviolable courtyard of the untouchable Vestals."),
    11: (3, 5, "El Coliseo", "The Colosseum", "You are before the greatest monument in Rome: the Colosseum. Many passages and corridors lead you inside. There you can admire the strength and agility of the gladiators."),
    12: (2, 5, "Las gradas", "The stands", "From the six rows of steps in the Colosseum, the spectators have a good view of the dramas in the arena."),
    16: (2, 6, "La subasta", "The auction", "The slave auction room is a sad place that smells of sweat, misery and suffering humanity."),
    17: (4, 6, "El Panteón", "The Pantheon", "Before the temple of all the gods of Olympus and a wonder of Roman architecture: Agrippa's Pantheon."),
    18: (3, 6, "Dentro del Panteón", "Inside the Pantheon", "The inside of the Pantheon is an immense vault lit through an opening at the top."),
    19: (5, 6, "Via Appia", "Via Appia", "The Via Appia is the most important road between the Eternal City and its provinces."),
    20: (5, 7, "Cecilia Metella", "Cecilia Metella", "You are next to the tomb of the patrician Cecilia Metella, the finest monument on the Via Appia."),
    21: (5, 8, "Las afueras", "The outskirts", "You are now on the outskirts of Rome, leaving it along the Via Appia."),
    28: (5, 9, "Las caravanas", "The caravans", "The whole place buzzes with activity, as several caravans are about to leave. A rough-looking fellow runs the whole operation."),
    29: (6, 9, "El carromato", "The wagon", "You are a little squashed inside one of the caravan's wagons."),
    30: (6, 10, "La Galia", "Gaul", "You reach a serene and bucolic spot in Gaul, near the Roman garrison of Massilia."),
    31: (5, 10, "El santuario", "The sanctuary", "You are desecrating one of the most sacred megalithic sanctuaries of the Gauls."),
    42: (4, 10, "El poblado", "The village", "The village of the Gaulish tribe has a wide central square surrounded by sturdy buildings of various styles. Strongman Oburrix looks at Taurus, visibly annoyed."),
    33: (3, 10, "La taberna", "The tavern", "You are in the tavern of Monte Picayum, an elegant hostal hispánicus. A pleasant fire warms the room."),
    34: (2, 10, "El sótano", "The cellar", "The dark, mouldy and dreary cellar of the tavern is in a sorry state of neglect, just right as a refuge for all kinds of vermin."),
    37: (3, 11, "Saguntum", "Saguntum", "The fortress of Saguntum is surrounded by a wide and rich plain."),
    38: (2, 11, "La fortaleza", "The fortress", "You are inside the fortress. Although the townspeople keep their spirits up, the cruel mark of war is everywhere. The grateful Saguntines cheer you."),
    39: (4, 11, "La puerta del puerto", "The harbour gate", "You are right in front of the gates to the harbour. Nearby are the Altius Fornius of the Mare Nostrum."),
    40: (5, 11, "El barco", "The ship", "You are in front of one of the many ships getting ready to leave this busy seaport. The ship's captain watches you."),
    41: (6, 11, "Rumbo a África", "Bound for Africa", "At last you are on board, free from the oppressive yoke of the Empire and bound for Africa. Fond memories of happier times with your beloved Claudia cross your mind, and your heart races knowing she is closer."),
    26: (1, 5, "Muerto", "Dead", "You suffer a little while life gently slips away. At the end of the process, you are dead."),
}
B_ = {
    10: (1, 3, "Cesarea", "Caesarea", "Caesarea is a busy city on the Dark Continent, on the border between the known coast and the hidden kingdoms of the interior. There are people of every size, colour and race in it."),
    11: (2, 3, "El mercado", "The market", "The market of Caesarea is a hive of business, both legal and not, though the latter abound... A seller gives you a wide smile."),
    12: (1, 4, "El arrabal", "The suburb", "You reach one of the suburbs on the way out of Caesarea. The city centre is to the North."),
    13: (1, 5, "Salida sur", "South gate", "You are at the southern way out of Caesarea, where all the routes begin. Far to the South rise the legendary Atlas Mountains."),
    32: (1, 6, "El Sahara", "The Sahara", "You are leaving behind every trace of the little civilisation there is in the area to go into the stormy Sahara. To the East, several days away, lies Egypt."),
    14: (1, 7, "El Atlas", "The Atlas", "You are going into the Atlas massif. The path is winding. You advance between imposing mountains and beside terrible cliffs."),
    15: (2, 7, "El corazón del Atlas", "Heart of the Atlas", "In the heart of the Atlas, near the fearsome region of the Cus."),
    16: (3, 7, "Las puertas de Morona", "The gates of Morona", "These are the gates of Morona. They say nothing more was heard of the few who managed to get in, and that nobody ever came out... alive."),
    17: (4, 7, "La caverna", "The cavern", "Inside the cavern there is only damp and cold. It smells stale, faint moans are heard and your spirit shudders with fear."),
    21: (5, 7, "El cristal", "The glass", "This area looks a little cleaner. A central pane of glass splits the room in two. Behind it, you are amazed to see Maluva the dwarf throw an axe at you, which bounces off the glass... (¿?)"),
    18: (4, 8, "Los engendros", "The spawn", "Gloom and revulsion reign in this chamber. The walls ooze filth. Clustered in the foul corners you make out some flabby, whitish creatures, like foetuses of who knows what spawn."),
    19: (5, 8, "El comedero", "The feeding place", "In an even darker area where the stench is unbearable. This is surely a feeding place, as several slaughtered animals lie on the floor with grotesque vampire-like beings on them, greedily sucking their blood."),
    20: (5, 9, "Marttus", "Marttus", "You are in the den of the chief of this bloody pigsty."),
    22: (3, 6, "El buitre", "The vulture", "Waiting for the desert's next victim, a vulture looks South."),
    25: (3, 5, "El desierto", "The desert", "You feel the oppressive weight of the terrible African Sun."),
    26: (3, 4, "El desierto", "The desert", "The heat makes the horizon shimmer, blurring its edges."),
    23: (3, 3, "El escorpión", "The scorpion", "Stoically bearing the bite of the Sun, a scorpion slips away East."),
    27: (4, 3, "El desierto", "The desert", "The burning sand makes your steps slower and slower."),
    24: (5, 3, "El pajarito", "The little bird", "A little bird flies North, fleeing the desert heat."),
    28: (5, 2, "Las dunas", "The dunes", "You go on wandering through this sea of rolling dunes."),
    29: (5, 1, "El silencio", "The silence", "The deathly silence of this desolate landscape is broken only by the sound of your weary steps."),
    30: (4, 5, "Perdido", "Lost", "You stop on top of a dune, look around and realise, to your surprise, that you are a little bit lost."),
    31: (4, 6, "Muy perdido", "Very lost", "From the foot of that same dune you look around, and notice, no longer surprised, that you are very, very lost."),
    33: (6, 1, "Alejandría", "Alexandria", "Alexandria, in the delta of Father Nile, is the gateway to age-old Egypt."),
    34: (6, 2, "Mercado de Alejandría", "Alexandria market", "The market of Alexandria offers the usual mix of honest traders jumbled up with all kinds of chancers."),
    35: (7, 2, "Las pirámides", "The pyramids", "Jabato, from these stones twenty centuries of history look down on you. You are before the wonder of the world: the Pyramids."),
    42: (8, 2, "La Esfinge", "The Sphinx", "Next to the gigantic Sphinx, symbol of all that is strange and inscrutable in eternal Egypt."),
    43: (9, 2, "Los tuareg", "The Tuareg", "In a tent of the Tuareg, the fierce people of the desert. Today the desert folk feel like dancing and are singing little songs, very much out of tune."),
    36: (7, 3, "Keops", "Cheops", "The inside of the great mausoleum of Cheops is full of passages, corridors and ventilation tunnels."),
    37: (8, 3, "Keops", "Cheops", "The inside of the great mausoleum of Cheops is full of corridors, passages and ventilation tunnels."),
    38: (9, 3, "Keops", "Cheops", "The inside of the great mausoleum of Cheops is full of ventilation tunnels, corridors and passages."),
    40: (10, 2, "La tumba falsa", "The false tomb", "The pharaohs used to have false tombs built to mislead human predators. You have found one of them."),
    49: (10, 3, "Keops", "Cheops", "The inside of the great mausoleum of Cheops is full of ventilation tunnels, passages and corridors."),
    41: (10, 4, "La tumba real", "The royal tomb", "You are next to the tomb of a Royal Pharaoh. Only the catafalque is left of the many offerings that went with him on his journey to the other life."),
    44: (6, 4, "Desierto verde", "Greener desert", "The merciless desert again. But this time the poor vegetation is a touch greener and fresher, as if there were water nearby."),
    45: (6, 5, "El Nilo", "The Nile", "Facing the river, Father Nile, lush vital flow for Egypt and source of its economy and communications."),
    46: (7, 5, "Valle de los Reyes", "Valley of the Kings", "The Valley of the Kings, now in Upper Egypt and near Thebes. Burial place of the pharaohs for half a millennium."),
    48: (7, 6, "La tumba de Tut", "Tut's tomb", "You have found the entrance to the tomb of Tut-ank-ammon, little pharaoh of the XVIIIth dynasty."),
    39: (6, 6, "Dentro de la tumba", "Inside the tomb", "Inside the tomb of the Boy King, Tut-ank-ammon, beside his unviolated sarcophagus."),
    47: (8, 5, "El peladero", "The barren land", "Another of the rugged spots in the Valley of the Kings, which may have plenty of kings, but not much of a valley. It is a horrid rocky wasteland."),
    50: (9, 5, "El templo de Hatshepsut", "Hatshepsut's temple", "You are at Deir-el-Bahori, facing the entrance to the grandiose temple of Queen Hatshepsut. At last you discover the Mother Nest of the vile Kepher sect."),
    51: (10, 5, "El pasillo", "The passage", "In a long, dark passage squeezed between two hypostyle halls."),
    52: (10, 6, "Kepher Redivivo", "Kepher Redivivo", "Horrified, you see your beloved Claudia in chains, about to be destroyed by the powerful jaws of the sect's god: Kepher Redivivo."),
    53: (9, 6, "El final", "The ending", "At last you have managed to rescue beautiful Claudia. The anguished days and the thousand hardships have been worth it just to feel her thrill with happiness in your arms. Endus Totallis."),
}
SI = {"a": {(3, 4): ("con el llavero, que lleva el carcelero", "with the keys, which the jailer has"), (4, 3): ("con la puerta abierta", "with the door open"),
            (4, 14): ("con el llavero", "with the keys"), (4, 15): ("con el llavero", "with the keys"), (14, 4): ("con la puerta abierta", "with the door open"),
            (15, 4): ("con la puerta abierta", "with the door open"), (4, 5): ("vestido de romano, o te matan", "dressed as a Roman, or they kill you"),
            (5, 6): ("con los guardas dormidos, o te matan", "with the guards asleep, or they kill you"), (7, 8): ("con la antorcha encendida, o te matas", "with the torch lit, or you die"),
            (10, 22): ("si le das la rosa a la vestal", "if you give the Vestal the rose"), (20, 21): ("si Taurus vence al gladiador", "if Taurus beats the gladiator"),
            (28, 29): ("si viene Fideo", "if Fideo comes along"), (29, 30): ("cuando la caravana para", "once the caravan stops"), (33, 34): ("con la antorcha encendida", "with the torch lit"),
            (37, 38): ("cuando se van los cartagineses", "once the Carthaginians have gone"), (39, 40): ("cuando Taurus rompe la puerta", "once Taurus breaks the gate"),
            (40, 41): ("si pagas al capitán", "if you pay the captain")},
      "b": {(16, 17): ("dando el talismán a la estatua y moviendo la aldaba; solo", "by giving the statue the talisman and moving the knocker; alone"),
            (35, 36): ("si el tuareg te ha hablado de la Gran Tumba", "if the Tuareg has told you about the Great Tomb"), (45, 46): ("pagando al barquero", "by paying the boatman"),
            (46, 45): ("pagando otra vez", "by paying again"), (50, 51): ("si enseñas el cartucho", "if you show the cartouche"), (51, 52): ("si dejas el escarabajo petrificado", "if you leave the petrified scarab")}}
# las que no estan en la tabla de conexiones: las hacen las ordenes GOTO de los procesos
MAS = {"a": [(31, "esperar", "wait", 42, "te cogen los galos", "the Gauls catch you"), (42, "seguir", "go on", 33, "si Taurus vence a Oburrix con la poción", "if Taurus beats Oburrix with the potion")],
       "b": [(32, "ir a Alejandría", "go to Alexandria", 33, "si ya has estado", "if you have been there already"), (34, "con el traficante", "with the trafficker", 35, "si le pagas y le dices que te acompañe", "if you pay him and ask him to come along"),
             (52, "atacar", "attack", 53, "con la espada, la cría soltada y Claudia libre", "with the sword, the vampire cub loose and Claudia free")]}
QUITA = {"a": {(18, 29)}, "b": set()}
OBJ_EN = {"a": ["a flaming torch", "an unlit torch", "a pouch", "a bunch of keys", "a talisman", "a paving stone", "a belt", "a pile of money", "a Roman's clothes", "a red rose", "a tinderbox", "some powder", "a ring", "a cage",
                "a cheese", "a magic potion", "a mouse"],
          "b": ["a flaming torch", "an unlit torch", "a pouch", "", "a talisman", "a paving stone", "an ankh", "a pile of money", "a cartouche", "Fideo", "a tinderbox", "a shovel", "a scarab", "a little bottle of paralysing water",
                "a vampire cub", "a pretty ring", "a silver sword"]}
# lo que no esta desde el principio: sitio, objeto y como sale
ESCONDIDO = {"a": {3: [(5, "en la pared", "in the wall"), (6, "lo lleva el cadáver", "the corpse wears it")], 4: [(8, "las lleva el carcelero", "the jailer wears them")], 5: [(12, "lo lleva un guarda", "a guard wears it")],
                   30: [(15, "te la da el anciano", "the old man gives it to you")], 18: [(7, "se lo da Cuáles a Fideo", "Cuáles gives it to Fideo")], 38: [(7, "te lo da Escipión", "Scipio gives it to you")]},
             "b": {11: [(10, "se compra", "you buy it"), (7, "lo lleva Fideo", "Fideo has it")], 39: [(8, "bajo la momia", "under the mummy")], 40: [(11, "bajo la momia", "under the mummy")],
                   41: [(12, "bajo la momia", "under the mummy")], 42: [(6, "cavando", "by digging"), (15, "cavando más, si no lo traes", "by digging more, if you did not bring it")], 43: [(13, "te la da el tuareg", "the Tuareg gives it to you")]}}
NOTA = {"a": {26: ("Aquí acaban todas las muertes.", "Every death ends up here.")}, "b": {}}


def baja(t):
    return t[0].lower() + t[1:].rstrip(".")


def sitios(cara):
    d = A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100)]), {})
    tab, con, ob, r = d.tabla("t_localidades", d.n_loc), d.conexiones(), d.objetos(), []
    m = d.tabla("t_mensajes", d.n_men)
    for n, (x, y, es, en, tr) in (A_ if cara == "a" else B_).items():
        t = " ".join(tab[n].split())
        if cara == "b" and n in (52, 53):
            t = " ".join(m[178 if n == 52 else 158].split())
        s = {"n": n, "nombre_es": es, "nombre_en": en, "texto_es": t, "texto_en": tr, "x": x, "y": y, "salidas": []}
        for v, a, _c in con[n]:
            if (n, a) in QUITA[cara]:
                continue
            si = SI[cara].get((n, a), ("", ""))
            s["salidas"].append({"por_es": POR[v][0], "por_en": POR[v][1], "a": a, "si_es": si[0], "si_en": si[1]})
        for de, pes, pen, a, ses, sen in MAS[cara]:
            if de == n:
                s["salidas"].append({"por_es": pes, "por_en": pen, "a": a, "si_es": ses, "si_en": sen})
        o = [(baja(q["nombre"]), OBJ_EN[cara][q["n"]]) for q in ob if q["donde"] == n]
        for k, e1, e2 in ESCONDIDO[cara].get(n, []):
            o.append(("%s (%s)" % (baja(ob[k]["nombre"]), e1), "%s (%s)" % (OBJ_EN[cara][k], e2)))
        s["objetos_es"], s["objetos_en"] = [q[0] for q in o], [q[1] for q in o]
        s["nota_es"], s["nota_en"] = NOTA[cara].get(n, ("", ""))
        r.append(s)
    return sorted(r, key=lambda s: s["n"])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(json.dumps(sitios(sys.argv[1]), indent=1, ensure_ascii=False))

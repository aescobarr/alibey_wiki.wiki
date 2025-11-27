| ![](images/382px-Ali-bey.jpg) | 
|:--:| 
| *Gravat de Domènec Badia, conegut com Ali bei el Abassí (Domingo Badía y Leblich) [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Ali-bey.jpg?uselang=ca)* |

1. <a href="#what">Què és Ali-Bey?</a>
1. <a href="#why">Per què Ali-Bey?</a>
1. <a href="#tecnologia">Tecnologia</a>
1. <a href="#estructura">Interfície i estructura de l'aplicació</a>

<a name="what" />

## Què és Ali-Bey?

Ali-Bey és el nom que rep l'aplicatiu desenvolupat des del [CREAF](https://www.creaf.cat) per al [Museu de Ciències Naturals de Barcelona](https://museuciencies.cat/). Aquest aplicatiu és un [nomenclàtor](https://ca.wikipedia.org/wiki/Nomencl%C3%A0tor): un catàleg de topònims que inclou dades sobre la ubicació, geometria associada i revisions d'ubicacions geogràfiques.

La cartografia està present en gairebé tots els àmbits d’activitat del [Museu de Ciències Naturals de Barcelona](https://museuciencies.cat/): col·leccions, recerca, publicacions, exposicions, etc. Ali-Bey es va crear per donar suport a les necessitats d’indexar i reconèixer recursos cartogràfics útils inicialment pels projectes del Museu de Ciències Naturals de Barcelona. Avui dia ja és una eina compartida per altres institucions.

Un projecte especialment actiu en museus d'història natural és la georeferenciació retrospectiva de les mostres de col·leccions. La immensa majoria de mostres són anteriors a la generalització del posicionament per satèl·lit i tenen assignada una referència del lloc de recol·lecció basada en les dades textuals de les etiquetes. Convertir topònims i descripcions de posicionament respecte topònims en un punt de coordenades sobre un mapa és l’acció de qualitat que definim com a georeferenciació.

Desar la traça d’aquestes estimacions de georeferenciació permet:
* la **reutilització** posterior de les dades per augmentar l’eficiència de la georeferenciació.
* **garanteix la coherència** entre si de les dades de localització de les mostres de col·leccions.
* eventualment **permet revisar** la qualitat de la pròpia georeferenciació.

La georeferenciació de col·leccions és un projecte al que Ali-Bey dona resposta.

<a name="why" />

## Per què Ali-Bey?

Ali-Bey és l'àlies àrab de [Domènec Badia i Leblich](https://ca.wikipedia.org/wiki/Dom%C3%A8nec_Badia_i_Leblich). L'aplicatiu rep aquest nom en honor d'aquest aventurer d'origen català, veritable home del renaixement i, entre moltes altres coses, cartògraf.

<a name="tecnologia" />

### Tecnologia

Ali-Bey és una aplicació web desenvolupada amb [Django](https://www.djangoproject.com/). Fa servir [PostgreSQL](https://www.postgresql.org/) com a base de dades per magatzemar tota la informació i fa servir com a servei de suport una instància de [GeoServer](https://geoserver.org/), que es fa servir per mostrar la cartografia dels topònims en forma de serveis [WMS](https://ca.wikipedia.org/wiki/Web_Map_Service) (Web Map Service).

L'aplicatiu disposa d'una API desenvolupada en [Node.js](https://nodejs.org/en) amb el framework [Express.js](https://expressjs.com/) que exposa dades de l'aplicatiu en format [JSON](https://ca.wikipedia.org/wiki/JSON) que es poden usar en aplicacions externes.

Els components de mapes de l'aplicatiu estan desenvolupats amb [Leaflet.js](https://leafletjs.com/). 

El codi d'Ali-Bey té una llicència [GNU General Public License v3.0](https://www.gnu.org/licenses/gpl-3.0.html), i es pot consultar al seu corresponent [repositori de GitHub](https://github.com/aescobarr/alibey_docker), juntament amb les instruccions per executar el programari.

<a name="estructura" />

### Interfície i estructura de l'aplicació

Algunes parts de l'aplicatiu són públiques, d'altres són privades i només s'hi pot accedir previ registre amb nom d'usuari i clau de pas. A la llista de més avall es mostra el símbol ✅ a les seccions públiques, i ❌ per les privades. Si s'intenta accedir a qualsevol pàgina privada sense estar identificat, l'aplicació mostrarà la finestra d'autenticació abans de permetre anar a la pàgina.

| ![](images/ca/navbar.png) | 
|:--:| 
| *Barra de navegació d'Ali-Bey* |

La interfície de l'aplicatiu són una sèrie de pàgines Web interconnectades. El menú de navegació es troba a la part superior de totes les pàgines, i té la estructura següent:

1. ✅ <b>Inici:</b> pàgina d'inici de l'eina. És l'element de menú més a l'esquerra, amb el nom de l'aplicatiu i número de versió actual. Mostra un mapa en el qual es poden visualitzar representacions en forma de capa cartogràfica de Topònims i Recursos de georeferenciació.
1. ❌ <b>Topònims:</b> gestió de les dades de georeferenciació retrospectiva de topònims.
1. ❌ <b>Recursos cartogràfics:</b> llistat de recursos útils per a activitats cartogràfiques del museu en l’àmbit de col·leccions, recerca, comunicació, etc.
1. ❌ <b>Tesaures:</b> gestió dels vocabularis controlats presents a l’aplicació.
1. <b>Utilitats:</b> conjunt d'enllaços externs a eines relacionades amb georeferenciació, a més d'algunes utilitats integrades:
    1. ✅ <b>Cerca topònim:</b> utilitat de cerca de topònims per nom.
    1. ❌ <b>Calcula centroides:</b> calculador de centroides de georeferenciació.
    1. ❌ <b>Importació de topònims:</b> importador de topònims a partir de fitxers *.csv.
    1. ❌ <b>Importació de topònims en format Darwin Core:</b> importador de topònims a partir de fitxers *.csv que segueixen el format [Darwin Core](https://dwc.tdwg.org/).
    1. ❌ <b>Gràfiques:</b> una col·lecció de visualitzacions en forma de gràfiques de les dades d'Ali-Bey.
1. ❌ <b>Ajut:</b> Document en format pdf de la darrera versió de l'ajuda.
1. ✅ <b>Sobre:</b> Informació sobre l'aplicació (versió actual, llista de funcionalitats noves a la darrera versió, etc)
1. ✅ <b>Iniciar sessió:</b> Obre la finestra de autenticació d'usuari
1. ✅ <b>Idioma:</b> Selector d'idioma

### Mapes de l'aplicació

En diverses seccions d'Ali-Bey trobem representacions cartogràfiques:
- Llistats de recursos i de topònims.
- Fitxes de recursos i de topònims
- Llistat de capes de georeferenciació.

En tos aquests casos la presentació dels mapes segueix un format molt semblant.

| ![](images/map.png) | 
|:--:| 
| *Control de mapes típic d'Ali-Bey* |

S’indica en tot moment la posició del cursor en coordenades sobre una finestreta a la part inferior dreta (Lng/Lat). 

Els controls del mapa de manera breu, són:
- El zoom (+,-), en combinació amb el cursor que arrossega el mapa, permeten situar aquest en l’àmbit desitjat. La rodeta del ratolí actua igual com a zoom.
- Per defecte, el cursor actua com una maneta o pan i permet agafar i arrossegar l'enquadrament de la imatge sempre i quan es mantingui premut el botó esquerre del ratolí.

Per editar geometries al mapa:
- L’edició de simetries queda disponible amb els tres botons que permeten delimitar respectivament línies, polígons o punts, al menú de l’esquerra, sota el zoom.
    | ![](images/map_edit.png) | 
    |:--:| 
    | *Controls de digitalització de geometria* |
    Es clica el botó corresponent per començar a crear la geometria, i s'afegeixen vèrtexs sobre el mapa.

- A continuació hi ha l’opció de desar, modificar els punts o d’eliminar-los: per aquest fi es disposen dos botons més, l’un per editar, l’altre per esborrar. A més es creen petits menús virtuals que permeten actuar sobre el propi procés d’edició.
    | ![](images/map_delete_edit.png) | 
    |:--:| 
    | *Controls d'edició de geometria* |


Altres funcions del mapa associades al cursor:
- En clicar un cop sobre una geometria (un polígon habitualment) s’invoca una pantalla amb la informació bàsica del topònim o del recurs cartogràfic seleccionat després de prémer aquest botó.
- Dos clics del botó esquerre activen el zoom sobre el punt on està el cursor.

Per últim hi ha un control de capes:
- El panell que desplega la gestió de capes està a la part superior dreta. S’obre quan hi passa el cursor per sobre. S’hi pot configurar quines capes són visibles o no al mapa.
    | ![](images/map_layer_control.png) | 
    |:--:| 
    | *Control de capes del mapa* |
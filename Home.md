| ![](images/382px-Ali-bey.jpg) | 
|:--:| 
| *Gravat de Domenec Badia, conegut com Ali bei el Abassí (Domingo Badía y Leblich) [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Ali-bey.jpg?uselang=ca)* |

1. <a href="#what">Què és Ali-Bey?</a>
1. <a href="#general">Per què Ali-Bey?</a>
1. <a href="#general">Conceptes generals</a>
    1. <a href="#tecnologia">Tecnologia</a>
    1. <a href="#estructura">Interfície i estructura de l'aplicació</a>

<a name="what" />

## Què és Ali-Bey?

Ali-Bey és el nom que rep l'aplicatiu desenvolupat des del [CREAF](https://www.creaf.cat) per al [Museu de Ciències Naturals de Barcelona](https://museuciencies.cat/). Aquest aplicatiu és un [nomenclàtor](https://ca.wikipedia.org/wiki/Nomencl%C3%A0tor): un catàleg de topònims que inclou dades sobre la ubicació, geometria associada i revisions d'ubicacions geogràfiques.

La cartografia està present en gairebé tots els àmbits d’activitat del [Museu de Ciències Naturals de Barcelona](https://museuciencies.cat/): col·leccions, recerca, publicacions, exposicions, etc. Ali-Bey es va crear per donar suport a les necessitats d’indexar i reconèixer recursos cartogràfics útils inicialment pels projectes del Museu de Ciències Naturals de Barcelona. Avui dia ja és una eina compartida per altres institucions.

Un projecte especialment actiu en museus d'història natural és la georeferenciació retrospectiva de les mostres de col·leccions. La immensa majoria de mostres són anteriors a la generalització del posicionament per satèl·lit i tenen assignada una referència del lloc de recol·lecció basada en les dades textuals de les etiquetes. Convertir topònims i descripcions de posicionament respecte topònims en un punt de coordenades sobre un mapa és l’acció de qualitat que definim com a georeferenciació.

Desar la traça d’aquestes estimacions de georeferenciació permet:
* la reutilització posterior de les dades per augmentar l’eficiència de la georeferenciació.
* garanteix la coherència entre si de les dades de localització de les mostres de col·leccions.
* eventualment permet revisar la qualitat de la pròpia georeferenciació.

La georeferenciació de col·leccions és un projecte capital a Ali-Bey.

<a name="why" />

## Per què Ali-Bey?

Ali-Bey és l'àlies àrab de [Domènec Badia i Leblich](https://ca.wikipedia.org/wiki/Dom%C3%A8nec_Badia_i_Leblich). L'aplicatiu rep aquest nom en honor d'aquest aventurer d'origen català, veritable home del renaixement i, entre moltes altres coses, cartògraf.

<a name="general" />

## Conceptes generals

<a name="tecnologia" />

### Tecnologia

Ali-Bey és una aplicació web desenvolupada amb [Django](https://www.djangoproject.com/). Fa servir com a base de dades per magatzemar tota la informació [PostgreSQL](https://www.postgresql.org/) i fa servir com a servei de suport una instància de [GeoServer](https://geoserver.org/) que es fa servir per mostrar la cartografia dels topònims en forma de serveis [WMS](https://ca.wikipedia.org/wiki/Web_Map_Service) (Web Map Service).

L'aplicatiu disposa d'una API desenvolupada en [Node.js](https://nodejs.org/en) amb el framework [Express.js](https://expressjs.com/) que exposa dades de l'aplicatiu en format [JSON](https://ca.wikipedia.org/wiki/JSON) que es poden usar en aplicacions externes.

Els components de mapes de l'aplicatiu estan desenvolupats amb [Leaflet.js](https://leafletjs.com/). 

El codi d'Ali-Bey té una llicència [GNU General Public License v3.0](https://www.gnu.org/licenses/gpl-3.0.html), i es pot consultar al seu corresponent repositori de GitHub, juntament amb les instruccions per executar el programari.

<a name="estructura" />

### Interfície i estructura de l'aplicació

Algunes parts de l'aplicatiu són públiques, d'altres són privades i només s'hi pot accedir previ registre amb nom d'usuari i clau de pas. A la llista de més avall es mostren en <span style="color:green">verd</span> les seccions públiques, en <span style="color:red">vermell</span> les privades.

La interfície de l'aplicatiu són una sèrie de pàgines Web interconnectades. El menú de navegació es troba a la part superior de totes les pàgines, i té la estructura següent:
1. <span style="color:green"><b>Inici:</b></span> pàgina d'inici de l'eina. Mostra un mapa en el qual es poden visualitzar representacions en forma de capa cartogràfica de Topònims i Recursos de georeferenciació.
1. <span style="color:red"><b>Topònims:</b></span> gestió de les dades de georeferenciació retrospectiva de topònims.
1. <span style="color:red"><b>Recursos cartogràfics:</b></span> llistat de recursos útils per a activitats cartogràfiques del museu en l’àmbit de col·leccions, recerca, comunicació, etc.
1. <span style="color:red"><b>Tesaures:</b></span> gestió dels vocabularis controlats presents a l’aplicació.
1. <b>Utilitats:</b> conjunt d'enllaços externs a eines relacionades amb georeferenciació, a més d'algunes utilitats integrades:
    1. <span style="color:green"><b>Cerca topònim:</b></span> utilitat de cerca de topònims per nom.
    1. <span style="color:red"><b>Calcula centroides:</b></span> calculador de centroides de georeferenciació.
    1. <span style="color:red"><b>Importació de topònims:</b></span> importador de topònims a partir de fitxers *.csv.
    1. <span style="color:red"><b>Importació de topònims en format Darwin Core:</b></span> importador de topònims a partir de fitxers *.csv que segueixen el format [Darwin Core](https://dwc.tdwg.org/).
    1. <span style="color:red"><b>Gràfiques:</b></span> un llistat de visualitzacions de les dades d'Ali-Bey.
1. <span style="color:red"><b>Ajut:</b></span> Document en format pdf de la darrera versió de l'ajuda.
1. <span style="color:green"><b>Sobre:</b></span> Informació sobre l'aplicació (versió actual, llista de funcionalitats noves a la darrera versió, etc)
1. <span style="color:green"><b>Iniciar sessió:</b></span> Obre la finestra de autenticació d'usuari
1. <span style="color:green"><b>Idioma:</b></span> Selector d'idioma



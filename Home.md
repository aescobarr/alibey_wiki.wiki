
1. <a href="#what">Què és AliBey?</a>
1. <a href="#general">Conceptes generals</a>
    1. <a href="#tecnologia">Tecnologia</a>
    1. <a href="#estructura">Interfície i estructura de l'aplicació</a>
1. <a href="#recursos">Recursos de georeferenciació</a>
1. <a href="#toponims">Topònims</a>
1. <a href="#utilitats">Utilitats</a>
1. <a href="#tesaures">Tesaures</a>
1. <a href="#grafiques">Gràfiques</a>
1. <a href="#capes">Capes de georeferenciació</a>
1. <a href="#ajut">Ajuda</a>
1. <a href="#perfil">Gestió del perfil de l'usuari</a>
1. <a href="#usuaris">Gestió d'usuaris</a>

<a name="what" />

## Què és AliBey?

AliBey és el nom que rep l'aplicatiu desenvolupat des del [CREAF](https://www.creaf.cat) per al [Museu de Ciències Naturals de Barcelona](https://museuciencies.cat/). Aquest aplicatiu és un [nomenclàtor](https://ca.wikipedia.org/wiki/Nomencl%C3%A0tor): un catàleg de topònims que inclou dades sobre la ubicació, geometria associada i revisions de ubicacions geogràfiques.

<a name="general" />

## Conceptes generals

<a name="tecnologia" />

### Tecnologia

AliBey és una aplicació web desenvolupada amb [Django](https://www.djangoproject.com/). Fa servir com a base de dades per magatzemar tota la informació [PostgreSQL](https://www.postgresql.org/) i fa servir com a servei de suport una instància de [GeoServer](https://geoserver.org/) que es fa servir per mostrar la cartografia dels topònims en forma de serveis WMS (Web Map Service).

Els components de mapes de l'aplicatiu estan desenvolupats amb [Leaflet.js](https://leafletjs.com/). 

El codi d'AliBey és de llicència oberta, i es pot consultar al seu corresponent repositori de GitHub, juntament amb les indicacions per executar el programari.

<a name="estructura" />

### Interfície i estructura de l'aplicació

La interfície de l'aplicatiu són una sèrie de pàgines Web interconnectades. El menú de navegació es troba a la part superior de totes les pàgines, i té la estructura següent:

1. Inici: pàgina d'inici de l'eina. Mostra un mapa en el qual es poden visualitzar representacions en forma de capa cartogràfica de Topònims i Recursos de georeferenciació.
1. Topònims: gestió de les dades de georeferenciació retrospectiva de topònims.
1. Recursos cartogràfics: llistat de recursos útils per a activitats cartogràfiques del museu en l’àmbit de col·leccions, recerca, comunicació, etc.
1. Tesaures: gestió dels vocabularis controlats presents a l’aplicació.



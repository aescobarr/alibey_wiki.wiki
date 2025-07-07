
1. <a href="#what">Què és AliBey?</a>
1. <a href="#general">Conceptes generals</a>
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

### Tecnologia

AliBey és una aplicació [Django](https://www.djangoproject.com/). Fa servir com a base de dades per magatzemar tota la informació [PostgreSQL](https://www.postgresql.org/) i fa servir com a servei de suport una instància de [GeoServer](https://geoserver.org/) que es fa servir per mostrar la cartografia dels topònims en forma de serveis WMS (Web Map Service).
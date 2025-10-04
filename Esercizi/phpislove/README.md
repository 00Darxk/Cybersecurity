# PHP iS LOVE

Una nozione importante è la versione di PHP usata. Dagli stessi header si possono ottenere informazioni riguardo il webserver ed il sistema operativo utilizzato dal server. 

Questo web server utilizza la versione 7.1.8, si crea un'istanza locale per controllare il funzionamento, tramite docker:
```sh
docker run -p 8080:80 --rm --name php-is-love -v .:/var/www/html/ php:7.1.8-apache
```
Si accede da http://localhost:8080. 

È necessaria questa versione, poiché la vulnerabilità da utilizzare è la funzione ```create_function``` deprecata e rimossa in versioni successive. Questa è un wrapper di ```eval```, e quindi permette di effettuare code injection. 

Le keywords non utilizzabili si possono estrarre su un [file](./dump.log). 



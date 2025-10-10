# PHP iS LOVE

Ottenere la flag contenuta nella variabile ```$flag``` da http://phpislove.challs.cyberchallenge.it/. 

Una nozione importante è la versione di PHP usata. Dagli stessi header si possono ottenere informazioni riguardo il webserver ed il sistema operativo utilizzato dal server. 

Questo web server utilizza la versione 7.1.8, si crea un'istanza locale per controllare il funzionamento, tramite docker:
```sh
docker run -p 8080:80 --rm --name php-is-love -v .:/var/www/html/ php:7.1.8-apache
```
Si accede da http://localhost:8080. 
Le keywords non utilizzabili si possono estrarre su un [file](./dump.log). 


È necessaria questa versione, poiché la vulnerabilità da utilizzare è la funzione ```create_function``` deprecata e rimossa in versioni successive. Questa è un wrapper di ```eval```, e quindi permette di effettuare code injection. 
Ci sono delle implementazioni della funzione per controllare in che modo interagisce con ```eval``` sulla [documentazione](https://www.php.net/manual/en/function.create-function.php) o su un'[implementazione per PHP 8](https://github.com/lombax85/create_function). 
La porzione di codice dentro ```create_function``` importante per questo esercizio è la seguente:
```php
$declaration = sprintf('function &%s(%s) {%s}',$functionName,$args,$body);
eval($declaration);
```

Inserendo una parentesi graffa ```};```, allora viene chiusa la definizione della funzione. Tutto ciò che viene scritto dopo questa parentesi graffa viene eseguito dalla chiamata ad ```eval```. Questo va seguito da un commento ```//``` o ```#``` per eliminare la parentesi graffa finale inserita nella ```sprintf```. Inserendo ```}; print "hello world";//```, quando viene creata la funzione, viene eseguito questa porzione di codice e stampata a schermo la stringa ```hello world```:
```php
eval('function &...(...) {};print "hello world";//}');
```
Ulteriori funzioni per stampare messaggi sono ```die```, questa accetta un parametro che stampa a schermo prima di terminare l'esecuzione del programma. 

Altre varianti consistono nell'utilizzare funzioni per la riflessione per invocare la funzione ```echo```, dato il nome ottenuto accedendo alla blacklist. 

Ora si può ragionare su come accedere alla variabile contenente la flag da stampare. La blacklist non è contenuta nella blacklist stessa, e quindi è possibile utilizzare i valori scritti in questi array. 
Si può indicizzare un'array usando parentesi graffe e non quadre. 
Per cui inserendo il seguente ```};print $strings{4};//```, è possibile indicizzare e stampare un qualsiasi elemento degli array definiti:
```php
eval('function &...(...) {};print $strings{4};//}');
```
Ora bisogna determinare come poter stampare il contenuto di una variabile, dato il suo nome, una sorta di riflessione. PHP accetta i doppi dollari per accedere alle variabili. 
Si possono avere nomi di variabili, essi stessi variabili, [docs](https://www.php.net/manual/en/language.variables.variable.php), per cui è possibile utilizzare la string ```flag``` così estratta come nome della variabile ```$flag```, per accedere al suo contenuto: ```${$strings{4}}```. 

Per cui la soluzione è:
```php
};print${$strings{4}};//
```

Utilizzando la funzione ```die``` si ha:
```php
};die(${$strings{4}});//
```
Questa termina l'esecuzione del programma prima che stampi il resto del contenuto. 

Inoltre è possibile ottenere la parola ```flag``` senza dover accedere alla blacklist, quindi anche nel caso fosse stata bloccata. Si considera la rappresentazione binaria della stringa, e si considera come ottenerla effettuando operazioni bit a bit. Utilizzando le stringhe ```flaa``` e ```flaF``` in or, si ottiene la parola ```flag```. Si possono utilizzare diverse combinazioni di stringhe e operazioni binari per ottenere la stringa
La soluzione utilizzando questo modo è quindi:
```php
};die(${flaa | flaF});//
```
Alternativamente per creare questa stringa si può utilizzare una variabile inesistente, di base vuota, per separare i caratteri della stringa, in modo che quando viene interpretata vengano uniti nella stringa ```flag```:
```php
};die(${"fla{$o}g"});//
```




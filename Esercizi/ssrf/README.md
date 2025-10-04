# Server-Side Request Forgery

## SSRF 1

Effettuare una SSRF al seguente sito http://ssrf1.challs.cyberchallenge.it, ed accedere a ```/get_flag.php``` per accedere alla flag. 

Considerando il [codice sorgente](./index.php), questo accede ad un file dato un URL. Per accedere ad un file locale si utilizza la keyword ```localhost```. La soluzione è quindi data da:
```
http://localhost/get_flag.php
```
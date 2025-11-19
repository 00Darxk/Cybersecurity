# NF(Lag)T

Ottenere la flag contenuta nel sito http://nflagt.challs.cyberchallenge.it/. 
Analogamente a [*shops*](../shops/README.md) si potrebbe attaccare aumentando il valore del portafoglio o diminuendo il valore della flag. 

A differenza di [*shops*](../shops/README.md) il costo della flag non viene salvato sul sorgente del sito, quindi non è possibile modificarlo ispezionando la pagina. 

Il server usa PHP 7.4.33 e Apache 2.4.5. 

Per aggiungere una bandiera al carrello viene eseguita una richiesta POST, con i parametri ```qnt``` e ```item```, che ne identificano la quantità e l'oggetto da aggiungere. Se si prova a modificare il valore di item inserendo la flag, essendo salvato sul server il prezzo, viene rifiutato. 
Analogamente nel carrello il pulsante *buy* avvia una richiesta POST con il parametro ```name``` che contiene l'elemento selezionato nel formato ```item[<nome>]```, ed il parametro ```value``` che ne indica la quantità. 
Anche se si compra più di una bandiera, l'immagine risultante è una sola. 
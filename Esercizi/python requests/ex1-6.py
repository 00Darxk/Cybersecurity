import requests, json

# GET request 
r = requests.get('http://web-01.challs.olicyber.it')
print("Do a GET request:" + r.text )


# GET request w/ params
payload = {'id' : 'flag'}
r = requests.get('http://web-02.challs.olicyber.it/server-records', params=payload)
print("Do a GET request wit parameters:" + r.text )

# custom header
headers = {'X-Password' : 'admin'}
r = requests.get('http://web-03.challs.olicyber.it/flag', headers=headers)
print("Do a GET wiht custom header:"+r.text)

# header accept
headers = {'Accept' : 'application/xml'}
r = requests.get('http://web-04.challs.olicyber.it/users', headers=headers)
print("Do a GET wiht header accept:"+r.text)

# POST request
headers = {'Accept' : 'application/x-www-form-urlencoded type'}
r = requests.post('http://web-08.challs.olicyber.it/login', data={'username':'admin','password':'admin'}, headers=headers)
print("Do a POST request:"+r.text)

# POST request JSON format
headers={'Content-type': 'application/json'}
payload={'username':'admin','password':'admin'}
r = requests.post('http://web-09.challs.olicyber.it/login', data=json.dumps(payload),headers=headers)
print("Do a POST request with JSON format:"+r.text)



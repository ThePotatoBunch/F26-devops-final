How to build and run the docker container
    Just run these two commands:
        docker build -t url-shortener .
        docker run -d --name url-shortener -p SOMEPORT:SOMEPORT url-shortener

How to edit the inventory
    First, open the inventory.ini file in a text editor, and change the ip address and ansible_user variable to the appropriate value

How to run the playbook
    ansible-playbook -i inventory.ini deploy.yml

How to verify the playbook works with curl:
    Simply run these few commands: [curl -i http://localhost:3000/] "Expected result: - An HTTP `200 OK` response. - HTML containing the application's frontend." 
    [curl -i -X POST http://localhost:3000/api/shorten -H 'Content-Type: application/json' -d '{"url":"https://example.com"}'] "Example Response: "originalUrl": "https://example.com/", "shortUrl": "http://localhost:3000/a3f291", "existing": false" 
    [curl -i -X POST http://localhost:3000/api/shorten -H 'Content-Type: application/json' -d '{"url":"https://example.com"}'] "Expected result: - HTTP `200 OK`. - The same shortened URL returned by the previous request. - The `existing` property is `true`." 
    [curl -i http://localhost:3000/a3f291] "Expected Headers: HTTP/1.1 302 Found Location: https://example.com/" 
    [curl -i -X POST http://localhost:3000/api/shorten -H 'Content-Type: application/json' -d '{"url":"not-a-url"}'] "Expected result: HTTP `400 Bad Request` and a JSON error message."


Github Project link:
    https://github.com/ThePotatoBunch/F26-devops-final.git

Ansibal Collections used:
    https://galaxy.ansible.com/ui/standalone/roles/geerlingguy/docker/documentation/


Notes for the professor:
    So, I couldn't get the ansible file working right, ssh errors for a while then permission errors, which means I was unable to complete a major portion of the project. What's submitted is what I got done in that time, and I figured I'd explain that here.

    That's all, have a good winter break.
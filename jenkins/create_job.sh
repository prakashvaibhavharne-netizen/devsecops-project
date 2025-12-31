#!/bin/sh
CRUMB=$(curl -s -u "admin:admin_password_123" 'http://localhost:8080/crumbIssuer/api/xml?xpath=concat(//crumbRequestField,":",//crumb)')
curl -s -X POST -u "admin:admin_password_123" -H "$CRUMB" --data-urlencode "script=$(cat /var/jenkins_home/create_job.groovy)" http://localhost:8080/scriptText

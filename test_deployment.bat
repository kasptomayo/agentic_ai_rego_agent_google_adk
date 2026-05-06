curl -X GET https://regoagent-964834321101.us-west1.run.app/list-apps --ssl-no-revoke

curl -X POST -H "Content-Type: application/json" https://regoagent-964834321101.us-west1.run.app/apps/regoagent/users/user123/sessions -d "{}" --ssl-no-revoke

curl --ssl-no-revoke -X POST -H "Content-Type: application/json" https://regoagent-964834321101.us-west1.run.app/run_sse -d "{\"app_name\": \"regoagent\", \"user_id\": \"user123\", \"session_id\": \"99940f59-e4b0-452d-a8db-5ea0d7ac1d20\", \"new_message\": {\"role\": \"user\", \"parts\": [{\"text\": \"Tell about Paris\"}]}, \"streaming\": false }" 



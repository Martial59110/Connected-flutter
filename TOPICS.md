Topics

sensorhub/salon/temperature
sensorhub/salon/humidity
sensorhub/garage/temperature
sensorhub/garage/humidity
sensorhub/cave/temperature
sensorhub/cave/humidity

Abonnements

mosquitto_sub -h 10.43.128.75 -t "sensorhub/+/temperature" -v
mosquitto_sub -h 10.43.128.75 -t "sensorhub/salon/#" -v

Commandes de mesure

mosquitto_pub -h 10.43.128.75 -t "sensorhub/salon/temperature" -m '{"temperature": 21.5}'
mosquitto_pub -h 10.43.128.75 -t "sensorhub/salon/humidity" -m '{"humidity": 45}'
mosquitto_pub -h 10.43.128.75 -t "sensorhub/garage/temperature" -m '{"temperature": 29.6}'
mosquitto_pub -h 10.43.128.75 -t "sensorhub/garage/humidity" -m '{"humidity": 61}'
mosquitto_pub -h 10.43.128.75 -t "sensorhub/cave/temperature" -m '{"temperature": 14.2}'
mosquitto_pub -h 10.43.128.75 -t "sensorhub/cave/humidity" -m '{"humidity": 67}'

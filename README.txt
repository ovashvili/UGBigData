Big Data Exam Docker Project

Folder location for students:
D:\UG\BigDataExam

Files:
- docker-compose.yml
- init-source.sql
- config/payments/pg-source-payments-template.json
- config/payments/payments-schema-template.json
- config/payments/payments-realtime-template.json
- config/customers/pg-source-customers-template.json
- config/customers/customers-schema-template.json
- config/customers/customers-realtime-template.json

Important:
The JSON files are sample/template files.
Students should fill or correct required values such as:
- publication.name
- slot.name
- table.include.list
- Kafka topic name
- schema/table names when needed

Start:
docker compose up -d

Kafka Connect:
http://localhost:8083

Apache Pinot UI:
http://localhost:9000

# airbyte_mysql
_URL: https://docs.airbyte.com/integrations/sources/mysql_
_Scraped: 2026-07-28T13:55:25_
_Status: exists_
_Title: MySQL Connector | Airbyte Documentation_

## Headings
- # MySQL
- ## Quick Start​
- ## MySQL Replication Modes​
- ## Connecting with SSL or SSH Tunneling​
- ## Limitations & Troubleshooting​
- ## Data Type Mapping​
- ## IP allow list​
- ## Reference​
- ## Changelog​
- ### Change Data Capture (CDC)​
- ### Standard​
- ### SSL Modes​
- ### Connection via SSH Tunnel​
- ### Config fields reference

## Content (first 3000 chars)
```
MySQL Connector | Airbyte Documentation Opens in a new window Opens an external website Opens an external website in a new window This website utilizes technologies such as cookies to enable essential site functionality, as well as for analytics, personalization, and targeted advertising. By clicking ‘Accept,’ you understand your information may be disclosed to our third-party partners. Privacy Policy Accept Deny Non-Essential Skip to main content Try Airbyte Agents ! No credit card needed. Docs Agents Data Replication Platform Connectors Developers Release notes Community Status Ask AI Search Ctrl K Connectors Sources Airbyte Airtable Amazon Ads Amazon Seller Partner Amplitude Azure Blob Storage Bing Ads Chargebee Facebook Marketing File (CSV, JSON, Excel, Feather, Parquet) Freshdesk GitHub GitLab Google Ads Google Analytics 4 (GA4) Google Cloud Storage (GCS) Google Drive Google Search Console Google Sheets Harvest HubSpot Instagram Intercom Jira Klaviyo LinkedIn Ads Mailchimp Monday Mongo DB MS SQL Server (MSSQL) MySQL Troubleshooting Notion Paypal Pinterest Postgres S3 Salesforce Sendgrid Sentry Shopify Slack Snapchat Marketing Snowflake Source ServiceNow Stripe TikTok Marketing Twilio Typeform WooCommerce Zendesk Chat Zendesk Support Zendesk Talk Marketplace Enterprise Destinations Airbyte Marketplace Enterprise Connector support levels Custom or New Connector Windows - Browsing Local File Output Faster sync speed Connectors Sources Airbyte MySQL On this page MySQL Copy Page Availability Core Standard Plus Pro Enterprise Flex Self-Managed Enterprise PyAirbyte Support Level Airbyte Connector Version 3.53.1 (last updated 15 days ago) Sync Success Rate High Usage Rate High Data workers used 0.5 per sync ( Learn more ) Definition ID 435bb9a5-7887-4809-aa58-28c27df0d7ad Airbyte's certified MySQL connector offers the following features: Multiple methods of keeping your data fresh, including Change Data Capture (CDC) using the binlog . All available sync modes , providing flexibility in how data is delivered to your destination. Reliable replication at any table size with checkpointing and chunking of database reads. The contents below include a 'Quick Start' guide, advanced setup steps, and reference information (data type mapping and changelogs). Please note the minimum required platform version is v0.58.0 to run source-mysql 3.4.0. Quick Start ​ Here is an outline of the minimum required steps to configure a MySQL connector: Create a dedicated read-only MySQL user with permissions for replicating data Enable binary logging on your MySQL server Create a new MySQL source in the Airbyte UI using CDC logical replication (Airbyte Cloud Only) Allow inbound traffic from Airbyte IPs Once this is complete, you will be able to select MySQL as a source for replicating data. Step 1: Create a dedicated read-only MySQL user ​ These steps create a dedicated read-only user for replicating data. Alternatively, you can use an existing MySQL user in your database. 
```
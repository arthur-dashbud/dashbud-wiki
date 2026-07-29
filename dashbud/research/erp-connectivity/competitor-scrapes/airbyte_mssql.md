# airbyte_mssql
_URL: https://docs.airbyte.com/integrations/sources/mssql_
_Scraped: 2026-07-28T13:55:19_
_Status: exists_
_Title: Microsoft SQL Server (MSSQL) Connector | Airbyte Documentation_

## Headings
- # Microsoft SQL Server (MSSQL)
- ## Features​
- ## Getting Started​
- ## Authentication with Microsoft Entra ID​
- ## MSSQL Replication Modes​
- ## Connection to MSSQL via an SSH Tunnel​
- ## Data type mapping​
- ## Upgrading to version 4.3.0 and above​
- ## Upgrading from 0.4.17 and older versions to 0.4.18 and newer versions​
- ## IP allow list​
- ## Reference​
- ## Changelog​
- ### Prerequisites​
- ### Configuration​
- ### Incremental Syncs​

## Content (first 3000 chars)
```
Microsoft SQL Server (MSSQL) Connector | Airbyte Documentation Opens in a new window Opens an external website Opens an external website in a new window This website utilizes technologies such as cookies to enable essential site functionality, as well as for analytics, personalization, and targeted advertising. By clicking ‘Accept,’ you understand your information may be disclosed to our third-party partners. To learn more, view the following link: Privacy Policy Skip to main content Try Airbyte Agents ! No credit card needed. Docs Agents Data Replication Platform Connectors Developers Release notes Community Status Ask AI Search Ctrl K Connectors Sources Airbyte Airtable Amazon Ads Amazon Seller Partner Amplitude Azure Blob Storage Bing Ads Chargebee Facebook Marketing File (CSV, JSON, Excel, Feather, Parquet) Freshdesk GitHub GitLab Google Ads Google Analytics 4 (GA4) Google Cloud Storage (GCS) Google Drive Google Search Console Google Sheets Harvest HubSpot Instagram Intercom Jira Klaviyo LinkedIn Ads Mailchimp Monday Mongo DB MS SQL Server (MSSQL) Troubleshooting MySQL Notion Paypal Pinterest Postgres S3 Salesforce Sendgrid Sentry Shopify Slack Snapchat Marketing Snowflake Source ServiceNow Stripe TikTok Marketing Twilio Typeform WooCommerce Zendesk Chat Zendesk Support Zendesk Talk Marketplace Enterprise Destinations Airbyte Marketplace Enterprise Connector support levels Custom or New Connector Windows - Browsing Local File Output Faster sync speed Connectors Sources Airbyte MS SQL Server (MSSQL) On this page Microsoft SQL Server (MSSQL) Copy Page Availability Core Standard Plus Pro Enterprise Flex Self-Managed Enterprise PyAirbyte Support Level Airbyte Connector Version 5.0.0 (last updated a month ago) Sync Success Rate High Usage Rate High Data workers used 0.5 per sync ( Learn more ) Definition ID b5ea17b1-f170-46dc-bc31-cc744ca984c1 Airbyte's certified MSSQL connector offers the following features: Multiple methods of keeping your data fresh, including Change Data Capture (CDC) using SQL Server's CDC feature . Incremental as well as Full Refresh sync modes , providing
flexibility in how data is delivered to your destination. Reliable replication at any table size with checkpointing and chunking of database reads. ⚠️ Please note the minimum required platform version is v0.58.0 to run source-mssql 4.0.18 and above. Features ​ Feature Supported Notes Full Refresh Sync Yes Incremental Sync - Append Yes Replicate Incremental Deletes Yes CDC (Change Data Capture) Yes SSL Support Yes SSH Tunnel Connection Yes Microsoft Entra ID Auth Yes Service principal Namespaces Yes Enabled by default The MSSQL source does not alter the schema present in your database. Depending on the destination
connected to this source, however, the schema may be altered. See the destination's documentation
for more details. Getting Started ​ Requirements ​ MSSQL Server Azure SQL Database , Azure Synapse Analytics , Azure SQL Managed Instance , SQL Server 2022 , SQL Serv
```
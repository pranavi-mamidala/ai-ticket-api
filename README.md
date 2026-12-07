# AI-Powered Smart Ticket Triage & Sentiment Routing (Salesforce + FastAPI)

An end-to-end enterprise CRM integration connecting **Salesforce Service Cloud** with a **Python FastAPI NLP Microservice** to automatically classify customer support cases by sentiment and dynamically escalate high-priority tickets in real time.

## Architecture
1. **Event Capture:** Bulkified `after insert` Apex Trigger on the Salesforce `Case` object detects incoming support tickets.
2. **Asynchronous REST Callout:** `@future(callout=true)` Apex service serializes case text and sends an authenticated HTTPS `POST` request to the cloud-hosted Python API.
3. **NLP Inference:** FastAPI microservice (deployed on Render) evaluates sentiment polarity and confidence scores.
4. **Automated Triage:** Updates `AI_Sentiment__c`, `AI_Confidence__c`, and dynamically sets `Priority = High` for negative, high-confidence tickets.

## Tech Stack
* **Salesforce:** Apex Triggers, Asynchronous Apex (`@future`), REST HTTP Callouts, Custom Fields, Remote Site Settings
* **AI / Backend:** Python, FastAPI, Uvicorn, VADER Sentiment NLP, Render Cloud
*

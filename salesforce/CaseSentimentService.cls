public class CaseSentimentService {
    
    @future(callout=true)
    public static void analyzeCases(Set<Id> caseIds) {
        List<Case> casesToUpdate = [SELECT Id, Subject, Description, Priority FROM Case WHERE Id IN :caseIds];
        Http http = new Http();
        
        for (Case c : casesToUpdate) {
            try {
                String fullText = (c.Subject != null ? c.Subject : '') + ' ' + (c.Description != null ? c.Description : '');
                
                HttpRequest req = new HttpRequest();
                // KINDA LINE LO NEE EXACT RENDER URL + /analyze PETTU
                req.setEndpoint('https://ai-ticket-api-5lh7.onrender.com/analyze'); 
                req.setMethod('POST');
                req.setHeader('Content-Type', 'application/json');
                req.setTimeout(60000); 
                
                Map<String, String> payload = new Map<String, String>{ 'text' => fullText };
                req.setBody(JSON.serialize(payload));
                
                HttpResponse res = http.send(req);
                
                if (res.getStatusCode() == 200) {
                    Map<String, Object> result = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
                    c.AI_Sentiment__c = (String) result.get('sentiment');
                    c.AI_Confidence__c = (Decimal) result.get('confidence');
                    c.Priority = (String) result.get('priority');
                }
            } catch (Exception e) {
                System.debug('AI API Callout Error: ' + e.getMessage());
            }
        }
        
        if (!casesToUpdate.isEmpty()) {
            update casesToUpdate;
        }
    }
}

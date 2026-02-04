public without sharing class QuoteApprovalController {

    @AuraEnabled(cacheable=true)
    public static List<Quote> getPendingQuotes() {
     System.debug('>>> ENTRO AL METODO getPendingQuotes');
        return [
            SELECT Id, Name, Discount__c, Total_Amount__c, Opportunity.Name
            FROM Quote
            WHERE Approval_Status__c = 'Pending Approval'
            ORDER BY CreatedDate DESC
            LIMIT 200
        ];
    }

    @AuraEnabled
    public static void approveQuote(Id quoteId) {
    if (quoteId == null) {
        throw new AuraHandledException('quoteId is null');
    }

    List<Quote> quotes = [
        SELECT Id, Approval_Status__c
        FROM Quote
        WHERE Id = :quoteId
        LIMIT 1
    ];

    if (quotes.isEmpty()) {
        throw new AuraHandledException(
            'No se encontró el Quote con Id ' + quoteId
        );
    }

    Quote q = quotes[0];
    q.Approval_Status__c = 'Approved';
    update q;
    }
}
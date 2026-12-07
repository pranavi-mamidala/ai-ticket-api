trigger CaseTrigger on Case (after insert) {
    if (Trigger.isAfter && Trigger.isInsert) {
        Set<Id> newCaseIds = new Set<Id>();
        for (Case c : Trigger.new) {
            if (String.isNotBlank(c.Subject) || String.isNotBlank(c.Description)) {
                newCaseIds.add(c.Id);
            }
        }
        if (!newCaseIds.isEmpty()) {
            CaseSentimentService.analyzeCases(newCaseIds);
        }
    }
}

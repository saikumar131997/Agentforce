public with sharing class AgentForceSoftDrinkOrderAction {
    
    @InvocableMethod(label='Get Soft Drink Orders' description='Retrieves Soft Drink Orders for a given Account ID')
    public static List<List<Soft_Drink_Order__c>> getSoftDrinkOrders(List<Id> accountIds) {
        List<List<Soft_Drink_Order__c>> resultList = new List<List<Soft_Drink_Order__c>>();
        
        if (accountIds != null && !accountIds.isEmpty()) {
            List<Soft_Drink_Order__c> orders = [
                SELECT Order_Number__c, Price__c, Status__c
                FROM Soft_Drink_Order__c
                WHERE Account__c = :accountIds[0]
            ];
            
            resultList.add(orders);
        }
        
        return resultList;
    }
} 
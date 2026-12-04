/**
 * @description       : Represents a normalized webhook event for handling incoming messages from various providers
 * @author            : Siddharth.pandit@tengerways.com
 * @group             : 
 * @ticket            : 
 * @last modified on  : 12-03-2026
 * @last modified by  : Siddharth.pandit@tengerways.com
**/
public with sharing class WA_NormalizedWebhookEvent {
    /**
     * @description       : The developer name of the WhatsApp provider configuration.
     */
    public String providerDeveloperName { get; set; }
    /**
     * @description       : The external ID of the message.
     */
    public String externalMessageId { get; set; }
    /**
     * @description       : The phone number of the customer.
     */
    public String customerPhone { get; set; }
    /**
     * @description       : The direction of the message.
     */
    public String direction { get; set; }
    /**
     * @description       : The type of the message.
     */
    public String messageType { get; set; }
    /**
     * @description       : The body text of the message.
     */
    public String messageBody { get; set; }
    /**
     * @description       : The token for the associated flow.
     */
    public String flowToken { get; set; }
    /**
     * @description       : The token for the associated session.
     */
    public String sessionToken { get; set; }
    /**
     * @description       : The ID of the related record.
     */
    public String relatedRecordId { get; set; }
    /**
     * @description       : The type of the related object.
     */
    public String relatedObjectType { get; set; }
    /**
     * @description       : The delivery status of the message.
     */
    public String deliveryStatus { get; set; }
    /**
     * @description       : The status of the session.
     */
    public String sessionStatus { get; set; }
    /**
     * @description       : The timestamp of the event.
     */
    public Datetime eventTimestamp { get; set; }
    /**
     * @description       : The raw JSON payload of the event.
     */
    public String rawPayloadJson { get; set; }

    /**
     * @description       : Converts the WA_NormalizedWebhookEvent object to a WA_Message_Log__c SObject for database operations.
     * @return             : A WA_Message_Log__c SObject representing the message log information.
     */
    public WA_Message_Log__c toMessageLog() {
        return new WA_Message_Log__c(
            Raw_Payload_JSON__c = this.rawPayloadJson,
            Direction__c = this.direction,
            Message_Type__c = this.messageType,
            Related_Record_ID__c = this.relatedRecordId,
            External_Message_ID__c = this.externalMessageId,
            Delivery_Status__c = this.deliveryStatus,
            Rendered_Body__c = this.messageBody
        );
    }
    /**
     * @description       : Converts the WA_NormalizedWebhookEvent object to a WA_Session__c SObject for database operations.
     * @return             : A WA_Session__c SObject representing the session information.
     */
    public WA_Session__c toSession() {
        return new WA_Session__c(
            Session_Token__c = this.sessionToken,
            Customer_Phone__c = this.customerPhone,
            Related_Record_ID__c = this.relatedRecordId,
            Related_Object_Type__c = this.relatedObjectType,
            Status__c = this.sessionStatus,
            Last_Interaction_At__c = this.eventTimestamp != null ? this.eventTimestamp : System.now()
        );
    }
}
/**
 * @description       : Represents a data transfer object for handling template information from various WhatsApp providers.
 * @author            : Siddharth.pandit@tengerways.com
 * @group             : 
 * @ticket            : 
 * @last modified on  : 12-03-2026
 * @last modified by  : Siddharth.pandit@tengerways.com
**/
public with sharing class WA_TemplateDTO {
    /**
     * @description       : The developer name of the WhatsApp provider configuration.
     */
    public String name { get; set; }
    /**
     * @description       : The unique code of the WhatsApp template.
     */
    public String templateCode { get; set; }
    /**
     * @description       : The category of the WhatsApp template.
     */
    public String category { get; set; }
    /**
     * @description       : The language code of the WhatsApp template.
     */
    public String languageCode { get; set; }
    /**
     * @description       : The status of the WhatsApp template.
     */
    public String status { get; set; }
    /**
     * @description       : The body text of the WhatsApp template.
     */
    public String bodyText { get; set; }
    /**
     * @description       : The type of the header for the WhatsApp template.
     */
    public String headerType { get; set; }
    /**
     * @description       : A flag indicating whether the template has a associated WhatsApp flow.
     */
    public Boolean hasWhatsAppFlow { get; set; }
    /**
     * @description       : The number of variables in the WhatsApp template.
     */
    public Integer variableCount { get; set; }
    /**
     * @description       : The ID of the associated WhatsApp flow.
     */
    public String waFlowId { get; set; }

    /**
     * @description       : Converts the WA_TemplateDTO object to a WA_Template__c SObject for database operations.
     * @return             : A WA_Template__c SObject representing the template information.
     */
    public WA_Template__c toSObject() {
        WA_Template__c record = new WA_Template__c();
        if (String.isNotBlank(this.name)) {
            record.Name = this.name;
        }
        record.Template_Code__c = this.templateCode;
        record.Category__c = this.category;
        record.Language_Code__c = this.languageCode;
        record.Status__c = this.status;
        record.Body_Text__c = this.bodyText;
        record.Header_Type__c = this.headerType;
        if (this.hasWhatsAppFlow != null) {
            record.Has_WhatsApp_Flow__c = this.hasWhatsAppFlow;
        }
        record.Variable_Count__c = this.variableCount;
        record.WA_Flow_ID__c = this.waFlowId;
        return record;
    }
}
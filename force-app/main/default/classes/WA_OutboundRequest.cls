/**
 * @description       : 
 * @author            : Siddharth.pandit@tengerways.com
 * @group             : 
 * @ticket            : 
 * @last modified on  : 12-03-2026
 * @last modified by  : Siddharth.pandit@tengerways.com
**/
public with sharing class WA_OutboundRequest {
    /**
     * @description       : The developer name of the WhatsApp provider configuration to be used for sending the message.
     */
    public String providerDeveloperName { get; set; }
    /**
     * @description       : The recipient's phone number in E.164 format (e.g., +1234567890).
     */
    public String recipientPhone { get; set; }
    /**
     * @description       : The name of the WhatsApp template to be used.
     */
    public String templateName { get; set; }
    /**
     * @description       : The language code for the template (e.g., en, es).
     */
    public String languageCode { get; set; }
    /**
     * @description       : A list of parameters for the template body.
     */
    public List<String> templateBodyParams { get; set; }
    /**
     * @description       : A map of header parameters for the request.
     */
    public Map<String, String> headerParams { get; set; }
    /**
     * @description       : The ID of the flow to be sent.
     */
    public String flowId { get; set; }
    /**
     * @description       : The token for the flow.
     */
    public String flowToken { get; set; }
    /**
     * @description       : The JSON string representing the flow action.
     */
    public String flowActionJson { get; set; }
    /**
     * @description       : The ID of the related record.
     */
    public Id relatedRecordId { get; set; }
    /**
     * @description       : The token for the session.
     */
    public String sessionToken { get; set; }
    /**
     * @description       : A map of metadata for the request.
     */
    public Map<String, Object> metadata { get; set; }

    /**
     * @description       : Constructor for the WA_OutboundRequest class. Initializes the templateBodyParams, headerParams, and metadata properties.
     */
    public WA_OutboundRequest() {
        this.templateBodyParams = new List<String>();
        this.headerParams = new Map<String, String>();
        this.metadata = new Map<String, Object>();
    }
}
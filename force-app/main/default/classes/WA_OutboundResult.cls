/**
 * @description       : 
 * @author            : Siddharth.pandit@tengerways.com
 * @group             : 
 * @ticket            : 
 * @last modified on  : 12-03-2026
 * @last modified by  : Siddharth.pandit@tengerways.com
**/
public with sharing class WA_OutboundResult {
    /**
     * @description       : Indicates whether the outbound request was successful.
     */
    public Boolean isSuccess { get; set; }
    /**
     * @description       : The message ID provided by the WhatsApp provider.
     */
    public String providerMessageId { get; set; }
    /**
     * @description       : The status of the outbound request.
     */
    public String status { get; set; }
    /**
     * @description       : The error code, if applicable.
     */
    public String errorCode { get; set; }
    /**
     * @description       : The error message, if applicable.
     */
    public String errorMessage { get; set; }
    /**
     * @description       : The raw JSON response from the WhatsApp provider.
     */
    public String rawResponseJson { get; set; }
    /**
     * @description       : The ID of the message log record associated with this outbound request.
     */
    public Id messageLogId { get; set; }
    /**
     * @description       : Constructor for the WA_OutboundResult class. Initializes the isSuccess property to false.
     */
    public WA_OutboundResult() {
        this.isSuccess = false;
    }
}
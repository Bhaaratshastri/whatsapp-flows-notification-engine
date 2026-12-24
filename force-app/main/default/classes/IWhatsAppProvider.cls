/**
 * @description       : 
 * @author            : Siddharth.pandit@tengerways.com
 * @group             : 
 * @ticket            : 
 * @last modified on  : 12-03-2026
 * @last modified by  : Siddharth.pandit@tengerways.com
**/
public interface IWhatsAppProvider {
    /**
     * @description       : Sends a WhatsApp template message using the specified provider.
     * @param request      : The WA_OutboundRequest object containing the message details.
     * @return             : A WA_OutboundResult object containing the result of the send operation.
     */
    WA_OutboundResult sendTemplate(WA_OutboundRequest request);
    
    /**
     * @description       : Sends a WhatsApp flow message using the specified provider.
     * @param request      : The WA_OutboundRequest object containing the message details.
     * @return             : A WA_OutboundResult object containing the result of the send operation.
     */
    WA_OutboundResult sendFlowMessage(WA_OutboundRequest request);

    /**
     * @description       : Fetches the list of available WhatsApp templates for the specified provider.
     * @param providerConfigDeveloperName : The developer name of the provider configuration.
     * @return             : A list of WA_TemplateDTO objects representing the available templates.
     */
    List<WA_TemplateDTO> fetchTemplates(String providerConfigDeveloperName);
    /**
     * @description       : Verifies the signature of a webhook request.
     * @param rawPayload   : The raw payload of the webhook request.
     * @param headers      : The headers of the webhook request.
     * @param signature    : The signature to verify.
     * @return             : A boolean indicating whether the signature is valid.
     */
    Boolean verifyWebhookSignature(String rawPayload, Map<String, String> headers, String signature);
    /**
     * @description       : Parses the payload of a webhook request and returns a list of normalized webhook events.
     * @param rawPayload   : The raw payload of the webhook request.
     * @param headers      : The headers of the webhook request.
     * @return             : A list of WA_NormalizedWebhookEvent objects representing the parsed events.
     */
    List<WA_NormalizedWebhookEvent> parseWebhookPayload(String rawPayload, Map<String, String> headers);
}
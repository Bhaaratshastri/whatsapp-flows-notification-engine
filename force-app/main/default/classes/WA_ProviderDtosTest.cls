/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@IsTest
private class WA_ProviderDtosTest {
    @IsTest
    static void testOutboundRequestAndResult() {
        Test.startTest();
        WA_OutboundRequest req = new WA_OutboundRequest();
        req.providerDeveloperName = 'Meta_Default';
        req.recipientPhone = '15550100123';
        req.templateName = 'order_update';
        req.languageCode = 'en_US';
        req.templateBodyParams.add('Order #1042');
        req.headerParams.put('header_1', 'Val1');
        req.flowId = 'flow_123';
        req.flowToken = 'ftok_abc';
        req.flowActionJson = '{"action":"NAVIGATE"}';
        req.sessionToken = 'stok_xyz';
        req.metadata.put('source', 'Flow');

        WA_OutboundResult res = new WA_OutboundResult();
        res.isSuccess = true;
        res.providerMessageId = 'wamid.HBgM...';
        res.status = 'ACCEPTED';
        res.errorCode = null;
        res.errorMessage = null;
        res.rawResponseJson = '{"messages":[{"id":"wamid.HBgM..."}]}';
        Test.stopTest();

        Assert.isNotNull(req.templateBodyParams, 'Expected templateBodyParams list initialized.');
        Assert.areEqual(1, req.templateBodyParams.size(), 'Expected one template body parameter.');
        Assert.areEqual('Val1', req.headerParams.get('header_1'), 'Expected header parameter value.');
        Assert.areEqual('Flow', req.metadata.get('source'), 'Expected metadata entry.');
        Assert.isTrue(res.isSuccess, 'Expected isSuccess to reflect true.');
        Assert.areEqual('wamid.HBgM...', res.providerMessageId, 'Expected providerMessageId to match.');
    }

    @IsTest
    static void testTemplateDtoToSObject() {
        WA_TemplateDTO dto = new WA_TemplateDTO();
        dto.name = 'Welcome Template';
        dto.templateCode = 'welcome_msg_v1';
        dto.category = 'UTILITY';
        dto.languageCode = 'en_US';
        dto.status = 'APPROVED';
        dto.bodyText = 'Hello {{1}}, welcome aboard!';
        dto.headerType = 'TEXT';
        dto.hasWhatsAppFlow = true;
        dto.variableCount = 1;
        dto.waFlowId = '1234567890';

        Test.startTest();
        WA_Template__c sObj = dto.toSObject();
        Test.stopTest();

        Assert.areEqual('Welcome Template', sObj.Name, 'Expected Name to map from DTO name.');
        Assert.areEqual('welcome_msg_v1', sObj.Template_Code__c, 'Expected Template_Code__c to map.');
        Assert.areEqual('UTILITY', sObj.Category__c, 'Expected Category__c to map.');
        Assert.areEqual('en_US', sObj.Language_Code__c, 'Expected Language_Code__c to map.');
        Assert.areEqual('APPROVED', sObj.Status__c, 'Expected Status__c to map.');
        Assert.areEqual('Hello {{1}}, welcome aboard!', sObj.Body_Text__c, 'Expected Body_Text__c to map.');
        Assert.areEqual('TEXT', sObj.Header_Type__c, 'Expected Header_Type__c to map.');
        Assert.isTrue(sObj.Has_WhatsApp_Flow__c, 'Expected Has_WhatsApp_Flow__c to be true.');
        Assert.areEqual(1, sObj.Variable_Count__c, 'Expected Variable_Count__c to be 1.');
        Assert.areEqual('1234567890', sObj.WA_Flow_ID__c, 'Expected WA_Flow_ID__c to map.');
    }

    @IsTest
    static void testNormalizedWebhookEventMappings() {
        Datetime fixedTime = Datetime.newInstanceGmt(2026, 12, 3, 10, 0, 0);

        WA_NormalizedWebhookEvent evt = new WA_NormalizedWebhookEvent();
        evt.providerDeveloperName = 'Meta_Default';
        evt.externalMessageId = 'wamid.inbound.001';
        evt.customerPhone = '15550100999';
        evt.direction = 'Inbound';
        evt.messageType = 'text';
        evt.messageBody = 'Need help with my order';
        evt.flowToken = 'flow_tok_1';
        evt.sessionToken = 'sess_tok_1';
        evt.relatedRecordId = '001000000000001AAA';
        evt.relatedObjectType = 'Account';
        evt.deliveryStatus = 'DELIVERED';
        evt.sessionStatus = 'Active';
        evt.eventTimestamp = fixedTime;
        evt.rawPayloadJson = '{"entry":[{"id":"123"}]}';

        Test.startTest();
        WA_Message_Log__c logRec = evt.toMessageLog();
        WA_Session__c sessRec = evt.toSession();
        Test.stopTest();

        Assert.areEqual('{"entry":[{"id":"123"}]}', logRec.Raw_Payload_JSON__c, 'Expected Raw_Payload_JSON__c to map.');
        Assert.areEqual('Inbound', logRec.Direction__c, 'Expected Direction__c to map.');
        Assert.areEqual('text', logRec.Message_Type__c, 'Expected Message_Type__c to map.');
        Assert.areEqual('001000000000001AAA', logRec.Related_Record_ID__c, 'Expected Related_Record_ID__c to map.');
        Assert.areEqual('wamid.inbound.001', logRec.External_Message_ID__c, 'Expected External_Message_ID__c to map.');
        Assert.areEqual('DELIVERED', logRec.Delivery_Status__c, 'Expected Delivery_Status__c to map.');
        Assert.areEqual('Need help with my order', logRec.Rendered_Body__c, 'Expected Rendered_Body__c to map.');

        Assert.areEqual('sess_tok_1', sessRec.Session_Token__c, 'Expected Session_Token__c to map.');
        Assert.areEqual('15550100999', sessRec.Customer_Phone__c, 'Expected Customer_Phone__c to map.');
        Assert.areEqual('001000000000001AAA', sessRec.Related_Record_ID__c, 'Expected Related_Record_ID__c to map on session.');
        Assert.areEqual('Account', sessRec.Related_Object_Type__c, 'Expected Related_Object_Type__c to map.');
        Assert.areEqual('Active', sessRec.Status__c, 'Expected Status__c to map on session.');
        Assert.areEqual(fixedTime, sessRec.Last_Interaction_At__c, 'Expected Last_Interaction_At__c to match eventTimestamp.');
    }
}
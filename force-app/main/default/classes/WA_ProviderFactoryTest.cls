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
private class WA_ProviderFactoryTest {
    /**
     * @description       : A stub implementation of the IWhatsAppProvider interface for testing purposes.
     */
    public class StubWhatsAppProvider implements IWhatsAppProvider {
        /**
         * @description       : Sends a WhatsApp template message using the specified provider.
         * @param request      : The WA_OutboundRequest object containing the message details.
         * @return             : A WA_OutboundResult object containing the result of the send operation.
         */
        public WA_OutboundResult sendTemplate(WA_OutboundRequest request) {
            return new WA_OutboundResult();
        }

        /**
         * @description       : Sends a WhatsApp flow message using the specified provider.
         * @param request      : The WA_OutboundRequest object containing the message details.
         * @return             : A WA_OutboundResult object containing the result of the send operation.
         */
        public WA_OutboundResult sendFlowMessage(WA_OutboundRequest request) {
            return new WA_OutboundResult();
        }

        /**
         * @description       : Fetches the list of available WhatsApp templates for the specified provider.
         * @param providerConfigDeveloperName : The developer name of the provider configuration.
         * @return                             : A list of WA_TemplateDTO objects representing the available templates.
         */
        public List<WA_TemplateDTO> fetchTemplates(String providerConfigDeveloperName) {
            return new List<WA_TemplateDTO>();
        }

        /**
         * @description       : Verifies the signature of a webhook request.
         * @param rawPayload   : The raw payload of the webhook request.
         * @param headers      : The headers of the webhook request.
         * @param signature    : The signature to verify.
         * @return             : A boolean indicating whether the signature is valid.
         */
        public Boolean verifyWebhookSignature(String rawPayload, Map<String, String> headers, String signature) {
            return true;
        }
        /**
         * @description       : Parses the payload of a webhook request and returns a list of normalized webhook events.
         * @param rawPayload   : The raw payload of the webhook request.
         * @param headers      : The headers of the webhook request.
         * @return             : A list of WA_NormalizedWebhookEvent objects representing the parsed events.
         */
        public List<WA_NormalizedWebhookEvent> parseWebhookPayload(String rawPayload, Map<String, String> headers) {
            return new List<WA_NormalizedWebhookEvent>();
        }
    }
    /**
     * @description       : A non-provider class that does not implement the IWhatsAppProvider interface, used for testing error handling.
     */
    public class NonProviderClass {}

    private static WA_Provider_Config__mdt buildConfig(String devName, String adapterClassName) {
        WA_Provider_Config__mdt cfg = new WA_Provider_Config__mdt();
        cfg.DeveloperName = devName;
        cfg.Adapter_Apex_Class__c = adapterClassName;
        return cfg;
    }

    @IsTest
    static void testGetProviderSuccess() {
        String configName = 'Test_Provider_Valid';
        WA_ProviderFactory.testConfigsByDevName = new Map<String, WA_Provider_Config__mdt>{
            configName => buildConfig(configName, 'WA_ProviderFactoryTest.StubWhatsAppProvider')
        };

        Test.startTest();
        IWhatsAppProvider provider = WA_ProviderFactory.getProvider(configName);
        Test.stopTest();

        Assert.isNotNull(provider, 'Expected a non-null IWhatsAppProvider instance.');
        Assert.isInstanceOfType(
            provider,
            StubWhatsAppProvider.class,
            'Expected StubWhatsAppProvider to be dynamically instantiated.'
        );
    }

    @IsTest
    static void testGetProviderMissingConfigNameThrowsCustomException() {
        Test.startTest();
        try {
            WA_ProviderFactory.getProvider('   ');
            Assert.fail('Expected WA_ProviderFactoryException when config name is blank.');
        } catch (WA_ProviderFactory.WA_ProviderFactoryException ex) {
            Assert.isTrue(
                ex.getMessage().containsIgnoreCase('required'),
                'Expected clear message for blank provider config name, got: ' + ex.getMessage()
            );
        } catch (Exception ex) {
            Assert.fail('Expected WA_ProviderFactoryException, but got: ' + ex.getTypeName());
        }
        Test.stopTest();
    }

    @IsTest
    static void testGetProviderMissingConfigRecordThrowsCustomException() {
        String missingName = 'Non_Existent_Config';
        WA_ProviderFactory.testConfigsByDevName = new Map<String, WA_Provider_Config__mdt>();

        Test.startTest();
        try {
            WA_ProviderFactory.getProvider(missingName);
            Assert.fail('Expected WA_ProviderFactoryException when config record is missing.');
        } catch (WA_ProviderFactory.WA_ProviderFactoryException ex) {
            Assert.isTrue(
                ex.getMessage().contains(missingName),
                'Expected message referencing missing config name, got: ' + ex.getMessage()
            );
        } catch (Exception ex) {
            Assert.fail('Expected WA_ProviderFactoryException, but got: ' + ex.getTypeName());
        }
        Test.stopTest();
    }

    @IsTest
    static void testGetProviderBlankAdapterClassThrowsCustomException() {
        String configName = 'Blank_Class_Config';
        WA_ProviderFactory.testConfigsByDevName = new Map<String, WA_Provider_Config__mdt>{
            configName => buildConfig(configName, '')
        };

        Test.startTest();
        try {
            WA_ProviderFactory.getProvider(configName);
            Assert.fail('Expected WA_ProviderFactoryException when Adapter_Apex_Class__c is blank.');
        } catch (WA_ProviderFactory.WA_ProviderFactoryException ex) {
            Assert.isTrue(
                ex.getMessage().containsIgnoreCase('blank'),
                'Expected message about blank Adapter_Apex_Class__c, got: ' + ex.getMessage()
            );
        } catch (Exception ex) {
            Assert.fail('Expected WA_ProviderFactoryException, but got: ' + ex.getTypeName());
        }
        Test.stopTest();
    }

    @IsTest
    static void testGetProviderUnknownClassThrowsCustomException() {
        String configName = 'Unknown_Class_Config';
        WA_ProviderFactory.testConfigsByDevName = new Map<String, WA_Provider_Config__mdt>{
            configName => buildConfig(configName, 'DoesNotExist_ProviderClass_XYZ')
        };

        Test.startTest();
        try {
            WA_ProviderFactory.getProvider(configName);
            Assert.fail('Expected WA_ProviderFactoryException when Adapter_Apex_Class__c does not exist.');
        } catch (WA_ProviderFactory.WA_ProviderFactoryException ex) {
            Assert.isTrue(
                ex.getMessage().contains('DoesNotExist_ProviderClass_XYZ'),
                'Expected message referencing unresolved class name, got: ' + ex.getMessage()
            );
        } catch (Exception ex) {
            Assert.fail('Expected WA_ProviderFactoryException, but got: ' + ex.getTypeName());
        }
        Test.stopTest();
    }

    @IsTest
    static void testGetProviderNonInterfaceClassThrowsCustomException() {
        String configName = 'Non_Interface_Config';
        WA_ProviderFactory.testConfigsByDevName = new Map<String, WA_Provider_Config__mdt>{
            configName => buildConfig(configName, 'WA_ProviderFactoryTest.NonProviderClass')
        };

        Test.startTest();
        try {
            WA_ProviderFactory.getProvider(configName);
            Assert.fail('Expected WA_ProviderFactoryException when class does not implement IWhatsAppProvider.');
        } catch (WA_ProviderFactory.WA_ProviderFactoryException ex) {
            Assert.isTrue(
                ex.getMessage().contains('IWhatsAppProvider'),
                'Expected message mentioning IWhatsAppProvider contract, got: ' + ex.getMessage()
            );
        } catch (Exception ex) {
            Assert.fail('Expected WA_ProviderFactoryException, but got: ' + ex.getTypeName());
        }
        Test.stopTest();
    }
    @IsTest
    static void testGetProviderViaRealMetadataQueryMissingThrows() {
        WA_ProviderFactory.testConfigsByDevName = null;

        Test.startTest();
        try {
            WA_ProviderFactory.getProvider('Definitely_Not_In_Mdt_12345');
            Assert.fail('Expected WA_ProviderFactoryException when metadata record is not found via SOQL.');
        } catch (WA_ProviderFactory.WA_ProviderFactoryException ex) {
            Assert.isTrue(
                ex.getMessage().contains('Definitely_Not_In_Mdt_12345'),
                'Expected message referencing queried DeveloperName, got: ' + ex.getMessage()
            );
        }
        Test.stopTest();
    }
}
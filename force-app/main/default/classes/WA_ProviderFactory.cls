/**
 * @description       : A factory for creating instances of WhatsApp providers based on configuration.
 * @author            : Siddharth.pandit@tengerways.com
 * @group             : 
 * @ticket            : 
 * @last modified on  : 12-03-2026
 * @last modified by  : Siddharth.pandit@tengerways.com
**/
public with sharing class WA_ProviderFactory {
    /**
     * @description       : Exception class for handling errors related to the WA_ProviderFactory.
     */
    public class WA_ProviderFactoryException extends Exception {}

    @TestVisible
    private static Map<String, WA_Provider_Config__mdt> testConfigsByDevName;

    /**
     * @description       : Retrieves an instance of the WhatsApp provider based on the configuration developer name.
     * @param providerConfigDeveloperName : The developer name of the provider configuration.
     * @return IWhatsAppProvider : An instance of the WhatsApp provider.
     * @throws WA_ProviderFactoryException : If the provider configuration is invalid or the adapter cannot be instantiated.
     */
    public static IWhatsAppProvider getProvider(String providerConfigDeveloperName) {
        if (String.isBlank(providerConfigDeveloperName)) {
            throw new WA_ProviderFactoryException(
                'Provider configuration developer name is required to instantiate a WhatsApp adapter.'
            );
        }

        WA_Provider_Config__mdt config = getConfig(providerConfigDeveloperName);
        if (config == null) {
            throw new WA_ProviderFactoryException(
                'No WA_Provider_Config__mdt record found with DeveloperName: ' + providerConfigDeveloperName
            );
        }

        if (String.isBlank(config.Adapter_Apex_Class__c)) {
            throw new WA_ProviderFactoryException(
                'Adapter_Apex_Class__c is blank on WA_Provider_Config__mdt record: ' + providerConfigDeveloperName
            );
        }

        return instantiateAdapter(config.Adapter_Apex_Class__c.trim(), providerConfigDeveloperName);
    }

    /**
     * @description       : Retrieves the provider configuration based on the developer name.
     * @param developerName : The developer name of the provider configuration.
     * @return WA_Provider_Config__mdt : The provider configuration record.
     */
    private static WA_Provider_Config__mdt getConfig(String developerName) {
        if (Test.isRunningTest() && testConfigsByDevName != null) {
            return testConfigsByDevName.get(developerName);
        }

        List<WA_Provider_Config__mdt> configs = [
            SELECT DeveloperName, Adapter_Apex_Class__c
            FROM WA_Provider_Config__mdt
            WHERE DeveloperName = :developerName
            WITH SYSTEM_MODE
            LIMIT 1
        ];

        return configs.isEmpty() ? null : configs[0];
    }

    /**
     * @description       : Instantiates the WhatsApp adapter based on its class name and configuration name.
     * @param className     : The class name of the adapter.
     * @param configName    : The name of the provider configuration.
     * @return IWhatsAppProvider : An instance of the WhatsApp provider.
     * @throws WA_ProviderFactoryException : If the adapter cannot be instantiated.
     */
    private static IWhatsAppProvider instantiateAdapter(String className, String configName) {
        Type adapterType = Type.forName(className);
        if (adapterType == null) {
            throw new WA_ProviderFactoryException(
                'Adapter_Apex_Class__c "' + className + '" could not be found for config "' + configName + '".'
            );
        }

        Object instanceObj;
        try {
            instanceObj = adapterType.newInstance();
        } catch (TypeException ex) {
            throw new WA_ProviderFactoryException(
                'Failed to instantiate Adapter_Apex_Class__c "' + className + '" for config "' + configName + '": ' + ex.getMessage()
            );
        }

        if (!(instanceObj instanceof IWhatsAppProvider)) {
            throw new WA_ProviderFactoryException(
                'Adapter_Apex_Class__c "' + className + '" for config "' + configName + '" must implement IWhatsAppProvider.'
            );
        }

        return (IWhatsAppProvider) instanceObj;
    }
}
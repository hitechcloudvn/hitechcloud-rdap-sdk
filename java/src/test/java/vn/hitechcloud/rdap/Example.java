// Example (not a test): credentials come from HITECHCLOUD_RDAP_KEY.
package vn.hitechcloud.rdap;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        RdapClient client = RdapClient.fromEnvironment();
        try {
            System.out.println(client.system().health());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}

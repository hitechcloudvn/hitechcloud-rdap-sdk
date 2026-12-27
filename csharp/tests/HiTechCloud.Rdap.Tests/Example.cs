// Example (not a test): credentials come from HITECHCLOUD_RDAP_KEY.
using System;
using System.Threading.Tasks;
using HiTechCloud.Rdap;

namespace HiTechCloud.Rdap.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new RdapClient();
            try
            {
                Console.WriteLine(await client.System.HealthAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}

# HiTechCloud RDAP — .NET SDK

NuGet package: `HiTechCloud.Rdap` (.NET 8).

```csharp
using HiTechCloud.Rdap;

var client = new RdapClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_RDAP_KEY") });
```

Build and test: `dotnet test tests/HiTechCloud.Rdap.Tests`. See the repository [README](../README.md) for the full guide.

# HiTechCloud RDAP — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-rdap:0.2.1` (Java 17+).

```java
RdapClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_RDAP_KEY"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.

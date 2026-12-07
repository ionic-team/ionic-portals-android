# io.ionic:liveupdates is compileOnly, so apps that don't add it must not fail on missing classes
-dontwarn io.ionic.liveupdates.**

# linkMessageReceivers() finds @PortalMethod members by reflection and uses their names as topics
-keep @interface io.ionic.portals.PortalMethod
-keepclassmembers class * {
    @io.ionic.portals.PortalMethod public *;
}

# Dev mode sets CapConfig.serverUrl by reflection
-keepclassmembers class com.getcapacitor.CapConfig {
    java.lang.String serverUrl;
}

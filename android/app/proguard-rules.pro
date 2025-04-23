# Keep OkHttp logging interceptor
-keep class okhttp3.logging.** { *; }

# Keep Bouncy Castle classes (for SSL/TLS)
-keep class org.bouncycastle.** { *; }

# Keep Conscrypt classes
-keep class org.conscrypt.** { *; }

# Keep OpenJSSE classes
-keep class org.openjsse.** { *; }

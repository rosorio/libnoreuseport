Socket Configuration Interposition Using LD_PRELOAD

A custom shared library is used to dynamically interpose the standard libc setsockopt() function. By leveraging the LD_PRELOAD mechanism, the library intercepts socket configuration requests issued by an existing application without requiring modifications to its source code.

The interception mechanism specifically targets the SO_REUSEADDR socket option, allowing its configuration to be monitored or overridden before forwarding the request to the original libc implementation.

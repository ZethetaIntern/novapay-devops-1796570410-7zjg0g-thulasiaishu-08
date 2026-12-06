
package main

deny[msg] {
    some service_name
    service := input.services[service_name]
    service.privileged == true

    msg := sprintf(
        "Service %q must not run in privileged mode",
        [service_name]
    )
}
// Example: credentials come from HITECHCLOUD_RDAP_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	rdap "github.com/hitechcloudvn/hitechcloud-rdap-sdk/go"
)

func main() {
	client, err := rdap.NewClient(rdap.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.System.Health(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}

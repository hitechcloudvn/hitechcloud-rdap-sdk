// Example: credentials come from HITECHCLOUD_RDAP_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-rdap-kotlin:0.2.1.
package vn.hitechcloud.kotlin.rdap.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.rdap.ApiException
import vn.hitechcloud.kotlin.rdap.Rdap

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Rdap()
        try {
            val result = client.system.health()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}

package main
import (
	"fmt"
	"log"
	"net/http"
)
func handler(w http.ResponseWriter, r *http.Request) {
	// 故意硬编码密钥（用于演示 SAST 检测）
	apiKey := "AKIA1234567890EXAMPLE"
	fmt.Fprintf(w, "Hello from DevSecOps! API Key: %s", apiKey)
}
func main() {
	http.HandleFunc("/", handler)
	log.Println("Server starting on :8080")
	log.Fatal(http.ListenAndServe(":8080", nil))
}

package api

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

// HelloHandler says hello
func HelloHandler(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{
		"message": "Hello World",
		"status":  "success",
	})
}

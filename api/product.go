package api

import (
	"net/http"
	"strconv"

	"github.com/GoAdminGroup/go-admin/modules/db"
	"github.com/GoAdminGroup/go-admin/modules/service"
	"github.com/gin-gonic/gin"
)

type Product struct {
	ID          int     `json:"id"`
	Name        string  `json:"name"`
	Price       float64 `json:"price"`
	Description string  `json:"description"`
}

// GetProducts returns a list of products from the database
func GetProducts(c *gin.Context) {
	result, err := db.GetConnection(service.GetServices()).Query("SELECT id, name, price, description FROM products")
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	var products []Product
	for _, row := range result {
		price, _ := strconv.ParseFloat(string(row["price"].([]uint8)), 64)
		id := int(row["id"].(int64))
		
		products = append(products, Product{
			ID:          id,
			Name:        row["name"].(string),
			Price:       price,
			Description: row["description"].(string),
		})
	}

	c.JSON(http.StatusOK, gin.H{
		"data": products,
	})
}

// GetProduct returns a single product by ID
func GetProduct(c *gin.Context) {
	idStr := c.Param("id")
	
	result, err := db.GetConnection(service.GetServices()).Query("SELECT id, name, price, description FROM products WHERE id = ?", idStr)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	if len(result) == 0 {
		c.JSON(http.StatusNotFound, gin.H{"error": "Product not found"})
		return
	}

	row := result[0]
	price, _ := strconv.ParseFloat(string(row["price"].([]uint8)), 64)
	id := int(row["id"].(int64))

	c.JSON(http.StatusOK, gin.H{"data": Product{
		ID:          id,
		Name:        row["name"].(string),
		Price:       price,
		Description: row["description"].(string),
	}})
}

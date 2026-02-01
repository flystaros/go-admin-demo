package main

import (
	"database/sql"
	"io/ioutil"
	"log"
	"os"

	_ "github.com/GoAdminGroup/go-admin/adapter/gin"
	_ "github.com/GoAdminGroup/go-admin/modules/db/drivers/sqlite"
	_ "github.com/GoAdminGroup/themes/adminlte"

	"github.com/GoAdminGroup/go-admin/engine"
	"github.com/GoAdminGroup/go-admin/modules/config"
	"github.com/GoAdminGroup/go-admin/modules/language"
	"github.com/GoAdminGroup/go-admin/template"
	"github.com/GoAdminGroup/go-admin/template/chartjs"
	"github.com/gin-gonic/gin"
	
	"go-backend/api"
	"go-backend/tables"
)

func initDB() {
	if _, err := os.Stat("./admin.db"); os.IsNotExist(err) {
		log.Println("Initializing database...")
		db, err := sql.Open("sqlite3", "./admin.db")
		if err != nil {
			panic(err)
		}
		defer db.Close()

		sqlBytes, err := ioutil.ReadFile("./admin.sql")
		if err != nil {
			panic(err)
		}

		_, err = db.Exec(string(sqlBytes))
		if err != nil {
			panic(err)
		}
		log.Println("Database initialized.")
	}
}

func main() {
	initDB()
	r := gin.Default()

	// API Routes
	v1 := r.Group("/api/v1")
	{
		v1.GET("/hello", api.HelloHandler)
		v1.GET("/products", api.GetProducts)
		v1.GET("/products/:id", api.GetProduct)
	}

	eng := engine.Default()

	cfg := config.Config{
		Databases: config.DatabaseList{
			"default": {
				Host:       "127.0.0.1",
				Port:       "3306",
				User:       "root",
				Pwd:        "root",
				Name:       "go_admin",
				MaxIdleConns: 50,
				MaxOpenConns: 150,
				Driver:     config.DriverSqlite,
				File:       "./admin.db",
			},
		},
		UrlPrefix: "admin",
		Store: config.Store{
			Path:   "./uploads",
			Prefix: "uploads",
		},
		Language: language.CN,
		Debug:    true,
	}

    // Add a simple index route
    r.GET("/", func(c *gin.Context) {
        c.Redirect(302, "/admin")
    })

    // Ensure uploads directory exists
    if _, err := os.Stat("./uploads"); os.IsNotExist(err) {
        os.Mkdir("./uploads", 0755)
    }
	r.Static("/uploads", "./uploads")

	template.AddComp(chartjs.NewChart())

	if err := eng.AddConfig(&cfg).
		AddGenerators(tables.Generators).
		Use(r); err != nil {
		panic(err)
	}

	log.Println("GoAdmin is running at http://localhost:9033/admin")
	
	r.Run(":9033")
}

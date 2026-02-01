package tables

import "github.com/GoAdminGroup/go-admin/plugins/admin/modules/table"

// Generators is a map of table models.
//
// The key of map is the name of the table.
// The value of the map is the generator function of the table.
//
// The generator function is used to generate the table model.
var Generators = map[string]table.Generator{
	"products": GetProductTable,
}

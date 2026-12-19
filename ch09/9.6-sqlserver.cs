// Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
// Listing 9.6  |  Section 9.5 Client drivers and connection layers
// License: MIT (see LICENSE).

using var cmd = new SqlCommand(
    "SELECT OrderId, OrderTotal FROM Orders WHERE CustomerId = @CustomerId",
    connection);
cmd.Parameters.AddWithValue("@CustomerId", customerId);
using var reader = cmd.ExecuteReader();

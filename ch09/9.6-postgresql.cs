// Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
// Listing 9.6  |  Section 9.5 Client drivers and connection layers
// Licence: MIT (see LICENSE).

await using var cmd = new NpgsqlCommand(
    "SELECT order_id, order_total FROM orders WHERE customer_id = $1",
    connection);
cmd.Parameters.AddWithValue(customerId);
await using var reader = await cmd.ExecuteReaderAsync();

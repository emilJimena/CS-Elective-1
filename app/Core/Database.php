<?php

namespace App\Core;

/**
 * Database Class
 * 
 * Handles database connection and operations
 */
class Database
{
    private static $instance = null;
    private $connection;

    /**
     * Constructor
     * Private to prevent instantiation
     */
    private function __construct()
    {
    }

    /**
     * Get database connection instance (Singleton)
     * 
     * @return mysqli Database connection
     */
    public static function getInstance()
    {
        if (self::$instance === null) {
            self::$instance = new self();
            self::$instance->connect();
        }
        return self::$instance->connection;
    }

    /**
     * Establish database connection
     * 
     * @return void
     */
    private function connect()
    {
        $this->connection = new \mysqli(
            DB_HOST,
            DB_USERNAME,
            DB_PASSWORD,
            DB_NAME
        );

        if ($this->connection->connect_error) {
            die("Database Connection failed: " . $this->connection->connect_error);
        }

        $this->connection->set_charset("utf8");
    }

    /**
     * Close database connection
     * 
     * @return void
     */
    public static function closeConnection()
    {
        if (self::$instance !== null && self::$instance->connection) {
            self::$instance->connection->close();
        }
    }
}

?>

<?php

/**
 * Bootstrap Application
 * This file initializes the application and includes all necessary dependencies
 */

// Load autoloader
require_once __DIR__ . '/autoload.php';

// Load configuration
require_once __DIR__ . '/config/config.php';

// Initialize session
\App\Core\SessionManager::start();

?>

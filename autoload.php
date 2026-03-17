<?php

/**
 * Autoloader for PSR-4 Namespace Structure
 * This file handles automatic loading of classes based on their namespaces
 */

spl_autoload_register(function ($class) {
    // Base directory for the namespace prefix
    $baseDir = __DIR__ . '/app/';

    // Adjust the namespace prefix
    $prefix = 'App\\';
    $len = strlen($prefix);

    // Check if the class uses the App namespace
    if (strncmp($prefix, $class, $len) !== 0) {
        return;
    }

    // Get the relative class name
    $relativeClass = substr($class, $len);

    // Replace the namespace separator with directory separator
    $file = $baseDir . str_replace('\\', '/', $relativeClass) . '.php';

    // If the file exists, require it
    if (file_exists($file)) {
        require $file;
    }
});

?>

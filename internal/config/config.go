package config

import (
	"errors"
	"os"

	"github.com/joho/godotenv"
)

// Load loads environment variables from the file at the specified path using
func Load(path string) error {
	err := godotenv.Load(path)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}

	return nil
}

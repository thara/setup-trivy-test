# setup-trivy Test Repository

This repository is used to test the [setup-trivy](https://github.com/thara/setup-trivy) GitHub Action.

## Purpose

This test repository validates that:
- Trivy can be installed using the action with pinned install script reference
- Different Trivy versions can be installed (latest, specific versions)
- Caching functionality works correctly
- Custom installation paths work
- The action works across different operating systems (Ubuntu, macOS, Windows)
- Installed Trivy can perform actual security scans

## Usage

1. Create a new repository on GitHub
2. Copy the contents of this directory to that repository
3. Push to GitHub
4. The workflow will run automatically on push

Or manually trigger the workflow:
- Go to Actions tab
- Select "Test setup-trivy Action"
- Click "Run workflow"

## Testing the Branch

The workflow is configured to test the `fix/pin-trivy-install-script-ref` branch:

```yaml
uses: thara/setup-trivy@fix/pin-trivy-install-script-ref
```

Update this reference to test different branches or versions.

## Test Scenarios

The workflow tests the following scenarios:

1. **Latest version without cache**: Installs the latest Trivy version
2. **Specific version without cache**: Installs Trivy v0.68.2
3. **With caching**: Tests binary caching functionality
4. **Custom path**: Tests installation to a custom directory
5. **Matrix testing**: Tests on Ubuntu, macOS, and Windows
6. **Vulnerability scanning**: Performs actual Trivy scans on Dockerfile and filesystem

## Expected Results

All jobs should complete successfully with:
- Trivy installed and available in PATH
- `trivy --version` command working
- Ability to scan files, filesystems, and container images

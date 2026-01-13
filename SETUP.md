# Test Repository Setup Instructions

## Quick Setup

1. Create a new repository on GitHub:
   ```bash
   gh repo create test-setup-trivy --public --clone
   cd test-setup-trivy
   ```

2. Copy test files:
   ```bash
   cp -r /path/to/setup-trivy/test-repo/* .
   cp -r /path/to/setup-trivy/test-repo/.github .
   cp /path/to/setup-trivy/test-repo/.gitignore .
   ```

3. Initialize and push:
   ```bash
   git add .
   git commit -m "Initial commit: Add test setup for setup-trivy action"
   git push origin main
   ```

4. Check GitHub Actions:
   - Go to your repository on GitHub
   - Click "Actions" tab
   - You should see the "Test setup-trivy Action" workflow running

## Testing Different Branches

To test a specific branch of setup-trivy, edit `.github/workflows/test-setup-trivy.yml` and change:

```yaml
uses: thara/setup-trivy@fix/pin-trivy-install-script-ref
```

to:

```yaml
uses: thara/setup-trivy@<your-branch-name>
```

## Manual Testing

You can also trigger the workflow manually:

1. Go to Actions tab in GitHub
2. Select "Test setup-trivy Action" workflow
3. Click "Run workflow" button
4. Select branch and click "Run workflow"

## Checking Results

After the workflow completes:

1. Review all job results (should all be green ✓)
2. Check job logs to verify:
   - Trivy version output
   - Installation path
   - Cache hit/miss status
   - Scan results

## Common Issues

### Workflow not running

- Make sure the repository has GitHub Actions enabled
- Check that the workflow file is in `.github/workflows/` directory
- Verify the YAML syntax is correct

### Authentication errors

- The workflow uses `GITHUB_TOKEN` which is automatically provided
- For private repositories, ensure Actions has necessary permissions

### Action not found

- Verify the repository and branch names are correct
- Make sure the setup-trivy repository is accessible (public or you have access)

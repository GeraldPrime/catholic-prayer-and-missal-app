# How to Host Privacy Policy on GitHub

## Step 1: Create a GitHub Repository

1. Go to [GitHub](https://github.com) and sign in (or create an account)
2. Click the "+" icon in the top right corner
3. Select "New repository"
4. Fill in the details:
   - **Repository name**: `catholic-prayers-privacy-policy` (or any name you prefer)
   - **Description**: "Privacy Policy for Catholic Prayers And Missal app"
   - **Public** (must be public for hosting)
   - ✅ Check "Add a README file"
   - Choose a license (optional): MIT or Apache 2.0
5. Click "Create repository"

## Step 2: Upload Privacy Policy

### Option A: Using GitHub Web Interface

1. In your new repository, click "Add file" → "Create new file"
2. Name the file: `privacy-policy.md`
3. Copy the contents from `PRIVACY_POLICY.md` and paste into the editor
4. Scroll down and click "Commit new file"

### Option B: Using Git Command Line

```bash
cd /Users/admin/StudioProjects/catholicprayerbook

# Initialize git (if not already done)
git init

# Add GitHub repository as remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/catholic-prayers-privacy-policy.git

# Add the privacy policy file
git add PRIVACY_POLICY.md

# Commit
git commit -m "Add privacy policy"

# Push to GitHub
git push -u origin main
```

## Step 3: Enable GitHub Pages

1. Go to your repository on GitHub
2. Click "Settings" (tab at the top)
3. Scroll down to "Pages" in the left sidebar
4. Under "Source", select:
   - **Branch**: `main`
   - **Folder**: `/ (root)`
5. Click "Save"
6. Wait a few minutes for GitHub Pages to deploy

## Step 4: Access Your Privacy Policy URL

Your privacy policy will be available at:
```
https://YOUR_USERNAME.github.io/catholic-prayers-privacy-policy/PRIVACY_POLICY
```

Or create an `index.md` file with the same content for:
```
https://YOUR_USERNAME.github.io/catholic-prayers-privacy-policy/
```

## Step 5: Add HTML Version (Optional, Better Formatting)

Create a file named `index.html`:

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Privacy Policy - Catholic Prayers And Missal</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            line-height: 1.6;
            max-width: 800px;
            margin: 40px auto;
            padding: 0 20px;
            color: #333;
        }
        h1 { color: #8B0000; }
        h2 { color: #444; margin-top: 30px; }
        p { margin: 15px 0; }
        ul { margin: 10px 0; padding-left: 25px; }
    </style>
</head>
<body>
    <h1>Privacy Policy for Catholic Prayers And Missal</h1>
    <p><strong>Last Updated: January 21, 2026</strong></p>

    <h2>Introduction</h2>
    <p>Catholic Prayers And Missal ("we", "our", or "the app") is committed to protecting your privacy. This Privacy Policy explains how our mobile application handles information.</p>

    <h2>Information We Collect</h2>
    <p><strong>We do not collect, store, or transmit any personal information.</strong></p>
    <p>Catholic Prayers And Missal is designed to work completely offline and does not:</p>
    <ul>
        <li>Collect personal data</li>
        <li>Track user behavior</li>
        <li>Access your contacts, location, or other sensitive information</li>
        <li>Use analytics or tracking services</li>
        <li>Require user accounts or registration</li>
        <li>Connect to external servers (except for optional app updates)</li>
    </ul>

    <h2>Data Storage</h2>
    <p>All content in the app, including daily Mass readings, prayers and devotions, and user preferences, is stored locally on your device. This data is not transmitted to any servers or third parties.</p>

    <h2>Permissions</h2>
    <p>The app may request the following permissions:</p>
    <ul>
        <li><strong>Internet Access</strong>: Used only for checking for app updates (optional feature)</li>
        <li><strong>Storage</strong>: Used to cache prayers and readings on your device for offline access</li>
    </ul>

    <h2>Third-Party Services</h2>
    <p>Catholic Prayers And Missal does not integrate with any third-party analytics, advertising, or tracking services.</p>

    <h2>Children's Privacy</h2>
    <p>Our app does not knowingly collect any information from children. The app is safe for users of all ages.</p>

    <h2>Data Security</h2>
    <p>Since we do not collect or transmit personal data, there is no risk of your personal information being accessed, disclosed, or compromised through our app.</p>

    <h2>Changes to This Policy</h2>
    <p>We may update this Privacy Policy from time to time. Any changes will be reflected with an updated "Last Updated" date at the top of this policy.</p>

    <h2>Contact Us</h2>
    <p>If you have any questions about this Privacy Policy, please contact us at:</p>
    <ul>
        <li><strong>Email</strong>: [Your Email Address]</li>
        <li><strong>GitHub</strong>: [Your GitHub Repository URL]</li>
    </ul>

    <h2>Your Rights</h2>
    <p>Since we do not collect personal data, there is no personal information to access, modify, or delete. All app data remains on your device and can be removed by uninstalling the app.</p>

    <h2>Compliance</h2>
    <p>This app complies with:</p>
    <ul>
        <li>General Data Protection Regulation (GDPR)</li>
        <li>California Consumer Privacy Act (CCPA)</li>
        <li>Google Play Store policies</li>
        <li>Apple App Store policies (if applicable)</li>
    </ul>

    <h2>Content Attribution</h2>
    <p>Daily Mass readings are sourced from the USCCB (United States Conference of Catholic Bishops) Daily Readings.</p>

    <hr style="margin: 40px 0; border: none; border-top: 1px solid #ddd;">
    <p><em>By using Catholic Prayers And Missal, you agree to this Privacy Policy.</em></p>
</body>
</html>
```

Then your privacy policy will be at:
```
https://YOUR_USERNAME.github.io/catholic-prayers-privacy-policy/
```

## Step 6: Use in Google Play Store

When submitting to Google Play Store:
1. Go to "Store presence" → "App content"
2. Under "Privacy policy", enter your GitHub Pages URL
3. Save and continue

## Alternative: Host Entire Project Repository

If you want to host your entire app source code:

```bash
cd /Users/admin/StudioProjects/catholicprayerbook

# Initialize git
git init

# Create a .gitignore to exclude sensitive files
echo "# See .gitignore files are already in place" > .gitignore

# Add all files
git add .

# Commit
git commit -m "Initial commit: Catholic Prayers And Missal"

# Add remote (replace YOUR_USERNAME and REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push
git push -u origin main
```

**Important**: Make sure `android/key.properties` and `*.jks` files are in `.gitignore` before pushing!

## Quick Summary

1. Create GitHub repository
2. Upload `PRIVACY_POLICY.md` or create `index.html`
3. Enable GitHub Pages in Settings
4. Use the generated URL: `https://YOUR_USERNAME.github.io/REPO_NAME/`
5. Add this URL to your Play Store listing

Your privacy policy will be publicly accessible and compliant with app store requirements!

### 📝 Prerequisites

The prerequisites are the same. Make sure you have these ready:

1.  **Terraform CLI**: The latest version installed.
2.  **Render API Key**: [Create one here](https://www.google.com/search?q=https://dashboard.render.com/account/settings/api-keys) and export it as an environment variable:

    ```bash
    export RENDER_API_KEY="your_api_key_here"
    ```
    
3.  **Render Owner ID**: Find the `usr-...` or `tea-...` ID from your [Render Dashboard URL](https://dashboard.render.com).

-----

### 🚀 How to Run

The process is now interactive.

1.  **Initialize Terraform**:

    ```bash
    terraform init
    ```

2.  **Apply and Answer Prompts**: Run the apply command. Terraform will now stop and ask you to fill in each variable one by one.

    ```bash
    terraform apply
    ```

    You'll see an interactive session in your terminal like this:

    ```plaintext
    var.github_repo
      Enter the full GitHub repository URL to deploy

      Enter a value: https://github.com/your-username/your-repo

    var.service_name
      Enter a base name for the service (a number will be appended)

      Enter a value: my-flask-api

    var.start_command
      Enter the command to start your application (e.g., 'gunicorn app:app')

      Enter a value: gunicorn app:app

    var.render_owner_id
      Enter your Render user or team ID (starts with 'usr-' or 'tea-')

      Enter a value: usr-xxxxxxxxxxxxxxxxx

    var.deployment_count
      How many copies of the service do you want to deploy?

      Enter a value: 3

    var.user_provided_regions
      Enter a list of desired regions from: oregon, frankfurt, ohio, singapore

      Enter a value: ["oregon", "frankfurt", "singapore"]
    ```

    After you've entered all the values, Terraform will show you its plan. Type `yes` to proceed with the deployment.

#### ✅ Expected Output

Once the deployment is complete, you'll get a summary of all created services:

```
Apply complete! Resources: 4 added, 0 changed, 0 destroyed. (1 for shuffle, 3 for services)

Outputs:

deployment_summary = {
  "my-flask-api-1" = "Region: frankfurt, URL: https://my-flask-api-1.onrender.com"
  "my-flask-api-2" = "Region: singapore, URL: https://my-flask-api-2.onrender.com"
  "my-flask-api-3" = "Region: oregon, URL: https://my-flask-api-3.onrender.com"
}
```
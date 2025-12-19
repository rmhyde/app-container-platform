# Azure Container Apps

I was looking for a cheap way to host some tasks that I want to run (such as gathering data from my air source heat pump and weather data).  I came across the container apps from Azure.  It enables me to either run a web service OR on a schedule boot up and run jobs.

It enables me to connect to things like a keyvault for secrets 

## Aim

The aim of this repo was to provide a starting point for running some of my side projects in Azure.

This will create:

* Container App Environment
* Keyvault for secrets etc
* Storage Account (for mounted drives)

Then services I create will then use this platform.

I will also look at adding managed identies to deploy to the environment.

These will be based on repos tagged with azure-container-apps

## dotenv and set-env.sh

To store the state files I have added them to 

speed up testing you can create an `.env` file with the following:

```
GITHUB_TOKEN=<******>
ARM_CLIENT_ID=<******>
ARM_CLIENT_SECRET=<******>
ARM_SUBSCRIPTION_ID=<******>
ARM_TENANT_ID=<******>
TFSTATE_RESOURCE_GROUP_NAME=tfstate
TFSTATE_STORAGE_ACCOUNT_NAME=<storage-account-name>
TFSTATE_CONTAINER_NAME=tfstate
TFSTATE_KEY=capps-project.tfstate
```

Created a basic script to set these env variables and initialize terraform.

```
. ./set-env.sh
```

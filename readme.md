# Azure Container Apps

I was looking for a cheap way to host some tasks that I want to run (such as gathering data from my air source heat pump and weather data).  I came across the container apps from Azure.  It enables me to either run a web service OR on a schedule boot up and run jobs.

It enables me to connect to things like a keyvault for secrets 

## Aim

The aim of this repo was to provide a starting point for the infrastructure.  This will create a Azure Container Apps Environment and the other items linked to it:

* Keyvault for secrets etc
* Storage Account (for mounted drives)

Then services I can create will be able to just use this existing infrastructure
# AWS HA Multi-Tier Example
This project is a showcase for the [https://github.com/Tesselay/aws-ha-multi-tier](aws-ha-multi-tier) project using [https://github.com/podtato-head/podtato-head-app](podtato-head-app).

For further information look at the AWS side project documentation.

## The PodTatoHead Server
Podtato-head is a cloud-native application built to colorfully demonstrate delivery scenarios using different tools and services. This repository contains the PodTatoHead Application, it's manifest and a helm chart for easy deployment.

## Requirements

### AWS Account
The deployment requires the invoking user to be authenticated to AWS with `aws login`. For now the account requires administrator access.

### Fault Injection
The fault injection workflow requires a token to be added to [aws-ha-multi-tier/data/secrets.dev.json](aws-ha-multi-tier/data/secrets.dev.json). The token implementation itself is naive, there is no real structure enforced - a simple 16 bit hex token can be used.
```sh
openssl rand -hex 16
```

## Usage

To get a manual, run:
```sh
make help
```

To deploy the application whole, run:
```sh
make all
```

To teardown the resulting stack, run:
```sh
make teardown-all
```

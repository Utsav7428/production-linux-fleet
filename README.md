# Production Linux Fleet

A small DevOps project built to learn Docker, Docker Compose, Ansible, SSH-based server management, and application deployment.

## What I Built

I created a small Linux server fleet consisting of three Ubuntu containers:

- app01
- app02
- app03

Docker and Docker Compose are used to create and manage the Linux nodes.

Ansible running from WSL acts as the control node and manages the containers over SSH.

## Architecture

```text
WSL Ubuntu
    |
    | Ansible + SSH
    |
    +-------- app01
    |
    +-------- app02
    |
    +-------- app03
             |
             Python application

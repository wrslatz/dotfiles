# dotfiles

My dotfiles for my local environment setup

- [mise](https://mise.jdx.dev/) for managing system setup, dotfiles, and tools
- Zsh, [Oh My Zsh](https://ohmyz.sh/), and [Starship](https://starship.rs/) for shell and prompt

Currently not managed automatically:

- gpg keys and other secrets

## Usage

To setup a new machine, review and follow the instructions in [`setup.sh`](setup.sh).

## Development

Install the project dependencies:

```shell
mise install && mise run setup
```

[mise.toml](mise.toml) defines the tools and versions used by this project, as well as the tasks to run.

To verify changes to the project:

```shell
mise run verify
```

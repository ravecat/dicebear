# DiceBear

`dicebear` is an unofficial Elixir port of [DiceBear](https://www.dicebear.com)
for deterministic SVG avatar generation. It is meant for applications that need
stable placeholder or profile avatars from a seed without storing uploaded
images or calling a hosted avatar service.

This package is not affiliated with the upstream DiceBear project.

## Purpose

Use `dicebear` when an Elixir or Phoenix project needs avatars that are:

- deterministic: the same seed and options produce the same avatar;
- local: generation runs inside the application runtime;
- style-aware: each avatar style can expose its own options and license notes.

## Installation

Add the package to your Mix dependencies:

```elixir
def deps do
  [
    {:dicebear, "~> 0.1.0"}
  ]
end
```

Then fetch dependencies:

```sh
mix deps.get
```

## Development

Required dependencies:

- Elixir `>= 1.12.0 and < 2.0.0`

Recommended:

<details>
<summary>Prepare Nix environment</summary>

Official docs:

- [Nix installation](https://nixos.org/download/)
- [Nix flakes](https://nix.dev/concepts/flakes)
- [direnv installation](https://direnv.net/docs/installation.html)
- [direnv shell hook](https://direnv.net/docs/hook.html)
- [nix-direnv](https://github.com/nix-community/nix-direnv)

Linux multi-user Nix install:

```sh
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
```

Enable flakes:

```sh
mkdir -p ~/.config/nix
printf "experimental-features = nix-command flakes\n" >> ~/.config/nix/nix.conf
```

Optional direnv and nix-direnv setup through Nix:

```sh
nix profile install nixpkgs#direnv nixpkgs#nix-direnv
mkdir -p ~/.config/direnv
printf 'source $HOME/.nix-profile/share/nix-direnv/direnvrc\n' >> ~/.config/direnv/direnvrc
```

Add the direnv hook for your shell, then restart the shell. For bash:

```sh
printf 'eval "$(direnv hook bash)"\n' >> ~/.bashrc
```

For other shells, use the [direnv hook docs](https://direnv.net/docs/hook.html).

</details>

<br>

- Enter the environment with `nix develop`, or run `direnv allow` once and let
  direnv load it automatically.
- The flake provides Erlang/OTP, Elixir, Just, and project-local Mix, Hex, and
  Rebar cache paths.

Manual setup:

- Install and configure a supported Elixir version manually.
- Install Just when running repository commands outside the Nix shell.

Local development variables can be placed in `envs/.env`. Use
`envs/.env.example` as the template.

## Configuration

| Key           | Production required? | Purpose                                            |
| ------------- | -------------------- | -------------------------------------------------- |
| `HEX_API_KEY` | No                   | Required only when publishing the package to Hex. |

## Commands

| Command                | Purpose                                      |
| ---------------------- | -------------------------------------------- |
| `just setup`           | Install local Hex and fetch Mix dependencies. |
| `just format`          | Format Elixir source files.                  |
| `just test`            | Run the ExUnit test suite.                   |
| `just check`           | Run formatting, Credo, compile, and tests.   |
| `just publish-dry-run` | Build and unpack the Hex package without publishing. |
| `just publish`         | Publish the package to Hex.                  |

## Stack

| Area                    | Version source file          |
| ----------------------- | ---------------------------- |
| Package metadata        | [mix.exs](mix.exs)           |
| Development environment | [flake.nix](flake.nix)       |

## License

Package code is licensed under the [BSD 2-Clause License](LICENSE.md). Avatar
style modules keep their upstream license notices where required.

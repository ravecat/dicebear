defmodule DiceBear.MixProject do
  use Mix.Project

  @version "0.1.0"

  def project do
    [
      app: :dicebear,
      version: @version,
      name: "DiceBear",
      description: description(),
      source_url: "https://github.com/ravecat/dicebear",
      homepage_url: "https://github.com/ravecat/dicebear",
      package: package(),
      elixir: ">= 1.12.0 and < 2.0.0",
      docs: docs(),
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  defp description do
    "Unofficial Elixir port of DiceBear for deterministic SVG avatar generation."
  end

  defp package do
    [
      description: description(),
      licenses: ["BSD-2-Clause"],
      files: [
        "lib",
        ".formatter.exs",
        "mix.exs",
        "README.md",
        "LICENSE.md",
        "CHANGELOG.md"
      ],
      maintainers: ["ravecat"],
      links: %{
        "GitHub" => "https://github.com/ravecat/dicebear",
        "DiceBear" => "https://www.dicebear.com"
      }
    ]
  end

  defp docs do
    [
      source_ref: @version,
      main: "readme",
      extras: ["README.md", "CHANGELOG.md", "LICENSE.md"]
    ]
  end

  def application do
    [
      extra_applications: []
    ]
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end
end

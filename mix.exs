defmodule Vastlint.MixProject do
  use Mix.Project

  @version "0.17.0"
  @source_url "https://github.com/aleksUIX/vastlint-erlang"

  def project do
    [
      app: :vastlint,
      version: @version,
      elixir: "~> 1.14",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      package: package(),
      description: description(),
      docs: docs(),
      name: "Vastlint",
      source_url: @source_url,
      aliases: aliases()
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  def application do
    test_apps = if Mix.env() == :test, do: [:eunit, :common_test], else: []
    [extra_applications: [:logger] ++ test_apps]
  end

  defp deps do
    [
      {:rustler_precompiled, "~> 0.8"},
      {:rustler, ">= 0.0.0", runtime: false, optional: true},
      # Dev / test only
      {:ex_doc, "~> 0.34", only: :dev, runtime: false},
      {:benchee, "~> 1.3", only: :dev, runtime: false},
      {:benchee_html, "~> 1.0", only: :dev, runtime: false},
      {:stream_data, "~> 1.0", only: :test}
    ]
  end

  defp description do
    """
    High-performance VAST XML linter for Elixir and Erlang.

    Validates VAST 2.0 through 4.4, VMAP and DAAST XML, including VAST 4.4.1
    inline SIMID HTML. Ships precompiled Rustler NIFs for major platforms with a
    source-build fallback when needed.
    """
  end

  defp package do
    [
      name: "vastlint",
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => @source_url,
        "vastlint.org" => "https://vastlint.org",
        "Changelog" => "#{@source_url}/releases"
      },
      files: ~w(
        lib src native
        mix.exs README.md CHANGELOG.md LICENSE NOTICE engine-release.json
        checksum-vastlint_nif.exs
      )
    ]
  end

  defp docs do
    [
      main: "Vastlint",
      source_url: @source_url,
      extras: ["README.md", "CHANGELOG.md", "LICENSE"],
      groups_for_modules: [
        Internals: [~r/:vastlint_nif/]
      ]
    ]
  end

  defp aliases do
    [
      bench: ["run bench/vastlint_bench.exs"]
    ]
  end
end

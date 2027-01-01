defmodule ElixirApiCore.RepoConfigTest do
  use ExUnit.Case, async: true

  alias Ecto.Repo.Supervisor, as: RepoSupervisor
  alias ElixirApiCore.Repo

  @base "postgresql://user:p%40ss@db.example.com/app"

  defp config(url) do
    {:ok, config} = RepoSupervisor.init_config(:runtime, Repo, :elixir_api_core, url: url)
    config
  end

  test "a Neon connection string gives Postgrex the channel binding it accepts" do
    config = config(@base <> "?sslmode=require&channel_binding=require")

    assert config[:channel_binding] == :require
    assert config[:sslmode] == "require"
    assert config[:hostname] == "db.example.com"
    assert config[:username] == "user"
    assert config[:password] == "p@ss"
    assert config[:database] == "app"
  end

  test "channel binding works as the only parameter" do
    assert config(@base <> "?channel_binding=prefer")[:channel_binding] == :prefer
  end

  test "a URL without channel binding is left alone" do
    assert {:ok, [url: @base]} = Repo.init(:runtime, url: @base)
    refute Keyword.has_key?(config(@base <> "?sslmode=require"), :channel_binding)
  end
end

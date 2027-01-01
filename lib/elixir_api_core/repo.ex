defmodule ElixirApiCore.Repo do
  use Ecto.Repo,
    otp_app: :elixir_api_core,
    adapter: Ecto.Adapters.Postgres

  @channel_bindings %{"prefer" => :prefer, "require" => :require, "disable" => :disable}

  # Neon's connection strings end in `channel_binding=require`. Ecto passes URL parameters on as
  # strings, but Postgrex only accepts atoms here and refuses to connect, so move the setting out
  # of the URL and into the config.
  @impl true
  def init(_type, config) do
    with url when is_binary(url) <- config[:url],
         %URI{query: query} = uri when is_binary(query) <- URI.parse(url),
         {[{_, value} | _], rest} <-
           query
           |> URI.query_decoder()
           |> Enum.split_with(fn {key, _} -> key == "channel_binding" end),
         {:ok, binding} <- Map.fetch(@channel_bindings, value) do
      query = if rest == [], do: nil, else: URI.encode_query(rest)
      url = URI.to_string(%{uri | query: query})
      {:ok, config |> Keyword.put(:url, url) |> Keyword.put(:channel_binding, binding)}
    else
      _ -> {:ok, config}
    end
  end
end

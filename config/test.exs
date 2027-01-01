import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :elixir_api_core, ElixirApiCore.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  port: String.to_integer(System.get_env("DATABASE_PORT", "5432")),
  database: "elixir_api_core_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :elixir_api_core, ElixirApiCoreWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "pVJOnFZKmwk4+zbSStV/mnpbUaG1JLMz3Cdc/DAMhzKVgk0tUVnoyKShjz/Q7v+K",
  server: false

# Use Oban testing mode
config :elixir_api_core, Oban, testing: :inline

# Swoosh test adapter — emails are captured, not sent. Use
# Swoosh.TestAssertions.assert_email_sent/1 in tests.
config :elixir_api_core, ElixirApiCore.Mailer, adapter: Swoosh.Adapters.Test

# Deterministic APP_URL/from-email for assertions
config :elixir_api_core, ElixirApiCore.Email,
  from_email: "noreply@test.local",
  app_url: "http://app.test.local"

# Use mock OAuth provider in tests
config :elixir_api_core, :oauth_provider, ElixirApiCore.Auth.MockOAuthProvider

# Allow all origins in test
config :cors_plug, origin: ["*"]

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true

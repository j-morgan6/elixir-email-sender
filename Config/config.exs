import Config

config :swoosh, :api_client, Swoosh.ApiClient.Finch

config :spike_email, SpikeEmail.Mailer,
  adapter: SpikeEmail.Adapters.Resend,
  api_key: System.get_env("RESEND_API_KEY")

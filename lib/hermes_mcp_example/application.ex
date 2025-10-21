defmodule HermesMcpExample.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # Start the Hermes registry before MCP servers
      Hermes.Server.Registry,
      # Start the MCP server
      {HermesMcpExample.MCPServer, transport: :streamable_http},
      HermesMcpExampleWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:hermes_mcp_example, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: HermesMcpExample.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: HermesMcpExample.Finch},
      # Start a worker by calling: HermesMcpExample.Worker.start_link(arg)
      # {HermesMcpExample.Worker, arg},
      # Start to serve requests, typically the last entry
      HermesMcpExampleWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HermesMcpExample.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    HermesMcpExampleWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end

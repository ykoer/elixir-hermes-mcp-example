# Define a server with tools capabilities
defmodule HermesMcpExample.MCPServer do
  require Logger

  use Hermes.Server,
    name: "My Server",
    version: "1.0.0",
    capabilities: [:tools],
    transport: {:streamable_http, start: false}

  alias Hermes.Server.Response

  @impl true
  # this callback will be called when the
  # MCP initialize lifecycle completes
  def init(_client_info, frame) do
    {:ok, frame
      |> assign(counter: 0)
      |> register_tool("say_hello",
        input_schema: %{
          name: {:required, :string, max: 150, description: "the name to be greeted"}
        },
        annotations: %{read_only: true},
        description: "greets the user by name")
      |> register_tool("sum",
        input_schema: %{
          a: {:required, {:either, {:integer, :float}}, description: "first number"},
          b: {:required, {:either, {:integer, :float}}, description: "second number"}
        },
        annotations: %{read_only: true},
        description: "adds two numbers together") }
  end

  @impl true
  def handle_tool_call("say_hello", %{name: name}, frame) do
    Logger.info("Echo tool was called #{frame.assigns.counter + 1}")

    response = Response.tool() |> Response.text("Hello, #{name}!")
    {:reply, response, assign(frame, counter: frame.assigns.counter + 1)}
  end

  @impl true
  def handle_tool_call("sum", %{a: a, b: b}, frame) do
    Logger.info("Sum tool was called #{frame.assigns.counter + 1}")

    result = a + b
    response = Response.tool() |> Response.text("#{a} + #{b} = #{result}")
    {:reply, response, assign(frame, counter: frame.assigns.counter + 1)}
  end

end

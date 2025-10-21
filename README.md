# HermesMcpExample

## Starting the MCP Server

  * Run `mix setup` to install and setup dependencies
  * Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`


## Testing the MCP Server

1. **Start the server**: `mix phx.server`

2. **Connect via MCP Inspector**:
   - Open [MCP Inspector](https://modelcontextprotocol.io/docs/tools/inspector)
   - Configure connection:
     - Transport Type: **Streamable HTTP**
     - URL: `http://localhost:4000/mcp`
     - Connection Type: **Via Proxy**
   - Click **Connect**

3. **Test the tools**:
   - Navigate to **Tools** tab
   - Click **List Tools** to see available tools (`say_hello`, `sum`)
   - Select a tool, fill parameters, and click **Run Tool**

### Available Tools

- **say_hello** - Greets the user
- **sum** - Adds two numbers (integers or floats)

## Learn more

  * Official website: https://www.phoenixframework.org/
  * Guides: https://hexdocs.pm/phoenix/overview.html
  * Docs: https://hexdocs.pm/phoenix
  * Forum: https://elixirforum.com/c/phoenix-forum
  * Source: https://github.com/phoenixframework/phoenix

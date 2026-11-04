defmodule Nodeinfo.Adapter do
  @moduledoc """
  Contract for Nodeinfo module adapters
  """

  @callback base_url() :: String.t()
  def base_url() do
    adapter = Application.get_env(:nodeinfo, :adapter)
    adapter.base_url()
  end

  @callback gather_nodeinfo_data() :: Nodeinfo.t()
  def gather_nodeinfo_data() do
    adapter = Application.get_env(:nodeinfo, :adapter)
    adapter.gather_nodeinfo_data()
  end

  @doc "The URL of the actor that signs for the instance, which the link list names (FEP-2677), or `nil` for an adapter that has none."
  @callback application_actor_uri() :: String.t() | nil
  @optional_callbacks application_actor_uri: 0
  def application_actor_uri() do
    adapter = Application.get_env(:nodeinfo, :adapter)

    if Code.ensure_loaded?(adapter) and function_exported?(adapter, :application_actor_uri, 0),
      do: adapter.application_actor_uri()
  end
end

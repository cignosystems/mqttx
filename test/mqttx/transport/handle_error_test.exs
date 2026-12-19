defmodule MqttX.Transport.HandleErrorTest do
  use ExUnit.Case, async: true

  import ExUnit.CaptureLog

  alias MqttX.Transport.Handler

  test "an error before the connection was set up has nothing to clean up" do
    capture_log(fn ->
      assert {:shutdown, %{handler: nil}} = Handler.handle_error(:closed, %{handler: nil})
    end)
  end
end

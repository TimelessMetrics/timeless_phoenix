defmodule TimelessPhoenix.ApplicationTest do
  use ExUnit.Case, async: true

  test "signal apps are regular dependencies, not included applications" do
    application = TimelessPhoenix.MixProject.application()

    refute Keyword.has_key?(application, :included_applications)
  end
end

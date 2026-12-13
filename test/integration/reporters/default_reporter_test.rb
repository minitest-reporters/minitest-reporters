require_relative "../../test_helper"

module MinitestReportersTest
  class DefaultReporterTest < TestCase
    def test_skip_location_points_to_the_test
      helper = File.expand_path("../../test_helper", __dir__)
      fixture = File.expand_path("../../fixtures/sample_test.rb", __dir__)
      output = IO.popen([RbConfig.ruby, "-r#{helper}", fixture, "-n", "/test_skip/"], &:read)

      assert_match(/#test_skip \[.*sample_test\.rb:\d+\]/, output)
    end
  end
end

require_relative "../../test_helper"
require "stringio"

module MinitestReportersTest
  class HtmlReporterTest < TestCase
    def test_escapes_html_in_names_and_failure_messages
      name = "test_<a>"
      test = Minitest::Test.new(name)
      test.define_singleton_method(name) { flunk "message <b>" }
      result = test.run
      result.klass = "Suite <i>"

      reporter = Minitest::Reporters::HtmlReporter.new(:reports_dir => "test/tmp", :mode => :verbose)
      reporter.io = StringIO.new
      reporter.start
      reporter.record(result)
      reporter.report

      html = File.read("test/tmp/index.html")
      assert_includes html, "Suite &lt;i&gt;"
      assert_includes html, "test_&lt;a&gt;"
      assert_includes html, "message &lt;b&gt;"
    end
  end
end

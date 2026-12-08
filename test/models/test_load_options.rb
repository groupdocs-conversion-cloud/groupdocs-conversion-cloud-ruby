#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_load_options.rb">
#    Copyright (c) Aspose Pty Ltd
# </copyright>
# <summary>
#   Permission is hereby granted, free of charge, to any person obtaining a copy
#  of this software and associated documentation files (the "Software"), to deal
#  in the Software without restriction, including without limitation the rights
#  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
#  copies of the Software, and to permit persons to whom the Software is
#  furnished to do so, subject to the following conditions:
#
#  The above copyright notice and this permission notice shall be included in all
#  copies or substantial portions of the Software.
#
#  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
#  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
#  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
#  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
#  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
#  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
#  SOFTWARE.
# </summary>
# --------------------------------------------------------------------------------------------------------------------
#

module GroupDocsConversionCloud

  require "json"
  require "minitest/autorun"
  require_relative './../../lib/groupdocs_conversion_cloud'

  # Load options models unit tests (do not require a cloud connection)
  class TestLoadOptions < Minitest::Test

    def setup
      @client = ApiClient.new(Configuration.new("sid", "key"))
    end

    # Request body, as it is sent to the service
    def serialize(obj)
      JSON.parse(@client.object_to_http_body(obj))
    end

    def test_doc_lang_load_options
      options = DocLangLoadOptions.new
      options.format = "dclx"

      assert_equal({ "Format" => "dclx" }, serialize(options))
    end

    def test_svg_load_options
      options = SvgLoadOptions.new
      options.minimum_width = 1024
      options.minimum_height = 768
      options.crop_to_content_bounds = true
      options.skip_external_resources = false
      options.format = "svg"

      assert_equal({ "Format" => "svg", "MinimumWidth" => 1024, "MinimumHeight" => 768,
                     "CropToContentBounds" => true, "SkipExternalResources" => false }, serialize(options))
      assert options.valid?
    end

    def test_svg_load_options_in_settings
      load_options = SvgLoadOptions.new
      load_options.minimum_width = 1200
      settings = ConvertSettings.new
      settings.file_path = "Svg/sample.svg"
      settings.format = "png"
      settings.load_options = load_options

      assert_equal({ "MinimumWidth" => 1200 }, serialize(settings)["LoadOptions"])
    end

    def test_svg_load_options_deserialization
      options = SvgLoadOptions.new.build_from_hash(
        { minimumWidth: 1024, minimumHeight: 768, cropToContentBounds: true, skipExternalResources: false })

      assert_equal 1024, options.minimum_width
      assert_equal 768, options.minimum_height
      assert_equal true, options.crop_to_content_bounds
      assert_equal false, options.skip_external_resources
    end

    def test_cad_layout_scope
      options = CadLoadOptions.new
      options.layout_scope = "Model"
      assert_equal "Model", options.layout_scope
      assert_equal "Model", serialize(options)["LayoutScope"]

      # the service may return enum as a number
      options.layout_scope = "2"
      assert_equal "Layouts", options.layout_scope
      assert_equal "Layouts", CadLoadOptions.new.build_from_hash({ layoutScope: "Layouts" }).layout_scope

      assert_raises(ArgumentError) { options.layout_scope = "Paper" }
    end

    def test_email_merge_attachments_and_page_layout
      options = EmailLoadOptions.new
      options.merge_attachments = true
      options.page_layout = "ScaleToPageWidth"
      data = serialize(options)

      assert_equal true, data["MergeAttachments"]
      assert_equal "ScaleToPageWidth", data["PageLayout"]

      options.page_layout = "2"
      assert_equal "ScaleToPageHeight", options.page_layout
      assert_raises(ArgumentError) { options.page_layout = "FitToPage" }
    end

    def test_skip_external_resources
      [FinanceLoadOptions, ThreeDLoadOptions, SvgLoadOptions, WebLoadOptions].each do |model|
        options = model.new
        options.skip_external_resources = false
        assert_equal false, serialize(options)["SkipExternalResources"], model.name
        assert_equal false, model.new.build_from_hash({ skipExternalResources: false }).skip_external_resources, model.name
      end
    end

  end
end

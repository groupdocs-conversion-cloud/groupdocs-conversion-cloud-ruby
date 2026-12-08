#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_convert_options.rb">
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

  # Convert options models unit tests (do not require a cloud connection)
  class TestConvertOptions < Minitest::Test

    def setup
      @client = ApiClient.new(Configuration.new("sid", "key"))
    end

    # Request body, as it is sent to the service
    def serialize(obj)
      JSON.parse(@client.object_to_http_body(obj))
    end

    def test_doc_lang_convert_options
      options = DocLangConvertOptions.new
      options.include_locations = false
      options.include_page_images = true
      options.from_page = 1
      options.pages_count = 2

      assert_equal({ "FromPage" => 1, "PagesCount" => 2, "IncludeLocations" => false, "IncludePageImages" => true },
                   serialize(options))
      assert options.valid?
    end

    def test_doc_lang_convert_options_deserialization
      # the service responds with camelCase property names
      options = DocLangConvertOptions.new.build_from_hash({ includeLocations: false, includePageImages: true, fromPage: 1 })

      assert_equal false, options.include_locations
      assert_equal true, options.include_page_images
      assert_equal 1, options.from_page
    end

    def test_markdown_convert_options
      markdown_options = MarkdownConvertOptions.new
      markdown_options.export_images_as_base64 = false
      options = WordProcessingConvertOptions.new
      options.markdown_options = markdown_options
      settings = ConvertSettings.new
      settings.file_path = "WordProcessing/one-page.docx"
      settings.format = "md"
      settings.convert_options = options

      assert_equal({ "ExportImagesAsBase64" => false }, serialize(settings)["ConvertOptions"]["MarkdownOptions"])
      assert markdown_options.valid?
      refute MarkdownConvertOptions.new.valid?
    end

    def test_markdown_convert_options_deserialization
      options = WordProcessingConvertOptions.new.build_from_hash(
        { markdownOptions: { exportImagesAsBase64: false }, pdfRecognitionMode: "Flow" })

      assert_instance_of MarkdownConvertOptions, options.markdown_options
      assert_equal false, options.markdown_options.export_images_as_base64
      assert_equal "Flow", options.pdf_recognition_mode
    end

    def test_web_slide_show
      options = WebConvertOptions.new
      options.slide_show = true

      assert_equal true, serialize(options)["SlideShow"]
      assert_equal true, WebConvertOptions.new.build_from_hash({ slideShow: true }).slide_show
    end

    def test_new_options_in_constructor
      options = DocLangConvertOptions.new({ IncludeLocations: false, IncludePageImages: true })
      assert_equal false, options.include_locations
      assert_equal true, options.include_page_images

      assert_equal true, WebConvertOptions.new({ SlideShow: true }).slide_show
      assert_equal false, MarkdownConvertOptions.new({ ExportImagesAsBase64: false }).export_images_as_base64
    end

  end
end

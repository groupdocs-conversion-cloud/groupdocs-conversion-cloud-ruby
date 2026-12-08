 #
 # --------------------------------------------------------------------------------------------------------------------
 # <copyright company="Aspose Pty Ltd" file="web_load_options.rb">
 #   Copyright (c) Aspose Pty Ltd
 # </copyright>
 # <summary>
 #  Permission is hereby granted, free of charge, to any person obtaining a copy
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

require 'date'

module GroupDocsConversionCloud
  # Html document load options
  class WebLoadOptions

    # The format of input file, (\"docx\", for example). This field must be filled with correct input file format when using ConvertDirect method, which accept input file as binary stream, and, because of that, API can correctly handle LoadOptions. In regular conversion, the input file format taken from the input file name and this field ignored.
    attr_accessor :format

    # Enable or disable generation of page numbering in converted document. Default: false
    attr_accessor :page_numbering

    # The base path/url for the html
    attr_accessor :base_path

    # Get or sets the encoding to be used when loading the web document. If the property is null the encoding will be determined from document character set attribute
    attr_accessor :encoding

    # If true, external resources (remote URLs) referenced by the document are not loaded. Default: true in GroupDocs Cloud, false in the self-hosted service. Local files are never loaded, and remote resources only from public addresses.
    attr_accessor :skip_external_resources

    # Use pdf for the conversion. Default: false
    attr_accessor :use_pdf

    # Controls how HTML content is rendered. Default: AbsolutePositioning
    attr_accessor :rendering_mode
    attr_accessor :zoom

    # Specifies the page layout options when loading web documents
    attr_accessor :page_layout
    attr_accessor :custom_css_style
    class EnumAttributeValidator
      attr_reader :datatype
      attr_reader :allowable_values

      def initialize(datatype, allowable_values)
        @allowable_values = allowable_values.map do |value|
          case datatype.to_s
          when /Integer/i
            value.to_i
          when /Float/i
            value.to_f
          else
            value
          end
        end
      end

      def valid?(value)
        !value || allowable_values.include?(value)
      end
    end

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'format' => :'Format',
        :'page_numbering' => :'PageNumbering',
        :'base_path' => :'BasePath',
        :'encoding' => :'Encoding',
        :'skip_external_resources' => :'SkipExternalResources',
        :'use_pdf' => :'UsePdf',
        :'rendering_mode' => :'RenderingMode',
        :'zoom' => :'Zoom',
        :'page_layout' => :'PageLayout',
        :'custom_css_style' => :'CustomCssStyle'
      }
    end

    # Attribute type mapping.
    def self.swagger_types
      {
        :'format' => :'String',
        :'page_numbering' => :'BOOLEAN',
        :'base_path' => :'String',
        :'encoding' => :'String',
        :'skip_external_resources' => :'BOOLEAN',
        :'use_pdf' => :'BOOLEAN',
        :'rendering_mode' => :'String',
        :'zoom' => :'Integer',
        :'page_layout' => :'String',
        :'custom_css_style' => :'String'
      }
    end

    # Initializes the object
    # @param [Hash] attributes Model attributes in the form of hash
    def initialize(attributes = {})
      return unless attributes.is_a?(Hash)

      # convert string to symbol for hash key
      attributes = attributes.each_with_object({}) { |(k, v), h| h[k.to_sym] = v }

      if attributes.key?(:'Format')
        self.format = attributes[:'Format']
      end

      if attributes.key?(:'PageNumbering')
        self.page_numbering = attributes[:'PageNumbering']
      end

      if attributes.key?(:'BasePath')
        self.base_path = attributes[:'BasePath']
      end

      if attributes.key?(:'Encoding')
        self.encoding = attributes[:'Encoding']
      end

      if attributes.key?(:'SkipExternalResources')
        self.skip_external_resources = attributes[:'SkipExternalResources']
      end

      if attributes.key?(:'UsePdf')
        self.use_pdf = attributes[:'UsePdf']
      end

      if attributes.key?(:'RenderingMode')
        self.rendering_mode = attributes[:'RenderingMode']
      end

      if attributes.key?(:'Zoom')
        self.zoom = attributes[:'Zoom']
      end

      if attributes.key?(:'PageLayout')
        self.page_layout = attributes[:'PageLayout']
      end

      if attributes.key?(:'CustomCssStyle')
        self.custom_css_style = attributes[:'CustomCssStyle']
      end

    end

    # Show invalid properties with the reasons. Usually used together with valid?
    # @return Array for valid properies with the reasons
    def list_invalid_properties
      invalid_properties = []
      if @page_numbering.nil?
        invalid_properties.push("invalid value for 'page_numbering', page_numbering cannot be nil.")
      end

      if @skip_external_resources.nil?
        invalid_properties.push("invalid value for 'skip_external_resources', skip_external_resources cannot be nil.")
      end

      if @use_pdf.nil?
        invalid_properties.push("invalid value for 'use_pdf', use_pdf cannot be nil.")
      end

      if @rendering_mode.nil?
        invalid_properties.push("invalid value for 'rendering_mode', rendering_mode cannot be nil.")
      end

      if @zoom.nil?
        invalid_properties.push("invalid value for 'zoom', zoom cannot be nil.")
      end

      if @page_layout.nil?
        invalid_properties.push("invalid value for 'page_layout', page_layout cannot be nil.")
      end

      return invalid_properties
    end

    # Check to see if the all the properties in the model are valid
    # @return true if the model is valid
    def valid?
      return false if @page_numbering.nil?
      return false if @skip_external_resources.nil?
      return false if @use_pdf.nil?
      return false if @rendering_mode.nil?
      rendering_mode_validator = EnumAttributeValidator.new('String', ["Flow", "AbsolutePositioning"])
      return false unless rendering_mode_validator.valid?(@rendering_mode)
      return false if @zoom.nil?
      return false if @page_layout.nil?
      page_layout_validator = EnumAttributeValidator.new('String', ["None", "ScaleToPageWidth", "ScaleToPageHeight"])
      return false unless page_layout_validator.valid?(@page_layout)
      return true
    end

    # Custom attribute writer method checking allowed values (enum).
    # @param [Object] rendering_mode Object to be assigned
    def rendering_mode=(rendering_mode)
      validator = EnumAttributeValidator.new('String', ["Flow", "AbsolutePositioning"])
      if rendering_mode.to_i == 0
        unless validator.valid?(rendering_mode)
          raise ArgumentError, "invalid value for 'rendering_mode', must be one of #{validator.allowable_values}."
        end
        @rendering_mode = rendering_mode
      else
        @rendering_mode = validator.allowable_values[rendering_mode.to_i]
      end
    end

    # Custom attribute writer method checking allowed values (enum).
    # @param [Object] page_layout Object to be assigned
    def page_layout=(page_layout)
      validator = EnumAttributeValidator.new('String', ["None", "ScaleToPageWidth", "ScaleToPageHeight"])
      if page_layout.to_i == 0
        unless validator.valid?(page_layout)
          raise ArgumentError, "invalid value for 'page_layout', must be one of #{validator.allowable_values}."
        end
        @page_layout = page_layout
      else
        @page_layout = validator.allowable_values[page_layout.to_i]
      end
    end

    # Checks equality by comparing each attribute.
    # @param [Object] Object to be compared
    def ==(other)
      return true if self.equal?(other)
      self.class == other.class &&
          format == other.format &&
          page_numbering == other.page_numbering &&
          base_path == other.base_path &&
          encoding == other.encoding &&
          skip_external_resources == other.skip_external_resources &&
          use_pdf == other.use_pdf &&
          rendering_mode == other.rendering_mode &&
          zoom == other.zoom &&
          page_layout == other.page_layout &&
          custom_css_style == other.custom_css_style
    end

    # @see the `==` method
    # @param [Object] Object to be compared
    def eql?(other)
      self == other
    end

    # Calculates hash code according to all attributes.
    # @return [Fixnum] Hash code
    def hash
      [format, page_numbering, base_path, encoding, skip_external_resources, use_pdf, rendering_mode, zoom, page_layout, custom_css_style].hash
    end

    # Downcases first letter.
    # @return downcased string
    def uncap(str)
      str[0, 1].downcase + str[1..-1]
    end

    # Builds the object from hash
    # @param [Hash] attributes Model attributes in the form of hash
    # @return [Object] Returns the model itself
    def build_from_hash(attributes)
      return nil unless attributes.is_a?(Hash)
      self.class.swagger_types.each_pair do |key, type|
        pname = uncap(self.class.attribute_map[key]).intern
        value = attributes[pname]
        if type =~ /\AArray<(.*)>/i
          # check to ensure the input is an array given that the the attribute
          # is documented as an array but the input is not                    
          if value.is_a?(Array)
            self.send("#{key}=", value.map { |v| _deserialize($1, v) })
          end
        elsif !value.nil?
          self.send("#{key}=", _deserialize(type, value))
        end
        # or else data not found in attributes(hash), not an issue as the data can be optional
      end

      self
    end

    # Deserializes the data based on type
    # @param string type Data type
    # @param string value Value to be deserialized
    # @return [Object] Deserialized data
    def _deserialize(type, value)
      case type.to_sym
      when :DateTime
        Date.parse value
      when :Date
        Date.parse value
      when :String
        value.to_s
      when :Integer
        value.to_i
      when :Float
        value.to_f
      when :BOOLEAN
        if value.to_s =~ /\A(true|t|yes|y|1)\z/i
          true
        else
          false
        end
      when :Object
        # generic object (usually a Hash), return directly
        value
      when /\AArray<(?<inner_type>.+)>\z/
        inner_type = Regexp.last_match[:inner_type]
        value.map { |v| _deserialize(inner_type, v) }
      when /\AHash<(?<k_type>.+?), (?<v_type>.+)>\z/
        k_type = Regexp.last_match[:k_type]
        v_type = Regexp.last_match[:v_type]
        {}.tap do |hash|
          value.each do |k, v|
            hash[_deserialize(k_type, k)] = _deserialize(v_type, v)
          end
        end
      else
      # model
        temp_model = GroupDocsConversionCloud.const_get(type).new
        temp_model.build_from_hash(value)
      end
    end

    # Returns the string representation of the object
    # @return [String] String presentation of the object
    def to_s
      to_hash.to_s
    end

    # to_body is an alias to to_hash (backward compatibility)
    # @return [Hash] Returns the object in the form of hash
    def to_body
      to_hash
    end

    # Returns the object in the form of hash
    # @return [Hash] Returns the object in the form of hash
    def to_hash
      hash = {}
      self.class.attribute_map.each_pair do |attr, param|
        value = self.send(attr)
        next if value.nil?
        hash[param] = _to_hash(value)
      end
      hash
    end

    # Outputs non-array value in the form of hash
    # For object, use to_hash. Otherwise, just return the value
    # @param [Object] value Any valid value
    # @return [Hash] Returns the value in the form of hash
    def _to_hash(value)
      if value.is_a?(Array)
        value.compact.map { |v| _to_hash(v) }
      elsif value.is_a?(Hash)
        {}.tap do |hash|
          value.each { |k, v| hash[k] = _to_hash(v) }
        end
      elsif value.respond_to? :to_hash
        value.to_hash
      else
        value
      end
    end

  end

end

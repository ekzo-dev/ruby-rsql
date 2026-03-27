require_relative 'rsql_parser/parser'

# Main module
module RsqlParser
  # Parse string to structures.
  def self.parse(str)
    parser = RsqlParser::Parser.new
    parser.parse(str)
  end
end

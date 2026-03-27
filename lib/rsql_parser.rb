require_relative 'rsql_parser/parser'

module RsqlParser
  # Parse string to AST nodes
  def self.parse(str)
    parser = RsqlParser::Parser.new
    parser.parse(str)
  end
end

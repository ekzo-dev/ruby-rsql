require "rake/testtask"

Rake::TestTask.new(:test) do |t|
  t.libs << "lib"
  t.test_files = FileList["test/**/*_test.rb", "test/**/test_*.rb"]
  t.verbose = false
end

LEX_INPUT  = "lib/rsql_parser/lexer.rex"
LEX_OUTPUT = "lib/rsql_parser/lexer.rex.rb"

file LEX_OUTPUT => LEX_INPUT do
  ruby <<~RUBY
    -roedipus_lex -e "
      lex = OedipusLex.new
      lex.parse_file('#{LEX_INPUT}')
      File.write('#{LEX_OUTPUT}', lex.generate)
    "
  RUBY
  puts "Generated #{LEX_OUTPUT}"
end

desc "Regenerate #{LEX_OUTPUT} from #{LEX_INPUT}"
task :lexer => LEX_OUTPUT

PARSER_INPUT  = "lib/rsql_parser/parser.y"
PARSER_OUTPUT = "lib/rsql_parser/parser.rb"

file PARSER_OUTPUT => PARSER_INPUT do
  sh "racc #{PARSER_INPUT} -o #{PARSER_OUTPUT}"
  puts "Generated #{PARSER_OUTPUT}"
end

desc "Regenerate #{PARSER_OUTPUT} from #{PARSER_INPUT}"
task :parser => PARSER_OUTPUT

desc "Regenerate lexer and parser from their source files"
task :generate => [:lexer, :parser]

task default: :test

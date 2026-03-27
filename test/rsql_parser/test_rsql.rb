gem 'minitest'
require 'minitest/autorun'
require 'rsql_parser'

module TestRsqlParser; end

class TestRsqlParser::TestRsql < Minitest::Test
  def test_basic_expressions
    {
      'name=="Kill Bill";year=gt=2003' => {
        type: :COMBINATION,
        operator: :AND,
        lhs: { type: :CONSTRAINT, selector: 'name', comparison: '==', argument: 'Kill Bill' },
        rhs: { type: :CONSTRAINT, selector: 'year', comparison: '=gt=', argument: '2003' },
      },
      'name=="Kill;nam \'\'e=gt=Bill";year=gt=2003' => {
        type: :COMBINATION,
        operator: :AND,
        lhs: { type: :CONSTRAINT, selector: 'name', comparison: '==', argument: 'Kill;nam \'\'e=gt=Bill' },
        rhs: { type: :CONSTRAINT, selector: 'year', comparison: '=gt=', argument: '2003' },
      },
      'name==\'Kill;"name"=gt=Bill\',year=gt=2003' => {
        type: :COMBINATION,
        operator: :OR,
        lhs: { type: :CONSTRAINT, selector: 'name', comparison: '==', argument: 'Kill;"name"=gt=Bill' },
        rhs: { type: :CONSTRAINT, selector: 'year', comparison: '=gt=', argument: '2003' },
      },
      "name=in=('sci-fi','action');year=gt=2003" => {
        type: :COMBINATION,
        operator: :AND,
        lhs: { type: :CONSTRAINT, selector: 'name', comparison: '=in=', argument: [ 'sci-fi', 'action' ] },
        rhs: { type: :CONSTRAINT, selector: 'year', comparison: '=gt=', argument: '2003' },
      },
      'name=in="test \' \" name"' => {
        type: :CONSTRAINT,
        selector: 'name' ,
        comparison: '=in=',
        argument: 'test \' " name',
      }
    }.each do |key, output|
      assert_equal(RsqlParser.parse(key.to_s), output)
    end
  end

  def test_keyword_operators
    and_result = {
      type: :COMBINATION,
      operator: :AND,
      lhs: { type: :CONSTRAINT, selector: 'col', comparison: '==', argument: 'a' },
      rhs: { type: :CONSTRAINT, selector: 'col2', comparison: '==', argument: 'b' },
    }
    or_result = {
      type: :COMBINATION,
      operator: :OR,
      lhs: { type: :CONSTRAINT, selector: 'col', comparison: '==', argument: 'a' },
      rhs: { type: :CONSTRAINT, selector: 'col2', comparison: '==', argument: 'b' },
    }

    {
      'col==a and col2==b'   => and_result,
      'col==a AND col2==b'   => and_result,
      'col==a or col2==b'    => or_result,
      'col==a OR col2==b'    => or_result,
      'col==a;col2==b'       => and_result,
      'col==a,col2==b'       => or_result,
    }.each do |key, output|
      assert_equal(RsqlParser.parse(key.to_s), output)
    end
  end

  def test_comparison_operators
    {
      'col>1'   => { type: :CONSTRAINT, selector: 'col', comparison: '>',  argument: '1' },
      'col>=1'  => { type: :CONSTRAINT, selector: 'col', comparison: '>=', argument: '1' },
      'col<1'   => { type: :CONSTRAINT, selector: 'col', comparison: '<',  argument: '1' },
      'col<=1'  => { type: :CONSTRAINT, selector: 'col', comparison: '<=', argument: '1' },
      'col!=1'  => { type: :CONSTRAINT, selector: 'col', comparison: '!=', argument: '1' },
    }.each do |key, output|
      assert_equal(RsqlParser.parse(key.to_s), output)
    end
  end
end
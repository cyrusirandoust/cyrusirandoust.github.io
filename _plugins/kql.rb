require 'rouge'

module Rouge
  module Lexers
    class KQL < RegexLexer
      title 'Kusto Query Language'
      tag 'kql'
      aliases 'kusto', 'KQL', 'Kusto', 'KUSTO'

      state :root do
        rule %r{\s+}, Text
        rule %r{//.*}, Comment::Single
        rule %r{[hH]?```.*?```}m, Str::Heredoc
        rule %r{[hH]?@"(?:""|[^"\n])*"|[hH]?@'(?:''|[^'\n])*'}, Str
        rule %r{[hH]?"(?:\\.|[^"\\\n])*"|[hH]?'(?:\\.|[^'\\\n])*'}, Str

        rule %r{0x[\da-f]+\b}i, Num::Hex
        rule %r{(?:\d+(?:\.\d+)?|\.\d+)(?:e[+-]?\d+)?
                 (?:d|h|m|s|ms|days?|hours?|minutes?|seconds?|milliseconds?|microseconds?|ticks?)?\b}ix, Num
        rule %r{(?:true|false|null)\b}i, Keyword::Constant
        rule %r{\$(?:left|right|table)\b}i, Name::Variable

        # These can be either pipeline operators or function calls.
        rule %r{(?:count|range)(?=\s*\()}i, Name::Function
        rule %r{(?:
          let|set|declare|query_parameters|as|by|on|kind|asc|desc|with|of|
          where|filter|extend|project(?:-away|-keep|-rename|-reorder)?|
          summarize|distinct|join|lookup|union|search|find|count|take|limit|
          sort|order|top|sample|evaluate|invoke|render|range|from|to|step|
          parse(?:-where)?|mv-expand|mv-apply|make-series|serialize|partition|
          scan|fork|print|getschema|datatable|externaldata
        )\b}ix, Keyword
        rule %r{!?(?:in|has(?:_any|_all|prefix|suffix)?|contains|startswith|endswith|
                 matches|regex|between|and|or)(?:_cs)?\b~?}ix, Operator::Word
        rule %r{[a-z_]\w*(?=\s*\()}i, Name::Function
        rule %r{[a-z_]\w*}i, Name
        rule %r{==|!=|=~|!~|<=|>=|\.\.|[|=<>+*/%!-]}, Operator
        rule %r{[;:(),.\[\]{}]}, Punctuation
        rule %r{.}, Text
      end
    end
  end
end

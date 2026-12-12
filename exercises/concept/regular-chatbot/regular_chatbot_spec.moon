Chatbot = require 'regular_chatbot'

describe 'regular-chatbot', ->
  describe '1. Recognise a command', ->
    it 'accepts a message that starts with Chatbot', ->
      assert.is_true Chatbot.is_command 'Chatbot, do you understand this?'

    it 'ignores letter case', ->
      assert.is_true Chatbot.is_command 'CHATBOT, can you hear me?'
      assert.is_true Chatbot.is_command 'chAtbOt help'

    it 'accepts the word on its own', ->
      assert.is_true Chatbot.is_command 'Chatbot'

    it 'accepts punctuation after the word', ->
      assert.is_true Chatbot.is_command 'Chatbot!'

    it 'rejects Chatbot later in the message', ->
      assert.is_false Chatbot.is_command 'Hey Chatbot, what is the weather?'

    it 'rejects a longer word', ->
      assert.is_false Chatbot.is_command 'Chatbots are everywhere'
      assert.is_false Chatbot.is_command 'CHATBOTS ARE EVERYWHERE'

    it 'rejects an unrelated message', ->
      assert.is_false Chatbot.is_command 'Good morning'

  describe '2. Remove the encrypted emoji', ->
    it 'removes one code and keeps the spaces around it', ->
      result = Chatbot.remove_emoji 'Hello emoji2134 there'
      assert.are.equal 'Hello  there', result

    it 'removes every code', ->
      result = Chatbot.remove_emoji 'emoji5321 How about emoji8921 ?'
      assert.are.equal ' How about  ?', result

    it 'leaves the word emoji without a number', ->
      result = Chatbot.remove_emoji 'I like emoji a lot'
      assert.are.equal 'I like emoji a lot', result

    it 'returns only the message, not a count', ->
      assert.are.equal 1, select '#', Chatbot.remove_emoji 'emoji1'

  describe '3. Check a phone number', ->
    thanks = 'Thanks! You can now download me to your phone.'
    oops = (number) -> "Oops, it seems like I can't reach out to #{number}"

    it 'accepts a correctly formatted number', ->
      assert.are.equal thanks, Chatbot.check_phone_number '(+34) 643-876-459'

    it 'rejects a number without a country code', ->
      number = '322-787-654'
      assert.are.equal oops(number), Chatbot.check_phone_number number

    it 'rejects groups of the wrong length', ->
      for number in *{'(+3) 643-876-459', '(+34) 6433-876-459', '(+34) 643-87-459'}
        assert.are.equal oops(number), Chatbot.check_phone_number number

    it 'rejects extra text after the number', ->
      number = '(+34) 643-876-4590'
      assert.are.equal oops(number), Chatbot.check_phone_number number

    it 'rejects extra text before the number', ->
      number = 'call (+34) 643-876-459'
      assert.are.equal oops(number), Chatbot.check_phone_number number

    it 'rejects letters in place of digits', ->
      number = '(+ab) cde-fgh-ijk'
      assert.are.equal oops(number), Chatbot.check_phone_number number

    it 'rejects missing or different separators', ->
      for number in *{'(+34)643-876-459', '(+34) 643 876 459', '+34 643-876-459'}
        assert.are.equal oops(number), Chatbot.check_phone_number number

  describe '4. Find the websites', ->
    it 'finds one domain', ->
      result = Chatbot.find_domains 'You can find more on youtube.com today'
      assert.are.same {'youtube.com'}, result

    it 'finds several domains in order', ->
      result = Chatbot.find_domains 'I read exercism.org and developer.mozilla.org, then ts39.es'
      assert.are.same {'exercism.org', 'developer.mozilla.org', 'ts39.es'}, result

    it 'leaves out the full stop at the end of a sentence', ->
      result = Chatbot.find_domains 'Go to moonscript.org.'
      assert.are.same {'moonscript.org'}, result

    it 'returns an empty table when there are none', ->
      assert.are.same {}, Chatbot.find_domains 'No links here. Sorry.'

  describe '5. Greet the user', ->
    it 'puts the first name first', ->
      assert.are.equal 'Nice to meet you, John Smith', Chatbot.greet 'Smith, John'

    it 'greets another user', ->
      assert.are.equal 'Nice to meet you, Ada Lovelace', Chatbot.greet 'Lovelace, Ada'

    it 'returns nil without a comma', ->
      assert.is_nil Chatbot.greet 'John Smith'

    it 'returns nil when more text follows', ->
      assert.is_nil Chatbot.greet 'Smith, John Paul'

    it 'returns nil without exactly one space after the comma', ->
      assert.is_nil Chatbot.greet 'Smith,John'
      assert.is_nil Chatbot.greet 'Smith,  John'

    it 'returns nil when a name is not all letters', ->
      assert.is_nil Chatbot.greet 'Sm1th, John'

  describe '6. Split a line of values', ->
    it 'splits fields at commas', ->
      assert.are.same {'red', 'green', 'blue'}, Chatbot.split_csv 'red,green,blue'

    it 'keeps spaces inside fields', ->
      assert.are.same {'ice cream', ' tea'}, Chatbot.split_csv 'ice cream, tea'

    it 'keeps empty fields', ->
      assert.are.same {'a', '', 'b', ''}, Chatbot.split_csv 'a,,b,'

    it 'gives one empty field for an empty line', ->
      assert.are.same {''}, Chatbot.split_csv ''

  describe '7. Read a duration', ->
    it 'reads seconds', ->
      assert.are.equal 45, Chatbot.parse_duration '45s'

    it 'reads minutes and hours', ->
      assert.are.equal 600, Chatbot.parse_duration '10m'
      assert.are.equal 7200, Chatbot.parse_duration '2h'

    it 'adds up several parts', ->
      assert.are.equal 5405, Chatbot.parse_duration '1h 30m 5s'

    it 'returns nil for an unknown unit', ->
      assert.is_nil Chatbot.parse_duration '3d'

    it 'returns nil when any part is wrong', ->
      assert.is_nil Chatbot.parse_duration '1h soon'

    it 'returns nil for an empty string', ->
      assert.is_nil Chatbot.parse_duration ''

    it 'returns nil unless parts are separated by single spaces', ->
      for text in *{'1h30m', '1h  30m', '1h ', ' 1h'}
        assert.is_nil Chatbot.parse_duration text

  describe '8. Check the brackets', ->
    it 'accepts a message without brackets', ->
      assert.is_true Chatbot.is_balanced 'see you soon'

    it 'accepts an empty message', ->
      assert.is_true Chatbot.is_balanced ''

    it 'accepts nested and repeated brackets', ->
      assert.is_true Chatbot.is_balanced 'a (b (c) d) e (f)'

    it 'accepts deeply nested brackets', ->
      assert.is_true Chatbot.is_balanced '((((((hi))))))'

    it 'accepts several groups inside another', ->
      assert.is_true Chatbot.is_balanced '((a) (b))'

    it 'rejects a missing closing bracket', ->
      assert.is_false Chatbot.is_balanced 'a (b (c) d'

    it 'rejects a missing opening bracket', ->
      assert.is_false Chatbot.is_balanced 'a b) c'

    it 'rejects brackets in the wrong order', ->
      assert.is_false Chatbot.is_balanced ') then ('

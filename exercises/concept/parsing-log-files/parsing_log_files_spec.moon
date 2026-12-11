LogParser = require 'parsing_log_files'

describe 'parsing-log-files', ->
  describe '1. Check for a valid log line', ->
    it 'accepts every known level', ->
      for level in *{'TRC', 'DBG', 'INF', 'WRN', 'ERR', 'FTL'}
        assert.is_true LogParser.is_valid_line "[#{level}] message"

    it 'rejects an unknown level', ->
      assert.is_false LogParser.is_valid_line '[BOO] message'

    it 'rejects a level that is not at the start', ->
      assert.is_false LogParser.is_valid_line 'message [ERR]'

    it 'rejects a level without brackets', ->
      assert.is_false LogParser.is_valid_line 'ERR message'

    it 'rejects a lowercase level', ->
      assert.is_false LogParser.is_valid_line '[err] message'

    it 'rejects extra letters inside the brackets', ->
      assert.is_false LogParser.is_valid_line '[ERROR] message'

  describe '2. Find the user\'s name', ->
    it 'finds the name after User', ->
      assert.are.equal 'alice99', LogParser.find_user '[INF] User alice99 logged in'

    it 'allows several spaces before the name', ->
      assert.are.equal 'bob', LogParser.find_user '[INF] User    bob logged out'

    it 'keeps punctuation that is part of the name', ->
      assert.are.equal 'mary.o-neil', LogParser.find_user '[WRN] User mary.o-neil locked'

    it 'finds a name at the end of the line', ->
      assert.are.equal 'carol', LogParser.find_user '[ERR] Unknown User carol'

    it 'returns nil when no user is mentioned', ->
      assert.is_nil LogParser.find_user '[INF] Server started'

    it 'requires a space after User', ->
      assert.is_nil LogParser.find_user '[INF] Username changed'

  describe '3. Collect the fields', ->
    it 'collects a single field', ->
      assert.are.same {status: '200'}, LogParser.extract_fields '[INF] status=200'

    it 'collects several fields', ->
      result = LogParser.extract_fields '[INF] request done status=200 time=35ms user=dee'
      assert.are.same {status: '200', time: '35ms', user: 'dee'}, result

    it 'leaves punctuation out of keys and values', ->
      result = LogParser.extract_fields '[INF] (status=200), time=35ms.'
      assert.are.same {status: '200', time: '35ms'}, result

    it 'returns an empty table when there are no fields', ->
      assert.are.same {}, LogParser.extract_fields '[INF] nothing to report'

  describe '4. Read the context tag', ->
    it 'reads a simple tag', ->
      assert.are.equal 'auth', LogParser.context_tag '[INF] {auth} ok'

    it 'keeps nested braces', ->
      assert.are.equal 'db{pool{3}}', LogParser.context_tag '[ERR] {db{pool{3}}} timeout'

    it 'reads only the first tag', ->
      assert.are.equal 'one', LogParser.context_tag '[ERR] {one} then {two}'

    it 'reads an empty tag', ->
      assert.are.equal '', LogParser.context_tag '[ERR] {} timeout'

    it 'returns nil when there is no tag', ->
      assert.is_nil LogParser.context_tag '[ERR] timeout'

  describe '5. Hide the secrets', ->
    it 'hides a token', ->
      result = LogParser.redact '[DBG] auth token=abc123 ok'
      assert.are.equal '[DBG] auth token=**** ok', result

    it 'hides a token containing punctuation', ->
      result = LogParser.redact '[DBG] token=a8f3-XY.9+z= sent'
      assert.are.equal '[DBG] token=**** sent', result

    it 'hides every token', ->
      result = LogParser.redact 'token=first then token=second'
      assert.are.equal 'token=**** then token=****', result

    it 'leaves an empty token alone', ->
      assert.are.equal '[DBG] token= missing', LogParser.redact '[DBG] token= missing'

    it 'leaves a line without tokens alone', ->
      assert.are.equal '[INF] all good', LogParser.redact '[INF] all good'

    it 'returns a single value', ->
      assert.are.equal 1, select '#', LogParser.redact 'token=abc'

  describe '6. Fill in a message template', ->
    it 'replaces each placeholder', ->
      result = LogParser.fill_template '<host> is <state>', {host: 'web1', state: 'down'}
      assert.are.equal 'web1 is down', result

    it 'replaces a repeated placeholder', ->
      result = LogParser.fill_template '<host>, <host>!', {host: 'db'}
      assert.are.equal 'db, db!', result

    it 'leaves an unknown placeholder as it is', ->
      result = LogParser.fill_template '<host> since <time>', {host: 'web1'}
      assert.are.equal 'web1 since <time>', result

    it 'only treats letters as a placeholder name', ->
      result = LogParser.fill_template '<a b> <1>', {'a b': 'x', '1': 'y'}
      assert.are.equal '<a b> <1>', result

    it 'returns a single value', ->
      assert.are.equal 1, select '#', LogParser.fill_template '<a>', {a: 'b'}

  describe '7. Count a word', ->
    it 'counts whole words', ->
      assert.are.equal 2, LogParser.count_word 'error after error', 'error'

    it 'ignores the word inside a longer word', ->
      line = 'error: errors found in terror, error code 7'
      assert.are.equal 2, LogParser.count_word line, 'error'

    it 'counts a word next to punctuation', ->
      assert.are.equal 3, LogParser.count_word '(disk) disk, "disk".', 'disk'

    it 'treats digits and underscores as ending a word', ->
      assert.are.equal 2, LogParser.count_word 'error7 error_log', 'error'

    it 'is case-sensitive', ->
      assert.are.equal 1, LogParser.count_word 'Fail fail FAIL', 'fail'

    it 'returns zero when the word is absent', ->
      assert.are.equal 0, LogParser.count_word 'all good', 'error'

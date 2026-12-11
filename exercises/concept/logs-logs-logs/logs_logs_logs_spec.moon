logs = require 'logs_logs_logs'

describe 'logs-logs-logs', ->
  describe '1. Format an aligned log entry', ->
    it 'zero-pads the code, uppercases and left-aligns the level, and appends the message', ->
      assert.are.equal '[007] WARN     disk almost full', logs.format_entry 7, 'warn', 'disk almost full'

    it 'preserves codes with 3 or more digits', ->
      assert.are.equal '[1042] ERROR    connection reset', logs.format_entry 1042, 'error', 'connection reset'

    it 'does not truncate levels of 8 or more characters', ->
      assert.are.equal '[000] CRITICAL service down', logs.format_entry 0, 'critical', 'service down'
      assert.are.equal '[001] EMERGENCY kernel panic', logs.format_entry 1, 'emergency', 'kernel panic'

  describe '2. Format a hexadecimal status code', ->
    it 'zero-pads single-digit hex values to two uppercase digits', ->
      assert.are.equal '0x00', logs.format_hex_code 0
      assert.are.equal '0x0A', logs.format_hex_code 10

    it 'formats two-digit and larger hex values without truncation', ->
      assert.are.equal '0xFF', logs.format_hex_code 255
      assert.are.equal '0x100', logs.format_hex_code 256

  describe '3. Format a latency measurement', ->
    it 'rounds to two decimal places and appends s', ->
      assert.are.equal '0.46s', logs.format_latency 0.4567

    it 'pads trailing zeros to two decimal places', ->
      assert.are.equal '2.50s', logs.format_latency 2.5
      assert.are.equal '0.00s', logs.format_latency 0

  describe '4. Parse a severity code in a given base', ->
    it 'parses binary, octal, and hexadecimal strings', ->
      assert.are.equal 11, logs.parse_severity '1011', 2
      assert.are.equal 493, logs.parse_severity '755', 8
      assert.are.equal 31, logs.parse_severity '1F', 16

    it 'parses base-36 strings case-insensitively', ->
      assert.are.equal 1269, logs.parse_severity 'z9', 36

    it 'returns nil for invalid digits in the given base', ->
      assert.is_nil logs.parse_severity 'xyz', 10
      assert.is_nil logs.parse_severity '102', 2
      assert.is_nil logs.parse_severity '', 10

  describe '5. Quote a log message for safe output', ->
    it 'wraps a message in double quotes and escapes inner quotes', ->
      assert.are.equal '"bad \\"input\\""', logs.quote_message 'bad "input"'

    it 'escapes backslashes', ->
      assert.are.equal '"C:\\\\logs\\\\app"', logs.quote_message 'C:\\logs\\app'

DoorPolicy = require 'poetry_club_door_policy'

describe 'poetry-club-door-policy', ->
  describe '1. Get the first letter of a sentence', ->
    it 'gets the first letter of a line', ->
      assert.are.equal 'S', DoorPolicy.front_door_response 'Stands so high'

    it 'gets the first letter of another line', ->
      assert.are.equal 'H', DoorPolicy.front_door_response 'Huge hooves too'

    it 'gets the first letter of a single-character line', ->
      assert.are.equal 'A', DoorPolicy.front_door_response 'A'

  describe '2. Capitalize a word', ->
    it 'capitalizes an all-uppercase word', ->
      assert.are.equal 'Shire', DoorPolicy.front_door_password 'SHIRE'

    it 'capitalizes an all-lowercase word', ->
      assert.are.equal 'Summer', DoorPolicy.front_door_password 'summer'

    it 'capitalizes a mixed-case word', ->
      assert.are.equal 'Sunshine', DoorPolicy.front_door_password 'sUnShInE'

    it 'capitalizes a single-letter word', ->
      assert.are.equal 'A', DoorPolicy.front_door_password 'a'

  describe '3. Get the last letter of a sentence', ->
    it 'gets the last letter of a line', ->
      assert.are.equal 'h', DoorPolicy.back_door_response 'Stands so high'

    it 'gets the last letter of another line', ->
      assert.are.equal 'o', DoorPolicy.back_door_response 'Huge hooves too'

    it 'gets the last letter of a single-character line', ->
      assert.are.equal 'Z', DoorPolicy.back_door_response 'Z'

  describe '4. Be polite', ->
    it 'formats a lowercase word politely', ->
      assert.are.equal 'Horse, please', DoorPolicy.back_door_password 'horse'

    it 'formats an uppercase word politely', ->
      assert.are.equal 'Summer, please', DoorPolicy.back_door_password 'SUMMER'

    it 'formats a mixed-case word politely', ->
      assert.are.equal 'Code, please', DoorPolicy.back_door_password 'cOdE'

    it 'formats a single-letter word politely', ->
      assert.are.equal 'A, please', DoorPolicy.back_door_password 'a'

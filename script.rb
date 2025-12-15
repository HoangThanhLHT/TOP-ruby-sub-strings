def remove_special_characters(word)
  word.each_char.map do |char|
    if ("a".."z").to_a.include?(char) then char end
  end.join("")
end

def substrings(words, dictionary)
  result = Hash.new()
  word = remove_special_characters(words.downcase)
  word.each_char.with_index do |_char, index|
    sub_word_length = 1
    until sub_word_length > word[index..-1].length
      sub_word = word[index, sub_word_length]
      if dictionary.include?(word[index, sub_word_length])
        result.key?(sub_word) ? result[sub_word] += 1 : result[sub_word] = 1
      end
      sub_word_length += 1
    end
  end
  result
end
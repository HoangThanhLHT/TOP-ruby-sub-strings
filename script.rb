def substrings(words, dictionary)
  result = Hash.new()
  word = words.downcase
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

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
p substrings("below", dictionary)
p substrings("Howdy partner, sit down! How's it going?", dictionary)
dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(word, dictionary)
  result = Hash.new()
  word.each_char.with_index do |_char, index|
    dictionary.each do |dict_word|
      if dict_word == word[index..-1]
        result.key?(dict_word) ? result[dict_word] += 1 : result[dict_word] = 1
      end
    end
  end
  result
end

puts substrings("below", dictionary)
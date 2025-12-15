def remove_special_characters(word)
  word.each_char.map do |char|
    if ("a".."z").to_a.include?(char) then char end
  end.join("")
end

def get_substrings_from_a_word(word)
  # 
end

def substrings(words, dictionary)
  result = Hash.new()
  words.split(" ").each do |word|
    remove_special_characters(word.downcase).each_char.with_index do |_char, index|
      last_index = -1
      sub_word = remove_special_characters(word.downcase)[index..last_index]
      until sub_word.length == 0
        sub_word = remove_special_characters(word.downcase)[index..last_index]
        dictionary.each do |dict_word|
          if dict_word == sub_word
            result.key?(dict_word) ? result[dict_word] += 1 : result[dict_word] = 1
          end
          last_index -= 1
        end
      end
    end
  end
  result
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
puts substrings("Howdy partner, sit down! How's it going?", dictionary)
# puts remove_special_characters("going?")
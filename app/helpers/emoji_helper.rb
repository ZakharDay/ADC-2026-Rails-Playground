module EmojiHelper
  def render_emoji(name)
    return "" if name.blank?

    # Gemoji ищет по алиасам в формате snake_case (например, "grinning_face")
    formatted_name = name.to_s.downcase.tr(" -", "_")
    emoji = Emoji.find_by_alias(formatted_name)

    # Если не найдено по алиасу, ищем по полному описанию (description)
    emoji ||= Emoji.all.find { |e| e.description.casecmp?(name.to_s) }

    emoji ? emoji.raw : ""
  end
end

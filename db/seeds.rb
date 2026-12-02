@raw_text = "Дом Наркомфина — один из знаковых памятников архитектуры советского авангарда и конструктивизма. Построен в 1928—1930 годах по проекту архитекторов Моисея Гинзбурга, Игнатия Милиниса и инженера Сергея Прохорова для работников Народного комиссариата финансов СССР (Наркомфина). Автор замысла дома Наркомфина Гинзбург определял его как «опытный дом переходного типа». Дом находится в Москве по адресу: Новинский бульвар, дом 25, корпус 1. С начала 1990-х годов дом находился в аварийном состоянии, был трижды включён в список «100 главных зданий мира, которым грозит уничтожение». В 2017—2020 годах отреставрирован по проекту АБ «Гинзбург Архитектс», функционирует как элитный жилой дом. Отдельно стоящий «Коммунальный блок» (историческое название) планируется как место проведения публичных мероприятий."
@words = @raw_text.downcase.gsub(/[—.—,«»:()]/, '').gsub(/  /, ' ').split(' ')
@tags = ['tag 1', 'tag 2', 'tag 3', 'tag 4', 'tag 5', 'tag 6', 'tag 7', 'tag 8', 'tag 9',]
@categories = ['проекты', 'конкурсы', 'портфолио']

@emojis = [
  "grinning face",
  "grinning face with big eyes",
  "grinning face with smiling eyes",
  "beaming face with smiling eyes",
  "grinning squinting face",
  "grinning face with sweat",
  "rolling on the floor laughing",
  "face with tears of joy",
  "slightly smiling face",
  "upside-down face",
  "melting face",
  "winking face",
  "smiling face with smiling eyes",
  "smiling face with halo",
  "smiling face with hearts",
  "smiling face with heart-eyes",
  "star-struck",
  "face blowing a kiss",
  "kissing face",
  "smiling face",
  "kissing face with closed eyes",
  "kissing face with smiling eyes",
  "smiling face with tear",
  "face savoring food",
  "face with tongue",
  "winking face with tongue",
  "zany face",
  "squinting face with tongue",
  "money-mouth face",
  "smiling face with open hands",
  "face with hand over mouth",
  "face with open eyes and hand over mouth",
  "face with peeking eye",
  "shushing face",
  "thinking face",
  "saluting face",
  "zipper-mouth face",
  "face with raised eyebrow",
  "neutral face",
  "expressionless face",
  "face without mouth",
  "dotted line face",
  "face in clouds",
  "smirking face",
  "unamused face",
  "face with rolling eyes",
  "grimacing face",
  "face exhaling",
  "lying face",
  "relieved face",
  "pensive face",
  "sleepy face",
  "drooling face",
  "sleeping face",
  "face with medical mask",
  "face with thermometer",
  "face with head-bandage",
  "nauseated face",
  "face vomiting",
  "sneezing face",
  "hot face",
  "cold face",
  "woozy face",
  "face with crossed-out eyes",
  "face with spiral eyes",
  "exploding head",
  "cowboy hat face",
  "partying face",
  "disguised face",
  "smiling face with sunglasses",
  "nerd face",
  "face with monocle",
  "confused face",
  "face with diagonal mouth",
  "worried face",
  "slightly frowning face",
  "frowning face",
  "face with open mouth",
  "hushed face",
  "astonished face",
  "flushed face",
  "pleading face",
  "face holding back tears",
  "frowning face with open mouth",
  "anguished face",
  "fearful face",
  "anxious face with sweat",
  "sad but relieved face",
  "crying face",
  "loudly crying face",
  "face screaming in fear",
  "confounded face",
  "persevering face",
  "disappointed face",
  "downcast face with sweat",
  "weary face",
  "tired face",
  "yawning face",
  "face with steam from nose",
  "enraged face",
  "angry face",
  "face with symbols on mouth",
  "smiling face with horns",
  "angry face with horns",
  "skull",
  "skull and crossbones",
  "pile of poo",
  "clown face",
  "ogre",
  "goblin",
  "ghost",
  "alien",
  "alien monster",
  "robot",
  "thumbs up",
  "thumbs down",
  "clapping hands",
  "raising hands",
  "folded hands",
  "handshake",
  "red heart",
  "sparkling heart",
  "fire",
  "sparkles",
  "star",
  "check mark",
  "cross mark"
]

def seed
  remove_schema_file
  clean_uploads_folder
  reset_db
  create_users
  create_posts(100)
  create_comments(2..8)
  comment_replies(1..3)
  create_stickers(1..3)
end

def reset_db
  Rake::Task['db:drop'].invoke
  Rake::Task['db:create'].invoke
  Rake::Task['db:migrate'].invoke
end

def remove_schema_file
  FileUtils.rm('db/schema.rb')
  puts "Schema just removed"
end

def clean_uploads_folder
  FileUtils.rm_rf('public/uploads')
  puts "Uploads folder just cleaned"
end

def create_users
  i = 0

  10.times do
    user_data = {
      email: "user_#{i}@email.com",
      password: 'testtest'
    }

    user = User.create!(user_data)
    puts "User created with id #{user.id}"

    i += 1
  end
end

def create_sentence
  sentence_words = []

  (10..20).to_a.sample.times do
    sentence_words << @words.sample
  end

  sentence_words.join(' ').capitalize + '.'
end

def upload_random_image
  uploader = PostCoverUploader.new(Post.new, :cover)
  uploader.cache!(File.open(Dir.glob(File.join(Rails.root, 'public/autoupload/post_covers', '*')).sample))
  uploader
end

def create_posts(quantity)
  quantity.times do
    user = User.all.sample
    tags_quantity = (1..4).to_a.sample
    tags = []

    tags_quantity.times do
      tags << @tags.sample
    end

    post = user.posts.create!(
      title: create_sentence,
      body: create_sentence,
      cover: upload_random_image,
      category_list: @categories.sample,
      tag_list: @tags.uniq.join(',')
    )

    puts "Post with id #{post.id} just created"
  end
end

def create_comments(quantity)
  posts = Post.limit(90)

  posts.each do |post|
    quantity.to_a.sample.times do
      user = User.all.sample
      comment = post.comments.create!(user_id: user.id, body: create_sentence)
      puts "Comment with id #{comment.id} for post with id #{comment.post.id} just created"
    end
  end
end

def comment_replies(quantity)
  comments = Comment.all

  comments.each do |comment|
    quantity.to_a.sample.times do
      user = User.all.sample
      reply = comment.replies.create!(user_id: user.id, post_id: comment.post.id, body: create_sentence)
      puts "Comment reply with id #{comment.id} for post with id #{comment.post.id} just created"
    end
  end
end

def create_stickers(quantity)
  profiles = Profile.all
  posts = Post.all

  (profiles + posts).each do |obj|
    quantity.to_a.sample.times do
      sticker = obj.stickers.create!(user_id: User.all.sample.id, name: @emojis.sample, body: create_sentence)
      puts "Sticker with id #{sticker.id} just created"
    end
  end
end

seed
#__python_ex142
#__test_dict

fruits = {"apple":
          "red",
          "banana":
          "yellow"}

print(fruits)

#__python_ex143
#__test_dict_2

fact = dict()

# add a value
fact["code"] = "fanny"
# look up a key
print(fact["code"])

# add a value
fact["bill"] = "gates"
# look up a key
print(fact["bill"])

# add a value
fact["main"] = 1776
# look up a key
print(fact["main"])

#__python_ex144
#__check_dict

bill = dict({"Bill Gates":"microsoft"})
print("Bill Gates" in bill)

bill = dict({"Bill Gates":"microsoft"})
print("Bill Norze" not in bill)

#__python_ex145
#__del_dict

books = {"dracula":"stoker",
         "1984":"oruell",
         "process":"kafka"}

del books["process"]
print(books)


#__python_ex146
#__program_dict

rhymes = {"1":"laugh",
          "2":"blue",
          "3":"i am",
          "4":"stage",
          "5":"life"}

n = input("insert number:")
if n in rhymes:
    rhyme = rhymes[n]
    print(rhyme)
else:
    print("not found")

#__python_ex147
#__program_dict

lists = []
rap = ["Basta",
       "Crafc",
       "Zloy duh",
       "25-17"]

rock = ["Amatory",
       "Kino",
       "Aria"]

djs = ["Paul Oakenfold",
       "Tiesto"]

lists.append(rap)
lists.append(rock)
lists.append(djs)

print(lists)

rap = lists[0]
print(rap)

rap = lists[0]
rap.append("Nashe delo")
print(rap)
print(lists)

#__python_ex150
#__program_dict

locations = []

tula = (54.1960, 37.6182)
moscow = (55.7522, 37.6155)

locations.append(tula)
locations.append(moscow)

print(locations)

#__python_ex151
#__program_dict

eights = ["Alan Po", "Charlz Dickens"]
nines  = ["Hemenguei", "Fitzjerald", "Oruell"]

authors = (eights, nines)
print(authors)

#__python_ex152
#__program_dict

bday = {"Hemenguei":"21.07.1899","Fitzjerald":"24.09.1896"}

my_list = [bday]
print(my_list)
my_tuple = (bday,)
print(my_tuple)

#__python_ex153
#__program_dict

ru = {"loc":(55.7522,37.6155),
      "man":["Andrey Zvagincev","Yru Bykov","Petr Buslov"],
      "facts":{"city":"Moscow", "country":"Russia"}}

#__homework
#__task_1_list_lover_musicians

list_musician = ["Slipknot","Archgoat","Mayhem","Burzum","Avsky"]
print(list_musician)

#__task_2_cortezh
spare = [("spare_1", 55.7522, 37.6155),
         ("spare_2", 45.7843, 87.2525),
         ("spare_3", 65.7873, 46.2505)]
print(spare)

#__task_3_dicitionary_of_me
of_me = {"name": "dial",
         "rost": "180",
         "love_color": "black",
         "love_actor": "rivz"}
print(of_me)

#__task_4_dicitionary_of_me

of_me_new = {"rost": "180",
         "love_color": "black",
         "love_actor": "rivz"}

question = input("Что узнать (rost / love_color / love_actor)? ")

if question in of_me_new   :
    print("Результат:", of_me_new[question])
else:
    print("Такого ключа нет. Доступные:", ", ".join(of_me))

#__task_5_dicitionary_of_me

musicians_songs = {"Slipknot": ["Duality", "Psychosocial", "Wait and Bleed"],
                   "Mayhem": ["Freezing Moon", "Chainsaw Gutsfuck", "Pagan Fears"],
                   "Burzum": ["Dunkelheit", "Tomhet", "Jesu Dod"],
                   "Archgoat": ["song_1", "song_2"],   # впиши свои
                   "Avsky": ["song_1", "song_2"]}      # впиши свои

for band, songs in musicians_songs.items():
    print(f"{band}: {', '.join(songs)}")

#__task_6_dicitionary_of_me

#Множество — неупорядоченный набор уникальных элементов, без ключей и без дублей:
#Python

genres = {"black metal", "nu metal", "black metal", "thrash"}
print(genres)            # {'black metal', 'nu metal', 'thrash'} — дубль исчез
genres.add("death")      # добавить элемент
"thrash" in genres       # проверка вхождения — очень быстрая

#Сравнение со знакомыми тебе контейнерами:
#Список [] 	Кортеж () 	Словарь {} 	Множество set()  
#Порядок элементов	Да	Да	Да	Нет
#Дубли разрешены	Да	Да	Ключи — нет	Нет, дубли выкидываются
#Можно менять	Да	Нет	Да	Да
#Поиск «есть ли элемент»	Медленно, перебором	Медленно, перебором	Мгновенно по ключу	Мгновенно
#Когда брать множество:

    #Убрать дубли — классика жанра: unique = set(my_list).
    #Быстрая проверка вхождения — если список большой и нужно много раз спрашивать «есть ли такой элемент», множество отвечает мгновенно, список перебирает всё подряд.
    #Математика на наборах — объединение, пересечение, разность. Например, сравнить твои треки с моими: my & your — общие песни, my | your — всё вместе, my - your — что есть у меня, но нет у тебя.

#Когда НЕ брать: нужен порядок («первая песня в альбоме»), нужны дубли или нужно обращаться по индексу — множество всё это не умеет, тут нужен список.
#Если препод просит оформить третий ответ текстом — могу переписать его в форму мини-ответа для отчёта, скажи.
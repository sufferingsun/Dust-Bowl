extends Node
class_name ItemsDB

var items_data: Dictionary ={
  "empty": {
	"name": "Гниль",
	"description": "Когда-то оно было съедобным. По крайней мере вам так кажется",
	"icon": "root.png",
	"stackable": true,
	"quantity": 1,
	"hp": -100,
	"hunger": -40,
	"thirst": 100,
	"tiredness": 0,
	"sanity": -50
  },
  "rotten food": {
	"name": "Гниль",
	"description": "Когда-то оно было съедобным. По крайней мере вам так кажется",
	"icon": "root.png",
	"stackable": true,
	"quantity": 1,
	"hp": -100,
	"hunger": -40,
	"thirst": 100,
	"tiredness": 0,
	"sanity": -50
  },
  "sleeping pill": {
	"name": "Снотворное",
	"description": "Использовать, когда голова окончательно откажется ложиться спать",
	"icon": "sleep_pill.png",
	"stackable": true,
	"quantity": 1,
	"hp": 0,
	"hunger": 0,
	"thirst": 0,
	"tiredness": -500,
	"sanity": 0
  },
  "water": {
	"name": "Вода",
	"description": "Прохладная, освежающая. В засушливых местах нашего континента порой ценится выше янтаря того берега",
	"icon": "water.png",
	"stackable": true,
	"quantity": 1,
	"hp": 0,
	"hunger": -30,
	"thirst": -400,
	"tiredness": 40,
	"sanity": 0
  },
  "raw meat": {
	"name": "Сырое мясо",
	"description": "Пахнет безумно вкусно, но не думаю, что это хорошая идея есть его сырым",
	"icon": "raw_meat.png",
	"stackable": true,
	"quantity": 1,
	"hp": -150,
	"hunger": -30,
	"thirst": 100,
	"tiredness": 0,
	"sanity": -200
  },
  "cooked meat": {
	"name": "Приготовленное мясо",
	"description": "Кажется оно чуть остыло",
	"icon": "cooked_meat.png",
	"stackable": true,
	"quantity": 1,
	"hp": 30,
	"hunger": -300,
	"thirst": 100,
	"tiredness": 0,
	"sanity": 50
  },
  "good meal": {
	"name": "Вкусное блюдо",
	"description": "Приговленное с любовью блюдо, которое точно позволит провести хорошо вечер",
	"icon": "meal.png",
	"stackable": true,
	"quantity": 1,
	"hp": 50,
	"hunger": -500,
	"thirst": 30,
	"tiredness": 0,
	"sanity": 80
  },
  "bandage": {
	"name": "Бинт",
	"description": "Позволяет вылечиться",
	"icon": "bandages.png",
	"stackable": true,
	"quantity": 1,
	"hp": 500,
	"hunger": 0,
	"thirst": 0,
	"tiredness": 0,
	"sanity": 0
  },
  "dirty water": {
	"name": "Грязная вода",
	"description": "Вода есть вода, но может эта чуть подозрительна",
	"icon": "dirt_water.png",
	"stackable": true,
	"quantity": 1,
	"hp": -100,
	"hunger": 0,
	"thirst": -400,
	"tiredness": 0,
	"sanity": -100
  },
  "milk": {
	"name": "Молоко",
	"description": "Питательное и вкусное, если только у вас нет непереносимоти лактозы. Шанс того мал, лишь один к тысячи обладает таким ограничением организма",
	"icon": "milk.png",
	"stackable": true,
	"quantity": 1,
	"hp": -200,
	"hunger": -200,
	"thirst": -400,
	"tiredness": 0,
	"sanity": 100
  },
  "gun": {
	"name": "Карманный пистолет",
	"description": "Старый, карманный пистолет с одним патроном. Некоторые дамы нашего континета считают его олицетворением женского движения",
	"icon": "gun.png",
	"stackable": true,
	"quantity": 1,
	"hp": -1000,
	"hunger": 0,
	"thirst": 0,
	"tiredness": 0,
	"sanity": 0
  },
  "red wine": {
	"name": "Красное вино",
	"description": "Слегка терпкое вино с фруктовыми нотами. Отдаёт лёгкой кислинкой. Виноград выращивают на юге страны",
	"icon": "red_wine.png",
	"stackable": true,
	"quantity": 1,
	"hp": -80,
	"hunger": 0,
	"thirst": -200,
	"tiredness": 300,
	"sanity": 300
  },
  "brandy": {
	"name": "Бренди",
	"description": "Гадость, привезённая с того берега",
	"icon": "brendy.png",
	"stackable": true,
	"quantity": 1,
	"hp": -150,
	"hunger": 0,
	"thirst": -200,
	"tiredness": 300,
	"sanity": -100
  },
  "fertilizer": {
	"name": "Удобрение",
	"description": "Бесполезная вещь. Растения всё равно долго не живут",
	"icon": "fertilizer.png",
	"stackable": true,
	"quantity": 1,
	"hp": -550,
	"hunger": -100,
	"thirst": 100,
	"tiredness": 0,
	"sanity": -200
  },
  "log": {
	"name": "Полено",
	"description": "Несъедобное, если вы не бобёр",
	"icon": "log.png",
	"stackable": true,
	"quantity": 3,
	"hp": -150,
	"hunger": -10,
	"thirst": 0,
	"tiredness": 0,
	"sanity": -40
  },
  "candy": {
	"name": "Кофеты",
	"description": "Яркие, похожи на маленький янтарь",
	"icon": "candy.png",
	"stackable": true,
	"quantity": 1,
	"hp": 0,
	"hunger": -30,
	"thirst": 30,
	"tiredness": 0,
	"sanity": 40
  },
  "coffe": {
	"name": "Кофе",
	"description": "Экзотика для этих мест. Бодрость духа и тела. Может ещё зависимость",
	"icon": "coffee.png",
	"stackable": true,
	"quantity": 1,
	"hp": -20,
	"hunger": 0,
	"thirst": -200,
	"tiredness": -500,
	"sanity": 40
  },
  "pickle": {
	"name": "Солёные огурцы",
	"description": "Маринованные огурчики высшей пробы",
	"icon": "pickle.png",
	"stackable": true,
	"quantity": 1,
	"hp": 0,
	"hunger": -350,
	"thirst": -200,
	"tiredness": 0,
	"sanity": 0
  }
}

func get_item_by_key(key):
	if items_data.has(key):
		var item = items_data[key].duplicate(true)
		item["key"] = key 
		return item
	else:
		printerr("Item doesn't exist: ", key)
		return {}

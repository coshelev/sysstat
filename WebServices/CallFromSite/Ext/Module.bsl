Функция DataGet(PhoneNum, Site = "", Extra = "")
	//Выполняет автозвонок
	ЗаписьЖурналаРегистрации("Web-сервисы.CallFromSite.DataGet", УровеньЖурналаРегистрации.Ошибка,, СтрШаблон("PhoneNum = %1, Site = %2, Extra = %3", PhoneNum, Site, Extra));
	
	Доступно = ЗначениеЗаполнено(PhoneNum);
	
	Если Не Доступно Тогда
		Возврат "error: no phone number";
	КонецЕсли;   
	
	Попытка
		ПространствоИмен = "http://www.luidor.ru/sys_agr";
		ВебСервис = WSСсылки.АгрегаторОбщие.СоздатьWSПрокси(ПространствоИмен,"CallFromSite","CallFromSiteSoap");
		ВебСервис.DataGet(PhoneNum, Site, Extra);
	Исключение
		Возврат СтрШаблон("error: %1", ПодробноеПредставлениеОшибки(ИнформацияОбОшибке()));
	КонецПопытки;
	
	Возврат "accepted"
КонецФункции

Функция LeadGenic(prop)
	Возврат "test";
КонецФункции
